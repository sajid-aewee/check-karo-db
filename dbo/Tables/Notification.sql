-- Notification Table
CREATE TABLE Notification (
    NotificationID BIGINT PRIMARY KEY IDENTITY(1,1),
    NotificationTemplateID INT NOT NULL,
    RecipientUserID INT NOT NULL,
    RecipientEmail NVARCHAR(100),
    RecipientPhone NVARCHAR(20),
    Subject NVARCHAR(500),
    Body NVARCHAR(MAX),
    NotificationType NVARCHAR(50) NOT NULL,
    NotificationStatus NVARCHAR(50) DEFAULT 'Pending', -- Pending, Sent, Failed, Delivered, Read
    SentDate DATETIME,
    ReadDate DATETIME,
    ErrorMessage NVARCHAR(1000),
    RetryCount INT DEFAULT 0,
    CreatedDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (NotificationTemplateID) REFERENCES NotificationTemplate(NotificationTemplateID),
    FOREIGN KEY (RecipientUserID) REFERENCES Users(UserID)
);
