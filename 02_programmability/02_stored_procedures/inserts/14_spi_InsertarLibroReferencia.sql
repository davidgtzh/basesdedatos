USE BibliotecaFEI;
GO

CREATE PROCEDURE sp_InsertarLibroReferencia
    @idRecurso_FK INT,
    @areaTematica NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO LibrosReferencia (idRecurso_FK, areaTematica)
    VALUES (@idRecurso_FK, @areaTematica);
END;
GO

-- Ejemplo de uso:
-- EXEC sp_InsertarLibroReferencia 3, 'Diccionario Técnico';
