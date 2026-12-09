using System.ComponentModel.DataAnnotations;

namespace DbContext_Project.Models;

public class PerformanceReview : BaseEntity
{
    public DateTime ReviewDate { get; set; }

    [Range(1, 10)]
    public int Score { get; set; }

    [MaxLength(1000)]
    public string? Comments { get; set; }

    public int EmployeeId { get; set; }

    public Employee Employee { get; set; } = null!;

    // The employee who wrote the review
    public int ReviewerId { get; set; }

    public Employee Reviewer { get; set; } = null!;
}