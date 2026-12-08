USE BibliotecaFEI;
GO

CREATE PROCEDURE sp_InsertarLibroLiterario
    @idRecurso_FK INT,
    @genero NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO LibrosLiterarios (idRecurso_FK, genero)
    VALUES (@idRecurso_FK, @genero);
END;
GO

-- Ejemplo de uso:
-- EXEC sp_InsertarLibroLiterario 2, 'Novela';
