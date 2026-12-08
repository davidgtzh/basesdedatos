USE BibliotecaFEI;
GO

CREATE PROCEDURE sp_InsertarTesis
    @idRecurso_FK INT,
    @grado NVARCHAR(50),
    @universidad NVARCHAR(120),
    @director NVARCHAR(120) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO Tesis (idRecurso_FK, grado, universidad, director)
    VALUES (@idRecurso_FK, @grado, @universidad, @director);
END;
GO

-- Ejemplo de uso:
-- EXEC sp_InsertarTesis 5, 'Licenciatura', 'Universidad Veracruzana', 'Dr. Juan Pérez';
