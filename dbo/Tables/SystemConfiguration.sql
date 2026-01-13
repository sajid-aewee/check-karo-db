-- SystemConfiguration Table
CREATE TABLE SystemConfiguration (
    ConfigurationID INT PRIMARY KEY IDENTITY(1,1),
    ConfigKey NVARCHAR(100) NOT NULL UNIQUE,
    ConfigValue NVARCHAR(1000) NOT NULL,
    ConfigType NVARCHAR(50), -- String, Integer, Boolean, JSON
    Description NVARCHAR(1000),
    IsEncrypted BIT DEFAULT 0,
    CreatedDate DATETIME DEFAULT GETDATE(),
    ModifiedDate DATETIME,
    ModifiedBy INT
);
