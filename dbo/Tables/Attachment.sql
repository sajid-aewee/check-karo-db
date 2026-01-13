-- Attachment Table (For comments and notes)
CREATE TABLE Attachment (
    AttachmentID INT PRIMARY KEY IDENTITY(1,1),
    ReferenceType NVARCHAR(50) NOT NULL, -- Comment, Task, Case, etc.
    ReferenceID INT NOT NULL,
    FileName NVARCHAR(500) NOT NULL,
    FileType NVARCHAR(50),
    FileSize BIGINT,
    BlobStoragePath NVARCHAR(1000) NOT NULL,
    UploadedBy INT NOT NULL,
    UploadedDate DATETIME DEFAULT GETDATE(),
    IsActive BIT DEFAULT 1
);

GO
CREATE INDEX IX_Agency_AgencyCode ON Agency(AgencyCode)

GO
CREATE INDEX IX_Agency_Status ON Agency(Status) WHERE IsActive = 1