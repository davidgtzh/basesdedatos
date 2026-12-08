USE BibliotecaFEI;
GO

CREATE PROCEDURE sp_InsertarEstudiante
    @idUsuario_FK INT,
    @matricula NVARCHAR(20),
    @idCarrera_FK INT,
    @semestre INT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO Estudiantes (idUsuario_FK, matricula, idCarrera_FK, semestre)
    VALUES (@idUsuario_FK, @matricula, @idCarrera_FK, @semestre);
END;
GO

-- Ejemplo de uso:
-- EXEC sp_InsertarEstudiante 1, 'S21001234', 1, 5;
