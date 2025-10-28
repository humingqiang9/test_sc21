#!/usr/bin/env python3
"""
Web scraper to extract page titles using BeautifulSoup.
This script fetches a webpage and extracts its title.
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_title(url):
    """
    Scrape the title from a given URL
    
    Args:
        url (str): The URL to scrape
    
    Returns:
        str: The page title or an error message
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
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            # Get the text content of the title tag
            title = title_tag.get_text().strip()
            return title
        else:
            return "No title found"
            
    except requests.RequestException as e:
        return f"Error fetching the URL: {e}"
    except Exception as e:
        return f"An error occurred: {e}"

def generate_random_filename(extension=".py"):
    """
    Generate a random filename with the given extension
    
    Args:
        extension (str): File extension to use (default: ".py")
    
    Returns:
        str: Random filename
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    """
    Main function to demonstrate the scraping functionality
    """
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",
        "https://example.com",
    ]
    
    print("Scraping page titles...")
    for url in urls:
        title = scrape_page_title(url)
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 50)

if __name__ == "__main__":
    main()