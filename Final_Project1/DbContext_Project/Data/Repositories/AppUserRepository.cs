using System;
using System.Collections.Generic;
using System.Text;
using DbContext_Project.Interfaces;
using DbContext_Project.Models;
using Microsoft.EntityFrameworkCore;

namespace DbContext_Project.Repositories
{
    public class AppUserRepository : GenericRepository<AppUser>, IAppUserRepository
    {
        public AppUserRepository(App_DbContext db) : base(db) { }

        public async Task<AppUser?> GetByUsername(string username)
        {
            return await _db.AppUsers
                .FirstOrDefaultAsync(u => u.Username == username);
        }

        public async Task<AppUser?> GetByEmployeeId(int employeeId)
        {
            return await _db.AppUsers
                .FirstOrDefaultAsync(u => u.EmployeeId == employeeId);
        }
    }
}