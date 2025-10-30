import requests
from bs4 import BeautifulSoup
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    """
    titles = []
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            response = requests.get(url, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.content, 'html.parser')
            
            # Find the title tag
            title_tag = soup.find('title')
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = "No title found"
            
            titles.append({
                'url': url,
                'title': title
            })
            
            print(f"Scraped: {url} -> {title}")
            
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            titles.append({
                'url': url,
                'title': f"Error: {e}"
            })
        except Exception as e:
            print(f"Error parsing {url}: {e}")
            titles.append({
                'url': url,
                'title': f"Error: {e}"
            })
    
    return titles

def save_titles_to_file(titles, filename):
    """Save the scraped titles to a file"""
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("# Scraped Page Titles\n")
        f.write("page_titles = [\n")
        for title_info in titles:
            # Escape single quotes in title to prevent syntax errors
            escaped_title = title_info['title'].replace("'", "\\'")
            f.write(f"    {{'url': '{title_info['url']}', 'title': '{escaped_title}'}},\n")
        f.write("]\n")
        
        f.write("\nif __name__ == '__main__':\n")
        f.write("    for item in page_titles:\n")
        f.write("        print(f\"URL: {item['url']}\")\n")
        f.write("        print(f\"Title: {item['title']}\")\n")
        f.write("        print('---')\n")

def main():
    # Example URLs to scrape
    urls = [
        'https://httpbin.org/html',  # Test page with HTML
        'https://example.com',
        'https://httpbin.org/json'   # This won't have a title, testing error handling
    ]
    
    print("Starting to scrape page titles...")
    titles = scrape_page_titles(urls)
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save to the randomly named file
    save_titles_to_file(titles, random_filename)
    
    print(f"\nScraped titles saved to: {random_filename}")
    
    # Show what was saved
    print("\nScraped titles:")
    for item in titles:
        print(f"- {item['url']}: {item['title']}")

if __name__ == '__main__':
    main()