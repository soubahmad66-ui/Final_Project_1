IF OBJECT_ID(N'[__EFMigrationsHistory]') IS NULL
BEGIN
    CREATE TABLE [__EFMigrationsHistory] (
        [MigrationId] nvarchar(150) NOT NULL,
        [ProductVersion] nvarchar(32) NOT NULL,
        CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY ([MigrationId])
    );
END;
GO

BEGIN TRANSACTION;
CREATE TABLE [Companies] (
    [Id] int NOT NULL IDENTITY,
    [Name] nvarchar(max) NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    [UpdatedAt] datetime2 NULL,
    [IsDeleted] bit NOT NULL,
    CONSTRAINT [PK_Companies] PRIMARY KEY ([Id])
);

CREATE TABLE [Holidays] (
    [Id] int NOT NULL IDENTITY,
    [Name] nvarchar(max) NOT NULL,
    [Date] datetime2 NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    [UpdatedAt] datetime2 NULL,
    [IsDeleted] bit NOT NULL,
    CONSTRAINT [PK_Holidays] PRIMARY KEY ([Id])
);

CREATE TABLE [LeaveTypes] (
    [Id] int NOT NULL IDENTITY,
    [Name] nvarchar(max) NOT NULL,
    [DaysPerYear] int NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    [UpdatedAt] datetime2 NULL,
    [IsDeleted] bit NOT NULL,
    CONSTRAINT [PK_LeaveTypes] PRIMARY KEY ([Id])
);

CREATE TABLE [Positions] (
    [Id] int NOT NULL IDENTITY,
    [Title] nvarchar(max) NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    [UpdatedAt] datetime2 NULL,
    [IsDeleted] bit NOT NULL,
    CONSTRAINT [PK_Positions] PRIMARY KEY ([Id])
);

CREATE TABLE [Branches] (
    [Id] int NOT NULL IDENTITY,
    [Name] nvarchar(max) NOT NULL,
    [CompanyId] int NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    [UpdatedAt] datetime2 NULL,
    [IsDeleted] bit NOT NULL,
    CONSTRAINT [PK_Branches] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_Branches_Companies_CompanyId] FOREIGN KEY ([CompanyId]) REFERENCES [Companies] ([Id]) ON DELETE CASCADE
);

CREATE TABLE [Departments] (
    [Id] int NOT NULL IDENTITY,
    [Name] nvarchar(max) NOT NULL,
    [BranchId] int NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    [UpdatedAt] datetime2 NULL,
    [IsDeleted] bit NOT NULL,
    CONSTRAINT [PK_Departments] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_Departments_Branches_BranchId] FOREIGN KEY ([BranchId]) REFERENCES [Branches] ([Id]) ON DELETE CASCADE
);

CREATE TABLE [Employees] (
    [Id] int NOT NULL IDENTITY,
    [FullName] nvarchar(max) NOT NULL,
    [HireDate] datetime2 NOT NULL,
    [DepartmentId] int NOT NULL,
    [PositionId] int NOT NULL,
    [ManagerId] int NULL,
    [CreatedAt] datetime2 NOT NULL,
    [UpdatedAt] datetime2 NULL,
    [IsDeleted] bit NOT NULL,
    CONSTRAINT [PK_Employees] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_Employees_Departments_DepartmentId] FOREIGN KEY ([DepartmentId]) REFERENCES [Departments] ([Id]) ON DELETE CASCADE,
    CONSTRAINT [FK_Employees_Employees_ManagerId] FOREIGN KEY ([ManagerId]) REFERENCES [Employees] ([Id]) ON DELETE NO ACTION,
    CONSTRAINT [FK_Employees_Positions_PositionId] FOREIGN KEY ([PositionId]) REFERENCES [Positions] ([Id]) ON DELETE CASCADE
);

CREATE TABLE [JobVacancies] (
    [Id] int NOT NULL IDENTITY,
    [Title] nvarchar(max) NOT NULL,
    [Description] nvarchar(max) NULL,
    [OpenDate] datetime2 NOT NULL,
    [IsOpen] bit NOT NULL,
    [DepartmentId] int NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    [UpdatedAt] datetime2 NULL,
    [IsDeleted] bit NOT NULL,
    CONSTRAINT [PK_JobVacancies] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_JobVacancies_Departments_DepartmentId] FOREIGN KEY ([DepartmentId]) REFERENCES [Departments] ([Id]) ON DELETE CASCADE
);

CREATE TABLE [Allowances] (
    [Id] int NOT NULL IDENTITY,
    [Name] nvarchar(max) NOT NULL,
    [Amount] decimal(18,2) NOT NULL,
    [EmployeeId] int NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    [UpdatedAt] datetime2 NULL,
    [IsDeleted] bit NOT NULL,
    CONSTRAINT [PK_Allowances] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_Allowances_Employees_EmployeeId] FOREIGN KEY ([EmployeeId]) REFERENCES [Employees] ([Id]) ON DELETE CASCADE
);

CREATE TABLE [Attendances] (
    [Id] int NOT NULL IDENTITY,
    [Date] datetime2 NOT NULL,
    [CheckIn] time NOT NULL,
    [CheckOut] time NULL,
    [EmployeeId] int NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    [UpdatedAt] datetime2 NULL,
    [IsDeleted] bit NOT NULL,
    CONSTRAINT [PK_Attendances] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_Attendances_Employees_EmployeeId] FOREIGN KEY ([EmployeeId]) REFERENCES [Employees] ([Id]) ON DELETE CASCADE
);

CREATE TABLE [Contracts] (
    [Id] int NOT NULL IDENTITY,
    [StartDate] datetime2 NOT NULL,
    [EndDate] datetime2 NULL,
    [BaseSalary] decimal(18,2) NOT NULL,
    [EmployeeId] int NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    [UpdatedAt] datetime2 NULL,
    [IsDeleted] bit NOT NULL,
    CONSTRAINT [PK_Contracts] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_Contracts_Employees_EmployeeId] FOREIGN KEY ([EmployeeId]) REFERENCES [Employees] ([Id]) ON DELETE CASCADE
);

CREATE TABLE [Deductions] (
    [Id] int NOT NULL IDENTITY,
    [Name] nvarchar(max) NOT NULL,
    [Amount] decimal(18,2) NOT NULL,
    [EmployeeId] int NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    [UpdatedAt] datetime2 NULL,
    [IsDeleted] bit NOT NULL,
    CONSTRAINT [PK_Deductions] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_Deductions_Employees_EmployeeId] FOREIGN KEY ([EmployeeId]) REFERENCES [Employees] ([Id]) ON DELETE CASCADE
);

CREATE TABLE [EmployeeContacts] (
    [Id] int NOT NULL IDENTITY,
    [Phone] nvarchar(max) NOT NULL,
    [Email] nvarchar(max) NULL,
    [Address] nvarchar(max) NULL,
    [EmployeeId] int NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    [UpdatedAt] datetime2 NULL,
    [IsDeleted] bit NOT NULL,
    CONSTRAINT [PK_EmployeeContacts] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_EmployeeContacts_Employees_EmployeeId] FOREIGN KEY ([EmployeeId]) REFERENCES [Employees] ([Id]) ON DELETE CASCADE
);

CREATE TABLE [EmployeeDocuments] (
    [Id] int NOT NULL IDENTITY,
    [Title] nvarchar(max) NOT NULL,
    [FilePath] nvarchar(max) NOT NULL,
    [ExpiryDate] datetime2 NULL,
    [EmployeeId] int NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    [UpdatedAt] datetime2 NULL,
    [IsDeleted] bit NOT NULL,
    CONSTRAINT [PK_EmployeeDocuments] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_EmployeeDocuments_Employees_EmployeeId] FOREIGN KEY ([EmployeeId]) REFERENCES [Employees] ([Id]) ON DELETE CASCADE
);

CREATE TABLE [LeaveRequests] (
    [Id] int NOT NULL IDENTITY,
    [StartDate] datetime2 NOT NULL,
    [EndDate] datetime2 NOT NULL,
    [Reason] nvarchar(max) NULL,
    [Status] nvarchar(max) NOT NULL,
    [EmployeeId] int NOT NULL,
    [LeaveTypeId] int NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    [UpdatedAt] datetime2 NULL,
    [IsDeleted] bit NOT NULL,
    CONSTRAINT [PK_LeaveRequests] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_LeaveRequests_Employees_EmployeeId] FOREIGN KEY ([EmployeeId]) REFERENCES [Employees] ([Id]) ON DELETE CASCADE,
    CONSTRAINT [FK_LeaveRequests_LeaveTypes_LeaveTypeId] FOREIGN KEY ([LeaveTypeId]) REFERENCES [LeaveTypes] ([Id]) ON DELETE CASCADE
);

CREATE TABLE [Payrolls] (
    [Id] int NOT NULL IDENTITY,
    [Month] int NOT NULL,
    [Year] int NOT NULL,
    [GrossSalary] decimal(18,2) NOT NULL,
    [Deductions] decimal(18,2) NOT NULL,
    [NetSalary] decimal(18,2) NOT NULL,
    [EmployeeId] int NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    [UpdatedAt] datetime2 NULL,
    [IsDeleted] bit NOT NULL,
    CONSTRAINT [PK_Payrolls] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_Payrolls_Employees_EmployeeId] FOREIGN KEY ([EmployeeId]) REFERENCES [Employees] ([Id]) ON DELETE CASCADE
);

CREATE TABLE [PerformanceReviews] (
    [Id] int NOT NULL IDENTITY,
    [ReviewDate] datetime2 NOT NULL,
    [Score] int NOT NULL,
    [Comments] nvarchar(max) NULL,
    [EmployeeId] int NOT NULL,
    [ReviewerId] int NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    [UpdatedAt] datetime2 NULL,
    [IsDeleted] bit NOT NULL,
    CONSTRAINT [PK_PerformanceReviews] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_PerformanceReviews_Employees_EmployeeId] FOREIGN KEY ([EmployeeId]) REFERENCES [Employees] ([Id]) ON DELETE CASCADE,
    CONSTRAINT [FK_PerformanceReviews_Employees_ReviewerId] FOREIGN KEY ([ReviewerId]) REFERENCES [Employees] ([Id]) ON DELETE NO ACTION
);

CREATE TABLE [SalaryStructures] (
    [Id] int NOT NULL IDENTITY,
    [BasicSalary] decimal(18,2) NOT NULL,
    [HousingAllowance] decimal(18,2) NOT NULL,
    [TransportAllowance] decimal(18,2) NOT NULL,
    [EmployeeId] int NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    [UpdatedAt] datetime2 NULL,
    [IsDeleted] bit NOT NULL,
    CONSTRAINT [PK_SalaryStructures] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_SalaryStructures_Employees_EmployeeId] FOREIGN KEY ([EmployeeId]) REFERENCES [Employees] ([Id]) ON DELETE CASCADE
);

CREATE TABLE [Applicants] (
    [Id] int NOT NULL IDENTITY,
    [FullName] nvarchar(max) NOT NULL,
    [Email] nvarchar(max) NOT NULL,
    [Phone] nvarchar(max) NULL,
    [Status] nvarchar(max) NOT NULL,
    [JobVacancyId] int NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    [UpdatedAt] datetime2 NULL,
    [IsDeleted] bit NOT NULL,
    CONSTRAINT [PK_Applicants] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_Applicants_JobVacancies_JobVacancyId] FOREIGN KEY ([JobVacancyId]) REFERENCES [JobVacancies] ([Id]) ON DELETE CASCADE
);

CREATE INDEX [IX_Allowances_EmployeeId] ON [Allowances] ([EmployeeId]);

CREATE INDEX [IX_Applicants_JobVacancyId] ON [Applicants] ([JobVacancyId]);

CREATE INDEX [IX_Attendances_EmployeeId] ON [Attendances] ([EmployeeId]);

CREATE INDEX [IX_Branches_CompanyId] ON [Branches] ([CompanyId]);

CREATE INDEX [IX_Contracts_EmployeeId] ON [Contracts] ([EmployeeId]);

CREATE INDEX [IX_Deductions_EmployeeId] ON [Deductions] ([EmployeeId]);

CREATE INDEX [IX_Departments_BranchId] ON [Departments] ([BranchId]);

CREATE INDEX [IX_EmployeeContacts_EmployeeId] ON [EmployeeContacts] ([EmployeeId]);

CREATE INDEX [IX_EmployeeDocuments_EmployeeId] ON [EmployeeDocuments] ([EmployeeId]);

CREATE INDEX [IX_Employees_DepartmentId] ON [Employees] ([DepartmentId]);

CREATE INDEX [IX_Employees_ManagerId] ON [Employees] ([ManagerId]);

CREATE INDEX [IX_Employees_PositionId] ON [Employees] ([PositionId]);

CREATE INDEX [IX_JobVacancies_DepartmentId] ON [JobVacancies] ([DepartmentId]);

CREATE INDEX [IX_LeaveRequests_EmployeeId] ON [LeaveRequests] ([EmployeeId]);

CREATE INDEX [IX_LeaveRequests_LeaveTypeId] ON [LeaveRequests] ([LeaveTypeId]);

CREATE INDEX [IX_Payrolls_EmployeeId] ON [Payrolls] ([EmployeeId]);

CREATE INDEX [IX_PerformanceReviews_EmployeeId] ON [PerformanceReviews] ([EmployeeId]);

CREATE INDEX [IX_PerformanceReviews_ReviewerId] ON [PerformanceReviews] ([ReviewerId]);

CREATE INDEX [IX_SalaryStructures_EmployeeId] ON [SalaryStructures] ([EmployeeId]);

INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
VALUES (N'20261129185834_Init', N'10.0.14');

COMMIT;
GO

BEGIN TRANSACTION;
DECLARE @var nvarchar(max);
SELECT @var = QUOTENAME([d].[name])
FROM [sys].[default_constraints] [d]
INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Positions]') AND [c].[name] = N'Title');
IF @var IS NOT NULL EXEC(N'ALTER TABLE [Positions] DROP CONSTRAINT ' + @var + ';');
ALTER TABLE [Positions] ALTER COLUMN [Title] nvarchar(100) NOT NULL;

DECLARE @var1 nvarchar(max);
SELECT @var1 = QUOTENAME([d].[name])
FROM [sys].[default_constraints] [d]
INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
WHERE ([d].[parent_object_id] = OBJECT_ID(N'[PerformanceReviews]') AND [c].[name] = N'Comments');
IF @var1 IS NOT NULL EXEC(N'ALTER TABLE [PerformanceReviews] DROP CONSTRAINT ' + @var1 + ';');
ALTER TABLE [PerformanceReviews] ALTER COLUMN [Comments] nvarchar(1000) NULL;

DECLARE @var2 nvarchar(max);
SELECT @var2 = QUOTENAME([d].[name])
FROM [sys].[default_constraints] [d]
INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
WHERE ([d].[parent_object_id] = OBJECT_ID(N'[LeaveTypes]') AND [c].[name] = N'Name');
IF @var2 IS NOT NULL EXEC(N'ALTER TABLE [LeaveTypes] DROP CONSTRAINT ' + @var2 + ';');
ALTER TABLE [LeaveTypes] ALTER COLUMN [Name] nvarchar(100) NOT NULL;

DECLARE @var3 nvarchar(max);
SELECT @var3 = QUOTENAME([d].[name])
FROM [sys].[default_constraints] [d]
INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
WHERE ([d].[parent_object_id] = OBJECT_ID(N'[LeaveRequests]') AND [c].[name] = N'Status');
IF @var3 IS NOT NULL EXEC(N'ALTER TABLE [LeaveRequests] DROP CONSTRAINT ' + @var3 + ';');
ALTER TABLE [LeaveRequests] ALTER COLUMN [Status] nvarchar(20) NOT NULL;

DECLARE @var4 nvarchar(max);
SELECT @var4 = QUOTENAME([d].[name])
FROM [sys].[default_constraints] [d]
INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
WHERE ([d].[parent_object_id] = OBJECT_ID(N'[LeaveRequests]') AND [c].[name] = N'Reason');
IF @var4 IS NOT NULL EXEC(N'ALTER TABLE [LeaveRequests] DROP CONSTRAINT ' + @var4 + ';');
ALTER TABLE [LeaveRequests] ALTER COLUMN [Reason] nvarchar(500) NULL;

DECLARE @var5 nvarchar(max);
SELECT @var5 = QUOTENAME([d].[name])
FROM [sys].[default_constraints] [d]
INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
WHERE ([d].[parent_object_id] = OBJECT_ID(N'[JobVacancies]') AND [c].[name] = N'Title');
IF @var5 IS NOT NULL EXEC(N'ALTER TABLE [JobVacancies] DROP CONSTRAINT ' + @var5 + ';');
ALTER TABLE [JobVacancies] ALTER COLUMN [Title] nvarchar(150) NOT NULL;

DECLARE @var6 nvarchar(max);
SELECT @var6 = QUOTENAME([d].[name])
FROM [sys].[default_constraints] [d]
INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
WHERE ([d].[parent_object_id] = OBJECT_ID(N'[JobVacancies]') AND [c].[name] = N'Description');
IF @var6 IS NOT NULL EXEC(N'ALTER TABLE [JobVacancies] DROP CONSTRAINT ' + @var6 + ';');
ALTER TABLE [JobVacancies] ALTER COLUMN [Description] nvarchar(2000) NULL;

DECLARE @var7 nvarchar(max);
SELECT @var7 = QUOTENAME([d].[name])
FROM [sys].[default_constraints] [d]
INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Holidays]') AND [c].[name] = N'Name');
IF @var7 IS NOT NULL EXEC(N'ALTER TABLE [Holidays] DROP CONSTRAINT ' + @var7 + ';');
ALTER TABLE [Holidays] ALTER COLUMN [Name] nvarchar(150) NOT NULL;

DECLARE @var8 nvarchar(max);
SELECT @var8 = QUOTENAME([d].[name])
FROM [sys].[default_constraints] [d]
INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Employees]') AND [c].[name] = N'FullName');
IF @var8 IS NOT NULL EXEC(N'ALTER TABLE [Employees] DROP CONSTRAINT ' + @var8 + ';');
ALTER TABLE [Employees] ALTER COLUMN [FullName] nvarchar(150) NOT NULL;

DECLARE @var9 nvarchar(max);
SELECT @var9 = QUOTENAME([d].[name])
FROM [sys].[default_constraints] [d]
INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
WHERE ([d].[parent_object_id] = OBJECT_ID(N'[EmployeeDocuments]') AND [c].[name] = N'Title');
IF @var9 IS NOT NULL EXEC(N'ALTER TABLE [EmployeeDocuments] DROP CONSTRAINT ' + @var9 + ';');
ALTER TABLE [EmployeeDocuments] ALTER COLUMN [Title] nvarchar(150) NOT NULL;

DECLARE @var10 nvarchar(max);
SELECT @var10 = QUOTENAME([d].[name])
FROM [sys].[default_constraints] [d]
INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
WHERE ([d].[parent_object_id] = OBJECT_ID(N'[EmployeeDocuments]') AND [c].[name] = N'FilePath');
IF @var10 IS NOT NULL EXEC(N'ALTER TABLE [EmployeeDocuments] DROP CONSTRAINT ' + @var10 + ';');
ALTER TABLE [EmployeeDocuments] ALTER COLUMN [FilePath] nvarchar(500) NOT NULL;

DECLARE @var11 nvarchar(max);
SELECT @var11 = QUOTENAME([d].[name])
FROM [sys].[default_constraints] [d]
INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
WHERE ([d].[parent_object_id] = OBJECT_ID(N'[EmployeeContacts]') AND [c].[name] = N'Phone');
IF @var11 IS NOT NULL EXEC(N'ALTER TABLE [EmployeeContacts] DROP CONSTRAINT ' + @var11 + ';');
ALTER TABLE [EmployeeContacts] ALTER COLUMN [Phone] nvarchar(20) NOT NULL;

DECLARE @var12 nvarchar(max);
SELECT @var12 = QUOTENAME([d].[name])
FROM [sys].[default_constraints] [d]
INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
WHERE ([d].[parent_object_id] = OBJECT_ID(N'[EmployeeContacts]') AND [c].[name] = N'Email');
IF @var12 IS NOT NULL EXEC(N'ALTER TABLE [EmployeeContacts] DROP CONSTRAINT ' + @var12 + ';');
ALTER TABLE [EmployeeContacts] ALTER COLUMN [Email] nvarchar(150) NULL;

DECLARE @var13 nvarchar(max);
SELECT @var13 = QUOTENAME([d].[name])
FROM [sys].[default_constraints] [d]
INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
WHERE ([d].[parent_object_id] = OBJECT_ID(N'[EmployeeContacts]') AND [c].[name] = N'Address');
IF @var13 IS NOT NULL EXEC(N'ALTER TABLE [EmployeeContacts] DROP CONSTRAINT ' + @var13 + ';');
ALTER TABLE [EmployeeContacts] ALTER COLUMN [Address] nvarchar(300) NULL;

DECLARE @var14 nvarchar(max);
SELECT @var14 = QUOTENAME([d].[name])
FROM [sys].[default_constraints] [d]
INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Departments]') AND [c].[name] = N'Name');
IF @var14 IS NOT NULL EXEC(N'ALTER TABLE [Departments] DROP CONSTRAINT ' + @var14 + ';');
ALTER TABLE [Departments] ALTER COLUMN [Name] nvarchar(100) NOT NULL;

DECLARE @var15 nvarchar(max);
SELECT @var15 = QUOTENAME([d].[name])
FROM [sys].[default_constraints] [d]
INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Deductions]') AND [c].[name] = N'Name');
IF @var15 IS NOT NULL EXEC(N'ALTER TABLE [Deductions] DROP CONSTRAINT ' + @var15 + ';');
ALTER TABLE [Deductions] ALTER COLUMN [Name] nvarchar(100) NOT NULL;

DECLARE @var16 nvarchar(max);
SELECT @var16 = QUOTENAME([d].[name])
FROM [sys].[default_constraints] [d]
INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Companies]') AND [c].[name] = N'Name');
IF @var16 IS NOT NULL EXEC(N'ALTER TABLE [Companies] DROP CONSTRAINT ' + @var16 + ';');
ALTER TABLE [Companies] ALTER COLUMN [Name] nvarchar(150) NOT NULL;

DECLARE @var17 nvarchar(max);
SELECT @var17 = QUOTENAME([d].[name])
FROM [sys].[default_constraints] [d]
INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Branches]') AND [c].[name] = N'Name');
IF @var17 IS NOT NULL EXEC(N'ALTER TABLE [Branches] DROP CONSTRAINT ' + @var17 + ';');
ALTER TABLE [Branches] ALTER COLUMN [Name] nvarchar(150) NOT NULL;

DECLARE @var18 nvarchar(max);
SELECT @var18 = QUOTENAME([d].[name])
FROM [sys].[default_constraints] [d]
INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Applicants]') AND [c].[name] = N'Status');
IF @var18 IS NOT NULL EXEC(N'ALTER TABLE [Applicants] DROP CONSTRAINT ' + @var18 + ';');
ALTER TABLE [Applicants] ALTER COLUMN [Status] nvarchar(30) NOT NULL;

DECLARE @var19 nvarchar(max);
SELECT @var19 = QUOTENAME([d].[name])
FROM [sys].[default_constraints] [d]
INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Applicants]') AND [c].[name] = N'Phone');
IF @var19 IS NOT NULL EXEC(N'ALTER TABLE [Applicants] DROP CONSTRAINT ' + @var19 + ';');
ALTER TABLE [Applicants] ALTER COLUMN [Phone] nvarchar(20) NULL;

DECLARE @var20 nvarchar(max);
SELECT @var20 = QUOTENAME([d].[name])
FROM [sys].[default_constraints] [d]
INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Applicants]') AND [c].[name] = N'FullName');
IF @var20 IS NOT NULL EXEC(N'ALTER TABLE [Applicants] DROP CONSTRAINT ' + @var20 + ';');
ALTER TABLE [Applicants] ALTER COLUMN [FullName] nvarchar(150) NOT NULL;

DECLARE @var21 nvarchar(max);
SELECT @var21 = QUOTENAME([d].[name])
FROM [sys].[default_constraints] [d]
INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Applicants]') AND [c].[name] = N'Email');
IF @var21 IS NOT NULL EXEC(N'ALTER TABLE [Applicants] DROP CONSTRAINT ' + @var21 + ';');
ALTER TABLE [Applicants] ALTER COLUMN [Email] nvarchar(150) NOT NULL;

DECLARE @var22 nvarchar(max);
SELECT @var22 = QUOTENAME([d].[name])
FROM [sys].[default_constraints] [d]
INNER JOIN [sys].[columns] [c] ON [d].[parent_column_id] = [c].[column_id] AND [d].[parent_object_id] = [c].[object_id]
WHERE ([d].[parent_object_id] = OBJECT_ID(N'[Allowances]') AND [c].[name] = N'Name');
IF @var22 IS NOT NULL EXEC(N'ALTER TABLE [Allowances] DROP CONSTRAINT ' + @var22 + ';');
ALTER TABLE [Allowances] ALTER COLUMN [Name] nvarchar(100) NOT NULL;

CREATE TABLE [AppUsers] (
    [Id] int NOT NULL IDENTITY,
    [Username] nvarchar(50) NOT NULL,
    [PasswordHash] nvarchar(500) NOT NULL,
    [Role] nvarchar(30) NOT NULL,
    [IsActive] bit NOT NULL,
    [EmployeeId] int NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    [UpdatedAt] datetime2 NULL,
    [IsDeleted] bit NOT NULL,
    CONSTRAINT [PK_AppUsers] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_AppUsers_Employees_EmployeeId] FOREIGN KEY ([EmployeeId]) REFERENCES [Employees] ([Id]) ON DELETE CASCADE
);

CREATE TABLE [Skills] (
    [Id] int NOT NULL IDENTITY,
    [Name] nvarchar(100) NOT NULL,
    [Description] nvarchar(300) NULL,
    [CreatedAt] datetime2 NOT NULL,
    [UpdatedAt] datetime2 NULL,
    [IsDeleted] bit NOT NULL,
    CONSTRAINT [PK_Skills] PRIMARY KEY ([Id])
);

CREATE TABLE [EmployeeSkills] (
    [Id] int NOT NULL IDENTITY,
    [EmployeeId] int NOT NULL,
    [SkillId] int NOT NULL,
    [Level] int NOT NULL,
    [CreatedAt] datetime2 NOT NULL,
    [UpdatedAt] datetime2 NULL,
    [IsDeleted] bit NOT NULL,
    CONSTRAINT [PK_EmployeeSkills] PRIMARY KEY ([Id]),
    CONSTRAINT [FK_EmployeeSkills_Employees_EmployeeId] FOREIGN KEY ([EmployeeId]) REFERENCES [Employees] ([Id]) ON DELETE CASCADE,
    CONSTRAINT [FK_EmployeeSkills_Skills_SkillId] FOREIGN KEY ([SkillId]) REFERENCES [Skills] ([Id]) ON DELETE CASCADE
);

CREATE UNIQUE INDEX [IX_AppUsers_EmployeeId] ON [AppUsers] ([EmployeeId]);

CREATE UNIQUE INDEX [IX_AppUsers_Username] ON [AppUsers] ([Username]);

CREATE UNIQUE INDEX [IX_EmployeeSkills_EmployeeId_SkillId] ON [EmployeeSkills] ([EmployeeId], [SkillId]);

CREATE INDEX [IX_EmployeeSkills_SkillId] ON [EmployeeSkills] ([SkillId]);

CREATE UNIQUE INDEX [IX_Skills_Name] ON [Skills] ([Name]);

INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
VALUES (N'20261202122157_AddAnnotationsAndNewTables', N'10.0.14');

COMMIT;
GO

BEGIN TRANSACTION;
IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'CreatedAt', N'IsDeleted', N'Name', N'UpdatedAt') AND [object_id] = OBJECT_ID(N'[Companies]'))
    SET IDENTITY_INSERT [Companies] ON;
INSERT INTO [Companies] ([Id], [CreatedAt], [IsDeleted], [Name], [UpdatedAt])
VALUES (1, '2026-01-01T00:00:00.0000000', CAST(0 AS bit), N'Tech Solutions Co.', NULL);
IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'CreatedAt', N'IsDeleted', N'Name', N'UpdatedAt') AND [object_id] = OBJECT_ID(N'[Companies]'))
    SET IDENTITY_INSERT [Companies] OFF;

IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'CreatedAt', N'DaysPerYear', N'IsDeleted', N'Name', N'UpdatedAt') AND [object_id] = OBJECT_ID(N'[LeaveTypes]'))
    SET IDENTITY_INSERT [LeaveTypes] ON;
INSERT INTO [LeaveTypes] ([Id], [CreatedAt], [DaysPerYear], [IsDeleted], [Name], [UpdatedAt])
VALUES (1, '2026-01-01T00:00:00.0000000', 14, CAST(0 AS bit), N'Annual Leave', NULL),
(2, '2026-01-01T00:00:00.0000000', 10, CAST(0 AS bit), N'Sick Leave', NULL);
IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'CreatedAt', N'DaysPerYear', N'IsDeleted', N'Name', N'UpdatedAt') AND [object_id] = OBJECT_ID(N'[LeaveTypes]'))
    SET IDENTITY_INSERT [LeaveTypes] OFF;

IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'CreatedAt', N'IsDeleted', N'Title', N'UpdatedAt') AND [object_id] = OBJECT_ID(N'[Positions]'))
    SET IDENTITY_INSERT [Positions] ON;
INSERT INTO [Positions] ([Id], [CreatedAt], [IsDeleted], [Title], [UpdatedAt])
VALUES (1, '2026-01-01T00:00:00.0000000', CAST(0 AS bit), N'Manager', NULL),
(2, '2026-01-01T00:00:00.0000000', CAST(0 AS bit), N'HR Specialist', NULL),
(3, '2026-01-01T00:00:00.0000000', CAST(0 AS bit), N'Software Engineer', NULL),
(4, '2026-01-01T00:00:00.0000000', CAST(0 AS bit), N'Accountant', NULL);
IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'CreatedAt', N'IsDeleted', N'Title', N'UpdatedAt') AND [object_id] = OBJECT_ID(N'[Positions]'))
    SET IDENTITY_INSERT [Positions] OFF;

IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'CompanyId', N'CreatedAt', N'IsDeleted', N'Name', N'UpdatedAt') AND [object_id] = OBJECT_ID(N'[Branches]'))
    SET IDENTITY_INSERT [Branches] ON;
INSERT INTO [Branches] ([Id], [CompanyId], [CreatedAt], [IsDeleted], [Name], [UpdatedAt])
VALUES (1, 1, '2026-01-01T00:00:00.0000000', CAST(0 AS bit), N'Amman Branch', NULL),
(2, 1, '2026-01-01T00:00:00.0000000', CAST(0 AS bit), N'Irbid Branch', NULL);
IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'CompanyId', N'CreatedAt', N'IsDeleted', N'Name', N'UpdatedAt') AND [object_id] = OBJECT_ID(N'[Branches]'))
    SET IDENTITY_INSERT [Branches] OFF;

IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'BranchId', N'CreatedAt', N'IsDeleted', N'Name', N'UpdatedAt') AND [object_id] = OBJECT_ID(N'[Departments]'))
    SET IDENTITY_INSERT [Departments] ON;
INSERT INTO [Departments] ([Id], [BranchId], [CreatedAt], [IsDeleted], [Name], [UpdatedAt])
VALUES (1, 1, '2026-01-01T00:00:00.0000000', CAST(0 AS bit), N'Human Resources', NULL),
(2, 1, '2026-01-01T00:00:00.0000000', CAST(0 AS bit), N'IT', NULL),
(3, 2, '2026-01-01T00:00:00.0000000', CAST(0 AS bit), N'Finance', NULL);
IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'BranchId', N'CreatedAt', N'IsDeleted', N'Name', N'UpdatedAt') AND [object_id] = OBJECT_ID(N'[Departments]'))
    SET IDENTITY_INSERT [Departments] OFF;

IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'CreatedAt', N'DepartmentId', N'FullName', N'HireDate', N'IsDeleted', N'ManagerId', N'PositionId', N'UpdatedAt') AND [object_id] = OBJECT_ID(N'[Employees]'))
    SET IDENTITY_INSERT [Employees] ON;
INSERT INTO [Employees] ([Id], [CreatedAt], [DepartmentId], [FullName], [HireDate], [IsDeleted], [ManagerId], [PositionId], [UpdatedAt])
VALUES (1, '2026-01-01T00:00:00.0000000', 1, N'Ahmad Hassan', '2020-03-01T00:00:00.0000000', CAST(0 AS bit), NULL, 1, NULL),
(2, '2026-01-01T00:00:00.0000000', 1, N'Sara Ali', '2021-05-10T00:00:00.0000000', CAST(0 AS bit), 1, 2, NULL),
(3, '2026-01-01T00:00:00.0000000', 2, N'Omar Khaled', '2022-01-15T00:00:00.0000000', CAST(0 AS bit), 1, 3, NULL),
(4, '2026-01-01T00:00:00.0000000', 2, N'Lina Nasser', '2022-09-01T00:00:00.0000000', CAST(0 AS bit), 1, 3, NULL),
(5, '2026-01-01T00:00:00.0000000', 3, N'Khaled Mansour', '2023-02-20T00:00:00.0000000', CAST(0 AS bit), 1, 4, NULL),
(6, '2026-01-01T00:00:00.0000000', 3, N'Rana Saleh', '2024-06-05T00:00:00.0000000', CAST(0 AS bit), 1, 4, NULL);
IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'CreatedAt', N'DepartmentId', N'FullName', N'HireDate', N'IsDeleted', N'ManagerId', N'PositionId', N'UpdatedAt') AND [object_id] = OBJECT_ID(N'[Employees]'))
    SET IDENTITY_INSERT [Employees] OFF;

INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
VALUES (N'20261208072114_SeedData', N'10.0.14');

COMMIT;
GO

BEGIN TRANSACTION;
INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
VALUES (N'20261208074359_SeedAdminUser', N'10.0.14');

COMMIT;
GO

BEGIN TRANSACTION;
IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'CreatedAt', N'EmployeeId', N'IsActive', N'IsDeleted', N'PasswordHash', N'Role', N'UpdatedAt', N'Username') AND [object_id] = OBJECT_ID(N'[AppUsers]'))
    SET IDENTITY_INSERT [AppUsers] ON;
INSERT INTO [AppUsers] ([Id], [CreatedAt], [EmployeeId], [IsActive], [IsDeleted], [PasswordHash], [Role], [UpdatedAt], [Username])
VALUES (1, '2026-01-01T00:00:00.0000000', 1, CAST(1 AS bit), CAST(0 AS bit), N'SFJTeXN0ZW1TZWVkU2FsdA==.u3KHP1dQtaRGjGBqnXpXfiCxXVi3OZZ5m9f0lLzrHn0=', N'Admin', NULL, N'admin');
IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'CreatedAt', N'EmployeeId', N'IsActive', N'IsDeleted', N'PasswordHash', N'Role', N'UpdatedAt', N'Username') AND [object_id] = OBJECT_ID(N'[AppUsers]'))
    SET IDENTITY_INSERT [AppUsers] OFF;

INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
VALUES (N'20261208121320_AddAdminUserData', N'10.0.14');

COMMIT;
GO

