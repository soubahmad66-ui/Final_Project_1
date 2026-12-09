using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace DbContext_Project.Models;

public class Applicant : BaseEntity
{
    [Required, MaxLength(150)]
    public string FullName { get; set; } = null!;

    [Required, MaxLength(150), EmailAddress]
    public string Email { get; set; } = null!;

    [MaxLength(20), Phone]
    public string? Phone { get; set; }

    [Required, MaxLength(30)]
    public string Status { get; set; } = "New";

    public int JobVacancyId { get; set; }

    [ForeignKey(nameof(JobVacancyId))]
    public JobVacancy JobVacancy { get; set; } = null!;
}