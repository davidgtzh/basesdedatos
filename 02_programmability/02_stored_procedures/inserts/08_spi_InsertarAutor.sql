USE BibliotecaFEI;
GO

CREATE PROCEDURE sp_InsertarAutor
    @nombreAutor NVARCHAR(120)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO Autores (nombreAutor)
    VALUES (@nombreAutor);
END;
GO

-- Ejemplo de uso:
-- EXEC sp_InsertarAutor 'Abraham Silberschatz';
