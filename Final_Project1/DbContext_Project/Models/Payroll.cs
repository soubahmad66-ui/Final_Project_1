using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace DbContext_Project.Models;

public class Payroll : BaseEntity
{
    [Range(1, 12)]
    public int Month { get; set; }

    [Range(2000, 2100)]
    public int Year { get; set; }

    [Column(TypeName = "decimal(18,2)"), Range(typeof(decimal), "0", "10000000")]
    public decimal GrossSalary { get; set; }

    [Column(TypeName = "decimal(18,2)"), Range(typeof(decimal), "0", "10000000")]
    public decimal Deductions { get; set; }

    [Column(TypeName = "decimal(18,2)"), Range(typeof(decimal), "0", "10000000")]
    public decimal NetSalary { get; set; }

    public int EmployeeId { get; set; }

    public Employee Employee { get; set; } = null!;
}