-- LoginLog Table (Track login/logout activity)
CREATE TABLE LoginLog (
    LoginLogID BIGINT PRIMARY KEY IDENTITY(1,1),
    UserID INT NOT NULL,
    UserType NVARCHAR(50) NOT NULL, -- Employee, Candidate, Company, Agency
    LoginTime DATETIME DEFAULT GETDATE(),
    LogoutTime DATETIME,
    IPAddress NVARCHAR(50),
    DeviceInfo NVARCHAR(500),
    Browser NVARCHAR(200),
    LoginStatus NVARCHAR(50), -- Success, Failed, Locked
    FailureReason NVARCHAR(500)
);

GO
CREATE INDEX IX_LoginLog_UserID ON LoginLog(UserID)

GO
CREATE INDEX IX_LoginLog_LoginTime ON LoginLog(LoginTime)