using eCommerce.Model.Responses;
using eCommerce.Model.SearchObjects;
using eCommerce.Services.Database;
using eCommerce.Services;
using eCommerce.Model.Requests;
using Microsoft.AspNetCore.Mvc;
using eCommerce.Model;

namespace eCommerce.WebAPI.Controllers
{
    public class UserActivityController : BaseCRUDController<UserActivityResponse, UserActivitySearchObject, UserActivityRequest, UserActivityRequest>
    {
        private readonly IUserActivityService _service;
        public UserActivityController(IUserActivityService servis) : base(servis){
            _service = servis;
        }
        [HttpPut("{id}/status")]
        public async Task<IActionResult> ChangeStatus(int id, [FromBody] Status request)
        {
            try
            {
                var result = await _service.ChangeStatusAsync(id, request);
                return Ok(result);
            }
            catch (Exception ex)
            {
                return BadRequest(new { message = ex.Message });
            }
        }
    }
}
