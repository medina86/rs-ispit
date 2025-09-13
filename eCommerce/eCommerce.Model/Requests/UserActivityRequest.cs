using System;
using System.Collections.Generic;
using System.Text;

namespace eCommerce.Model.Requests
{
    public class UserActivityRequest
    {
        public int UserId { get; set; }
        public int ActivityId { get; set; }
        public string Note { get; set; } = string.Empty;
    }
}
