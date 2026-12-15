using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.CompanyLogo
{
    /// <summary>
    /// Query options for the Company Logo API
    /// </summary>
    public class CompanyLogoQueryOptions
    {
        /// <summary>
        /// Company domain or website URL, e.g. stripe.com
        /// </summary>
        [JsonProperty("domain")]
        public string Domain { get; set; }
    }
}
