USE BibliotecaFEI;
GO

CREATE OR ALTER PROCEDURE dbo.sps_reporte_adeudos_alumnos
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        Usuarios.idUsuario,
        Estudiantes.matricula,
        CONCAT_WS(' ', Usuarios.nombres, Usuarios.apellidoPaterno, Usuarios.apellidoMaterno) AS nombreAlumno,
        COUNT(Sanciones.idSancion) AS totalSanciones,
        SUM(CASE
            WHEN Sanciones.estadoPago = N'Pagada' THEN COALESCE(Sanciones.monto, 0)
            ELSE 0
        END) AS totalPagado,
        SUM(CASE
            WHEN Sanciones.estadoPago IS NULL OR Sanciones.estadoPago <> N'Pagada' THEN COALESCE(Sanciones.monto, 0)
            ELSE 0
        END) AS saldoPendiente
    FROM Usuarios
    INNER JOIN Estudiantes
        ON Usuarios.idUsuario = Estudiantes.idUsuario_FK
    INNER JOIN Prestamos
        ON Usuarios.idUsuario = Prestamos.idUsuario_FK
    INNER JOIN DetallesPrestamos
        ON Prestamos.idPrestamo = DetallesPrestamos.idPrestamo_FK
    INNER JOIN Sanciones
        ON DetallesPrestamos.idDetallePrestamo = Sanciones.idDetallePrestamo_FK
    GROUP BY
        Usuarios.idUsuario,
        Estudiantes.matricula,
        Usuarios.nombres,
        Usuarios.apellidoPaterno,
        Usuarios.apellidoMaterno
    HAVING
        SUM(CASE
            WHEN Sanciones.estadoPago IS NULL OR Sanciones.estadoPago <> N'Pagada' THEN COALESCE(Sanciones.monto, 0)
            ELSE 0
        END) > 0
    ORDER BY
        saldoPendiente DESC,
        Usuarios.apellidoPaterno ASC;
END;
GO