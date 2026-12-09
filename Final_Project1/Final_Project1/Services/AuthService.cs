using System.Security.Cryptography;
using DbContext_Project.Interfaces;
using DbContext_Project.Models;

namespace Final_Project1.Services
{
    public class AuthService : IAuthService
    {
        private readonly IAppUserRepository _userRepository;
        private readonly IEmployeeRepository _employeeRepository;
        private readonly ITokenService _tokenService;
        private readonly JwtSettings _jwtSettings;

        public AuthService(IAppUserRepository userRepository,
                           IEmployeeRepository employeeRepository,
                           ITokenService tokenService,
                           JwtSettings jwtSettings)
        {
            _userRepository = userRepository;
            _employeeRepository = employeeRepository;
            _tokenService = tokenService;
            _jwtSettings = jwtSettings;
        }

        public async Task Register(RegisterRequest request)
        {
            if (await _employeeRepository.GetById(request.EmployeeId) == null)
                throw new KeyNotFoundException("Employee Not Found");

            if (await _userRepository.GetByUsername(request.UserName) != null)
                throw new InvalidOperationException("Username Already Exists");

            if (await _userRepository.GetByEmployeeId(request.EmployeeId) != null)
                throw new InvalidOperationException("This Employee Already Has An Account");

            var user = new AppUser
            {
                Username = request.UserName,
                PasswordHash = HashPassword(request.Password),
                Role = "Employee",
                EmployeeId = request.EmployeeId
            };

            await _userRepository.Add(user);
        }

        public async Task<LoginResponse?> Login(LoginRequest request)
        {
            var user = await _userRepository.GetByUsername(request.UserName);

            if (user == null || !user.IsActive || !VerifyPassword(request.Password, user.PasswordHash))
                return null;

            var token = _tokenService.GenerateToken(user.Username, request.Password, user.Role);

            return new LoginResponse
            {
                AccessToken = token,
                TokenType = "Bearer",
                ExpiresAt = DateTime.UtcNow.AddMinutes(_jwtSettings.ExpirationMinutes)
            };
        }

        private static string HashPassword(string password)
        {
            var salt = RandomNumberGenerator.GetBytes(16);
            var hash = Rfc2898DeriveBytes.Pbkdf2(password, salt, 100000, HashAlgorithmName.SHA256, 32);
            return Convert.ToBase64String(salt) + "." + Convert.ToBase64String(hash);
        }

        private static bool VerifyPassword(string password, string stored)
        {
            var parts = stored.Split('.');
            if (parts.Length != 2) return false;

            var salt = Convert.FromBase64String(parts[0]);
            var expected = Convert.FromBase64String(parts[1]);
            var actual = Rfc2898DeriveBytes.Pbkdf2(password, salt, 100000, HashAlgorithmName.SHA256, 32);

            return CryptographicOperations.FixedTimeEquals(actual, expected);
        }
    }
}