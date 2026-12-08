USE BibliotecaFEI;
GO

CREATE PROCEDURE sp_InsertarVideo
    @idRecurso_FK INT,
    @duracion NVARCHAR(20),
    @formato NVARCHAR(30)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO Videos (idRecurso_FK, duracion, formato)
    VALUES (@idRecurso_FK, @duracion, @formato);
END;
GO

-- Ejemplo de uso:
-- EXEC sp_InsertarVideo 4, '01:15:00', 'MP4';
