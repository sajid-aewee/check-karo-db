-- CaseTypeDocumentMapping (Which documents needed for which case type)
CREATE TABLE CaseTypeDocumentMapping (
    CaseTypeDocumentMappingID INT PRIMARY KEY IDENTITY(1,1),
    CaseTypeID INT NOT NULL,
    DocumentTypeID INT NOT NULL,
    IsMandatory BIT DEFAULT 1,
    DisplayOrder INT,
    IsActive BIT DEFAULT 1,
    CreatedDate DATETIME DEFAULT GETDATE(),
    CreatedBy INT,
    FOREIGN KEY (CaseTypeID) REFERENCES CaseType(CaseTypeID),
    FOREIGN KEY (DocumentTypeID) REFERENCES DocumentType(DocumentTypeID)
);