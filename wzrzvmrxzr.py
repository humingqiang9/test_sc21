# Scraped Page Titles
page_titles = [
    {'url': 'https://httpbin.org/html', 'title': 'No title found'},
    {'url': 'https://example.com', 'title': 'Error: HTTPSConnectionPool(host='example.com', port=443): Max retries exceeded with url: / (Caused by SSLError(SSLError(1, '[SSL: TLSV1_ALERT_INTERNAL_ERROR] tlsv1 alert internal error (_ssl.c:1010)')))'},
    {'url': 'https://httpbin.org/json', 'title': 'No title found'},
]

if __name__ == '__main__':
    for item in page_titles:
        print(f"URL: {item['url']}")
        print(f"Title: {item['title']}")
        print('---')
