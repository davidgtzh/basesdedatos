USE BibliotecaFEI;
GO

CREATE PROCEDURE sp_InsertarRecursoEditorial
    @idRecurso_FK INT,
    @idEditorial_FK INT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO RecursosEditoriales (idRecurso_FK, idEditorial_FK)
    VALUES (@idRecurso_FK, @idEditorial_FK);
END;
GO

-- Ejemplo de uso:
-- EXEC sp_InsertarRecursoEditorial 1, 1;
