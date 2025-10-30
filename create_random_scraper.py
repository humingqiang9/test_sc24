#!/usr/bin/env python3
"""
Script to create a randomly named Python file containing a BeautifulSoup scraper
"""

import random
import string
import os

def generate_random_filename():
    """Generate a random Python filename"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"scraper_{random_string}.py"

def main():
    # The content of our BeautifulSoup scraper
    scraper_content = '''#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_titles(url):
    """
    Scrape page titles from a given URL
    
    Args:
        url (str): The URL to scrape titles from
    
    Returns:
        list: A list of page titles found on the page
    """
    try:
        # Send GET request to the URL
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find all title tags
        titles = []
        title_tag = soup.find('title')
        if title_tag:
            titles.append(title_tag.get_text().strip())
        
        # Find other heading tags (h1, h2, h3, etc.)
        for i in range(1, 7):
            heading_tags = soup.find_all(f'h{i}')
            for tag in heading_tags:
                title_text = tag.get_text().strip()
                if title_text and title_text not in titles:
                    titles.append(title_text)
        
        return titles
        
    except requests.exceptions.RequestException as e:
        print(f"Error fetching the URL: {e}")
        return []
    except Exception as e:
        print(f"An error occurred: {e}")
        return []

def main():
    # Example usage
    url = input("Enter the URL to scrape page titles from: ").strip()
    
    if not url:
        print("No URL provided. Using example.com as default.")
        url = "https://example.com"
    
    # Ensure URL has protocol
    if not url.startswith(('http://', 'https://')):
        url = 'https://' + url
    
    print(f"Scraping page titles from: {url}")
    titles = scrape_page_titles(url)
    
    if titles:
        print(f"\\nFound {len(titles)} title(s):")
        for i, title in enumerate(titles, 1):
            print(f"{i}. {title}")
    else:
        print("No titles found or error occurred.")

if __name__ == "__main__":
    main()
'''

    # Generate random filename
    random_filename = generate_random_filename()
    
    # Write the scraper content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(scraper_content)
    
    print(f"Created BeautifulSoup scraper script: {random_filename}")

if __name__ == "__main__":
    main()