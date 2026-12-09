using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace DbContext_Project.Models;

public class EmployeeContract : BaseEntity
{
    public DateTime StartDate { get; set; }

    public DateTime? EndDate { get; set; }

    [Column(TypeName = "decimal(18,2)"), Range(typeof(decimal), "0", "10000000")]
    public decimal BaseSalary { get; set; }

    public int EmployeeId { get; set; }

    public Employee Employee { get; set; } = null!;
}