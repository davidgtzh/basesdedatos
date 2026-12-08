USE BibliotecaFEI;
GO

CREATE PROCEDURE sp_InsertarSancion
    @idDetallePrestamo_FK INT,
    @motivo NVARCHAR(255),
    @tipoSancion NVARCHAR(50),
    @monto DECIMAL(10, 2) = NULL,
    @estadoPago NVARCHAR(20) = 'Pendiente',
    @fechaInicio DATE,
    @fechaFin DATE = NULL
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO Sanciones (
        idDetallePrestamo_FK, motivo, tipoSancion, monto, estadoPago, fechaInicio, fechaFin
    )
    VALUES (
        @idDetallePrestamo_FK, @motivo, @tipoSancion, @monto, @estadoPago, @fechaInicio, @fechaFin
    );
END;
GO

-- Ejemplo de uso:
-- EXEC sp_InsertarSancion 1, 'Entrega tardía (2 días)', 'Multa económica', 20.00, 'Pendiente', '2026-12-17';
