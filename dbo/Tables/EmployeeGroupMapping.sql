-- EmployeeGroupMapping Table
CREATE TABLE EmployeeGroupMapping (
    EmployeeGroupMappingID INT PRIMARY KEY IDENTITY(1,1),
    EmployeeGroupID INT NOT NULL,
    EmployeeID INT NOT NULL,
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME DEFAULT GETDATE(),
    CreatedBy INT,
    FOREIGN KEY (EmployeeGroupID) REFERENCES EmployeeGroup(EmployeeGroupID),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);