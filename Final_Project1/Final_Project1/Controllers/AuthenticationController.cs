using DbContext_Project.Models;
using Final_Project1.Services;
using Microsoft.AspNetCore.Mvc;

namespace Final_Project1.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class AuthenticationController : ControllerBase
    {
        private readonly IAuthService _authService;

        public AuthenticationController(IAuthService authService)
        {
            _authService = authService;
        }

        [HttpPost("register")]
        public async Task<IActionResult> Register([FromBody] RegisterRequest request)
        {
            await _authService.Register(request);
            return Ok("User Registered Successfully");
        }

        [HttpPost("login")]
        public async Task<IActionResult> Login([FromBody] LoginRequest request)
        {
            var response = await _authService.Login(request);

            if (response == null)
                return Unauthorized(new ErrorResponse
                {
                    StatusCode = 401,
                    Message = "Invalid Username Or Password"
                });

            return Ok(response);
        }
    }
}