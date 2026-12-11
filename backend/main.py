import os
import time
from collections import defaultdict, deque
from typing import Any

import httpx
from fastapi import FastAPI, Header, HTTPException, Request
from pydantic import BaseModel, Field

app = FastAPI(title="SIS AI Backend", version="0.1.0")

# In-memory limits are a lightweight prototype guard, not a distributed limiter.
_requests: dict[str, deque[float]] = defaultdict(deque)


class ChatRequest(BaseModel):
    message: str = Field(min_length=1, max_length=4000)


class ChatResponse(BaseModel):
    reply: str


def _required_env(name: str) -> str:
    value = os.getenv(name, "").strip()
    if not value:
        raise HTTPException(status_code=503, detail=f"Server configuration missing: {name}")
    return value


def _check_rate_limit(client_ip: str) -> None:
    try:
        limit = max(1, int(os.getenv("RATE_LIMIT_PER_MINUTE", "20")))
    except ValueError:
        limit = 20
    now = time.monotonic()
    bucket = _requests[client_ip]
    while bucket and now - bucket[0] > 60:
        bucket.popleft()
    if len(bucket) >= limit:
        raise HTTPException(status_code=429, detail="Too many requests. Please wait and try again.")
    bucket.append(now)


@app.get("/health")
async def health() -> dict[str, str]:
    # Do not reveal provider credentials or internal configuration here.
    return {"status": "ok", "service": "sis-ai-backend"}


@app.post("/v1/chat", response_model=ChatResponse)
async def chat(payload: ChatRequest, request: Request, authorization: str | None = Header(default=None)) -> ChatResponse:
    expected_token = _required_env("SIS_API_TOKEN")
    if not authorization or authorization != f"Bearer {expected_token}":
        raise HTTPException(status_code=401, detail="Unauthorized")

    message = payload.message.strip()
    if not message:
        raise HTTPException(status_code=422, detail="Message cannot be blank.")
    if len(message) > int(os.getenv("MAX_MESSAGE_CHARS", "4000")):
        raise HTTPException(status_code=413, detail="Message is too long.")

    _check_rate_limit(request.client.host if request.client else "unknown")

    base_url = _required_env("AI_BASE_URL")
    api_key = _required_env("AI_API_KEY")
    model = _required_env("AI_MODEL")
    if not base_url.startswith("https://"):
        raise HTTPException(status_code=503, detail="AI_BASE_URL must use HTTPS.")

    system_prompt = os.getenv(
        "SIS_SYSTEM_PROMPT",
        "You are SIS, a friendly digital companion. Reply in English only. Be honest and safe.",
    )
    body = {
        "model": model,
        "messages": [
            {"role": "system", "content": system_prompt},
            {"role": "user", "content": message},
        ],
        "temperature": 0.7,
    }

    try:
        async with httpx.AsyncClient(timeout=httpx.Timeout(45.0, connect=10.0)) as client:
            response = await client.post(
                base_url,
                headers={"Authorization": f"Bearer {api_key}", "Content-Type": "application/json"},
                json=body,
            )
            response.raise_for_status()
            data: dict[str, Any] = response.json()
    except httpx.TimeoutException:
        raise HTTPException(status_code=504, detail="AI provider timed out. Please try again.")
    except httpx.HTTPStatusError as exc:
        # Do not return upstream response bodies; they may contain sensitive details.
        raise HTTPException(status_code=502, detail=f"AI provider returned HTTP {exc.response.status_code}.")
    except (httpx.HTTPError, ValueError):
        raise HTTPException(status_code=502, detail="Could not reach or parse the AI provider response.")

    try:
        content = data["choices"][0]["message"]["content"]
        if isinstance(content, list):
            content = "".join(
                part.get("text", "") for part in content if isinstance(part, dict)
            )
        reply = str(content).strip()
    except (KeyError, IndexError, TypeError):
        reply = ""

    if not reply:
        raise HTTPException(status_code=502, detail="AI provider returned an empty reply.")
    return ChatResponse(reply=reply)
