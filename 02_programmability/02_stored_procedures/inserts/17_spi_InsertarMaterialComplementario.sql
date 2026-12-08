USE BibliotecaFEI;
GO
/* Procedimiento: dbo.spi_material_complementario
   Objetivo: Alta de material complementario y un ejemplar, con autores y editoriales.
   Autor: Antonio Gomez Valentin. Requerimiento: alta de recursos (fase 3).
   Parametros: tipos declarados; copia > 0, anio > 1900 o NULL,
   autores/editoriales separados por | (NULL cuando no se conocen).
   Salida: idRecurso, idEjemplar. Ejecutar como usuario autorizado (EXECUTE).
   Errores: THROW 50001-50009 y restricciones del esquema; rollback atomico.
   Pruebas: archivo 05_pruebas_recursos.sql. No asigna permisos globales.
   Alta de un recurso nuevo; para copias adicionales se necesita otra operacion.
*/
CREATE OR ALTER PROCEDURE dbo.spi_material_complementario
    @titulo NVARCHAR(200),
    @anioPublicacion INT,
    @lugarPublicacion NVARCHAR(100),
    @autores NVARCHAR(MAX), -- nombres separados por |
    @editoriales NVARCHAR(MAX), -- nombres separados por |
    @tipoMaterial NVARCHAR(50),
    @formato NVARCHAR(30),
    @numeroCopia INT,
    @estadoConservacion NVARCHAR(30),
    @piso NVARCHAR(20),
    @seccion NVARCHAR(50),
    @mueble NVARCHAR(50),
    @signaturaTopografica NVARCHAR(50),
    @idRecurso INT = NULL OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    SET @idRecurso = NULL;

    IF NULLIF(LTRIM(RTRIM(@titulo)), N'') IS NULL
        THROW 50001, 'El titulo es obligatorio.', 1;
    IF @anioPublicacion IS NOT NULL AND @anioPublicacion <= 1900
        THROW 50002, 'El anio debe ser mayor que 1900 (restriccion v4).', 1;
    IF @numeroCopia IS NULL OR @numeroCopia <= 0
        THROW 50003, 'El numero de copia debe ser mayor que cero.', 1;
    IF NULLIF(LTRIM(RTRIM(@estadoConservacion)), N'') IS NULL
       OR NULLIF(LTRIM(RTRIM(@piso)), N'') IS NULL
       OR NULLIF(LTRIM(RTRIM(@seccion)), N'') IS NULL
       OR NULLIF(LTRIM(RTRIM(@mueble)), N'') IS NULL
       OR NULLIF(LTRIM(RTRIM(@signaturaTopografica)), N'') IS NULL
        THROW 50004, 'Los datos del ejemplar no pueden estar vacios.', 1;
    IF NULLIF(LTRIM(RTRIM(@formato)), N'') IS NULL
        THROW 50005, 'El formato es obligatorio.', 1;
    IF EXISTS (SELECT 1 FROM STRING_SPLIT(@autores, N'|') WHERE LEN(LTRIM(RTRIM(value))) > 120)
       OR EXISTS (SELECT 1 FROM STRING_SPLIT(@editoriales, N'|') WHERE LEN(LTRIM(RTRIM(value))) > 100)
        THROW 50006, 'Nombre de autor o editorial demasiado largo.', 1;
    IF NULLIF(LTRIM(RTRIM(@tipoMaterial)), N'') IS NULL
        THROW 50007, 'El tipo de material es obligatorio.', 1;

    BEGIN TRY
        BEGIN TRANSACTION;
        IF EXISTS (SELECT 1 FROM dbo.RecursosBiblioteca AS r WITH (UPDLOCK, HOLDLOCK)
                   INNER JOIN dbo.MaterialesComplementarios AS t ON t.idRecurso_FK = r.idRecurso
                   WHERE r.titulo = @titulo AND (r.anioPublicacion = @anioPublicacion
                        OR (r.anioPublicacion IS NULL AND @anioPublicacion IS NULL)))
            THROW 50009, 'Ya existe un recurso de este tipo con el mismo titulo y anio.', 1;

        DECLARE @idTipoRecurso INT, @idEjemplar INT;
        SELECT @idTipoRecurso = idTipoRecurso
        FROM dbo.TiposRecursos WITH (UPDLOCK, HOLDLOCK)
        WHERE clasificacion = N'Material complementario';

        IF @idTipoRecurso IS NULL
        BEGIN
            INSERT INTO dbo.TiposRecursos (clasificacion) VALUES (N'Material complementario');
            SET @idTipoRecurso = CONVERT(INT, SCOPE_IDENTITY());
        END;

        INSERT INTO dbo.RecursosBiblioteca (titulo, anioPublicacion, lugarPublicacion)
        VALUES (@titulo, @anioPublicacion, @lugarPublicacion);
        SET @idRecurso = CONVERT(INT, SCOPE_IDENTITY());

        INSERT INTO dbo.MaterialesComplementarios (idRecurso_FK, tipoMaterial, formato)
        VALUES (@idRecurso, @tipoMaterial, @formato);

        DECLARE @nombresAutores TABLE (nombre NVARCHAR(120) PRIMARY KEY);
        DECLARE @nombresEditoriales TABLE (nombre NVARCHAR(100) PRIMARY KEY);

        INSERT INTO @nombresAutores (nombre)
        SELECT DISTINCT LTRIM(RTRIM(value)) FROM STRING_SPLIT(@autores, N'|')
        WHERE NULLIF(LTRIM(RTRIM(value)), N'') IS NOT NULL;

        INSERT INTO @nombresEditoriales (nombre)
        SELECT DISTINCT LTRIM(RTRIM(value)) FROM STRING_SPLIT(@editoriales, N'|')
        WHERE NULLIF(LTRIM(RTRIM(value)), N'') IS NOT NULL;

        INSERT INTO dbo.Autores (nombreAutor)
        SELECT n.nombre FROM @nombresAutores AS n
        WHERE NOT EXISTS (SELECT 1 FROM dbo.Autores AS a WITH (UPDLOCK, HOLDLOCK)
                          WHERE a.nombreAutor = n.nombre);

        INSERT INTO dbo.RecursosAutores (idRecurso_FK, idAutor_FK)
        SELECT @idRecurso, MIN(a.idAutor)
        FROM dbo.Autores AS a INNER JOIN @nombresAutores AS n ON n.nombre = a.nombreAutor
        GROUP BY n.nombre;

        INSERT INTO dbo.Editoriales (nombreEditorial)
        SELECT n.nombre FROM @nombresEditoriales AS n
        WHERE NOT EXISTS (SELECT 1 FROM dbo.Editoriales AS e WITH (UPDLOCK, HOLDLOCK)
                          WHERE e.nombreEditorial = n.nombre);

        INSERT INTO dbo.RecursosEditoriales (idRecurso_FK, idEditorial_FK)
        SELECT @idRecurso, e.idEditorial
        FROM dbo.Editoriales AS e INNER JOIN @nombresEditoriales AS n ON n.nombre = e.nombreEditorial;

        INSERT INTO dbo.Ejemplares
            (idRecurso_FK, idTipoRecurso_FK, numeroCopia, estadoConservacion,
             piso, seccion, mueble, signaturaTopografica)
        VALUES (@idRecurso, @idTipoRecurso, @numeroCopia, @estadoConservacion,
                @piso, @seccion, @mueble, @signaturaTopografica);
        SET @idEjemplar = CONVERT(INT, SCOPE_IDENTITY());

        COMMIT TRANSACTION;
        SELECT @idRecurso AS idRecurso, @idEjemplar AS idEjemplar;
    END TRY
    BEGIN CATCH
        IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
        SET @idRecurso = NULL;
        THROW;
    END CATCH;
END;
GO
