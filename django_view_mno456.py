from django.shortcuts import render
from django.http import HttpResponse
from django.template import loader

def home_view(request):
    """
    Home page view that renders a template
    """
    context = {
        'welcome_message': 'Welcome to our website!',
        'features': ['Fast', 'Secure', 'Reliable'],
        'user_count': 1250
    }
    
    return render(request, 'home.html', context)

def contact_view(request):
    """
    Contact page view
    """
    if request.method == 'POST':
        # Process form data
        name = request.POST.get('name')
        email = request.POST.get('email')
        message = request.POST.get('message')
        
        # In a real app, you would process the form data here
        context = {
            'success_message': f'Thank you {name}! Your message has been received.'
        }
        return render(request, 'contact_success.html', context)
    else:
        # Render the contact form
        context = {
            'title': 'Contact Us'
        }
        return render(request, 'contact.html', context)