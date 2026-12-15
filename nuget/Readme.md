Company Logo API
============

Company Logo finds the logo and icons a company declares on its own website from its domain: apple-touch-icon, favicon and other icon links, web app manifest icons, the organization logo in its structured data and its social sharing image. It reads the site's home page live and returns the URLs with their declared sizes and formats; it does not host or alter the images. The Free plan returns the best logo; paid plans return every variant.


[![NuGet version](https://img.shields.io/nuget/v/APIVerve.API.CompanyLogo.svg)](https://www.nuget.org/packages/APIVerve.API.CompanyLogo)

This is a .NET wrapper for the [Company Logo API](https://apiverve.com/marketplace/companylogo?utm_source=nuget&utm_medium=referral&utm_content=readme)

---

## Installation

Using the .NET CLI:
```
dotnet add package APIVerve.API.CompanyLogo
```

Using the Package Manager:
```
nuget install APIVerve.API.CompanyLogo
```

Using the Package Manager Console:
```
Install-Package APIVerve.API.CompanyLogo
```

From within Visual Studio:

1. Open the Solution Explorer
2. Right-click on a project within your solution
3. Click on Manage NuGet Packages
4. Click on the Browse tab and search for "APIVerve.API.CompanyLogo"
5. Click on the APIVerve.API.CompanyLogo package, select the appropriate version in the right-tab and click Install

---

## Configuration

Before using the Company Logo API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=nuget&utm_medium=referral&utm_content=readme)

---

## Quick Start

Here's a simple example to get you started quickly:

```csharp
using System;
using APIVerve.API.CompanyLogo;

class Program
{
    static async Task Main(string[] args)
    {
        // Initialize the API client
        var apiClient = new CompanyLogoAPIClient("[YOUR_API_KEY]");

        var queryOptions = new CompanyLogoQueryOptions {
            Domain = "github.com"
        };

        // Make the API call
        try
        {
            var response = await apiClient.ExecuteAsync(queryOptions);

            if (response.Error != null)
            {
                Console.WriteLine($"API Error: {response.Error}");
            }
            else
            {
                Console.WriteLine("Success!");
                // Access response data using the strongly-typed ResponseObj properties
                Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine($"Exception: {ex.Message}");
        }
    }
}
```

---

## Usage

The Company Logo API documentation is found here: [https://docs.apiverve.com/ref/companylogo](https://docs.apiverve.com/ref/companylogo?utm_source=nuget&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

###### Authentication
Company Logo API uses API Key-based authentication. When you create an instance of the API client, you can pass your API Key as a parameter.

```csharp
// Create an instance of the API client
var apiClient = new CompanyLogoAPIClient("[YOUR_API_KEY]");
```

---

## Usage Examples

### Basic Usage (Async/Await Pattern - Recommended)

The modern async/await pattern provides the best performance and code readability:

```csharp
using System;
using System.Threading.Tasks;
using APIVerve.API.CompanyLogo;

public class Example
{
    public static async Task Main(string[] args)
    {
        var apiClient = new CompanyLogoAPIClient("[YOUR_API_KEY]");

        var queryOptions = new CompanyLogoQueryOptions {
            Domain = "github.com"
        };

        var response = await apiClient.ExecuteAsync(queryOptions);

        if (response.Error != null)
        {
            Console.WriteLine($"Error: {response.Error}");
        }
        else
        {
            Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
        }
    }
}
```

### Synchronous Usage

If you need to use synchronous code, you can use the `Execute` method:

```csharp
using System;
using APIVerve.API.CompanyLogo;

public class Example
{
    public static void Main(string[] args)
    {
        var apiClient = new CompanyLogoAPIClient("[YOUR_API_KEY]");

        var queryOptions = new CompanyLogoQueryOptions {
            Domain = "github.com"
        };

        var response = apiClient.Execute(queryOptions);

        if (response.Error != null)
        {
            Console.WriteLine($"Error: {response.Error}");
        }
        else
        {
            Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
        }
    }
}
```

---

## Error Handling

The API client provides comprehensive error handling. Here are some examples:

### Handling API Errors

```csharp
using System;
using System.Threading.Tasks;
using APIVerve.API.CompanyLogo;

public class Example
{
    public static async Task Main(string[] args)
    {
        var apiClient = new CompanyLogoAPIClient("[YOUR_API_KEY]");

        var queryOptions = new CompanyLogoQueryOptions {
            Domain = "github.com"
        };

        try
        {
            var response = await apiClient.ExecuteAsync(queryOptions);

            // Check for API-level errors
            if (response.Error != null)
            {
                Console.WriteLine($"API Error: {response.Error}");
                Console.WriteLine($"Status: {response.Status}");
                return;
            }

            // Success - use the data
            Console.WriteLine("Request successful!");
            Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
        }
        catch (ArgumentException ex)
        {
            // Invalid API key or parameters
            Console.WriteLine($"Invalid argument: {ex.Message}");
        }
        catch (System.Net.Http.HttpRequestException ex)
        {
            // Network or HTTP errors
            Console.WriteLine($"Network error: {ex.Message}");
        }
        catch (Exception ex)
        {
            // Other errors
            Console.WriteLine($"Unexpected error: {ex.Message}");
        }
    }
}
```

### Comprehensive Error Handling with Retry Logic

```csharp
using System;
using System.Threading.Tasks;
using APIVerve.API.CompanyLogo;

public class Example
{
    public static async Task Main(string[] args)
    {
        var apiClient = new CompanyLogoAPIClient("[YOUR_API_KEY]");

        // Configure retry behavior (max 3 retries)
        apiClient.SetMaxRetries(3);        // Retry up to 3 times (default: 0, max: 3)
        apiClient.SetRetryDelay(2000);     // Wait 2 seconds between retries

        var queryOptions = new CompanyLogoQueryOptions {
            Domain = "github.com"
        };

        try
        {
            var response = await apiClient.ExecuteAsync(queryOptions);

            if (response.Error != null)
            {
                Console.WriteLine($"API Error: {response.Error}");
            }
            else
            {
                Console.WriteLine("Success!");
                Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine($"Failed after retries: {ex.Message}");
        }
    }
}
```

---

## Advanced Features

### Custom Headers

Add custom headers to your requests:

```csharp
var apiClient = new CompanyLogoAPIClient("[YOUR_API_KEY]");

// Add custom headers
apiClient.AddCustomHeader("X-Custom-Header", "custom-value");
apiClient.AddCustomHeader("X-Request-ID", Guid.NewGuid().ToString());

var queryOptions = new CompanyLogoQueryOptions {
    Domain = "github.com"
};

var response = await apiClient.ExecuteAsync(queryOptions);

// Remove a header
apiClient.RemoveCustomHeader("X-Custom-Header");

// Clear all custom headers
apiClient.ClearCustomHeaders();
```

### Request Logging

Enable logging for debugging:

```csharp
var apiClient = new CompanyLogoAPIClient("[YOUR_API_KEY]", isDebug: true);

// Or use a custom logger
apiClient.SetLogger(message =>
{
    Console.WriteLine($"[LOG] {DateTime.Now:yyyy-MM-dd HH:mm:ss} - {message}");
});

var queryOptions = new CompanyLogoQueryOptions {
    Domain = "github.com"
};

var response = await apiClient.ExecuteAsync(queryOptions);
```

### Retry Configuration

Customize retry behavior for failed requests:

```csharp
var apiClient = new CompanyLogoAPIClient("[YOUR_API_KEY]");

// Set retry options
apiClient.SetMaxRetries(3);           // Retry up to 3 times (default: 0, max: 3)
apiClient.SetRetryDelay(1500);        // Wait 1.5 seconds between retries (default: 1000ms)

var queryOptions = new CompanyLogoQueryOptions {
    Domain = "github.com"
};

var response = await apiClient.ExecuteAsync(queryOptions);
```

### Dispose Pattern

The API client implements `IDisposable` for proper resource cleanup:

```csharp
var queryOptions = new CompanyLogoQueryOptions {
    Domain = "github.com"
};

using (var apiClient = new CompanyLogoAPIClient("[YOUR_API_KEY]"))
{
    var response = await apiClient.ExecuteAsync(queryOptions);
    Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
}
// HttpClient is automatically disposed here
```

---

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

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=nuget&utm_medium=referral&utm_content=readme).

---

## Updates
Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=nuget&utm_medium=referral&utm_content=readme) and all legal documents and agreements.

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
