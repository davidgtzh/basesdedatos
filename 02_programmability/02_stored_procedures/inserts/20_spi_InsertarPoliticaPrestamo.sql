USE BibliotecaFEI;
GO

CREATE PROCEDURE sp_InsertarPoliticaPrestamo
    @idTipoRecurso_FK INT,
    @tipoUsuario NVARCHAR(30),
    @maximoPrestamos INT,
    @diasPrestamo INT,
    @maximoRenovaciones INT,
    @multaDiaria DECIMAL(10, 2)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO PoliticasPrestamos (
        idTipoRecurso_FK, tipoUsuario, maximoPrestamos,
        diasPrestamo, maximoRenovaciones, multaDiaria
    )
    VALUES (
        @idTipoRecurso_FK, @tipoUsuario, @maximoPrestamos,
        @diasPrestamo, @maximoRenovaciones, @multaDiaria
    );
END;
GO

-- Ejemplo de uso:
-- EXEC sp_InsertarPoliticaPrestamo 1, 'Estudiante', 3, 7, 2, 10.00;
