using eCommerce.Model;
using eCommerce.Services.Database;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace eCommerce.Services
{
    public class UserActivityStateMachine
    {
        public UserActivityStateMachine() { 
        
        }
        private static readonly Dictionary<Status, List<Status>> _allowedTransitions = new()
        {
            { Status.Assigned,   new List<Status> { Status.InProgress, Status.Cancelled } },
            { Status.InProgress, new List<Status> { Status.Completed, Status.Cancelled } },
            { Status.Completed,  new List<Status>() }, 
            { Status.Cancelled,  new List<Status>() }  
        };

        public static void EnsureValidTransition(UserActivityIB220225 entity, Status newStatus)
        {
           
            var currentStatus= entity.Status;           

            if (!_allowedTransitions.TryGetValue(currentStatus, out var allowedNextStates))
            {
                throw new Exception($"Invalid current status: {currentStatus}");
            }

            if (!allowedNextStates.Contains(newStatus))
            {
                throw new Exception($"Invalid state transition from '{currentStatus}' to '{newStatus}'.");
            }

            if (newStatus == Status.InProgress && entity.Activity.DueDate < DateTime.Now)
            {
                throw new Exception("Cannot move to InProgress because the due date has passed.");
            }

            if (newStatus == Status.Completed)
            {
                if (entity.CompletedAt == null)
                {
                    throw new Exception("CompletedAt must be set before transitioning to Completed.");
                }

                if (RewardRuleEvaluator.IsEligibleForReward(entity))
                {
                    entity.RewardTitle = "Activity Reward"; 
                    entity.RewardedAt = DateTime.Now;
                }
            }
        }
    }
    public static class RewardRuleEvaluator
    {
        public static bool IsEligibleForReward(UserActivityIB220225 entity)
        {
            if (entity.CompletedAt != null && entity.Activity.DueDate != null)
            {
                return entity.CompletedAt <= entity.Activity.DueDate;
            }
            return false;
        }
    }

}

