namespace Final_Project1
{
    public interface ITokenService
    {
        string GenerateToken(string userName, string password, string role);
    }
}
