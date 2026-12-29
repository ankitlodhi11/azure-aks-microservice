from http.server import HTTPServer, SimpleHTTPRequestHandler
import os

os.chdir("/app")

server = HTTPServer(
    ("0.0.0.0", 8080),
    SimpleHTTPRequestHandler
)

print("CloudPulse application running on port 8080")

server.serve_forever()