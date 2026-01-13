-- NotificationTemplate Table
CREATE TABLE NotificationTemplate (
    NotificationTemplateID INT PRIMARY KEY IDENTITY(1,1),
    TemplateName NVARCHAR(200) NOT NULL,
    TemplateCode NVARCHAR(50) NOT NULL UNIQUE,
    NotificationType NVARCHAR(50) NOT NULL, -- Email, SMS, Push, In-App
    Subject NVARCHAR(500),
    Body NVARCHAR(MAX) NOT NULL,
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME DEFAULT GETDATE(),
    CreatedBy INT
);
