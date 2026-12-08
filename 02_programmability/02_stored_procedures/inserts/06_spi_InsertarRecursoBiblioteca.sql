USE BibliotecaFEI;
GO

CREATE PROCEDURE sp_InsertarRecursoBiblioteca
    @titulo NVARCHAR(200),
    @anioPublicacion INT = NULL,
    @lugarPublicacion NVARCHAR(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO RecursosBiblioteca (titulo, anioPublicacion, lugarPublicacion)
    VALUES (@titulo, @anioPublicacion, @lugarPublicacion);
END;
GO

-- Ejemplo de uso:
-- EXEC sp_InsertarRecursoBiblioteca 'Fundamentos de Bases de Datos', 2020, 'Ciudad de México';
