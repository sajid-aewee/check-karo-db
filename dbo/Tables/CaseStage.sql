-- CaseStage Table (Stages for each CaseType)
CREATE TABLE CaseStage (
    CaseStageID INT PRIMARY KEY IDENTITY(1,1),
    CaseTypeID INT NOT NULL,
    StageName NVARCHAR(200) NOT NULL,
    StageCode NVARCHAR(50) NOT NULL,
    StageSequence INT NOT NULL, -- Order of stages
    Description NVARCHAR(1000),
    IsMandatory BIT DEFAULT 1,
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME DEFAULT GETDATE(),
    CreatedBy INT,
    ModifiedDate DATETIME,
    ModifiedBy INT,
    FOREIGN KEY (CaseTypeID) REFERENCES CaseType(CaseTypeID)
);
