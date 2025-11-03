from django.shortcuts import render
from django.http import HttpResponse

def home_view(request):
    """
    A Django view that renders a template with dynamic content
    """
    # Sample data that might come from a model or API
    context = {
        'title': 'Home Page',
        'welcome_message': 'Welcome to our Django website!',
        'features': [
            'Fast loading',
            'Responsive design',
            'User friendly interface'
        ],
        'current_year': 2023
    }
    
    # Render the template with context data
    return render(request, 'home.html', context)

def about_view(request):
    """
    A Django view for the about page
    """
    context = {
        'page_title': 'About Us',
        'about_content': 'Learn more about our company and mission.',
        'team_members': ['Alice', 'Bob', 'Charlie']
    }
    
    return render(request, 'about.html', context)

def contact_view(request):
    """
    A Django view for the contact page
    """
    if request.method == 'POST':
        # Process form data here
        pass
    
    context = {
        'page_title': 'Contact Us',
        'contact_info': 'Get in touch with us using the form below.'
    }
    
    return render(request, 'contact.html', context)