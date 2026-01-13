-- Task Table (Case, Document, or Stage assignment)
CREATE TABLE Task (
    TaskID INT PRIMARY KEY IDENTITY(1,1),
    TaskNumber NVARCHAR(50) NOT NULL UNIQUE,
    TaskTypeID INT NOT NULL,
    CaseID INT NULL,
    DocumentID INT NULL,
    CaseStageProgressID INT NULL,
    TaskTitle NVARCHAR(500) NOT NULL,
    TaskDescription NVARCHAR(2000),
    Priority NVARCHAR(50) DEFAULT 'Normal', -- Low, Normal, High, Urgent
    TaskStatus NVARCHAR(50) DEFAULT 'Assigned', -- Assigned, In Progress, Completed, On Hold, Cancelled
    AssignedToEmployeeID INT NULL,
    AssignedToGroupID INT NULL, -- For group assignment
    AssignedBy INT NOT NULL,
    AssignedDate DATETIME DEFAULT GETDATE(),
    DueDate DATETIME,
    StartDate DATETIME,
    CompletedDate DATETIME,
    Remarks NVARCHAR(2000),
    CreatedDate DATETIME DEFAULT GETDATE(),
    CreatedBy INT,
    ModifiedDate DATETIME,
    ModifiedBy INT,
    FOREIGN KEY (TaskTypeID) REFERENCES TaskType(TaskTypeID),
    FOREIGN KEY (CaseID) REFERENCES [Case](CaseID),
    FOREIGN KEY (DocumentID) REFERENCES Document(DocumentID),
    FOREIGN KEY (CaseStageProgressID) REFERENCES CaseStageProgress(CaseStageProgressID),
    FOREIGN KEY (AssignedToEmployeeID) REFERENCES Employee(EmployeeID)
);

GO
CREATE INDEX IX_Task_CaseID ON Task(CaseID)

GO
CREATE INDEX IX_Task_AssignedToEmployeeID ON Task(AssignedToEmployeeID)

GO
CREATE INDEX IX_Task_TaskStatus ON Task(TaskStatus)

GO
CREATE INDEX IX_Task_DueDate ON Task(DueDate);
