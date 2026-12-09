using System.ComponentModel.DataAnnotations;

namespace DbContext_Project.Models;

public class Employee : BaseEntity
{
    [Required, MaxLength(150)]
    public string FullName { get; set; } = null!;

    public DateTime HireDate { get; set; }

    public int DepartmentId { get; set; }

    public Department Department { get; set; } = null!;

    public int PositionId { get; set; }

    public Position Position { get; set; } = null!;

    // Self reference: the manager of this employee
    public int? ManagerId { get; set; }

    public Employee? Manager { get; set; }

    public ICollection<Employee> Subordinates { get; set; } = new List<Employee>();

    // One-to-One: login account
    public AppUser? User { get; set; }

    // One-to-Many
    public ICollection<EmployeeContact> Contacts { get; set; } = new List<EmployeeContact>();
    public ICollection<EmployeeDocument> Documents { get; set; } = new List<EmployeeDocument>();
    public ICollection<EmployeeContract> Contracts { get; set; } = new List<EmployeeContract>();
    public ICollection<Attendance> Attendances { get; set; } = new List<Attendance>();
    public ICollection<LeaveRequest> LeaveRequests { get; set; } = new List<LeaveRequest>();
    public ICollection<SalaryStructure> SalaryStructures { get; set; } = new List<SalaryStructure>();
    public ICollection<Payroll> Payrolls { get; set; } = new List<Payroll>();
    public ICollection<Allowance> Allowances { get; set; } = new List<Allowance>();
    public ICollection<Deduction> Deductions { get; set; } = new List<Deduction>();
    public ICollection<PerformanceReview> Reviews { get; set; } = new List<PerformanceReview>();

    // Many-to-Many (through EmployeeSkill)
    public ICollection<EmployeeSkill> EmployeeSkills { get; set; } = new List<EmployeeSkill>();
}