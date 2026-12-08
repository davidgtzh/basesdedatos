USE BibliotecaFEI;
GO

CREATE PROCEDURE sp_InsertarRecursoAutor
    @idRecurso_FK INT,
    @idAutor_FK INT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO RecursosAutores (idRecurso_FK, idAutor_FK)
    VALUES (@idRecurso_FK, @idAutor_FK);
END;
GO

-- Ejemplo de uso:
-- EXEC sp_InsertarRecursoAutor 1, 1;
