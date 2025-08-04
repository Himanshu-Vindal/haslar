from .models import slider4

def slider4_data(request):
    sliders = slider4.objects.all()
    return {
        'slider4_list': sliders
    }
