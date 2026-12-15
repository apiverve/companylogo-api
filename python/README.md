Company Logo API
============

Company Logo finds the logo and icons a company declares on its own website from its domain: apple-touch-icon, favicon and other icon links, web app manifest icons, the organization logo in its structured data and its social sharing image. It reads the site's home page live and returns the URLs with their declared sizes and formats; it does not host or alter the images. The Free plan returns the best logo; paid plans return every variant.


[![PyPI version](https://img.shields.io/pypi/v/apiverve-companylogo.svg)](https://pypi.org/project/apiverve-companylogo/)

This is a Python wrapper for the [Company Logo API](https://apiverve.com/marketplace/companylogo?utm_source=pypi&utm_medium=referral&utm_content=readme)

---

## Installation

Using `pip`:

```bash
pip install apiverve-companylogo
```

Using `pip3`:

```bash
pip3 install apiverve-companylogo
```

---

## Configuration

Before using the Company Logo API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=pypi&utm_medium=referral&utm_content=readme)

---

## Quick Start

Here's a simple example to get you started quickly:

```python
from apiverve_companylogo.apiClient import CompanylogoAPIClient

# Initialize the client with your APIVerve API key
api = CompanylogoAPIClient("[YOUR_API_KEY]")

query = { "domain": "github.com" }

try:
    # Make the API call
    result = api.execute(query)

    # Print the result
    print(result)
except Exception as e:
    print(f"Error: {e}")
```

---

## Usage

The Company Logo API documentation is found here: [https://docs.apiverve.com/ref/companylogo](https://docs.apiverve.com/ref/companylogo?utm_source=pypi&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```python
# Import the client module
from apiverve_companylogo.apiClient import CompanylogoAPIClient

# Initialize the client with your APIVerve API key
api = CompanylogoAPIClient("[YOUR_API_KEY]")
```

---

## Perform Request

Using the API client, you can perform requests to the API.

###### Define Query

```python
query = { "domain": "github.com" }
```

###### Simple Request

```python
# Make a request to the API
result = api.execute(query)

# Print the result
print(result)
```

###### Example Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "domain": "github.com",
    "pageUrl": "https://github.com/",
    "siteName": "GitHub",
    "logo": {
      "url": "https://github.githubassets.com/assets/app-icon-512-7f9c4ff2e960.png",
      "source": "manifest",
      "format": "png",
      "width": 512,
      "height": 512
    },
    "icons": [
      {
        "url": "https://github.com/fluidicon.png",
        "source": "fluid-icon",
        "format": "png",
        "width": null,
        "height": null
      },
      {
        "url": "https://github.githubassets.com/assets/pinned-octocat-093da3e6fa40.svg",
        "source": "mask-icon",
        "format": "svg",
        "width": null,
        "height": null
      },
      {
        "url": "https://github.githubassets.com/favicons/favicon.png",
        "source": "icon",
        "format": "png",
        "width": null,
        "height": null
      },
      {
        "url": "https://github.githubassets.com/favicons/favicon.svg",
        "source": "icon",
        "format": "svg",
        "width": null,
        "height": null
      },
      {
        "url": "https://github.githubassets.com/assets/apple-touch-icon-114x114-09ce42d3ca4b.png",
        "source": "manifest",
        "format": "png",
        "width": 114,
        "height": 114
      },
      {
        "url": "https://github.githubassets.com/assets/apple-touch-icon-120x120-92bd46d04241.png",
        "source": "manifest",
        "format": "png",
        "width": 120,
        "height": 120
      },
      {
        "url": "https://github.githubassets.com/assets/apple-touch-icon-144x144-b882e354c005.png",
        "source": "manifest",
        "format": "png",
        "width": 144,
        "height": 144
      },
      {
        "url": "https://github.githubassets.com/assets/apple-touch-icon-152x152-5f777cdc30ae.png",
        "source": "manifest",
        "format": "png",
        "width": 152,
        "height": 152
      },
      {
        "url": "https://github.githubassets.com/assets/apple-touch-icon-180x180-a80b8e11abe2.png",
        "source": "manifest",
        "format": "png",
        "width": 180,
        "height": 180
      },
      {
        "url": "https://github.githubassets.com/assets/apple-touch-icon-57x57-22f09f5b3a64.png",
        "source": "manifest",
        "format": "png",
        "width": 57,
        "height": 57
      },
      {
        "url": "https://github.githubassets.com/assets/apple-touch-icon-60x60-19037ac897bf.png",
        "source": "manifest",
        "format": "png",
        "width": 60,
        "height": 60
      },
      {
        "url": "https://github.githubassets.com/assets/apple-touch-icon-72x72-e090c8a282d0.png",
        "source": "manifest",
        "format": "png",
        "width": 72,
        "height": 72
      },
      {
        "url": "https://github.githubassets.com/assets/apple-touch-icon-76x76-a4523d80afb4.png",
        "source": "manifest",
        "format": "png",
        "width": 76,
        "height": 76
      },
      {
        "url": "https://github.githubassets.com/assets/app-icon-192-bcc967ab9829.png",
        "source": "manifest",
        "format": "png",
        "width": 192,
        "height": 192
      },
      {
        "url": "https://github.githubassets.com/assets/app-icon-512-7f9c4ff2e960.png",
        "source": "manifest",
        "format": "png",
        "width": 512,
        "height": 512
      }
    ],
    "iconCount": 15,
    "organizationLogo": null,
    "socialImage": "https://images.ctfassets.net/8aevphvgewt8/76epZKB2wF998m4e4bLLXn/c505f20b00ec70b88b1be5aec42c4be4/OG_image.jpg",
    "themeColor": "#1e2327",
    "manifestUrl": "https://github.com/manifest.json"
  }
}
```

---

## Error Handling

The API client provides comprehensive error handling through the `CompanylogoAPIClientError` exception. Here are some examples:

### Basic Error Handling

```python
from apiverve_companylogo.apiClient import CompanylogoAPIClient, CompanylogoAPIClientError

api = CompanylogoAPIClient("[YOUR_API_KEY]")

query = { "domain": "github.com" }

try:
    result = api.execute(query)
    print("Success!")
    print(result)
except CompanylogoAPIClientError as e:
    print(f"API Error: {e.message}")
    if e.status_code:
        print(f"Status Code: {e.status_code}")
    if e.response:
        print(f"Response: {e.response}")
```

### Handling Specific Error Types

```python
from apiverve_companylogo.apiClient import CompanylogoAPIClient, CompanylogoAPIClientError

api = CompanylogoAPIClient("[YOUR_API_KEY]")

query = { "domain": "github.com" }

try:
    result = api.execute(query)

    # Check for successful response
    if result.get('status') == 'success':
        print("Request successful!")
        print(result.get('data'))
    else:
        print(f"API returned an error: {result.get('error')}")

except CompanylogoAPIClientError as e:
    # Handle API client errors
    if e.status_code == 401:
        print("Unauthorized: Invalid API key")
    elif e.status_code == 429:
        print("Rate limit exceeded")
    elif e.status_code >= 500:
        print("Server error - please try again later")
    else:
        print(f"API error: {e.message}")
except Exception as e:
    # Handle unexpected errors
    print(f"Unexpected error: {str(e)}")
```

### Using Context Manager (Recommended)

The client supports the context manager protocol for automatic resource cleanup:

```python
from apiverve_companylogo.apiClient import CompanylogoAPIClient, CompanylogoAPIClientError

query = { "domain": "github.com" }

# Using context manager ensures proper cleanup
with CompanylogoAPIClient("[YOUR_API_KEY]") as api:
    try:
        result = api.execute(query)
        print(result)
    except CompanylogoAPIClientError as e:
        print(f"Error: {e.message}")
# Session is automatically closed here
```

---

## Advanced Features

### Debug Mode

Enable debug logging to see detailed request and response information:

```python
from apiverve_companylogo.apiClient import CompanylogoAPIClient

# Enable debug mode
api = CompanylogoAPIClient("[YOUR_API_KEY]", debug=True)

query = { "domain": "github.com" }

# Debug information will be printed to console
result = api.execute(query)
```

### Manual Session Management

If you need to manually manage the session lifecycle:

```python
from apiverve_companylogo.apiClient import CompanylogoAPIClient

api = CompanylogoAPIClient("[YOUR_API_KEY]")

query = { "domain": "github.com" }

try:
    result = api.execute(query)
    print(result)
finally:
    # Manually close the session when done
    api.close()
```

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=pypi&utm_medium=referral&utm_content=readme).

---

## Updates
Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=pypi&utm_medium=referral&utm_content=readme) and all legal documents and agreements.

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
