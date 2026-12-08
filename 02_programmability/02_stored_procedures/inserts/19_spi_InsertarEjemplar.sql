USE BibliotecaFEI;
GO

CREATE PROCEDURE sp_InsertarEjemplar
    @idRecurso_FK INT,
    @idTipoRecurso_FK INT,
    @numeroCopia INT,
    @estadoConservacion NVARCHAR(30),
    @piso NVARCHAR(20),
    @seccion NVARCHAR(50),
    @mueble NVARCHAR(50),
    @signaturaTopografica NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO Ejemplares (
        idRecurso_FK, idTipoRecurso_FK, numeroCopia, estadoConservacion,
        piso, seccion, mueble, signaturaTopografica
    )
    VALUES (
        @idRecurso_FK, @idTipoRecurso_FK, @numeroCopia, @estadoConservacion,
        @piso, @seccion, @mueble, @signaturaTopografica
    );
END;
GO

-- Ejemplo de uso:
-- EXEC sp_InsertarEjemplar 1, 1, 1, 'Bueno', 'Planta Baja', 'Computación', 'Estante A', 'QA76.9 S55';
