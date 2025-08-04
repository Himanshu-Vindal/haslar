from django.shortcuts import redirect
from django.urls import reverse

class AdminLoginRequiredMiddleware:
    def __init__(self, get_response):
        self.get_response = get_response

    def __call__(self, request):
        # Define public (unprotected) URLs
        allowed_paths = [
            reverse('adminlogin'),  # your custom login URL name
            '/admin/',              # optional if using admin
        ]

        if not request.user.is_authenticated and not any(request.path.startswith(path) for path in allowed_paths):
            return redirect(reverse('adminlogin'))  # Redirect to your login page

        return self.get_response(request)
