from django import forms
from . import models
import re


class personform(forms.ModelForm):
    class Meta:
        model=models.person
        fields=['person']
        
class reservationForm(forms.ModelForm):
    
    person = forms.ModelChoiceField(
        queryset=models.person.objects.all(),
        empty_label="Select Person"
    )
    
    class Meta:
        model=models.reservation
        fields=['name','phone','date','person']
        widgets = {
            'name': forms.TextInput(attrs={
                'class': 'form-control', 
                'placeholder': 'Full Name'
            }),
            'phone': forms.TextInput(attrs={
                'class': 'form-control', 
                'placeholder': '(+566 666 777 88 99)'
            }),
            'date': forms.DateInput(attrs={
                'class': 'form-control',
                'type': 'date'  # ✅ Date picker input
            }),
          
            'person': forms.Select(attrs={
                'class': 'form-control form-select'
            }),
        }

class sliderForm(forms.ModelForm):
    class Meta:
        model=models.slider
        fields=['slider_image']

class slider2Form(forms.ModelForm):
    class Meta:
        model=models.slider2
        fields=['slider_image']

class slider3Form(forms.ModelForm):
    class Meta:
        model=models.slider3
        fields=['slider_image']

class sliderForm4(forms.ModelForm):
    class Meta:
        model=models.slider4
        fields=['slider_image']

class slider5Form(forms.ModelForm):
    class Meta:
        model=models.slider5
        fields=['slider_image']

class aboutForm(forms.ModelForm):
    class Meta:
        model=models.about
        fields=['about_image']
        
class slider4Form(forms.ModelForm):
    class Meta:
        model=models.slider4
        fields=['slider_image','diss_name']

class personForm(forms.ModelForm):
    class Meta:
        model=models.person
        fields=['person']

class menuForm(forms.ModelForm):
    class Meta:
        model=models.menu
        fields=['diss_image','dis_name','dis_dic','price1','price2']

class dinnerForm(forms.ModelForm):
    class Meta:
        model=models.dinner
        fields=['diss_image','dis_name','dis_dic','price1','price2']
    
class lunchForm(forms.ModelForm):
    class Meta:
        model=models.lunch
        fields=['diss_image','dis_name','dis_dic','price1','price2']

class cool_drinkForm(forms.ModelForm):
    class Meta:
        model=models.cool_drink
        fields=['diss_image','dis_name','dis_dic','price1','price2']

class PasswordChangeWithoutOldForm(forms.Form):
    new_password1 = forms.CharField(widget=forms.PasswordInput, label="New Password")
    new_password2 = forms.CharField(widget=forms.PasswordInput, label="Confirm Password")

    def clean(self):
        cleaned_data = super().clean()
        password1 = cleaned_data.get("new_password1")
        password2 = cleaned_data.get("new_password2")

        if password1 and password2 and password1 != password2:
            raise forms.ValidationError("Passwords do not match.")
        return cleaned_data
