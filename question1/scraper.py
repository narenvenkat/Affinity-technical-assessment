import requests
from bs4 import BeautifulSoup
from urllib.parse import quote


BASE_URL = "https://mdcomputers.in/"


def search_products(search_term):
    """Fetch and extract products for the given search term."""

    # Encode the search term so spaces and special characters are URL-safe.
    encoded_term = quote(search_term)

    search_url = f"{BASE_URL}?route=product/search&search={encoded_term}"

    headers = {
        "User-Agent": (
            "Mozilla/5.0 (Windows NT 10.0; Win64; x64) "
            "AppleWebKit/537.36 (KHTML, like Gecko) "
            "Chrome/151.0.0.0 Safari/537.36"
        )
    }

    try:
        response = requests.get(search_url, headers=headers, timeout=10)
        response.raise_for_status()
    except requests.RequestException as error:
        print(f"Failed to retrieve the webpage: {error}")
        return []

    # Parse the HTML response.
    soup = BeautifulSoup(response.text, "html.parser")

    products = []

    # Products are displayed inside product containers.
    product_cards = soup.select(".product-layout")

    for card in product_cards:
        name_element = card.select_one(".name a")
        price_element = card.select_one(".price")

        if name_element and price_element:
            product_name = name_element.get_text(strip=True)
            selling_price = price_element.get_text(" ", strip=True)

            products.append({
                "name": product_name,
                "price": selling_price
            })

    return products


def main():
    search_term = input("Enter search term: ").strip()

    if not search_term:
        print("Search term cannot be empty.")
        return

    products = search_products(search_term)

    if not products:
        print("\nNo products found.")
        return

    print(f"\nProducts found for: {search_term}")
    print("=" * 70)

    for number, product in enumerate(products, start=1):
        print(f"{number}. {product['name']}")
        print(f"   Price: {product['price']}")
        print("-" * 70)


if __name__ == "__main__":
    main()