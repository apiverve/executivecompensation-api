# [Executive Compensation API](https://apiverve.com/marketplace/executivecompensation?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)

Executive Compensation returns the pay-versus-performance table US companies file in their proxy statements: CEO total compensation from the Summary Compensation Table, compensation actually paid, the average for the other named executive officers, and total shareholder return against the peer group, per fiscal year from 2020. Look up by stock ticker or SEC CIK.

The Executive Compensation API provides a simple, reliable way to integrate executive compensation functionality into your applications. Built for developers who need production-ready executive compensation capabilities without the complexity of building from scratch.

**[View API Details →](https://apiverve.com/marketplace/executivecompensation?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![API Status](https://img.shields.io/badge/Status-Active-green.svg)](https://apiverve.com/marketplace/executivecompensation?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
[![Method](https://img.shields.io/badge/Method-GET-blue.svg)](#)
[![Platform](https://img.shields.io/badge/Platform-Multi--Platform-orange.svg)](#installation)

**Available on:**
[![npm](https://img.shields.io/badge/npm-CB3837?style=flat&logo=npm&logoColor=white)](https://www.npmjs.com/package/@apiverve/executivecompensation)
[![NuGet](https://img.shields.io/badge/NuGet-004880?style=flat&logo=nuget&logoColor=white)](https://www.nuget.org/packages/APIVerve.API.ExecutiveCompensation)
[![PyPI](https://img.shields.io/badge/PyPI-3776AB?style=flat&logo=python&logoColor=white)](https://pypi.org/project/apiverve-executivecompensation/)
[![RubyGems](https://img.shields.io/badge/RubyGems-E9573F?style=flat&logo=rubygems&logoColor=white)](https://rubygems.org/gems/apiverve_executivecompensation)
[![Packagist](https://img.shields.io/badge/Packagist-F28D1A?style=flat&logo=packagist&logoColor=white)](https://packagist.org/packages/apiverve/executivecompensation)
[![Go](https://img.shields.io/badge/Go-00ADD8?style=flat&logo=go&logoColor=white)](#-go)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)](https://pub.dev/packages/apiverve_executivecompensation)
[![JitPack](https://img.shields.io/badge/JitPack-2E7D32?style=flat&logo=android&logoColor=white)](#-android-jitpack)

---

## Quick Start

### Using JavaScript

```javascript
async function callExecutiveCompensationAPI() {
    try {
        const params = new URLSearchParams({
            ticker: 'MSFT',
            cik: '789019'
        });

        const response = await fetch(`https://api.apiverve.com/v1/executivecompensation?${params}`, {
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

callExecutiveCompensationAPI();
```

### Using cURL

```bash
curl -X GET "https://api.apiverve.com/v1/executivecompensation?ticker=MSFT&cik=789019" \
  -H "x-api-key: YOUR_API_KEY_HERE"
```

**Get your API key:** [https://apiverve.com](https://apiverve.com)

**📁 For more examples, see the [examples folder](./examples/)**

---

## Installation

Choose your preferred programming language:

### 📦 NPM (JavaScript/Node.js)

```bash
npm install @apiverve/executivecompensation
```

[**View NPM Package →**](https://www.npmjs.com/package/@apiverve/executivecompensation) | [**Package Code →**](./npm/)

---

### 🔷 NuGet (.NET/C#)

```bash
dotnet add package APIVerve.API.ExecutiveCompensation
```

[**View NuGet Package →**](https://www.nuget.org/packages/APIVerve.API.ExecutiveCompensation) | [**Package Code →**](./nuget/)

---

### 🐍 Python (PyPI)

```bash
pip install apiverve-executivecompensation
```

[**View PyPI Package →**](https://pypi.org/project/apiverve-executivecompensation/) | [**Package Code →**](./python/)

---

### 💎 Ruby (RubyGems)

```bash
gem install apiverve_executivecompensation
```

[**View RubyGems Package →**](https://rubygems.org/gems/apiverve_executivecompensation) | [**Package Code →**](./ruby/)

---

### 🐘 PHP (Packagist)

```bash
composer require apiverve/executivecompensation
```

[**View Packagist Package →**](https://packagist.org/packages/apiverve/executivecompensation) | [**Package Code →**](./php/)

---

### 🎯 Dart (pub.dev)

```bash
dart pub add apiverve_executivecompensation
```

[**View pub.dev Package →**](https://pub.dev/packages/apiverve_executivecompensation) | [**Package Code →**](./dart/)

---

### 🤖 Android (JitPack)

```gradle
implementation 'com.github.apiverve:executivecompensation-api:1.0.0'
```

[**Package Code →**](./android/)

---

### 🐹 Go

```bash
go get github.com/apiverve/executivecompensation-api/go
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

- 🏠 **API Home:** [Executive Compensation API](https://apiverve.com/marketplace/executivecompensation?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 📚 **API Reference:** [docs.apiverve.com/ref/executivecompensation](https://docs.apiverve.com/ref/executivecompensation)
- 📖 **OpenAPI Spec:** [openapi.yaml](./openapi.yaml)
- 💡 **Examples:** [examples/](./examples/)

---

## What Can You Build?

The Executive Compensation API is commonly used for:

- **Web Applications** - Add executive compensation features to your frontend or backend
- **Mobile Apps** - Native SDKs for Android development
- **Automation** - Integrate with n8n, Zapier, or custom workflows
- **SaaS Products** - Enhance your product with executive compensation capabilities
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

A real response from the Executive Compensation API:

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

## Support & Community

- 🏠 **API Home**: [Executive Compensation API](https://apiverve.com/marketplace/executivecompensation?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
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
