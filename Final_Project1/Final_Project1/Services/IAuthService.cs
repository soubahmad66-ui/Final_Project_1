namespace Final_Project1.Services
{
    public interface IAuthService
    {
        Task Register(RegisterRequest request);
        Task<LoginResponse?> Login(LoginRequest request);
    }
}