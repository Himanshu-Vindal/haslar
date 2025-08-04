from django.db import models
from django.core.exceptions import ValidationError
import re

# Create your models here.
class slider(models.Model):
    slider_image= models.ImageField(upload_to='slider/',null=True,blank=True)

class about(models.Model):
    about_image= models.ImageField(upload_to='about/',null=True,blank=True)
    
class slider2(models.Model):
    slider_image= models.ImageField(upload_to='slider2/',null=True,blank=True)
    
class slider3(models.Model):
    slider_image= models.ImageField(upload_to='slider3/',null=True,blank=True)

class slider4(models.Model):
    slider_image= models.ImageField(upload_to='slider4/',null=True,blank=True)
    diss_name = models.CharField(max_length=200)

class person(models.Model):
    person = models.TextField()  # Admin adds multiple dates

    def __str__(self):
        return f"{self.person}"


class reservation(models.Model):
    name = models.CharField(max_length=100)
    phone = models.CharField(max_length=15)
    date = models.DateField()
    person = models.ForeignKey(person, on_delete=models.CASCADE, null=True, blank=True)

     
    created_at = models.DateTimeField(auto_now_add=True)

   
    
    def clean(self):
        """Validation for past date, total price, and seat limit per day"""

        if not re.fullmatch(r"^[6-9]\d{9}$", self.phone):
            raise ValidationError("Enter a valid 10-digit mobile number.")

class menu(models.Model):
    diss_image = models.ImageField()
    dis_name = models.CharField(max_length=500)
    dis_dic = models.TextField()
    price1 = models.DecimalField(max_digits=10, decimal_places=2)
    price2 = models.DecimalField(max_digits=10, decimal_places=2)
        
class dinner(models.Model):
    diss_image = models.ImageField()
    dis_name = models.CharField(max_length=500)
    dis_dic = models.TextField()
    price1 = models.DecimalField(max_digits=10, decimal_places=2)
    price2 = models.DecimalField(max_digits=10, decimal_places=2)

class lunch(models.Model):
    diss_image = models.ImageField()
    dis_name = models.CharField(max_length=500)
    dis_dic = models.TextField()
    price1 = models.DecimalField(max_digits=10, decimal_places=2)
    price2 = models.DecimalField(max_digits=10, decimal_places=2)

class cool_drink(models.Model):
    diss_image = models.ImageField()
    dis_name = models.CharField(max_length=500)
    dis_dic = models.TextField()
    price1 = models.DecimalField(max_digits=10, decimal_places=2)
    price2 = models.DecimalField(max_digits=10, decimal_places=2)
        
class slider5(models.Model):
    slider_image= models.ImageField(upload_to='slider5/',null=True,blank=True)