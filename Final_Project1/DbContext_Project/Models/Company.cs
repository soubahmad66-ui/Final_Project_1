using System.ComponentModel.DataAnnotations;

namespace DbContext_Project.Models;

public class Company : BaseEntity
{
    [Required, MaxLength(150)]
    public string Name { get; set; } = null!;

    public ICollection<Branch> Branches { get; set; } = new List<Branch>();
}