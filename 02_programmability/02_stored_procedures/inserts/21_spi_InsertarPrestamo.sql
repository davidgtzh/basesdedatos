USE BibliotecaFEI;
GO

CREATE PROCEDURE sp_InsertarPrestamo
    @idUsuario_FK INT,
    @fechaSalida DATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO Prestamos (idUsuario_FK, fechaSalida)
    VALUES (@idUsuario_FK, @fechaSalida);
END;
GO

-- Ejemplo de uso:
-- EXEC sp_InsertarPrestamo 1, '2026-12-08';
