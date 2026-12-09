using Final_Project1.DTOs;

namespace Final_Project1.Services
{
    public interface IEmployeeService
    {
        Task AddEmployee(CreateEmployeeDto dto);
        Task<PagedResultDto<EmployeeDto>> GetAllEmployee(
            string? search, int? departmentId, string? sortBy, bool desc, int page, int pageSize);
        Task<EmployeeDto> GetEmployeeById(int id);
        Task UpdateEmployee(UpdateEmployeeDto dto);
        Task DeleteEmployee(int id);
    }
}