using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace DbContext_Project.Models;

public class SalaryStructure : BaseEntity
{
    [Column(TypeName = "decimal(18,2)"), Range(typeof(decimal), "0", "10000000")]
    public decimal BasicSalary { get; set; }

    [Column(TypeName = "decimal(18,2)"), Range(typeof(decimal), "0", "10000000")]
    public decimal HousingAllowance { get; set; }

    [Column(TypeName = "decimal(18,2)"), Range(typeof(decimal), "0", "10000000")]
    public decimal TransportAllowance { get; set; }

    public int EmployeeId { get; set; }

    public Employee Employee { get; set; } = null!;
}