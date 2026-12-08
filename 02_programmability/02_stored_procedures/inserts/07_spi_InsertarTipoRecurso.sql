USE BibliotecaFEI;
GO

CREATE PROCEDURE sp_InsertarTipoRecurso
    @clasificacion NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO TiposRecursos (clasificacion)
    VALUES (@clasificacion);
END;
GO

-- Ejemplo de uso:
-- EXEC sp_InsertarTipoRecurso 'Revista';
