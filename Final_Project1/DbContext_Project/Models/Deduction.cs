using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace DbContext_Project.Models;

public class Deduction : BaseEntity
{
    [Required, MaxLength(100)]
    public string Name { get; set; } = null!;

    [Column(TypeName = "decimal(18,2)"), Range(typeof(decimal), "0", "10000000")]
    public decimal Amount { get; set; }

    public int EmployeeId { get; set; }

    public Employee Employee { get; set; } = null!;
}