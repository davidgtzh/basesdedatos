USE BibliotecaFEI;
GO

CREATE PROCEDURE sp_InsertarCarrera
    @nombreCarrera NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO Carreras (nombreCarrera)
    VALUES (@nombreCarrera);
END;
GO

-- Ejemplo de uso:
-- EXEC sp_InsertarCarrera 'Ingeniería de Software';
