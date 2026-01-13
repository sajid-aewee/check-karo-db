-- CaseStageProgress (Track progress through each stage)
CREATE TABLE CaseStageProgress (
    CaseStageProgressID INT PRIMARY KEY IDENTITY(1,1),
    CaseID INT NOT NULL,
    CaseStageID INT NOT NULL,
    StageStatus NVARCHAR(50) DEFAULT 'Pending', -- Pending, In Progress, Completed, Skipped
    StartDate DATETIME,
    CompletedDate DATETIME,
    AssignedToEmployeeID INT,
    Remarks NVARCHAR(2000),
    CreatedDate DATETIME DEFAULT GETDATE(),
    CreatedBy INT,
    ModifiedDate DATETIME,
    ModifiedBy INT,
    FOREIGN KEY (CaseID) REFERENCES [Case](CaseID),
    FOREIGN KEY (CaseStageID) REFERENCES CaseStage(CaseStageID),
    FOREIGN KEY (AssignedToEmployeeID) REFERENCES Employee(EmployeeID)
);