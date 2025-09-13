using System;
using System.Collections.Generic;
using System.Text;

namespace eCommerce.Model.Responses
{
    public class UserActivityResponse
    {
        public int Id { get; set; }
        public int UserId { get; set; }
        public UserResponse? User { get; set; }
        public int ActivityId { get; set; }
        public ActivityResponse? Activity { get; set; }
        public DateTime DateAssigned { get; set; }
        public Status Status { get; set; }
        public string Note { get; set; } = string.Empty;
        public DateTime? CompletedAt { get; set; }
        public string RewardTitle { get; set; } = string.Empty;
        public DateTime? RewardedAt { get; set; }
        public int NumberOfPoints { get; set; }
    }
}
