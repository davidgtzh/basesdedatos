USE BibliotecaFEI;
GO

CREATE PROCEDURE sp_InsertarUsuarioTelefono
    @idUsuario_FK INT,
    @telefono NVARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO UsuariosTelefonos (idUsuario_FK, telefono)
    VALUES (@idUsuario_FK, @telefono);
END;
GO

-- Ejemplo de uso:
-- EXEC sp_InsertarUsuarioTelefono 1, '2281234567';
