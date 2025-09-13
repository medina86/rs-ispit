using eCommerce.Model;
using eCommerce.Model.Requests;
using eCommerce.Model.Responses;
using eCommerce.Model.SearchObjects;
using eCommerce.Services.Database;
using MapsterMapper;
using Microsoft.EntityFrameworkCore;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace eCommerce.Services
{
    public class UserActivityService: BaseCRUDService<UserActivityResponse, UserActivitySearchObject, UserActivityIB220225, UserActivityRequest, UserActivityRequest>, IUserActivityService
    {
        public UserActivityService(eCommerceDbContext context, IMapper mapper) : base(context, mapper) { }

        protected override UserActivityResponse MapToResponse(UserActivityIB220225 entity)
        {
            _context.Entry(entity).Reference(x => x.User).Load();
            _context.Entry(entity).Reference(x => x.Activity).Load();
            return base.MapToResponse(entity);
        }
        protected override Task BeforeInsert(UserActivityIB220225 entity, UserActivityRequest request)
        {
            entity.Status = Model.Status.Assigned;
            entity.DateAssigned = DateTime.Now;
            return base.BeforeInsert(entity, request);
        }
        protected override IQueryable<UserActivityIB220225> ApplyFilter(IQueryable<UserActivityIB220225> query, UserActivitySearchObject search)
        {
            if (search.Status != null)
            {
                query = query.Where(x => x.Status == search.Status);
            }
            return base.ApplyFilter(query, search);
        }

            public async Task<UserActivityResponse> ChangeStatusAsync(int id, Status newStatus)
            {
            var entity = await _context.userActivities
                .Include(x => x.Activity)  
                .FirstOrDefaultAsync(x => x.Id == id);
            

                if (entity == null)
                    throw new Exception("UserActivity not found.");

                UserActivityStateMachine.EnsureValidTransition(entity, newStatus);

                if (newStatus == Status.Completed)
                {
                    
                    entity.CompletedAt = DateTime.Now;

                    if (RewardRuleEvaluator.IsEligibleForReward(entity))
                    {
                        entity.RewardTitle = "Activity Reward";
                        entity.RewardedAt = DateTime.Now;
                    }
                }

                entity.Status = newStatus;

                _context.userActivities.Update(entity);
                await _context.SaveChangesAsync();

                return _mapper.Map<UserActivityResponse>(entity);
            }
        }

    }

