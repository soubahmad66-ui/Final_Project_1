using System.ComponentModel.DataAnnotations;

namespace Final_Project1
{
    public class RegisterRequest
    {
        [Required]
        public string UserName { get; set; } = string.Empty;

        [Required]
        [MinLength(6)]
        public string Password { get; set; } = string.Empty;

        [Range(1, int.MaxValue)]
        public int EmployeeId { get; set; }
    }
}