"""
URL configuration for haslar project.

The `urlpatterns` list routes URLs to views. For more information please see:
    https://docs.djangoproject.com/en/4.2/topics/http/urls/
Examples:
Function views
    1. Add an import:  from my_app import views
    2. Add a URL to urlpatterns:  path('', views.home, name='home')
Class-based views
    1. Add an import:  from other_app.views import Home
    2. Add a URL to urlpatterns:  path('', Home.as_view(), name='home')
Including another URLconf
    1. Import the include() function: from django.urls import include, path
    2. Add a URL to urlpatterns:  path('blog/', include('blog.urls'))
"""
from django.contrib import admin
from django.urls import path
from django.conf import settings
from django.conf.urls.static import static
from web import views
from django.contrib.auth.views import LoginView,LogoutView
from web.views import CustomAdminLoginView

urlpatterns = [
    path('admin/', admin.site.urls),
     path('rangtalesart.html', views.rangtales_home, name='rangtales_home'),
	path('admin/login/', CustomAdminLoginView.as_view(), name='login'),
	path('',views.index,name='home'),
     path('about/', views.about_page, name='about_page'),
	path('admin-logout/', views.admin_logout, name='adminlogout'),
    path('water-login/', LoginView.as_view(template_name='adminlogin.html'),name='adminlogin'),
	  ###########################admin_slider#################
    path('admin-slider/', views.admin_slider,name='admin-slider'),
    path('update_slider/<int:pk>', views.update_slider_view,name='update-slider'),
    path('admin-add-slider/', views.admin_add_slider,name='admin-add-slider'),
    path('delete-slider/<int:pk>', views.delete_slider_view,name='delete-slider'),
    
    	  ###########################admin_slider#################
    path('admin-slider2/', views.admin_slider2,name='admin-slider2'),
    path('update_slider2/<int:pk>', views.update_slider2_view,name='update-slider2'),
    path('admin-add-slider2/', views.admin_add_slider2,name='admin-add-slider2'),
    path('delete-slider2/<int:pk>', views.delete_slider2_view,name='delete-slider2'),
	
    	  ###########################admin_slider3#################
    path('admin-slider3/', views.admin_slider3,name='admin-slider3'),
    path('update_slider3/<int:pk>', views.update_slider3_view,name='update-slider3'),
    path('admin-add-slider3/', views.admin_add_slider3,name='admin-add-slider3'),
    path('delete-slider3/<int:pk>', views.delete_slider3_view,name='delete-slider3'),
	
     	  ###########################admin_slider3#################
    path('admin-about', views.admin_about,name='admin-about'),
    path('update_about/<int:pk>', views.update_about_view,name='update-about'),
    path('admin-add-about/', views.admin_add_about,name='admin-add-about'),
    path('delete-about/<int:pk>', views.delete_about_view,name='delete-about'),

     	  ###########################admin_slider3#################
    path('admin-slider4/', views.admin_slider4,name='admin-slider4'),
    path('update_slider4/<int:pk>', views.update_slider4_view,name='update-slider4'),
    path('admin-add-slider4/', views.admin_add_slider4,name='admin-add-slider4'),
    path('delete-slider4/<int:pk>', views.delete_slider4_view,name='delete-slider4'),

     	  ###########################admin_slider3#################
    path('admin-person/', views.admin_person,name='admin-person'),
    path('update_person/<int:pk>', views.update_person_view,name='update-person'),
    path('admin-add-person/', views.admin_add_person,name='admin-add-person'),
    path('delete-person/<int:pk>', views.delete_person_view,name='delete-person'),

    	  ###########################admin_slider5#################
    path('admin-slider5/', views.admin_slider5,name='admin-slider5'),
    path('update_slider5/<int:pk>', views.update_slider5_view,name='update-slider5'),
    path('admin-add-slider5/', views.admin_add_slider5,name='admin-add-slider5'),
    path('delete-slider5/<int:pk>', views.delete_slider5_view,name='delete-slider5'),
	
     	  ###########################admin_breakfast#################
    path('admin-menu/', views.admin_menu,name='admin-menu'),
    path('update_menu/<int:pk>', views.update_menu_view,name='update-menu'),
    path('admin-add-menu/', views.admin_add_menu,name='admin-add-menu'),
    path('delete-menu/<int:pk>', views.delete_menu_view,name='delete-menu'),
	
     	  ###########################admin_slider3#################
    path('admin-dinner/', views.admin_dinner,name='admin-dinner'),
    path('update_dinner/<int:pk>', views.update_dinner_view,name='update-dinner'),
    path('admin-add-dinner/', views.admin_add_dinner,name='admin-add-dinner'),
    path('delete-dinner/<int:pk>', views.delete_dinner_view,name='delete-dinner'),
	

     	  ###########################admin_slider3#################
    path('admin-lunch/', views.admin_lunch,name='admin-lunch'),
    path('update_lunch/<int:pk>', views.update_lunch_view,name='update-lunch'),
    path('admin-add-lunch/', views.admin_add_lunch,name='admin-add-lunch'),
    path('delete-lunch/<int:pk>', views.delete_lunch_view,name='delete-lunch'),
	
     	  ###########################admin_slider3#################
    path('admin-cooldrink/', views.admin_cooldrink,name='admin-cooldrink'),
    path('update_cooldrink/<int:pk>', views.update_cooldrink_view,name='update-cooldrink'),
    path('admin-add-cooldrink/', views.admin_add_cooldrink,name='admin-add-cooldrink'),
    path('delete-cooldrink/<int:pk>', views.delete_cooldrink_view,name='delete-cooldrink'),
	
    ############################################
	  path('admin-dashboard/', views.admin_dashboard_view,name='admin-dashboard'),
    path('admin-dashboard-delete/<int:pk>', views.admin_dash_delete_booking,name='admin_dash_delete'),
	path('@@@@admin/change-password/', views.change_admin_password, name='change_admin_password'),

]+ static(settings.MEDIA_URL, document_root=settings.MEDIA_ROOT)
