using System.ComponentModel.DataAnnotations;

namespace DbContext_Project.Models;

public class LeaveRequest : BaseEntity
{
    public DateTime StartDate { get; set; }

    public DateTime EndDate { get; set; }

    [MaxLength(500)]
    public string? Reason { get; set; }

    [Required, MaxLength(20)]
    public string Status { get; set; } = "Pending";

    public int EmployeeId { get; set; }

    public Employee Employee { get; set; } = null!;

    public int LeaveTypeId { get; set; }

    public LeaveType LeaveType { get; set; } = null!;
}