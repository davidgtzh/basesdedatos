USE BibliotecaFEI;
GO

CREATE OR ALTER PROCEDURE dbo.sps_reporte_prestamos_usuario
    @idUsuario INT = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        Usuarios.idUsuario,
        CONCAT_WS(' ', Usuarios.nombres, Usuarios.apellidoPaterno, Usuarios.apellidoMaterno) AS nombreUsuario,
        COUNT(DISTINCT Prestamos.idPrestamo) OVER (PARTITION BY Usuarios.idUsuario) AS totalPrestamosUsuario,
        Prestamos.idPrestamo,
        Prestamos.fechaSalida,
        DetallesPrestamos.fechaLimite,
        DetallesPrestamos.fechaDevolucion,
        RecursosBiblioteca.titulo AS recurso,
        Ejemplares.signaturaTopografica
    FROM Usuarios
    LEFT JOIN Prestamos
        ON Usuarios.idUsuario = Prestamos.idUsuario_FK
    LEFT JOIN DetallesPrestamos
        ON Prestamos.idPrestamo = DetallesPrestamos.idPrestamo_FK
    LEFT JOIN Ejemplares
        ON DetallesPrestamos.idEjemplar_FK = Ejemplares.idEjemplar
    LEFT JOIN RecursosBiblioteca
        ON Ejemplares.idRecurso_FK = RecursosBiblioteca.idRecurso
    WHERE (@idUsuario IS NULL OR Usuarios.idUsuario = @idUsuario)
    ORDER BY
        Usuarios.idUsuario,
        Prestamos.idPrestamo,
        DetallesPrestamos.idDetallePrestamo;
END;
GO