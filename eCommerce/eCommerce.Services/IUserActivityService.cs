using eCommerce.Model;
using eCommerce.Model.Requests;
using eCommerce.Model.Responses;
using eCommerce.Model.SearchObjects;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace eCommerce.Services
{
    public interface IUserActivityService : ICRUDService<UserActivityResponse, UserActivitySearchObject, UserActivityRequest, UserActivityRequest>
    {
        Task<UserActivityResponse> ChangeStatusAsync(int id, Status newStatus);
    }
}
