using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using Microsoft.EntityFrameworkCore;

namespace DbContext_Project.Models;

[Index(nameof(Username), IsUnique = true)]
public class AppUser : BaseEntity
{
    [Required, MaxLength(50)]
    public string Username { get; set; } = null!;

    [Required, MaxLength(500)]
    public string PasswordHash { get; set; } = null!;

    [Required, MaxLength(30)]
    public string Role { get; set; } = "Employee";

    public bool IsActive { get; set; } = true;
    [Required]
    public int EmployeeId { get; set; }

    public Employee Employee { get; set; } = null!;
}