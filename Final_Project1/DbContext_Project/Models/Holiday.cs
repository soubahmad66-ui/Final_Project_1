using System.ComponentModel.DataAnnotations;

namespace DbContext_Project.Models;

public class Holiday : BaseEntity
{
    [Required, MaxLength(150)]
    public string Name { get; set; } = null!;

    public DateTime Date { get; set; }
}