# Company Logo API - PHP Package

Company Logo finds the logo and icons a company declares on its own website from its domain: apple-touch-icon, favicon and other icon links, web app manifest icons, the organization logo in its structured data and its social sharing image. It reads the site's home page live and returns the URLs with their declared sizes and formats; it does not host or alter the images. The Free plan returns the best logo; paid plans return every variant.

## Installation

Install via Composer:

```bash
composer require apiverve/companylogo
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Companylogo\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute(['domain' => 'github.com']);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Companylogo\Client;
use APIVerve\Companylogo\Exceptions\APIException;
use APIVerve\Companylogo\Exceptions\ValidationException;

try {
    $response = $client->execute(['domain' => 'github.com']);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
```

## Example Response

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

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/companylogo?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/companylogo?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/companylogo?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
