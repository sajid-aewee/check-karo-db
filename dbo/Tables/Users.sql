-- Users Table (Consolidated user table)
CREATE TABLE Users (
    UserID INT PRIMARY KEY IDENTITY(1,1),
    Username NVARCHAR(100) NOT NULL UNIQUE,
    PasswordHash NVARCHAR(500) NOT NULL,
    Salt NVARCHAR(200) NOT NULL,
    Email NVARCHAR(100) NOT NULL,
    Phone NVARCHAR(20),
    UserType NVARCHAR(50) NOT NULL, -- Agency, Company, Employee, Candidate
    ReferenceID INT NOT NULL, -- AgencyID, CompanyID, EmployeeID, or CandidateID
    IsEmailVerified BIT DEFAULT 0,
    IsPhoneVerified BIT DEFAULT 0,
    LastLoginDate DATETIME,
    FailedLoginAttempts INT DEFAULT 0,
    IsLocked BIT DEFAULT 0,
    LockedUntil DATETIME,
    PasswordResetToken NVARCHAR(500),
    PasswordResetExpiry DATETIME,
    Status NVARCHAR(50) DEFAULT 'Active',
    CreatedDate DATETIME DEFAULT GETDATE(),
    ModifiedDate DATETIME,
    IsActive BIT DEFAULT 1
);

GO
CREATE INDEX IX_Users_Username ON Users(Username)

GO
CREATE INDEX IX_Users_Email ON Users(Email)

GO
CREATE INDEX IX_Users_UserType_ReferenceID ON Users(UserType, ReferenceID)