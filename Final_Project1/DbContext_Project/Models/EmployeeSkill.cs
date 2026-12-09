using System.ComponentModel.DataAnnotations;
using Microsoft.EntityFrameworkCore;

namespace DbContext_Project.Models;

[Index(nameof(EmployeeId), nameof(SkillId), IsUnique = true)]
public class EmployeeSkill : BaseEntity
{
    public int EmployeeId { get; set; }

    public Employee Employee { get; set; } = null!;

    public int SkillId { get; set; }

    public Skill Skill { get; set; } = null!;

    // 1 (beginner) to 5 (expert)
    [Range(1, 5)]
    public int Level { get; set; } = 1;
}