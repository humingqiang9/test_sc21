from django.shortcuts import render
from django.http import HttpResponse

def product_list_view(request):
    """
    A Django view that renders a product list template
    """
    products = [
        {'name': 'Laptop', 'price': 999.99},
        {'name': 'Mouse', 'price': 29.99},
        {'name': 'Keyboard', 'price': 79.99}
    ]
    
    context = {
        'title': 'Product List',
        'products': products
    }
    
    return render(request, 'products/list.html', context)

def about_view(request):
    """
    About page view
    """
    context = {
        'title': 'About Us',
        'company_name': 'My Company',
        'description': 'We are a leading company in our field.'
    }
    
    return render(request, 'about.html', context)