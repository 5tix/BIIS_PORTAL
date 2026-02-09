using Newtonsoft.Json;
using RestSharp;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.Helper
{
    public class BISystemCentralHelper
    {
        RestClient restClient;

        public BISystemCentralHelper(Uri host)
        {
            restClient = new RestClient(host);

        }

        public IRestResponse<object> Login(string username, string password)
        {
            var request = new RestRequest("/Token", Method.POST);
            request.AddHeader("Postman-Token", "24b9ca94-9ec6-42c8-a359-717b3106b14c");
            request.AddHeader("Cache-Control", "no-cache");
            request.AddHeader("Content-Type", "application/x-www-form-urlencoded");
            request.AddParameter("undefined", string.Format("grant_type=password&username={0}&password={1}", username, password), ParameterType.RequestBody);

            return restClient.Execute<object>(request);



        }

        public IRestResponse<UserInfoResponse> GetUserInfo(string token)
        {
            var request = new RestRequest("api/biportal/v1/UserAccountInfo", Method.POST);
            request.AddHeader("Authorization", "Bearer " + token);
            request.AddJsonBody(new
            {
                LoadWebContents = true,
                LoadUserGroups = true,
                LoadEmployeeInformation = true,
                LoadProfilePicture = true
            });

            var r = restClient.Execute<UserInfoResponse>(request);
            r.Data = JsonConvert.DeserializeObject<UserInfoResponse>(r.Content);
            return r;
        }

        public IRestResponse<List<FindUserAccountByNameResponse>> FindUserAccountByName(string token, string name)
        {
            var request = new RestRequest("api/biportal/v1/FindUserAccountByName", Method.POST);

            request.AddHeader("Authorization", "Bearer " + token);
            request.AddQueryParameter("name", name);
            return restClient.Execute<List<FindUserAccountByNameResponse>>(request);
        }


        public IRestResponse ChangeUserAccountStatus(string token, string userId, bool status)
        {

            var client = new RestClient("http://localhost:53305/api/biportal/v1/ChangeAccountStatus");
            var request = new RestRequest("api/biportal/v1/ChangeAccountStatus", Method.POST);
            request.AddQueryParameter("userId", userId);
            request.AddQueryParameter("status", status.ToString());
            request.AddHeader("Authorization", "Bearer " + token);
            return restClient.Execute(request);
        }


        public IRestResponse ResetAccountCredentials(string token, string userId)
        {

            var request = new RestRequest("api/biportal/v1/ResetAccountCredentials", Method.POST);
            request.AddQueryParameter("userId", userId);
            request.AddHeader("Authorization", "Bearer " + token);
            return restClient.Execute(request);
        }

        public IRestResponse ChangeMyAccount(string token, string username, string password, string displayName)
        {

            var request = new RestRequest("api/biportal/v1/ChangeMyAccount", Method.POST);

            request.AddHeader("Authorization", "Bearer " + token);

            request.AddQueryParameter("username", username);
            request.AddQueryParameter("password", password);
            request.AddQueryParameter("displayName", displayName);

            return restClient.Execute(request);
        }


        public IRestResponse Register(RegisterModel registerModel)
        {
            var request = new RestRequest("api/Account/Register", Method.POST);
            request.AddJsonBody(registerModel);
            return restClient.Execute(request);
        }



        public class TokenResponse
        {
            public TokenResponse(System.Collections.Generic.Dictionary<string, object> res)
            {
                AccessToken = res["access_token"].ToString();
                TokenType = res["token_type"].ToString();
                ExpiresIn = int.Parse(res["expires_in"].ToString());
                UserName = res["userName"].ToString();
                Issued = DateTime.Parse(res[".issued"].ToString());
                Expires = DateTime.Parse(res[".expires"].ToString());
            }


            public string AccessToken { get; set; }


            public string TokenType { get; set; }


            public int ExpiresIn { get; set; }


            public string UserName { get; set; }


            public DateTime Issued { get; set; }


            public DateTime Expires { get; set; }
        }



        public class UserInfoResponse
        {

            public string DisplayName { get; set; }
            public bool IsEnabled { get; set; }

            public Employeeinfo EmployeeInfo { get; set; }
            public List<Usergroup> UserGroups { get; set; }
            public List<Webcontent> WebContents { get; set; }
            public Picture Picture { get; set; }
            public string UserId { get; set; }
            public string Email { get; set; }
            public bool EmailConfirmed { get; set; }
            public string PasswordHash { get; set; }
            public string SecurityStamp { get; set; }
            public string PhoneNumber { get; set; }
            public bool PhoneNumberConfirmed { get; set; }
            public bool TwoFactorEnabled { get; set; }
            public DateTime? LockoutEndDateUtc { get; set; }
            public bool LockoutEnabled { get; set; }
            public int AccessFailedCount { get; set; }
            public object[] Roles { get; set; }
            public object[] Claims { get; set; }
            public object[] Logins { get; set; }
            public string Id { get; set; }
            public string UserName { get; set; }
        }

        public class Employeeinfo
        {
            public string FullName { get; set; }
            public int EmpNo { get; set; }
            public string EmpIdNo { get; set; }
            public string PresentDivCluster { get; set; }
            public string NatureOfAppointment { get; set; }
            public string EmploymentStatus { get; set; }
            public string MotherUnit { get; set; }
            public string Plantilla { get; set; }
            public string Designation { get; set; }
            public DateTime? AppointedDate { get; set; }
        }

        public class Picture
        {
            public byte[] Photo { get; set; }
        }

        public class Usergroup
        {
            public string GroupId { get; set; }
            public string GroupName { get; set; }
            public string GroupDesc { get; set; }
            public string GroupAccessType { get; set; }
        }

        public class Webcontent
        {
            public string Id { get; set; }
            public string ParentId { get; set; }
            public string PageName { get; set; }
            public string PageAddress { get; set; }
            public int Position { get; set; }
            public string AppName { get; set; }
            public string PageTitle { get; set; }
        }

        public class FindUserAccountByNameResponse
        {
            public string UserId { get; set; }
            public string FullName { get; set; }
            public string DisplayName { get; set; }
            public string UserName { get; set; }
            public string LocCode { get; set; }
            public bool IsEnabled { get; set; }
        }


        public class RegisterModel
        {
            public RegisterModel()
            {

            }

            public RegisterModel(string userId, string username, string password, string displayName, bool isEnabled)
            {
                Id = userId;
                UserName = username;
                Password = password;
                ConfirmPassword = password;
                DisplayName = displayName;
                IsEnabled = isEnabled;
            }
            public string Email { get; set; }

            public string Id { get; set; }
            
            public string UserName { get; set; }


            public string Password { get; set; }

            public string ConfirmPassword { get; set; }

            public string DisplayName { get; set; }

            public bool IsEnabled { get; set; }



        }
    }
}