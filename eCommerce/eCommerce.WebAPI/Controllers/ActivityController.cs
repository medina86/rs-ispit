using eCommerce.Model.Responses;
using eCommerce.Model.SearchObjects;
using eCommerce.Services;
using eCommerce.Services.Database;

namespace eCommerce.WebAPI.Controllers
{
    public class ActivityController:BaseController<ActivityResponse, BaseSearchObject>
    {
        public ActivityController(IActivityService servis): base(servis) { }
    }
}
