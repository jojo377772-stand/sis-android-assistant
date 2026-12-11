extends Node
## Minimal online-AI transport seam. Configure a trusted HTTPS backend URL.
## Keep provider API keys on the server; never embed them in this Android app.

signal reply_received(reply: String)
signal request_failed(reason: String)

@export var backend_url: String = ""
@export var backend_token: String = ""
@export_range(5, 120, 1) var timeout_seconds: int = 45

var _http: HTTPRequest
var _busy := false

func _ready() -> void:
	_http = HTTPRequest.new()
	_http.timeout = timeout_seconds
	add_child(_http)
	_http.request_completed.connect(_on_request_completed)

func send_message(message: String) -> bool:
	var clean_message := message.strip_edges()
	if clean_message.is_empty():
		return false
	if _busy:
		request_failed.emit("SIS is already waiting for a reply.")
		return false
	if backend_url.strip_edges().is_empty():
		request_failed.emit("Online AI is not configured yet. Add your HTTPS backend URL.")
		return false
	if not backend_url.begins_with("https://"):
		request_failed.emit("The AI backend must use HTTPS.")
		return false

	var payload := {"message": clean_message}
	var token := backend_token.strip_edges()
	if token.is_empty():
		request_failed.emit("Backend access token is not configured yet.")
		return false
	var headers := PackedStringArray(["Content-Type: application/json", "Accept: application/json", "Authorization: Bearer " + token])
	var error := _http.request(backend_url, headers, HTTPClient.METHOD_POST, JSON.stringify(payload))
	if error != OK:
		request_failed.emit("Could not start the network request. Error: " + str(error))
		return false
	_busy = true
	return true

func _on_request_completed(result: int, response_code: int, _headers: PackedStringArray, body: PackedByteArray) -> void:
	_busy = false
	if result != HTTPRequest.RESULT_SUCCESS:
		request_failed.emit("Network request failed. Check the connection and backend.")
		return
	if response_code < 200 or response_code >= 300:
		request_failed.emit("AI backend returned HTTP " + str(response_code) + ".")
		return
	var parsed: Variant = JSON.parse_string(body.get_string_from_utf8())
	if not parsed is Dictionary:
		request_failed.emit("AI backend response was not a valid JSON object.")
		return
	var reply := str(parsed.get("reply", "")).strip_edges()
	if reply.is_empty():
		request_failed.emit("AI backend response did not contain a non-empty 'reply' field.")
		return
	reply_received.emit(reply)
