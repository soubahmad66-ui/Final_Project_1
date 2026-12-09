using System.ComponentModel.DataAnnotations;

namespace Final_Project1.DTOs
{
    public class CreateEmployeeDto
    {
        [Required]
        public string FullName { get; set; } = string.Empty;

        public DateTime HireDate { get; set; }

        [Range(1, int.MaxValue)]
        public int DepartmentId { get; set; }

        [Range(1, int.MaxValue)]
        public int PositionId { get; set; }

        public int? ManagerId { get; set; }
    }
}