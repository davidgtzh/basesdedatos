USE BibliotecaFEI;
GO

CREATE OR ALTER PROCEDURE dbo.sps_reporte_circulacion
    @fechaInicio DATE = NULL,
    @fechaFin DATE = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        TiposRecursos.clasificacion,
        COUNT(DISTINCT Ejemplares.idEjemplar) AS totalEjemplares,
        COUNT(DISTINCT CASE
            WHEN Ejemplares.estadoConservacion = N'Bueno' THEN Ejemplares.idEjemplar
        END) AS ejemplaresBuenEstado,
        COUNT(DISTINCT CASE
            WHEN Prestamos.idPrestamo IS NOT NULL THEN DetallesPrestamos.idDetallePrestamo
        END) AS totalPrestamosEnPeriodo,
        COUNT(DISTINCT CASE
            WHEN DetallesPrestamos.idDetallePrestamo IS NOT NULL
                 AND DetallesPrestamos.fechaDevolucion IS NULL THEN Ejemplares.idEjemplar
        END) AS ejemplaresPrestadosActualmente
    FROM TiposRecursos
    LEFT JOIN Ejemplares
        ON TiposRecursos.idTipoRecurso = Ejemplares.idTipoRecurso_FK
    LEFT JOIN DetallesPrestamos
        ON Ejemplares.idEjemplar = DetallesPrestamos.idEjemplar_FK
    LEFT JOIN Prestamos
        ON DetallesPrestamos.idPrestamo_FK = Prestamos.idPrestamo
       AND (@fechaInicio IS NULL OR Prestamos.fechaSalida >= @fechaInicio)
       AND (@fechaFin IS NULL OR Prestamos.fechaSalida <= @fechaFin)
    GROUP BY
        TiposRecursos.idTipoRecurso,
        TiposRecursos.clasificacion
    ORDER BY
        totalPrestamosEnPeriodo DESC,
        TiposRecursos.clasificacion ASC;
END;
GO