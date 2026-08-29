from selenium import webdriver
from selenium.webdriver.chrome.options import Options
from bs4 import BeautifulSoup
from urllib.parse import quote
import time


# Get search term from user
search_term = input("Enter product to search: ").strip()

if not search_term:
    print("Please enter a search term.")
    exit()


# Construct search URL
search_url = (
    "https://mdcomputers.in/?route=product/search&search="
    + quote(search_term)
)

print(f"\nSearching for: {search_term}")
print(f"URL: {search_url}\n")


# Configure Chrome
options = Options()
options.add_argument("--start-maximized")
options.add_argument("--disable-blink-features=AutomationControlled")

driver = webdriver.Chrome(options=options)

try:
    # Retrieve search-results page
    driver.get(search_url)

    # Wait for page to load
    time.sleep(5)

    # Get rendered HTML
    html = driver.page_source

finally:
    driver.quit()


# Parse HTML
soup = BeautifulSoup(html, "html.parser")


# Extract products
products = soup.select(".product-grid-item")


if not products:
    print("No products found.")
    exit()


print("=" * 70)
print(f"PRODUCTS FOUND: {len(products)}")
print("=" * 70)


for number, product in enumerate(products, start=1):

    # Product name
    name_tag = product.select_one(".product-entities-title a")

    # Selling price
    price_tag = product.select_one(".price .ins")

    if name_tag:
        name = name_tag.get_text(strip=True)
    else:
        name = "N/A"

    if price_tag:
        price = price_tag.get_text(strip=True)
    else:
        price = "N/A"

    print(f"\n{number}. {name}")
    print(f"   Price: {price}")


print("\n" + "=" * 70)