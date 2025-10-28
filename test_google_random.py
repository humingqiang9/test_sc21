import random
import string
from selenium import webdriver
from selenium.webdriver.chrome.options import Options
import time

def create_selenium_test():
    # Set up Chrome options (optional - for headless mode or other configurations)
    chrome_options = Options()
    # chrome_options.add_argument("--headless")  # Uncomment to run in headless mode
    
    # Initialize the Chrome driver
    driver = webdriver.Chrome(options=chrome_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait a few seconds to see the page load
        time.sleep(3)
        
        # Print the title of the page
        print(f"Page title: {driver.title}")
        
        # You can add more interactions here if needed
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    create_selenium_test()