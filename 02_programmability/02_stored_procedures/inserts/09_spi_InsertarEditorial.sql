USE BibliotecaFEI;
GO

CREATE PROCEDURE sp_InsertarEditorial
    @nombreEditorial NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO Editoriales (nombreEditorial)
    VALUES (@nombreEditorial);
END;
GO

-- Ejemplo de uso:
-- EXEC sp_InsertarEditorial 'McGraw-Hill';
