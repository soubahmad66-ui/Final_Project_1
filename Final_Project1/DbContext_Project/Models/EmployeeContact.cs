using System.ComponentModel.DataAnnotations;

namespace DbContext_Project.Models;

public class EmployeeContact : BaseEntity
{
    [Required, MaxLength(20), Phone]
    public string Phone { get; set; } = null!;

    [MaxLength(150), EmailAddress]
    public string? Email { get; set; }

    [MaxLength(300)]
    public string? Address { get; set; }

    public int EmployeeId { get; set; }

    public Employee Employee { get; set; } = null!;
}