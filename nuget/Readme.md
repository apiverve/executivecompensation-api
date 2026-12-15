Executive Compensation API
============

Executive Compensation returns the pay-versus-performance table US companies file in their proxy statements: CEO total compensation from the Summary Compensation Table, compensation actually paid, the average for the other named executive officers, and total shareholder return against the peer group, per fiscal year from 2020. Look up by stock ticker or SEC CIK.


[![NuGet version](https://img.shields.io/nuget/v/APIVerve.API.ExecutiveCompensation.svg)](https://www.nuget.org/packages/APIVerve.API.ExecutiveCompensation)

This is a .NET wrapper for the [Executive Compensation API](https://apiverve.com/marketplace/executivecompensation?utm_source=nuget&utm_medium=referral&utm_content=readme)

---

## Installation

Using the .NET CLI:
```
dotnet add package APIVerve.API.ExecutiveCompensation
```

Using the Package Manager:
```
nuget install APIVerve.API.ExecutiveCompensation
```

Using the Package Manager Console:
```
Install-Package APIVerve.API.ExecutiveCompensation
```

From within Visual Studio:

1. Open the Solution Explorer
2. Right-click on a project within your solution
3. Click on Manage NuGet Packages
4. Click on the Browse tab and search for "APIVerve.API.ExecutiveCompensation"
5. Click on the APIVerve.API.ExecutiveCompensation package, select the appropriate version in the right-tab and click Install

---

## Configuration

Before using the Executive Compensation API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=nuget&utm_medium=referral&utm_content=readme)

---

## Quick Start

Here's a simple example to get you started quickly:

```csharp
using System;
using APIVerve.API.ExecutiveCompensation;

class Program
{
    static async Task Main(string[] args)
    {
        // Initialize the API client
        var apiClient = new ExecutiveCompensationAPIClient("[YOUR_API_KEY]");

        var queryOptions = new ExecutiveCompensationQueryOptions {
            Ticker = "MSFT",
            Cik = "789019"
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

The Executive Compensation API documentation is found here: [https://docs.apiverve.com/ref/executivecompensation](https://docs.apiverve.com/ref/executivecompensation?utm_source=nuget&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

###### Authentication
Executive Compensation API uses API Key-based authentication. When you create an instance of the API client, you can pass your API Key as a parameter.

```csharp
// Create an instance of the API client
var apiClient = new ExecutiveCompensationAPIClient("[YOUR_API_KEY]");
```

---

## Usage Examples

### Basic Usage (Async/Await Pattern - Recommended)

The modern async/await pattern provides the best performance and code readability:

```csharp
using System;
using System.Threading.Tasks;
using APIVerve.API.ExecutiveCompensation;

public class Example
{
    public static async Task Main(string[] args)
    {
        var apiClient = new ExecutiveCompensationAPIClient("[YOUR_API_KEY]");

        var queryOptions = new ExecutiveCompensationQueryOptions {
            Ticker = "MSFT",
            Cik = "789019"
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
using APIVerve.API.ExecutiveCompensation;

public class Example
{
    public static void Main(string[] args)
    {
        var apiClient = new ExecutiveCompensationAPIClient("[YOUR_API_KEY]");

        var queryOptions = new ExecutiveCompensationQueryOptions {
            Ticker = "MSFT",
            Cik = "789019"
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
using APIVerve.API.ExecutiveCompensation;

public class Example
{
    public static async Task Main(string[] args)
    {
        var apiClient = new ExecutiveCompensationAPIClient("[YOUR_API_KEY]");

        var queryOptions = new ExecutiveCompensationQueryOptions {
            Ticker = "MSFT",
            Cik = "789019"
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
using APIVerve.API.ExecutiveCompensation;

public class Example
{
    public static async Task Main(string[] args)
    {
        var apiClient = new ExecutiveCompensationAPIClient("[YOUR_API_KEY]");

        // Configure retry behavior (max 3 retries)
        apiClient.SetMaxRetries(3);        // Retry up to 3 times (default: 0, max: 3)
        apiClient.SetRetryDelay(2000);     // Wait 2 seconds between retries

        var queryOptions = new ExecutiveCompensationQueryOptions {
            Ticker = "MSFT",
            Cik = "789019"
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
var apiClient = new ExecutiveCompensationAPIClient("[YOUR_API_KEY]");

// Add custom headers
apiClient.AddCustomHeader("X-Custom-Header", "custom-value");
apiClient.AddCustomHeader("X-Request-ID", Guid.NewGuid().ToString());

var queryOptions = new ExecutiveCompensationQueryOptions {
    Ticker = "MSFT",
    Cik = "789019"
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
var apiClient = new ExecutiveCompensationAPIClient("[YOUR_API_KEY]", isDebug: true);

// Or use a custom logger
apiClient.SetLogger(message =>
{
    Console.WriteLine($"[LOG] {DateTime.Now:yyyy-MM-dd HH:mm:ss} - {message}");
});

var queryOptions = new ExecutiveCompensationQueryOptions {
    Ticker = "MSFT",
    Cik = "789019"
};

var response = await apiClient.ExecuteAsync(queryOptions);
```

### Retry Configuration

Customize retry behavior for failed requests:

```csharp
var apiClient = new ExecutiveCompensationAPIClient("[YOUR_API_KEY]");

// Set retry options
apiClient.SetMaxRetries(3);           // Retry up to 3 times (default: 0, max: 3)
apiClient.SetRetryDelay(1500);        // Wait 1.5 seconds between retries (default: 1000ms)

var queryOptions = new ExecutiveCompensationQueryOptions {
    Ticker = "MSFT",
    Cik = "789019"
};

var response = await apiClient.ExecuteAsync(queryOptions);
```

### Dispose Pattern

The API client implements `IDisposable` for proper resource cleanup:

```csharp
var queryOptions = new ExecutiveCompensationQueryOptions {
    Ticker = "MSFT",
    Cik = "789019"
};

using (var apiClient = new ExecutiveCompensationAPIClient("[YOUR_API_KEY]"))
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
    "ticker": "MSFT",
    "cik": 789019,
    "company": "MICROSOFT CORP",
    "yearsAvailable": 5,
    "yearsReturned": 5,
    "latestFiscalYear": 2026,
    "years": [
      {
        "fiscalYear": 2026,
        "fiscalYearEnd": "2026-06-30",
        "ceoTotalCompensation": 90628977,
        "ceoCompensationActuallyPaid": 30083543,
        "ceoActuallyPaidToTotalRatio": 0.3319,
        "otherNeoAverageTotalCompensation": 28986966,
        "otherNeoAverageCompensationActuallyPaid": 12793419,
        "ceoPayMultipleOfOtherNeos": 3.13,
        "totalShareholderReturn": 143,
        "peerGroupTotalShareholderReturn": 260,
        "filingUrl": "https://www.sec.gov/Archives/edgar/data/789019/000119312526427849/"
      },
      {
        "fiscalYear": 2025,
        "fiscalYearEnd": "2025-06-30",
        "ceoTotalCompensation": 96496790,
        "ceoCompensationActuallyPaid": 131138799,
        "ceoActuallyPaidToTotalRatio": 1.359,
        "otherNeoAverageTotalCompensation": 24456053,
        "otherNeoAverageCompensationActuallyPaid": 31268315,
        "ceoPayMultipleOfOtherNeos": 3.95,
        "totalShareholderReturn": 190,
        "peerGroupTotalShareholderReturn": 184,
        "filingUrl": "https://www.sec.gov/Archives/edgar/data/789019/000119312526427849/"
      },
      {
        "fiscalYear": 2024,
        "fiscalYearEnd": "2024-06-30",
        "ceoTotalCompensation": 79106183,
        "ceoCompensationActuallyPaid": 171304590,
        "ceoActuallyPaidToTotalRatio": 2.1655,
        "otherNeoAverageTotalCompensation": 21081007,
        "otherNeoAverageCompensationActuallyPaid": 40171628,
        "ceoPayMultipleOfOtherNeos": 3.75,
        "totalShareholderReturn": 169,
        "peerGroupTotalShareholderReturn": 162,
        "filingUrl": "https://www.sec.gov/Archives/edgar/data/789019/000119312526427849/"
      },
      {
        "fiscalYear": 2023,
        "fiscalYearEnd": "2023-06-30",
        "ceoTotalCompensation": 48512537,
        "ceoCompensationActuallyPaid": 93155708,
        "ceoActuallyPaidToTotalRatio": 1.9202,
        "otherNeoAverageTotalCompensation": 16009805,
        "otherNeoAverageCompensationActuallyPaid": 29971655,
        "ceoPayMultipleOfOtherNeos": 3.03,
        "totalShareholderReturn": 128,
        "peerGroupTotalShareholderReturn": 112,
        "filingUrl": "https://www.sec.gov/Archives/edgar/data/789019/000119312526427849/"
      },
      {
        "fiscalYear": 2022,
        "fiscalYearEnd": "2022-06-30",
        "ceoTotalCompensation": 54946310,
        "ceoCompensationActuallyPaid": 56936384,
        "ceoActuallyPaidToTotalRatio": 1.0362,
        "otherNeoAverageTotalCompensation": 20074444,
        "otherNeoAverageCompensationActuallyPaid": 20494054,
        "ceoPayMultipleOfOtherNeos": 2.74,
        "totalShareholderReturn": 96,
        "peerGroupTotalShareholderReturn": 82,
        "filingUrl": "https://www.sec.gov/Archives/edgar/data/789019/000119312526427849/"
      }
    ]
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
