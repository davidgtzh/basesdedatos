USE BibliotecaFEI;
GO

CREATE PROCEDURE sp_InsertarUsuario
    @nombres NVARCHAR(80),
    @apellidoPaterno NVARCHAR(50),
    @apellidoMaterno NVARCHAR(50) = NULL,
    @correoUV NVARCHAR(100),
    @estatus NVARCHAR(20) = 'Activo'
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO Usuarios (nombres, apellidoPaterno, apellidoMaterno, correoUV, estatus)
    VALUES (@nombres, @apellidoPaterno, @apellidoMaterno, @correoUV, @estatus);
END;
GO

-- Ejemplo de uso:
-- EXEC sp_InsertarUsuario 'Ana', 'López', 'García', 'alopez@uv.mx';
