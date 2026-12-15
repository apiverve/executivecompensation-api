# Executive Compensation API - PHP Package

Executive Compensation returns the pay-versus-performance table US companies file in their proxy statements: CEO total compensation from the Summary Compensation Table, compensation actually paid, the average for the other named executive officers, and total shareholder return against the peer group, per fiscal year from 2020. Look up by stock ticker or SEC CIK.

## Installation

Install via Composer:

```bash
composer require apiverve/executivecompensation
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Executivecompensation\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute([
    'ticker' => 'MSFT',
    'cik' => '789019'
]);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Executivecompensation\Client;
use APIVerve\Executivecompensation\Exceptions\APIException;
use APIVerve\Executivecompensation\Exceptions\ValidationException;

try {
    $response = $client->execute(['ticker' => 'MSFT', 'cik' => '789019']);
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

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/executivecompensation?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/executivecompensation?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/executivecompensation?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
