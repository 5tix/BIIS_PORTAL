using APIHUB_CORE.Domain.DTOs;

namespace APIHUB_CORE.Infrastructure.Interface
{
    public interface IApiRequest
    {
        Task<BaseApiResponse> SendPostRequest(string url, object body);
    }
}
