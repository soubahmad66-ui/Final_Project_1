using DbContext_Project.Models;
using Microsoft.EntityFrameworkCore;

namespace DbContext_Project;

public class App_DbContext : DbContext
{
    public App_DbContext(DbContextOptions<App_DbContext> options) : base(options) { }

    public DbSet<Company> Companies { get; set; }
    public DbSet<Branch> Branches { get; set; }
    public DbSet<Department> Departments { get; set; }
    public DbSet<Position> Positions { get; set; }
    public DbSet<Employee> Employees { get; set; }
    public DbSet<EmployeeContact> EmployeeContacts { get; set; }
    public DbSet<EmployeeDocument> EmployeeDocuments { get; set; }
    public DbSet<EmployeeContract> Contracts { get; set; }
    public DbSet<Attendance> Attendances { get; set; }
    public DbSet<LeaveType> LeaveTypes { get; set; }
    public DbSet<LeaveRequest> LeaveRequests { get; set; }
    public DbSet<Holiday> Holidays { get; set; }
    public DbSet<SalaryStructure> SalaryStructures { get; set; }
    public DbSet<Payroll> Payrolls { get; set; }
    public DbSet<Allowance> Allowances { get; set; }
    public DbSet<Deduction> Deductions { get; set; }
    public DbSet<JobVacancy> JobVacancies { get; set; }
    public DbSet<Applicant> Applicants { get; set; }
    public DbSet<PerformanceReview> PerformanceReviews { get; set; }
    public DbSet<AppUser> AppUsers { get; set; }
    public DbSet<Skill> Skills { get; set; }
    public DbSet<EmployeeSkill> EmployeeSkills { get; set; }

    protected override void OnModelCreating(ModelBuilder b)
    {
        base.OnModelCreating(b);

        // Self reference: Employee -> Manager (no cascade delete)
        b.Entity<Employee>()
         .HasOne(e => e.Manager)
         .WithMany(e => e.Subordinates)
         .HasForeignKey(e => e.ManagerId)
         .OnDelete(DeleteBehavior.Restrict);

        // Two FKs to Employees: Reviewer must not cascade
        b.Entity<PerformanceReview>()
         .HasOne(r => r.Reviewer)
         .WithMany()
         .HasForeignKey(r => r.ReviewerId)
         .OnDelete(DeleteBehavior.Restrict);

        // One-to-One: Employee <-> AppUser
        b.Entity<AppUser>()
         .HasOne(u => u.Employee)
         .WithOne(e => e.User)
         .HasForeignKey<AppUser>(u => u.EmployeeId);

        // Many-to-Many: Employee <-> Skill through EmployeeSkill
        // (configured by the two One-to-Many relations of EmployeeSkill)

        // ---------------- Seed Data ----------------
        // تاريخ ثابت (مهم): لو استخدمنا DateTime.UtcNow رح تتغير الـ Migration كل مرة
        var seedDate = new DateTime(2026, 1, 1);

        b.Entity<AppUser>().HasData(
        new AppUser
        {
            Id = 1,
            Username = "admin",
            PasswordHash = "SFJTeXN0ZW1TZWVkU2FsdA==.u3KHP1dQtaRGjGBqnXpXfiCxXVi3OZZ5m9f0lLzrHn0=",
            Role = "Admin",
            IsActive = true,
            EmployeeId = 1,
            CreatedAt = seedDate
        }
        );
        b.Entity<Company>().HasData(
            new Company { Id = 1, Name = "Tech Solutions Co.", CreatedAt = seedDate }
        );

        b.Entity<Branch>().HasData(
            new Branch { Id = 1, Name = "Amman Branch", CompanyId = 1, CreatedAt = seedDate },
            new Branch { Id = 2, Name = "Irbid Branch", CompanyId = 1, CreatedAt = seedDate }
        );

        b.Entity<Department>().HasData(
            new Department { Id = 1, Name = "Human Resources", BranchId = 1, CreatedAt = seedDate },
            new Department { Id = 2, Name = "IT", BranchId = 1, CreatedAt = seedDate },
            new Department { Id = 3, Name = "Finance", BranchId = 2, CreatedAt = seedDate }
        );

        b.Entity<Position>().HasData(
            new Position { Id = 1, Title = "Manager", CreatedAt = seedDate },
            new Position { Id = 2, Title = "HR Specialist", CreatedAt = seedDate },
            new Position { Id = 3, Title = "Software Engineer", CreatedAt = seedDate },
            new Position { Id = 4, Title = "Accountant", CreatedAt = seedDate }
        );

        b.Entity<LeaveType>().HasData(
            new LeaveType { Id = 1, Name = "Annual Leave", DaysPerYear = 14, CreatedAt = seedDate },
            new LeaveType { Id = 2, Name = "Sick Leave", DaysPerYear = 10, CreatedAt = seedDate }
        );

        b.Entity<Employee>().HasData(
            new Employee { Id = 1, FullName = "Ahmad Hassan", HireDate = new DateTime(2020, 3, 1), DepartmentId = 1, PositionId = 1, ManagerId = null, CreatedAt = seedDate },
            new Employee { Id = 2, FullName = "Sara Ali", HireDate = new DateTime(2021, 5, 10), DepartmentId = 1, PositionId = 2, ManagerId = 1, CreatedAt = seedDate },
            new Employee { Id = 3, FullName = "Omar Khaled", HireDate = new DateTime(2022, 1, 15), DepartmentId = 2, PositionId = 3, ManagerId = 1, CreatedAt = seedDate },
            new Employee { Id = 4, FullName = "Lina Nasser", HireDate = new DateTime(2022, 9, 1), DepartmentId = 2, PositionId = 3, ManagerId = 1, CreatedAt = seedDate },
            new Employee { Id = 5, FullName = "Khaled Mansour", HireDate = new DateTime(2023, 2, 20), DepartmentId = 3, PositionId = 4, ManagerId = 1, CreatedAt = seedDate },
            new Employee { Id = 6, FullName = "Rana Saleh", HireDate = new DateTime(2024, 6, 5), DepartmentId = 3, PositionId = 4, ManagerId = 1, CreatedAt = seedDate }
        );
    }
}