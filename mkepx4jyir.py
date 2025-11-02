from selenium import webdriver
from selenium.webdriver.chrome.options import Options
import time
import os

def test_open_google():
    # Set up Chrome options
    chrome_options = Options()
    chrome_options.add_argument('--headless')  # Run in headless mode for CI/CD environments
    chrome_options.add_argument('--no-sandbox')
    chrome_options.add_argument('--disable-dev-shm-usage')
    
    try:
        # Initialize the Chrome driver
        driver = webdriver.Chrome(options=chrome_options)
        
        # Open Google
        driver.get('https://www.google.com')
        
        # Verify we're on the Google page
        assert 'Google' in driver.title
        print('Successfully opened Google and verified the page title.')
        
        # Wait a bit to see the page
        time.sleep(2)
        
        # Close the browser
        driver.quit()
        print('Browser closed successfully.')
        
    except Exception as e:
        print(f'An error occurred: {e}')
        if 'driver' in locals():
            driver.quit()

if __name__ == '__main__':
    test_open_google()
