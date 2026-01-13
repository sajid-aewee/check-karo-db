-- PaymentTransaction Table
CREATE TABLE PaymentTransaction (
    PaymentTransactionID INT PRIMARY KEY IDENTITY(1,1),
    CaseID INT NULL,
    CompanyID INT NULL,
    Amount DECIMAL(18,2) NOT NULL,
    Currency NVARCHAR(10) DEFAULT 'INR',
    PaymentMethod NVARCHAR(50), -- Credit Card, Debit Card, UPI, Net Banking, Wallet
    PaymentGateway NVARCHAR(100), -- Razorpay, PayU, Stripe, etc.
    TransactionReference NVARCHAR(200),
    PaymentStatus NVARCHAR(50) DEFAULT 'Pending', -- Pending, Success, Failed, Refunded
    PaymentDate DATETIME,
    Remarks NVARCHAR(1000),
    CreatedDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (CaseID) REFERENCES [Case](CaseID),
    FOREIGN KEY (CompanyID) REFERENCES Company(CompanyID)
);