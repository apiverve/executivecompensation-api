/**
 * Executive Compensation API - Basic Usage Example
 *
 * This example demonstrates the basic usage of the Executive Compensation API.
 * API Documentation: https://docs.apiverve.com/ref/executivecompensation
 */

const API_KEY = process.env.APIVERVE_API_KEY || 'YOUR_API_KEY_HERE';
const API_URL = 'https://api.apiverve.com/v1/executivecompensation';

/**
 * Make a GET request to the Executive Compensation API
 */
async function callExecutiveCompensationAPI() {
  try {
    // Query parameters
    const params &#x3D; new URLSearchParams({
            ticker: &#x27;MSFT&#x27;,
            cik: &#x27;789019&#x27;
        });

    const response = await fetch(`${API_URL}?${params}`, {
      method: 'GET',
      headers: {
        'x-api-key': API_KEY
      }
    });

    // Check if response is successful
    if (!response.ok) {
      throw new Error(`HTTP error! status: ${response.status}`);
    }

    const data = await response.json();

    // Check API response status
    if (data.status === 'ok') {
      console.log('✓ Success!');
      console.log('Response data:', data.data);
      return data.data;
    } else {
      console.error('✗ API Error:', data.error || 'Unknown error');
      return null;
    }

  } catch (error) {
    console.error('✗ Request failed:', error.message);
    return null;
  }
}

// Run the example
callExecutiveCompensationAPI()
  .then(result => {
    if (result) {
      console.log('\n📊 Final Result:');
      console.log(JSON.stringify(result, null, 2));
    }
  });
