from django.shortcuts import get_object_or_404, render,redirect
from web import models
from web import forms
from django.core.paginator import Paginator
from django.contrib.auth.views import LoginView
from django.http import HttpResponse
from django.http import HttpResponseRedirect
from django.contrib.auth.decorators import login_required
from django.contrib.auth import update_session_auth_hash
from django.contrib.auth import logout
from django.contrib import messages
# Create your views here.

def rangtales_home(request):
    return render(request, 'rangtalesart.html')
def about_page(request):
    return render(request, 'about.html')

def adminclick_view(request):
    if request.user.is_authenticated:
        return HttpResponseRedirect('adminlogin')

class CustomAdminLoginView(LoginView):
    """ Custom Admin Login View """

    def get_success_url(self):
        """Login hone ke baad custom page pe redirect karega"""
        return self.request.GET.get('next', '/admin-dashboard/')

def admin_logout(request):
    logout(request)
    return redirect('adminlogin')  # replace with your login page name

from django.shortcuts import render, redirect
from . import models, forms

def index(request):
    slider = models.slider.objects.all()
    about = models.about.objects.all()
    slider2 = models.slider2.objects.all()
    slider3 = models.slider3.objects.all()
    slider4 = models.slider4.objects.all()
    menu = models.menu.objects.all()
    dinner = models.dinner.objects.all()
    lunch = models.lunch.objects.all()
    cool = models.cool_drink.objects.all()
    slider5 = models.slider5.objects.all()  # fixed variable name from `cool1` to `slider5`

    if request.method == "POST":
        form = forms.reservationForm(request.POST)
        if form.is_valid():
            form.save()
            return redirect('/')
    else:
        form = forms.reservationForm()  # Form instance for GET request

    return render(request, 'index.html', {
        'slider': slider,
        'about': about,
        'slider2': slider2,
        'slider3': slider3,
        'slider4': slider4,
        'menu': menu,
        'dinner': dinner,
        'lunch': lunch,
        'cool': cool,
        'slider5': slider5,  # Add to context if needed in template
        'form': form,
    })


######################################
def admin_slider(request):
    produts=models.slider.objects.all()
    return render(request,'admin_slider.html',{'products':produts})


def delete_slider_view(request, pk):
    gallery = get_object_or_404(models.slider, id=pk)  # Fetch or show 404
    gallery.delete()
    return redirect('admin-slider') 

def admin_add_slider(request):
    productForm = forms.sliderForm()
    
    if request.method == 'POST':
        productForm = forms.sliderForm(request.POST, request.FILES)
        
        if productForm.is_valid():
            productForm.save()
            
            # messages.success(request, "Product added successfully!")
            return redirect('admin-slider')  # Use a named URL
    
    return render(request, 'admin_add_slider1.html', {'productForm': productForm})

def update_slider_view(request,pk):
    product=models.slider.objects.get(id=pk)
    productForm=forms.sliderForm(instance=product)
    if request.method=='POST':
        productForm=forms.sliderForm(request.POST,request.FILES,instance=product)
        if productForm.is_valid():
            productForm.save()
            return redirect('admin-slider')
    return render(request,'update_slider.html',{'productForm':productForm})

############################admin_slider2
######################################
def admin_slider2(request):
    produts=models.slider2.objects.all()
    return render(request,'admin_slider2.html',{'products':produts})


def delete_slider2_view(request, pk):
    gallery = get_object_or_404(models.slider2, id=pk)  # Fetch or show 404
    gallery.delete()
    return redirect('admin-slider2') 

def admin_add_slider2(request):
    productForm = forms.slider2Form()
    
    if request.method == 'POST':
        productForm = forms.slider2Form(request.POST, request.FILES)
        
        if productForm.is_valid():
            productForm.save()
            
            # messages.success(request, "Product added successfully!")
            return redirect('admin-slider2')  # Use a named URL
    
    return render(request, 'admin_add_slider2.html', {'productForm': productForm})

def update_slider2_view(request,pk):
    product=models.slider2.objects.get(id=pk)
    productForm=forms.slider2Form(instance=product)
    if request.method=='POST':
        productForm=forms.slider2Form(request.POST,request.FILES,instance=product)
        if productForm.is_valid():
            productForm.save()
            return redirect('admin-slider2')
    return render(request,'update_slider2.html',{'productForm':productForm})

###########################admin_slider3
######################################
def admin_slider3(request):
    produts=models.slider3.objects.all()
    return render(request,'admin_slider3.html',{'products':produts})


def delete_slider3_view(request, pk):
    gallery = get_object_or_404(models.slider3, id=pk)  # Fetch or show 404
    gallery.delete()
    return redirect('admin-slider3') 

def admin_add_slider3(request):
    productForm = forms.slider3Form()
    
    if request.method == 'POST':
        productForm = forms.slider3Form(request.POST, request.FILES)
        
        if productForm.is_valid():
            productForm.save()
            
            # messages.success(request, "Product added successfully!")
            return redirect('admin-slider3')  # Use a named URL
    
    return render(request, 'admin_add_slider3.html', {'productForm': productForm})

def update_slider3_view(request,pk):
    product=models.slider3.objects.get(id=pk)
    productForm=forms.slider3Form(instance=product)
    if request.method=='POST':
        productForm=forms.slider3Form(request.POST,request.FILES,instance=product)
        if productForm.is_valid():
            productForm.save()
            return redirect('admin-slider3')
    return render(request,'update_slider3.html',{'productForm':productForm})
################################
def admin_slider3(request):
    produts=models.slider3.objects.all()
    return render(request,'admin_slider3.html',{'products':produts})


def delete_slider3_view(request, pk):
    gallery = get_object_or_404(models.slider3, id=pk)  # Fetch or show 404
    gallery.delete()
    return redirect('admin-slider3') 

def admin_add_slider3(request):
    productForm = forms.slider3Form()
    
    if request.method == 'POST':
        productForm = forms.slider3Form(request.POST, request.FILES)
        
        if productForm.is_valid():
            productForm.save()
            
            # messages.success(request, "Product added successfully!")
            return redirect('admin-slider3')  # Use a named URL
    
    return render(request, 'admin_add_slider3.html', {'productForm': productForm})


def update_slider3_view(request,pk):
    product=models.slider3.objects.get(id=pk)
    productForm=forms.slider3Form(instance=product)
    if request.method=='POST':
        productForm=forms.slider3Form(request.POST,request.FILES,instance=product)
        if productForm.is_valid():
            productForm.save()
            return redirect('admin-slider3')
    return render(request,'update_slider3.html',{'productForm':productForm})
################################admin_about
def admin_about(request):
    produts=models.about.objects.all()
    return render(request,'admin_about.html',{'products':produts})


def delete_about_view(request, pk):
    gallery = get_object_or_404(models.about, id=pk)  # Fetch or show 404
    gallery.delete()
    return redirect('admin-about') 

def admin_add_about(request):
    productForm = forms.aboutForm()
    
    if request.method == 'POST':
        productForm = forms.aboutForm(request.POST, request.FILES)
        
        if productForm.is_valid():
            productForm.save()
            
            # messages.success(request, "Product added successfully!")
            return redirect('admin-about')  # Use a named URL
    
    return render(request, 'admin_add_about.html', {'productForm': productForm})

def update_about_view(request,pk):
    product=models.about.objects.get(id=pk)
    productForm=forms.aboutForm(instance=product)
    if request.method=='POST':
        productForm=forms.aboutForm(request.POST,request.FILES,instance=product)
        if productForm.is_valid():
            productForm.save()
            return redirect('admin-about')
    return render(request,'update_about.html',{'productForm':productForm})

########################adminslider4
def admin_slider4(request):
    produts=models.slider4.objects.all()
    return render(request,'admin_slider4.html',{'products':produts})


def delete_slider4_view(request, pk):
    gallery = get_object_or_404(models.slider4, id=pk)  # Fetch or show 404
    gallery.delete()
    return redirect('admin-slider4') 

def admin_add_slider4(request):
    productForm = forms.slider4Form()
    
    if request.method == 'POST':
        productForm = forms.slider4Form(request.POST, request.FILES)
        
        if productForm.is_valid():
            productForm.save()
            
            # messages.success(request, "Product added successfully!")
            return redirect('admin-slider4')  # Use a named URL
    
    return render(request, 'admin_add_slider4.html', {'productForm': productForm})

def update_slider4_view(request,pk):
    product=models.slider4.objects.get(id=pk)
    productForm=forms.slider4Form(instance=product)
    if request.method=='POST':
        productForm=forms.slider4Form(request.POST,request.FILES,instance=product)
        if productForm.is_valid():
            productForm.save()
            return redirect('admin-slider4')
    return render(request,'update_slider4.html',{'productForm':productForm})

######################################admin_slider5
def admin_slider5(request):
    produts=models.slider5.objects.all()
    return render(request,'admin_slider5.html',{'products':produts})


def delete_slider5_view(request, pk):
    gallery = get_object_or_404(models.slider5, id=pk)  # Fetch or show 404
    gallery.delete()
    return redirect('admin-slider5') 

def admin_add_slider5(request):
    productForm = forms.slider5Form()
    
    if request.method == 'POST':
        productForm = forms.slider5Form(request.POST, request.FILES)
        
        if productForm.is_valid():
            productForm.save()
            
            # messages.success(request, "Product added successfully!")
            return redirect('admin-slider5')  # Use a named URL
    
    return render(request, 'admin_add_slider5.html', {'productForm': productForm})

def update_slider5_view(request,pk):
    product=models.slider5.objects.get(id=pk)
    productForm=forms.slider5Form(instance=product)
    if request.method=='POST':
        productForm=forms.slider5Form(request.POST,request.FILES,instance=product)
        if productForm.is_valid():
            productForm.save()
            return redirect('admin-slider5')
    return render(request,'update_slider5.html',{'productForm':productForm})

#################################admin_person
@login_required(login_url='/water-login/')
def admin_person(request):
    produts=models.person.objects.all()
    return render(request,'admin_person.html',{'products':produts})

@login_required(login_url='/water-login/')
def delete_person_view(request, pk):
    gallery = get_object_or_404(models.person, id=pk)  # Fetch or show 404
    gallery.delete()
    return redirect('projal') 

@login_required(login_url='/water-login/')
def admin_add_person(request):
    productForm = forms.personForm()
    
    if request.method == 'POST':
        productForm = forms.personForm(request.POST, request.FILES)
        
        if productForm.is_valid():
            productForm.save()
            
            # messages.success(request, "Product added successfully!")
            return redirect('admin-person')  # Use a named URL
    
    return render(request, 'admin_add_person.html', {'productForm': productForm})

@login_required(login_url='/water-login/')
def update_person_view(request,pk):
    product=models.person.objects.get(id=pk)
    productForm=forms.personForm(instance=product)
    if request.method=='POST':
        productForm=forms.personForm(request.POST,request.FILES,instance=product)
        if productForm.is_valid():
            productForm.save()
            return redirect('admin-person')
    return render(request,'update_person.html',{'productForm':productForm})

############################admin_breakfast
@login_required(login_url='/water-login/')
def admin_menu(request):
    produts=models.menu.objects.all()
    return render(request,'admin_menu.html',{'products':produts})

@login_required(login_url='/water-login/')
def delete_menu_view(request, pk):
    gallery = get_object_or_404(models.menu, id=pk)  # Fetch or show 404
    gallery.delete()
    return redirect('admin-menu') 

@login_required(login_url='/water-login/')
def admin_add_menu(request):
    productForm = forms.menuForm()
    
    if request.method == 'POST':
        productForm = forms.menuForm(request.POST, request.FILES)
        
        if productForm.is_valid():
            productForm.save()
            
            # messages.success(request, "Product added successfully!")
            return redirect('admin-menu')  # Use a named URL
    
    return render(request, 'admin_add_menu.html', {'productForm': productForm})

@login_required(login_url='/water-login/')
def update_menu_view(request,pk):
    product=models.menu.objects.get(id=pk)
    productForm=forms.menuForm(instance=product)
    if request.method=='POST':
        productForm=forms.menuForm(request.POST,request.FILES,instance=product)
        if productForm.is_valid():
            productForm.save()
            return redirect('admin-menu')
    return render(request,'update_menu.html',{'productForm':productForm})

#################admin_dinner

@login_required(login_url='/water-login/')
def admin_dinner(request):
    produts=models.dinner.objects.all()
    return render(request,'admin_dinner.html',{'products':produts})

@login_required(login_url='/water-login/')
def delete_dinner_view(request, pk):
    gallery = get_object_or_404(models.dinner, id=pk)  # Fetch or show 404
    gallery.delete()
    return redirect('admin-dinner') 

@login_required(login_url='/water-login/')
def admin_add_dinner(request):
    productForm = forms.dinnerForm()
    
    if request.method == 'POST':
        productForm = forms.dinnerForm(request.POST, request.FILES)
        
        if productForm.is_valid():
            productForm.save()
            
            # messages.success(request, "Product added successfully!")
            return redirect('admin-dinner')  # Use a named URL
    
    return render(request, 'admin_add_dinner.html', {'productForm': productForm})

@login_required(login_url='/water-login/')
def update_dinner_view(request,pk):
    product=models.dinner.objects.get(id=pk)
    productForm=forms.dinnerForm(instance=product)
    if request.method=='POST':
        productForm=forms.dinnerForm(request.POST,request.FILES,instance=product)
        if productForm.is_valid():
            productForm.save()
            return redirect('admin-dinner')
    return render(request,'update_dinner.html',{'productForm':productForm})

####################admin_lunch

@login_required(login_url='/water-login/')
def admin_lunch(request):
    produts=models.lunch.objects.all()
    return render(request,'admin_lunch.html',{'products':produts})

@login_required(login_url='/water-login/')
def delete_lunch_view(request, pk):
    gallery = get_object_or_404(models.lunch, id=pk)  # Fetch or show 404
    gallery.delete()
    return redirect('admin-lunch') 

@login_required(login_url='/water-login/')
def admin_add_lunch(request):
    productForm = forms.lunchForm()
    
    if request.method == 'POST':
        productForm = forms.lunchForm(request.POST, request.FILES)
        
        if productForm.is_valid():
            productForm.save()
            
            # messages.success(request, "Product added successfully!")
            return redirect('admin-lunch')  # Use a named URL
    
    return render(request, 'admin_add_lunch.html', {'productForm': productForm})

@login_required(login_url='/water-login/')
def update_lunch_view(request,pk):
    product=models.lunch.objects.get(id=pk)
    productForm=forms.lunchForm(instance=product)
    if request.method=='POST':
        productForm=forms.lunchForm(request.POST,request.FILES,instance=product)
        if productForm.is_valid():
            productForm.save()
            return redirect('admin-lunch')
    return render(request,'update_lunch.html',{'productForm':productForm})

##################################admin_cool_drink
@login_required(login_url='/water-login/')
def admin_cooldrink(request):
    produts=models.cool_drink.objects.all()
    return render(request,'admin_cooldrink.html',{'products':produts})

@login_required(login_url='/water-login/')
def delete_cooldrink_view(request, pk):
    gallery = get_object_or_404(models.cool_drink, id=pk)  # Fetch or show 404
    gallery.delete()
    return redirect('admin-cooldrink') 

@login_required(login_url='/water-login/')
def admin_add_cooldrink(request):
    productForm = forms.cool_drinkForm()
    
    if request.method == 'POST':
        productForm = forms.cool_drinkForm(request.POST, request.FILES)
        
        if productForm.is_valid():
            productForm.save()
            
            # messages.success(request, "Product added successfully!")
            return redirect('admin-cooldrink')  # Use a named URL
    
    return render(request, 'admin_add_cooldrink.html', {'productForm': productForm})

@login_required(login_url='/water-login/')
def update_cooldrink_view(request,pk):
    product=models.cool_drink.objects.get(id=pk)
    productForm=forms.cool_drinkForm(instance=product)
    if request.method=='POST':
        productForm=forms.cool_drinkForm(request.POST,request.FILES,instance=product)
        if productForm.is_valid():
            productForm.save()
            return redirect('admin-cooldrink')
    return render(request,'update_cooldrink.html',{'productForm':productForm})

#################################booking
@login_required(login_url='/water-login/')
def admin_dashboard_view(request):
    products = models.reservation.objects.select_related('person').all()

    customercount = products.count()

    paginator = Paginator(products, 15)  # Show 15 per page
    page_number = request.GET.get('page')
    page_obj = paginator.get_page(page_number)

    context = {
        'products': page_obj,
        'customercount': customercount,
    }
    return render(request, 'admin_dashboard.html', context)

@login_required(login_url='/water-login/')
def admin_dash_delete_booking(request, pk):
    gallery = get_object_or_404(models.reservation, id=pk)  # Fetch or show 404
    gallery.delete()
    return redirect('admin-dashboard') 

@login_required
def change_admin_password(request):
    if request.method == 'POST':
        form = forms.PasswordChangeWithoutOldForm(request.POST)
        if form.is_valid():
            new_password = form.cleaned_data['new_password1']
            user = request.user
            user.set_password(new_password)
            user.save()
            update_session_auth_hash(request, user)  # Keeps the user logged in
            messages.success(request, "Password changed successfully!")
            return redirect('/water-login')  # Replace with your URL name
    else:
        form = forms.PasswordChangeWithoutOldForm()
    return render(request, 'change_password.html', {'form': form})