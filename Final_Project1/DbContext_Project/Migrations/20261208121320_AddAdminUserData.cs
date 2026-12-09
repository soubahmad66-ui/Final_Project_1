using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace DbContext_Project.Migrations
{
    /// <inheritdoc />
    public partial class AddAdminUserData : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.InsertData(
                table: "AppUsers",
                columns: new[] { "Id", "CreatedAt", "EmployeeId", "IsActive", "IsDeleted", "PasswordHash", "Role", "UpdatedAt", "Username" },
                values: new object[] { 1, new DateTime(2026, 1, 1, 0, 0, 0, 0, DateTimeKind.Unspecified), 1, true, false, "SFJTeXN0ZW1TZWVkU2FsdA==.u3KHP1dQtaRGjGBqnXpXfiCxXVi3OZZ5m9f0lLzrHn0=", "Admin", null, "admin" });
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DeleteData(
                table: "AppUsers",
                keyColumn: "Id",
                keyValue: 1);
        }
    }
}
