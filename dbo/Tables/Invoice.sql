-- Invoice Table
CREATE TABLE Invoice (
    InvoiceID INT PRIMARY KEY IDENTITY(1,1),
    InvoiceNumber NVARCHAR(50) NOT NULL UNIQUE,
    CompanyID INT NOT NULL,
    CaseID INT NULL,
    InvoiceDate DATE NOT NULL,
    DueDate DATE,
    SubTotal DECIMAL(18,2) NOT NULL,
    TaxAmount DECIMAL(18,2) DEFAULT 0,
    DiscountAmount DECIMAL(18,2) DEFAULT 0,
    TotalAmount DECIMAL(18,2) NOT NULL,
    InvoiceStatus NVARCHAR(50) DEFAULT 'Unpaid', -- Unpaid, Paid, Partially Paid, Overdue, Cancelled
    PaidAmount DECIMAL(18,2) DEFAULT 0,
    PaidDate DATE,
    Remarks NVARCHAR(1000),
    CreatedDate DATETIME DEFAULT GETDATE(),
    CreatedBy INT,
    FOREIGN KEY (CompanyID) REFERENCES Company(CompanyID),
    FOREIGN KEY (CaseID) REFERENCES [Case](CaseID)
);