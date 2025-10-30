# Scraped Page Titles
page_titles = [
    {'url': 'https://httpbin.org/html', 'title': 'No title found'},
    {'url': 'https://example.com', 'title': 'Example Domain'},
    {'url': 'https://httpbin.org/json', 'title': 'No title found'},
]

if __name__ == '__main__':
    for item in page_titles:
        print(f"URL: {item['url']}")
        print(f"Title: {item['title']}")
        print('---')
