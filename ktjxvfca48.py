import time
from selenium import webdriver
from selenium.webdriver.chrome.options import Options
from webdriver_manager.chrome import ChromeDriverManager
from selenium.webdriver.chrome.service import Service

# Set up Chrome options (headless for running without GUI)
chrome_options = Options()
chrome_options.add_argument('--headless')  # Remove this if you want to see the browser window
chrome_options.add_argument('--no-sandbox')
chrome_options.add_argument('--disable-dev-shm-usage')

# Initialize the web driver with ChromeDriverManager for automatic driver management
service = Service(ChromeDriverManager().install())
driver = webdriver.Chrome(options=chrome_options, service=service)

try:
    # Open Google
    driver.get('https://www.google.com')
    
    # Wait a bit to ensure the page loads
    time.sleep(2)
    
    # Print the page title to confirm it loaded
    print(f'Page title: {driver.title}')
    
    # You can add more interactions here if needed
    
finally:
    # Close the browser
    driver.quit()
