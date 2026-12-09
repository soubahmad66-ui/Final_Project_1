using System;
using System.Collections.Generic;
using System.Text;
using DbContext_Project.Interfaces;
using DbContext_Project.Models;
using Microsoft.EntityFrameworkCore;

namespace DbContext_Project.Repositories
{
    public class LeaveRequestRepository : GenericRepository<LeaveRequest>, ILeaveRequestRepository
    {
        public LeaveRequestRepository(App_DbContext db) : base(db) { }

        public async Task<List<LeaveRequest>> GetAllWithDetails()
        {
            return await _db.LeaveRequests
                .Include(l => l.Employee)
                .Include(l => l.LeaveType)
                .ToListAsync();
        }

        public async Task<LeaveRequest?> GetByIdWithDetails(int id)
        {
            return await _db.LeaveRequests
                .Include(l => l.Employee)
                .Include(l => l.LeaveType)
                .FirstOrDefaultAsync(l => l.Id == id);
        }
    }
}