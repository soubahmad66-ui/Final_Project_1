using Final_Project1.DTOs;
using Final_Project1.Services;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace Final_Project1.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class EmployeeController : ControllerBase
    {
        private readonly IEmployeeService _employeeService;

        public EmployeeController(IEmployeeService employeeService)
        {
            _employeeService = employeeService;
        }
        [Authorize(Roles = "Admin")]
        [HttpPost("AddEmployee")]
        public async Task<IActionResult> AddEmployee(CreateEmployeeDto dto)
        {
            await _employeeService.AddEmployee(dto);
            return Ok("Employee Added Successfully");
        }

        [HttpGet("GetAllEmployee")]
        public async Task<IActionResult> GetAllEmployee(
            string? search, int? departmentId, string? sortBy, bool desc = false, int page = 1, int pageSize = 10)
        {
            return Ok(await _employeeService.GetAllEmployee(search, departmentId, sortBy, desc, page, pageSize));
        }

        [Authorize]
        [HttpGet("GetEmployeeById/{id}")]
        public async Task<IActionResult> GetEmployeeById(int id)
        {
            return Ok(await _employeeService.GetEmployeeById(id));
        }

        [HttpPut("Update")]
        [Authorize(Roles = "Admin")]
        public async Task<IActionResult> UpdateEmployee(UpdateEmployeeDto dto)
        {
            await _employeeService.UpdateEmployee(dto);
            return Ok("Employee Successfully Updated");
        }

        [HttpDelete("Delete/{id}")]
        [Authorize(Roles = "Admin")]
        public async Task<IActionResult> DeleteEmployee(int id)
        {
            await _employeeService.DeleteEmployee(id);
            return Ok("Employee Successfully Deleted");
        }
    }
}