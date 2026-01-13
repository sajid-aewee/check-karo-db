-- ConsentLog Table
CREATE TABLE ConsentLog (
    ConsentLogID INT PRIMARY KEY IDENTITY(1,1),
    CandidateID INT NOT NULL,
    DocumentID INT NULL, -- Can be for specific document or general consent
    ConsentType NVARCHAR(100) NOT NULL, -- Document Upload, Background Verification, Data Sharing, etc.
    ConsentMethod NVARCHAR(50) NOT NULL, -- Email OTP, Phone OTP
    ConsentValue NVARCHAR(200), -- Email or Phone number used
    OTPSent NVARCHAR(10), -- The OTP sent (hashed in production)
    OTPVerified BIT DEFAULT 0,
    OTPVerifiedDate DATETIME,
    IPAddress NVARCHAR(50),
    DeviceInfo NVARCHAR(500),
    CreatedDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (CandidateID) REFERENCES Candidate(CandidateID),
    FOREIGN KEY (DocumentID) REFERENCES Document(DocumentID)
);