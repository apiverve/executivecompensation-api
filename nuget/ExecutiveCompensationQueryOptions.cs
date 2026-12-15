using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.ExecutiveCompensation
{
    /// <summary>
    /// Query options for the Executive Compensation API
    /// </summary>
    public class ExecutiveCompensationQueryOptions
    {
        /// <summary>
        /// The company's stock ticker, e.g. MSFT
        /// </summary>
        [JsonProperty("ticker")]
        public string Ticker { get; set; }

        /// <summary>
        /// The company's SEC Central Index Key, with or without leading zeros
        /// </summary>
        [JsonProperty("cik")]
        public string Cik { get; set; }
    }
}
