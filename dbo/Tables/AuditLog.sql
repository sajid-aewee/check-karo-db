-- AuditLog Table (Track all changes)
CREATE TABLE AuditLog (
    AuditLogID BIGINT PRIMARY KEY IDENTITY(1,1),
    TableName NVARCHAR(100) NOT NULL,
    RecordID INT NOT NULL,
    FieldName NVARCHAR(100) NOT NULL,
    OldValue NVARCHAR(MAX),
    NewValue NVARCHAR(MAX),
    ActionType NVARCHAR(50) NOT NULL, -- INSERT, UPDATE, DELETE
    ActionDate DATETIME DEFAULT GETDATE(),
    ActionBy INT NOT NULL,
    IPAddress NVARCHAR(50),
    UserAgent NVARCHAR(500)
);

GO
CREATE INDEX IX_AuditLog_TableName_RecordID ON AuditLog(TableName, RecordID)

GO
CREATE INDEX IX_AuditLog_ActionDate ON AuditLog(ActionDate)

GO
CREATE INDEX IX_AuditLog_ActionBy ON AuditLog(ActionBy)