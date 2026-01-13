-- Module Table (Master)
CREATE TABLE Module (
    ModuleID INT PRIMARY KEY IDENTITY(1,1),
    ModuleName NVARCHAR(100) NOT NULL,
    ModuleCode NVARCHAR(50) NOT NULL UNIQUE,
    ParentModuleID INT NULL, -- For sub-modules
    Description NVARCHAR(1000),
    DisplayOrder INT,
    IconClass NVARCHAR(100),
    RouteURL NVARCHAR(500),
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (ParentModuleID) REFERENCES Module(ModuleID)
);