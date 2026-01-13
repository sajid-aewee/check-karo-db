-- Document Table
CREATE TABLE Document (
    DocumentID INT PRIMARY KEY IDENTITY(1,1),
    DocumentNumber NVARCHAR(50) NOT NULL UNIQUE,
    CandidateID INT NOT NULL,
    DocumentTypeID INT NOT NULL,
    CaseID INT NULL, -- Nullable, document can exist without case
    DocumentName NVARCHAR(500) NOT NULL,
    DocumentStatus NVARCHAR(50) DEFAULT 'Submitted', -- Submitted, In Progress, Verified, Rejected, Pending
    BlobStoragePath NVARCHAR(1000) NOT NULL, -- Full Azure Blob URL
    BlobContainerName NVARCHAR(200) NOT NULL,
    BlobFileName NVARCHAR(500) NOT NULL,
    FileSize BIGINT, -- Size in bytes
    FileType NVARCHAR(50), -- PDF, JPG, PNG, etc.
    UploadedBy INT NOT NULL,
    UploadedDate DATETIME DEFAULT GETDATE(),
    VerifiedBy INT,
    VerifiedDate DATETIME,
    Remarks NVARCHAR(2000),
    VerificationResult NVARCHAR(50), -- Verified, Not Verified, Discrepancy Found
    IsConsentGiven BIT DEFAULT 0,
    ConsentDate DATETIME,
    CreatedDate DATETIME DEFAULT GETDATE(),
    CreatedBy INT,
    ModifiedDate DATETIME,
    ModifiedBy INT,
    IsActive BIT DEFAULT 1,
    FOREIGN KEY (CandidateID) REFERENCES Candidate(CandidateID),
    FOREIGN KEY (DocumentTypeID) REFERENCES DocumentType(DocumentTypeID),
    FOREIGN KEY (CaseID) REFERENCES [Case](CaseID)
);

GO
CREATE INDEX IX_Document_CandidateID ON Document(CandidateID)

GO
CREATE INDEX IX_Document_CaseID ON Document(CaseID)

GO
CREATE INDEX IX_Document_DocumentTypeID ON Document(DocumentTypeID)

GO
CREATE INDEX IX_Document_DocumentStatus ON Document(DocumentStatus) WHERE IsActive = 1

GO
CREATE INDEX IX_Document_UploadedDate ON Document(UploadedDate)
