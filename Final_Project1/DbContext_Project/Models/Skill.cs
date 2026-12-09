using System.ComponentModel.DataAnnotations;
using Microsoft.EntityFrameworkCore;

namespace DbContext_Project.Models;

[Index(nameof(Name), IsUnique = true)]
public class Skill : BaseEntity
{
    [Required, MaxLength(100)]
    public string Name { get; set; } = null!;

    [MaxLength(300)]
    public string? Description { get; set; }

    public ICollection<EmployeeSkill> EmployeeSkills { get; set; } = new List<EmployeeSkill>();
}