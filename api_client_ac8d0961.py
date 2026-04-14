import requests
import json

def call_rest_api(url, method='GET', headers=None, params=None, data=None):
    """
    Call a REST API and return the response.
    
    Args:
        url (str): The API endpoint URL
        method (str): HTTP method (GET, POST, PUT, DELETE, etc.)
        headers (dict): Optional HTTP headers
        params (dict): Optional query parameters
        data (dict): Optional request body data
    
    Returns:
        dict: JSON response data or None if request fails
    """
    try:
        response = requests.request(
            method=method.upper(),
            url=url,
            headers=headers,
            params=params,
            json=data
        )
        response.raise_for_status()
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"API request failed: {e}")
        return None

if __name__ == "__main__":
    # Example usage: Fetch random user data from JSONPlaceholder API
    api_url = "https://jsonplaceholder.typicode.com/users/1"
    
    result = call_rest_api(api_url)
    
    if result:
        print("API Response:")
        print(json.dumps(result, indent=2))
    else:
        print("Failed to get data from API")
