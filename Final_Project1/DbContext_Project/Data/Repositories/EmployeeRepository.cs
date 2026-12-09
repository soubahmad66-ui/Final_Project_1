using System;
using System.Collections.Generic;
using System.Text;
using DbContext_Project.Interfaces;
using DbContext_Project.Models;
using Microsoft.EntityFrameworkCore;

namespace DbContext_Project.Repositories
{
    public class EmployeeRepository : GenericRepository<Employee>, IEmployeeRepository
    {
        public EmployeeRepository(App_DbContext db) : base(db) { }

        public async Task<List<Employee>> GetAllWithManager()
        {
            return await _db.Employees
                .Include(e => e.Manager)
                .ToListAsync();
        }

        public async Task<Employee?> GetByIdWithManager(int id)
        {
            return await _db.Employees
                .Include(e => e.Manager)
                .FirstOrDefaultAsync(e => e.Id == id);
        }

        public async Task<(List<Employee> Items, int Total)> GetFiltered(
            string? search, int? departmentId, string? sortBy, bool desc, int page, int pageSize)
        {
            var query = _db.Employees
                .Include(e => e.Manager)
                .AsQueryable();

            // Search
            if (!string.IsNullOrWhiteSpace(search))
                query = query.Where(e => e.FullName.Contains(search));

            // Filtering
            if (departmentId.HasValue)
                query = query.Where(e => e.DepartmentId == departmentId.Value);

            // Sorting
            if (sortBy?.ToLower() == "name")
                query = desc ? query.OrderByDescending(e => e.FullName) : query.OrderBy(e => e.FullName);
            else if (sortBy?.ToLower() == "date")
                query = desc ? query.OrderByDescending(e => e.HireDate) : query.OrderBy(e => e.HireDate);
            else
                query = desc ? query.OrderByDescending(e => e.Id) : query.OrderBy(e => e.Id);

            // Pagination
            var total = await query.CountAsync();
            var items = await query
                .Skip((page - 1) * pageSize)
                .Take(pageSize)
                .ToListAsync();

            return (items, total);
        }
    }
}