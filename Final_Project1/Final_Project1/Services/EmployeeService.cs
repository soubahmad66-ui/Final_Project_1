using DbContext_Project.Interfaces;
using DbContext_Project.Models;
using Final_Project1.DTOs;

namespace Final_Project1.Services
{
    public class EmployeeService : IEmployeeService
    {
        private readonly IEmployeeRepository _employeeRepository;

        public EmployeeService(IEmployeeRepository employeeRepository)
        {
            _employeeRepository = employeeRepository;
        }

        public async Task AddEmployee(CreateEmployeeDto dto)
        {
            var employee = new Employee
            {
                FullName = dto.FullName,
                HireDate = dto.HireDate,
                DepartmentId = dto.DepartmentId,
                PositionId = dto.PositionId,
                ManagerId = dto.ManagerId
            };

            await _employeeRepository.Add(employee);
        }

        public async Task<PagedResultDto<EmployeeDto>> GetAllEmployee(
            string? search, int? departmentId, string? sortBy, bool desc, int page, int pageSize)
        {
            if (page < 1) page = 1;
            if (pageSize < 1 || pageSize > 100) pageSize = 10;

            var (employees, total) = await _employeeRepository.GetFiltered(
                search, departmentId, sortBy, desc, page, pageSize);

            return new PagedResultDto<EmployeeDto>
            {
                Items = employees.Select(ToDto).ToList(),
                TotalCount = total,
                Page = page,
                PageSize = pageSize,
                TotalPages = (int)Math.Ceiling(total / (double)pageSize)
            };
        }

        public async Task<EmployeeDto> GetEmployeeById(int id)
        {
            var employee = await _employeeRepository.GetByIdWithManager(id)
                           ?? throw new KeyNotFoundException("Employee Not Found");
            return ToDto(employee);
        }

        public async Task UpdateEmployee(UpdateEmployeeDto dto)
        {
            var employee = await _employeeRepository.GetById(dto.Id)
                           ?? throw new KeyNotFoundException("Employee Not Found");

            employee.FullName = dto.FullName;
            employee.HireDate = dto.HireDate;
            employee.DepartmentId = dto.DepartmentId;
            employee.PositionId = dto.PositionId;
            employee.ManagerId = dto.ManagerId;
            employee.UpdatedAt = DateTime.UtcNow;

            await _employeeRepository.Update(employee);
        }

        public async Task DeleteEmployee(int id)
        {
            var employee = await _employeeRepository.GetById(id)
                           ?? throw new KeyNotFoundException("Employee Not Found");

            await _employeeRepository.Delete(employee);
        }

        private static EmployeeDto ToDto(Employee e) => new EmployeeDto
        {
            Id = e.Id,
            FullName = e.FullName,
            HireDate = e.HireDate,
            DepartmentId = e.DepartmentId,
            PositionId = e.PositionId,
            ManagerId = e.ManagerId,
            ManagerName = e.Manager?.FullName
        };
    }
}