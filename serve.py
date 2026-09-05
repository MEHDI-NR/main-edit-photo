#!/usr/bin/env python3
# سرور محلی استودیو ویرایش عکس — بدون کش (همیشه آخرین نسخه)
import http.server
import socketserver
import os
import sys

PORT = int(sys.argv[1]) if len(sys.argv) > 1 else 8421
os.chdir(os.path.dirname(os.path.abspath(__file__)))


class NoCacheHandler(http.server.SimpleHTTPRequestHandler):
    def end_headers(self):
        self.send_header('Cache-Control', 'no-store, must-revalidate')
        self.send_header('Pragma', 'no-cache')
        self.send_header('Expires', '0')
        super().end_headers()

    def log_message(self, *args):
        pass


class Server(socketserver.ThreadingTCPServer):
    allow_reuse_address = True


if __name__ == '__main__':
    with Server(('0.0.0.0', PORT), NoCacheHandler) as httpd:
        print(f'Photo Edit Studio  ->  http://localhost:{PORT}   (Ctrl+C for stop)')
        try:
            httpd.serve_forever()
        except KeyboardInterrupt:
            pass
