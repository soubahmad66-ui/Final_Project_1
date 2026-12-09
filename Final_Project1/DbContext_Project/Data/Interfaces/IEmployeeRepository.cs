using System;
using System.Collections.Generic;
using System.Text;
using DbContext_Project.Models;

namespace DbContext_Project.Interfaces
{
    public interface IEmployeeRepository : IGenericRepository<Employee>
    {
        Task<List<Employee>> GetAllWithManager();
        Task<Employee?> GetByIdWithManager(int id);
        Task<(List<Employee> Items, int Total)> GetFiltered(
            string? search, int? departmentId, string? sortBy, bool desc, int page, int pageSize);
    }
}