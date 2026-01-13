-- Comment Table (For cases, documents, tasks)
CREATE TABLE Comment (
    CommentID BIGINT PRIMARY KEY IDENTITY(1,1),
    ReferenceType NVARCHAR(50) NOT NULL, -- Case, Document, Task, Candidate
    ReferenceID INT NOT NULL,
    CommentText NVARCHAR(MAX) NOT NULL,
    ParentCommentID BIGINT NULL, -- For threaded comments
    CreatedDate DATETIME DEFAULT GETDATE(),
    CreatedBy INT NOT NULL,
    ModifiedDate DATETIME,
    ModifiedBy INT,
    IsActive BIT DEFAULT 1,
    FOREIGN KEY (ParentCommentID) REFERENCES Comment(CommentID)
);