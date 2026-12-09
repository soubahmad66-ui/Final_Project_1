using System.Diagnostics;
using DbContext_Project.Models;

namespace Final_Project1.Middleware
{
    public class ExceptionHandlingMiddleware
    {
        private readonly RequestDelegate _next;
        private readonly ILogger<ExceptionHandlingMiddleware> _logger;

        public ExceptionHandlingMiddleware(RequestDelegate next, ILogger<ExceptionHandlingMiddleware> logger)
        {
            _next = next;
            _logger = logger;
        }

        public async Task Invoke(HttpContext context)
        {
            var stopwatch = Stopwatch.StartNew();

            try
            {
                await _next(context);

                if (!context.Response.HasStarted
                    && context.Response.StatusCode >= 400
                    && context.Response.ContentLength == null
                    && string.IsNullOrEmpty(context.Response.ContentType))
                {
                    var code = context.Response.StatusCode;
                    var message = code switch
                    {
                        400 => "Bad Request",
                        401 => "Unauthorized: token is missing or invalid",
                        403 => "Forbidden: you do not have permission",
                        404 => "Not Found: check the URL",
                        405 => "Method Not Allowed",
                        _ => "Request Failed"
                    };

                    context.Response.ContentType = "application/json";
                    await context.Response.WriteAsJsonAsync(new ErrorResponse
                    {
                        Message = message,
                        StatusCode = code
                    });
                }
            }
            catch (KeyNotFoundException ex)
            {
                _logger.LogWarning("Not Found: {Message}", ex.Message);

                context.Response.StatusCode = 404;
                context.Response.ContentType = "application/json";
                await context.Response.WriteAsJsonAsync(new ErrorResponse
                {
                    Message = ex.Message,
                    StatusCode = 404
                });
            }
            catch (InvalidOperationException ex)
            {
                _logger.LogWarning("Bad Request: {Message}", ex.Message);

                context.Response.StatusCode = 400;
                context.Response.ContentType = "application/json";
                await context.Response.WriteAsJsonAsync(new ErrorResponse
                {
                    Message = ex.Message,
                    StatusCode = 400
                });
            }
            catch (Exception ex)
            {
                _logger.LogError(ex, "Unhandled exception on {Method} {Path}",
                    context.Request.Method, context.Request.Path);

                context.Response.StatusCode = 500;
                context.Response.ContentType = "application/json";
                await context.Response.WriteAsJsonAsync(new ErrorResponse
                {
                    Message = "Internal Server Error",
                    StatusCode = 500
                });
            }
            finally
            {
                stopwatch.Stop();
                _logger.LogInformation("{Method} {Path} responded {StatusCode} in {Elapsed} ms",
                    context.Request.Method,
                    context.Request.Path,
                    context.Response.StatusCode,
                    stopwatch.ElapsedMilliseconds);
            }
        }
    }
}