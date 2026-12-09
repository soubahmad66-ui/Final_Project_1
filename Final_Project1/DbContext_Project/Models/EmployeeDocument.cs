using System.ComponentModel.DataAnnotations;

namespace DbContext_Project.Models;

public class EmployeeDocument : BaseEntity
{
    [Required, MaxLength(150)]
    public string Title { get; set; } = null!;

    [Required, MaxLength(500)]
    public string FilePath { get; set; } = null!;

    public DateTime? ExpiryDate { get; set; }

    public int EmployeeId { get; set; }

    public Employee Employee { get; set; } = null!;
}