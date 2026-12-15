# [Company Logo API](https://apiverve.com/marketplace/companylogo?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)

Company Logo finds the logo and icons a company declares on its own website from its domain: apple-touch-icon, favicon and other icon links, web app manifest icons, the organization logo in its structured data and its social sharing image. It reads the site&#x27;s home page live and returns the URLs with their declared sizes and formats; it does not host or alter the images. The Free plan returns the best logo; paid plans return every variant.

The Company Logo API provides a simple, reliable way to integrate company logo functionality into your applications. Built for developers who need production-ready company logo capabilities without the complexity of building from scratch.

**[View API Details →](https://apiverve.com/marketplace/companylogo?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![API Status](https://img.shields.io/badge/Status-Active-green.svg)](https://apiverve.com/marketplace/companylogo?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
[![Method](https://img.shields.io/badge/Method-GET-blue.svg)](#)
[![Platform](https://img.shields.io/badge/Platform-Multi--Platform-orange.svg)](#installation)

**Available on:**
[![npm](https://img.shields.io/badge/npm-CB3837?style=flat&logo=npm&logoColor=white)](https://www.npmjs.com/package/@apiverve/companylogo)
[![NuGet](https://img.shields.io/badge/NuGet-004880?style=flat&logo=nuget&logoColor=white)](https://www.nuget.org/packages/APIVerve.API.CompanyLogo)
[![PyPI](https://img.shields.io/badge/PyPI-3776AB?style=flat&logo=python&logoColor=white)](https://pypi.org/project/apiverve-companylogo/)
[![RubyGems](https://img.shields.io/badge/RubyGems-E9573F?style=flat&logo=rubygems&logoColor=white)](https://rubygems.org/gems/apiverve_companylogo)
[![Packagist](https://img.shields.io/badge/Packagist-F28D1A?style=flat&logo=packagist&logoColor=white)](https://packagist.org/packages/apiverve/companylogo)
[![Go](https://img.shields.io/badge/Go-00ADD8?style=flat&logo=go&logoColor=white)](#-go)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)](https://pub.dev/packages/apiverve_companylogo)
[![JitPack](https://img.shields.io/badge/JitPack-2E7D32?style=flat&logo=android&logoColor=white)](#-android-jitpack)

---

## Quick Start

### Using JavaScript

```javascript
async function callCompanyLogoAPI() {
    try {
        const params = new URLSearchParams({
            domain: 'github.com'
        });

        const response = await fetch(`https://api.apiverve.com/v1/companylogo?${params}`, {
            method: 'GET',
            headers: {
                'x-api-key': 'YOUR_API_KEY_HERE'
            }
        });

        const data = await response.json();
        console.log(data);
    } catch (error) {
        console.error('Error:', error);
    }
}

callCompanyLogoAPI();
```

### Using cURL

```bash
curl -X GET "https://api.apiverve.com/v1/companylogo?domain=github.com" \
  -H "x-api-key: YOUR_API_KEY_HERE"
```

**Get your API key:** [https://apiverve.com](https://apiverve.com)

**📁 For more examples, see the [examples folder](./examples/)**

---

## Installation

Choose your preferred programming language:

### 📦 NPM (JavaScript/Node.js)

```bash
npm install @apiverve/companylogo
```

[**View NPM Package →**](https://www.npmjs.com/package/@apiverve/companylogo) | [**Package Code →**](./npm/)

---

### 🔷 NuGet (.NET/C#)

```bash
dotnet add package APIVerve.API.CompanyLogo
```

[**View NuGet Package →**](https://www.nuget.org/packages/APIVerve.API.CompanyLogo) | [**Package Code →**](./nuget/)

---

### 🐍 Python (PyPI)

```bash
pip install apiverve-companylogo
```

[**View PyPI Package →**](https://pypi.org/project/apiverve-companylogo/) | [**Package Code →**](./python/)

---

### 💎 Ruby (RubyGems)

```bash
gem install apiverve_companylogo
```

[**View RubyGems Package →**](https://rubygems.org/gems/apiverve_companylogo) | [**Package Code →**](./ruby/)

---

### 🐘 PHP (Packagist)

```bash
composer require apiverve/companylogo
```

[**View Packagist Package →**](https://packagist.org/packages/apiverve/companylogo) | [**Package Code →**](./php/)

---

### 🎯 Dart (pub.dev)

```bash
dart pub add apiverve_companylogo
```

[**View pub.dev Package →**](https://pub.dev/packages/apiverve_companylogo) | [**Package Code →**](./dart/)

---

### 🤖 Android (JitPack)

```gradle
implementation 'com.github.apiverve:companylogo-api:1.0.0'
```

[**Package Code →**](./android/)

---

### 🐹 Go

```bash
go get github.com/apiverve/companylogo-api/go
```

[**Package Code →**](./go/)

---

## Why Use This API?

| Feature | Benefit |
|---------|---------|
| **Multi-language SDKs** | Native packages for JavaScript, Python, C#, Go, and Android |
| **Simple Integration** | Single API key authentication, consistent response format |
| **Production Ready** | 99.9% uptime SLA, served from 24 global regions |
| **Comprehensive Docs** | Full examples, OpenAPI spec, and dedicated support |

---

## Documentation

- 🏠 **API Home:** [Company Logo API](https://apiverve.com/marketplace/companylogo?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 📚 **API Reference:** [docs.apiverve.com/ref/companylogo](https://docs.apiverve.com/ref/companylogo)
- 📖 **OpenAPI Spec:** [openapi.yaml](./openapi.yaml)
- 💡 **Examples:** [examples/](./examples/)

---

## What Can You Build?

The Company Logo API is commonly used for:

- **Web Applications** - Add company logo features to your frontend or backend
- **Mobile Apps** - Native SDKs for Android development
- **Automation** - Integrate with n8n, Zapier, or custom workflows
- **SaaS Products** - Enhance your product with company logo capabilities
- **Data Pipelines** - Process and analyze data at scale

---

## API Reference

### Authentication
All requests require an API key in the header:
```
x-api-key: YOUR_API_KEY_HERE
```

Get your API key: [https://apiverve.com](https://apiverve.com)

### Response Format

Every APIVerve endpoint returns the same envelope — check `status`, then read `data`:

```json
{
  "status": "ok",
  "error": null,
  "data": { ... }
}
```

### Example Response

A real response from the Company Logo API:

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

## Support & Community

- 🏠 **API Home**: [Company Logo API](https://apiverve.com/marketplace/companylogo?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 💬 **Support**: [https://apiverve.com/contact](https://apiverve.com/contact)
- 🐛 **Issues**: [GitHub Issues](../../issues)
- 📖 **Documentation**: [https://docs.apiverve.com](https://docs.apiverve.com)
- 🌐 **Website**: [https://apiverve.com](https://apiverve.com)

---

## Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

---

## Security

For security concerns, please review our [Security Policy](SECURITY.md).

---

## License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

---

## Acknowledgments

Built with ❤️ by [APIVerve](https://apiverve.com)

Copyright © 2026 APIVerve. All rights reserved.
