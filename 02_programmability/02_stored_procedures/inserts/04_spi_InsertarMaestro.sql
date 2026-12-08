USE BibliotecaFEI;
GO

CREATE PROCEDURE sp_InsertarMaestro
    @idUsuario_FK INT,
    @numeroPersonal NVARCHAR(20),
    @cubiculo NVARCHAR(30) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO Maestros (idUsuario_FK, numeroPersonal, cubiculo)
    VALUES (@idUsuario_FK, @numeroPersonal, @cubiculo);
END;
GO

-- Ejemplo de uso:
-- EXEC sp_InsertarMaestro 2, 'NP-9876', 'Cubículo 12';
