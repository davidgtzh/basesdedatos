USE BibliotecaFEI;
GO

CREATE OR ALTER PROCEDURE dbo.sps_reporte_adeudos_alumnos
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        u.idUsuario,
        e.matricula,
        u.nombres + ' ' + u.apellidoPaterno AS nombreAlumno,
        COUNT(s.idSancion) AS totalSanciones,
        ISNULL(SUM(CASE WHEN s.estadoPago = 'Pagada' THEN s.monto END), 0) AS totalPagado,
        ISNULL(SUM(CASE WHEN s.estadoPago <> 'Pagada' THEN s.monto END), 0) AS saldoPendiente
    FROM Estudiantes e
    JOIN Usuarios u ON u.idUsuario = e.idUsuario_FK
    JOIN Prestamos p ON p.idUsuario_FK = u.idUsuario
    JOIN DetallesPrestamos dp ON dp.idPrestamo_FK = p.idPrestamo
    JOIN Sanciones s ON s.idDetallePrestamo_FK = dp.idDetallePrestamo
    GROUP BY
        u.idUsuario,
        e.matricula,
        u.nombres,
        u.apellidoPaterno
    HAVING
        ISNULL(SUM(CASE WHEN s.estadoPago <> 'Pagada' THEN s.monto END), 0) > 0;
END;
GO