-- EmailConfiguration Table
CREATE TABLE EmailConfiguration (
    EmailConfigurationID INT PRIMARY KEY IDENTITY(1,1),
    AgencyID INT NULL, -- NULL for system-wide
    SMTPHost NVARCHAR(200) NOT NULL,
    SMTPPort INT NOT NULL,
    SMTPUsername NVARCHAR(200) NOT NULL,
    SMTPPassword NVARCHAR(500) NOT NULL, -- Encrypted
    FromEmail NVARCHAR(100) NOT NULL,
    FromName NVARCHAR(200) NOT NULL,
    IsSSLEnabled BIT DEFAULT 1,
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME DEFAULT GETDATE(),
    ModifiedDate DATETIME,
    FOREIGN KEY (AgencyID) REFERENCES Agency(AgencyID)
);