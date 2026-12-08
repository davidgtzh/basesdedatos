USE BibliotecaFEI;
GO

CREATE PROCEDURE sp_InsertarDetallePrestamo
    @idPrestamo_FK INT,
    @idEjemplar_FK INT,
    @fechaLimite DATE,
    @fechaDevolucion DATE = NULL,
    @numeroProrrogas INT = 0
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO DetallesPrestamos (
        idPrestamo_FK, idEjemplar_FK, fechaLimite, fechaDevolucion, numeroProrrogas
    )
    VALUES (
        @idPrestamo_FK, @idEjemplar_FK, @fechaLimite, @fechaDevolucion, @numeroProrrogas
    );
END;
GO

-- Ejemplo de uso:
-- EXEC sp_InsertarDetallePrestamo 1, 1, '2026-12-15';
