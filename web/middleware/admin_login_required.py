from django.shortcuts import redirect
from django.urls import reverse

class AdminLoginRequiredMiddleware:
    def __init__(self, get_response):
        self.get_response = get_response

    def __call__(self, request):
        path = request.path

        # ✅ Allow if already logged in
        if request.user.is_authenticated:
            return self.get_response(request)

        # ✅ Always allow these URLs even if not logged in
        allowed_paths = [
            reverse('adminlogin'),
            '/',
            '/about/',
            '/contact/',
        ]

        # ✅ Allow static and media files
        if path.startswith('/static/') or path.startswith('/media/'):
            return self.get_response(request)

        # ✅ If path is allowed (public)
        if path in allowed_paths:
            return self.get_response(request)

        # 🔐 Otherwise, redirect to login
        return redirect(reverse('adminlogin'))
