using System.ComponentModel.DataAnnotations;

namespace DbContext_Project.Models;

public class LeaveType : BaseEntity
{
    [Required, MaxLength(100)]
    public string Name { get; set; } = null!;

    [Range(0, 365)]
    public int DaysPerYear { get; set; }

    public ICollection<LeaveRequest> LeaveRequests { get; set; } = new List<LeaveRequest>();
}