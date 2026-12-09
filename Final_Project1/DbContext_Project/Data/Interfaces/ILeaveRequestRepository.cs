using System;
using System.Collections.Generic;
using System.Text;
using DbContext_Project.Models;

namespace DbContext_Project.Interfaces
{
    public interface ILeaveRequestRepository : IGenericRepository<LeaveRequest>
    {
        Task<List<LeaveRequest>> GetAllWithDetails();
        Task<LeaveRequest?> GetByIdWithDetails(int id);
    }
}