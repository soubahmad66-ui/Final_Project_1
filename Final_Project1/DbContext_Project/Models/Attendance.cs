using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace DbContext_Project.Models;

public class Attendance : BaseEntity
{
    public DateTime Date { get; set; }

    public TimeSpan CheckIn { get; set; }

    public TimeSpan? CheckOut { get; set; }
    public int EmployeeId { get; set; }

    public Employee Employee { get; set; } = null!;
}