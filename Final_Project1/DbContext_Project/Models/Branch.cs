using System.ComponentModel.DataAnnotations;

namespace DbContext_Project.Models;

public class Branch : BaseEntity
{
    [Required, MaxLength(150)]
    public string Name { get; set; } = null!;

    public int CompanyId { get; set; }

    public Company Company { get; set; } = null!;

    public ICollection<Department> Departments { get; set; } = new List<Department>();
}