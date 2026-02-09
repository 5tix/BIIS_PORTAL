
using APIHUB_CORE.Constant;
using APIHUB_CORE.Infrastructure.Interface;
using APIHUB_CORE.Domain.DTOs;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.WebUtilities;
using Newtonsoft.Json;
using System.Net.Http;
using System.Net.Http.Json;
using System.Reflection.Emit;
using System.Text;

namespace APIHUB_CORE.Infrastructure.Base
{

    public abstract class ApiRequestBase
    {
        protected readonly HttpClient _HttpClient;

        public ApiRequestBase(HttpClient httpClient)
        {
            _HttpClient = httpClient;
        }

        protected async Task<CommonResponse> SendPostRequest(string url, object body, Dictionary<string, string> customHeaders = null)
        {

            // Note :  Add this to parameter "Dictionary<string, string> queryArguments = null"
            //if (queryArguments != null)
            //{
            //    fullUrl = QueryHelpers.AddQueryString(fullUrl, queryArguments);
            //}

            try
            {
                // Note : Add this to parameter "Dictionary<string, string> customHeaders = null"
                if (customHeaders != null)
                {
                    foreach (var key in customHeaders.Keys)
                    {
                        _HttpClient.DefaultRequestHeaders.Add(key, customHeaders[key]);
                    }
                }
                var jsonBody = JsonConvert.SerializeObject(body);

                var requestBody = new StringContent(jsonBody, Encoding.UTF8, "application/json");
                var response = await _HttpClient.PostAsync(url, requestBody);
                var content = await response.Content.ReadFromJsonAsync<object>();

                return new CommonResponse
                {
                    Status = response.StatusCode == System.Net.HttpStatusCode.OK ? Labels.SUCCESS : Labels.ERROR,
                    Content = content
                };
            }
            catch (Exception e)
            {
                throw new Exception(e.Message);
                //throw new Exception(Messages.FAILED_API_REQUEST, e);
            }
        }

        protected async Task<CommonResponse> SendGetRequest(string url, Dictionary<string, string> queryParams = null)
        {
            // Note :  Add this to parameter "Dictionary<string, string> queryArguments = null"
            if (queryParams != null)
            {
                url = QueryHelpers.AddQueryString(url, queryParams);
            }

            try
            {
                // Note : Add this to parameter "Dictionary<string, string> customHeaders = null"
                //if (customHeaders != null)
                //{
                //    foreach (var key in customHeaders.Keys)
                //    {
                //        _HttpClient.DefaultRequestHeaders.Add(key, customHeaders[key]);
                //    }
                //}

                var response = await _HttpClient.GetAsync(url);
                var content = await response.Content.ReadFromJsonAsync<object>();

                return new CommonResponse
                {
                    Status = response.StatusCode == System.Net.HttpStatusCode.OK ? Labels.SUCCESS : Labels.ERROR,
                    Content = content
                };
            }
            catch (Exception e)
            {
                throw new Exception(Messages.FAILED_API_REQUEST, e);
            }
        }
    }
}
