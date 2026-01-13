-- CaseDocumentMapping (Link documents to cases)
CREATE TABLE CaseDocumentMapping (
    CaseDocumentMappingID INT PRIMARY KEY IDENTITY(1,1),
    CaseID INT NOT NULL,
    DocumentID INT NOT NULL,
    IsMandatory BIT DEFAULT 1,
    AttachedDate DATETIME DEFAULT GETDATE(),
    AttachedBy INT,
    FOREIGN KEY (CaseID) REFERENCES [Case](CaseID),
    FOREIGN KEY (DocumentID) REFERENCES Document(DocumentID)
);