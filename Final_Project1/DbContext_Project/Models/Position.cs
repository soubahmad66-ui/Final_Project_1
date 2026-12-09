using System.ComponentModel.DataAnnotations;

namespace DbContext_Project.Models;

public class Position : BaseEntity
{
    [Required, MaxLength(100)]
    public string Title { get; set; } = null!;

    public ICollection<Employee> Employees { get; set; } = new List<Employee>();
}