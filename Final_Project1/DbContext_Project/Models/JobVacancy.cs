using System.ComponentModel.DataAnnotations;

namespace DbContext_Project.Models;

public class JobVacancy : BaseEntity
{
    [Required, MaxLength(150)]
    public string Title { get; set; } = null!;

    [MaxLength(2000)]
    public string? Description { get; set; }

    public DateTime OpenDate { get; set; } = DateTime.UtcNow;

    public bool IsOpen { get; set; } = true;

    public int DepartmentId { get; set; }

    public Department Department { get; set; } = null!;

    public ICollection<Applicant> Applicants { get; set; } = new List<Applicant>();
}