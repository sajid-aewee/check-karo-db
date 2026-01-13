-- OTPLog Table (Separate tracking for OTP attempts)
CREATE TABLE OTPLog (
    OTPLogID INT PRIMARY KEY IDENTITY(1,1),
    CandidateID INT NOT NULL,
    OTPType NVARCHAR(50) NOT NULL, -- Login, Document Consent, Registration
    OTPMethod NVARCHAR(50) NOT NULL, -- Email, SMS
    OTPValue NVARCHAR(200) NOT NULL, -- Email or Phone
    OTPCode NVARCHAR(10) NOT NULL, -- Hashed in production
    OTPStatus NVARCHAR(50) DEFAULT 'Sent', -- Sent, Verified, Expired, Failed
    ExpiryTime DATETIME NOT NULL,
    VerifiedDate DATETIME,
    AttemptCount INT DEFAULT 0,
    IPAddress NVARCHAR(50),
    CreatedDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (CandidateID) REFERENCES Candidate(CandidateID)
);