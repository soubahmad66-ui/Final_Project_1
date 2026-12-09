using System.ComponentModel.DataAnnotations;

namespace DbContext_Project.Models;

public class Department : BaseEntity
{
    [Required, MaxLength(100)]
    public string Name { get; set; } = null!;

    public int BranchId { get; set; }

    public Branch Branch { get; set; } = null!;

    public ICollection<Employee> Employees { get; set; } = new List<Employee>();

    public ICollection<JobVacancy> JobVacancies { get; set; } = new List<JobVacancy>();
}