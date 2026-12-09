using System;
using System.Collections.Generic;
using System.Text;
using DbContext_Project.Models;

namespace DbContext_Project.Interfaces
{
    public interface IAppUserRepository : IGenericRepository<AppUser>
    {
        Task<AppUser?> GetByUsername(string username);
        Task<AppUser?> GetByEmployeeId(int employeeId);
    }
}