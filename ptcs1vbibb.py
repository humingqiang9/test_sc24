from selenium import webdriver
from selenium.webdriver.common.by import By
import time
import random
import string

def run_google_test():
    # Set up the Chrome driver (make sure you have chromedriver installed)
    driver = webdriver.Chrome()
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait a bit to see the page load
        time.sleep(2)
        
        # Verify we're on the Google page
        assert "Google" in driver.title
        
        print("Successfully opened Google!")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    run_google_test()
