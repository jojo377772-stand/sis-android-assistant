# SIS AI Backend

Small HTTPS API adapter for the SIS Godot client. It accepts the existing `{"message":"..."}` request and returns `{"reply":"..."}`.

## Run locally

1. Use Python 3.11 or newer.
2. Install dependencies: `pip install -r requirements.txt`.
3. Copy `.env.example` to `.env` and set all required values.
4. Run: `uvicorn main:app --host 0.0.0.0 --port 8000`.

Required environment values:
- `SIS_API_TOKEN`: random client-to-backend bearer token.
- `AI_BASE_URL`: full HTTPS OpenAI-compatible Chat Completions endpoint.
- `AI_MODEL`: provider model identifier.
- `AI_API_KEY`: provider secret; server-side only.

Health check: `GET /health`

Chat: `POST /v1/chat` with `Authorization: Bearer <SIS_API_TOKEN>` and JSON `{"message":"Hello" }`.

## Security and prototype limitations

- Provider API keys are read only from server environment variables and are never returned to clients.
- The API requires a separate bearer token and applies a simple per-process IP rate limit.
- The in-memory limiter resets on restart and is not suitable for multiple instances.
- A token embedded in an APK can be extracted. Treat this as a private prototype only; before public release use per-install identity/authentication, quotas, abuse monitoring, and a distributed rate limiter.
- Conversation messages are not persisted by this service. Avoid logging request bodies.
- The backend asks SIS to answer in English to match the current English-only speech policy.
- This is an OpenAI-compatible API adapter; select a compatible provider endpoint and model in environment settings.
