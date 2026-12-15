# Executive Compensation API

Executive Compensation returns the pay-versus-performance table US companies file in their proxy statements: CEO total compensation from the Summary Compensation Table, compensation actually paid, the average for the other named executive officers, and total shareholder return against the peer group, per fiscal year from 2020. Look up by stock ticker or SEC CIK.

[![npm version](https://img.shields.io/npm/v/@apiverve/executivecompensation.svg)](https://www.npmjs.com/package/@apiverve/executivecompensation)

This is a JavaScript wrapper for the [Executive Compensation API](https://apiverve.com/marketplace/executivecompensation?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Installation

Using npm:
```shell
npm install @apiverve/executivecompensation
```

Using yarn:
```shell
yarn add @apiverve/executivecompensation
```

---

## Configuration

Before using the Executive Compensation API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Quick Start

[Get started with the Quick Start Guide](https://docs.apiverve.com/quickstart?utm_source=npm&utm_medium=referral&utm_content=readme)

The Executive Compensation API documentation is found here: [https://docs.apiverve.com/ref/executivecompensation](https://docs.apiverve.com/ref/executivecompensation?utm_source=npm&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```javascript
const executivecompensationAPI = require('@apiverve/executivecompensation');
const api = new executivecompensationAPI({
    api_key: '[YOUR_API_KEY]'
});
```

---

## Usage

---

### Perform Request

Using the API is simple. All you have to do is make a request. The API will return a response with the data you requested.

```javascript
var query = {
  ticker: "MSFT",
  cik: "789019"
};

api.execute(query, function (error, data) {
    if (error) {
        return console.error(error);
    } else {
        console.log(data);
    }
});
```

---

### Using Promises

You can also use promises to make requests. The API returns a promise that you can use to handle the response.

```javascript
var query = {
  ticker: "MSFT",
  cik: "789019"
};

api.execute(query)
    .then(data => {
        console.log(data);
    })
    .catch(error => {
        console.error(error);
    });
```

---

### Using Async/Await

You can also use async/await to make requests. The API returns a promise that you can use to handle the response.

```javascript
async function makeRequest() {
    var query = {
  ticker: "MSFT",
  cik: "789019"
};

    try {
        const data = await api.execute(query);
        console.log(data);
    } catch (error) {
        console.error(error);
    }
}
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

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## Updates

Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=npm&utm_medium=referral&utm_content=readme) and [Privacy Policy](https://apiverve.com/privacy?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
