USE BibliotecaFEI;
GO


/* 1. CREACIÓN DE ROLES DE BASE DE DATOS */

IF NOT EXISTS (SELECT 1 FROM sys.database_principals WHERE name = N'rolBiblioteca' AND type = 'R')
    CREATE ROLE rolBiblioteca;

IF NOT EXISTS (SELECT 1 FROM sys.database_principals WHERE name = N'rolAlumno' AND type = 'R')
    CREATE ROLE rolAlumno;

IF NOT EXISTS (SELECT 1 FROM sys.database_principals WHERE name = N'rolDocente' AND type = 'R')
    CREATE ROLE rolDocente;
GO

/*   2. CREACIÓN DE USUARIOS DE BASE DE DATOS (SIN CONTRASEÑAS)  */
  
IF NOT EXISTS (SELECT 1 FROM sys.database_principals WHERE name = N'usrBiblioteca')
    CREATE USER usrBiblioteca WITHOUT LOGIN;

IF NOT EXISTS (SELECT 1 FROM sys.database_principals WHERE name = N'usrAlumno')
    CREATE USER usrAlumno WITHOUT LOGIN;

IF NOT EXISTS (SELECT 1 FROM sys.database_principals WHERE name = N'usrDocente')
    CREATE USER usrDocente WITHOUT LOGIN;
GO

/*   3. ROLES   */
  
ALTER ROLE rolBiblioteca ADD MEMBER usrBiblioteca;
ALTER ROLE rolAlumno ADD MEMBER usrAlumno;
ALTER ROLE rolDocente ADD MEMBER usrDocente;
GO

/* PERMISOS SOBRE PROCEDIMIENTOS */

-- rolBiblioteca: acceso a los tres reportes operativos
GRANT EXECUTE ON OBJECT::dbo.sps_reporte_adeudos_alumnos TO rolBiblioteca;
GRANT EXECUTE ON OBJECT::dbo.sps_reporte_prestamos_usuario TO rolBiblioteca;
GRANT EXECUTE ON OBJECT::dbo.sps_reporte_circulacion TO rolBiblioteca;

-- rolDocente: solo reporte estadístico de circulación
GRANT EXECUTE ON OBJECT::dbo.sps_reporte_circulacion TO rolDocente;
DENY EXECUTE ON OBJECT::dbo.sps_reporte_adeudos_alumnos TO rolDocente;
DENY EXECUTE ON OBJECT::dbo.sps_reporte_prestamos_usuario TO rolDocente;

-- rolAlumno: sin acceso a reportes administrativos ni de terceros
DENY EXECUTE ON OBJECT::dbo.sps_reporte_adeudos_alumnos TO rolAlumno;
DENY EXECUTE ON OBJECT::dbo.sps_reporte_prestamos_usuario TO rolAlumno;
DENY EXECUTE ON OBJECT::dbo.sps_reporte_circulacion TO rolAlumno;
GO

/*   4. PERMISOS POR ROL  */

-- lectura para Alumno y Docente
GRANT SELECT ON OBJECT::dbo.RecursosBiblioteca TO rolAlumno, rolDocente;
GRANT SELECT ON OBJECT::dbo.TiposRecursos TO rolAlumno, rolDocente;
GRANT SELECT ON OBJECT::dbo.Autores TO rolAlumno, rolDocente;
GRANT SELECT ON OBJECT::dbo.Editoriales TO rolAlumno, rolDocente;
GRANT SELECT ON OBJECT::dbo.RecursosAutores TO rolAlumno, rolDocente;
GRANT SELECT ON OBJECT::dbo.RecursosEditoriales TO rolAlumno, rolDocente;
GRANT SELECT ON OBJECT::dbo.Libros TO rolAlumno, rolDocente;
GRANT SELECT ON OBJECT::dbo.LibrosLiterarios TO rolAlumno, rolDocente;
GRANT SELECT ON OBJECT::dbo.LibrosReferencia TO rolAlumno, rolDocente;
GRANT SELECT ON OBJECT::dbo.Videos TO rolAlumno, rolDocente;
GRANT SELECT ON OBJECT::dbo.Tesis TO rolAlumno, rolDocente;
GRANT SELECT ON OBJECT::dbo.MaterialesComplementarios TO rolAlumno, rolDocente;
GRANT SELECT ON OBJECT::dbo.RecursosElectronicos TO rolAlumno, rolDocente;
GRANT SELECT ON OBJECT::dbo.Ejemplares TO rolAlumno, rolDocente;
GRANT SELECT ON OBJECT::dbo.PoliticasPrestamos TO rolAlumno, rolDocente;
GRANT SELECT ON OBJECT::dbo.Carreras TO rolAlumno, rolDocente;

GRANT SELECT ON OBJECT::dbo.Estudiantes TO rolAlumno;
GRANT SELECT ON OBJECT::dbo.Maestros TO rolDocente;

DENY SELECT, INSERT, UPDATE, DELETE ON OBJECT::dbo.Sanciones TO rolAlumno, rolDocente;
DENY INSERT, UPDATE, DELETE ON OBJECT::dbo.PoliticasPrestamos TO rolAlumno, rolDocente;

GRANT SELECT, INSERT, UPDATE ON OBJECT::dbo.RecursosBiblioteca TO rolBiblioteca;
GRANT SELECT, INSERT, UPDATE ON OBJECT::dbo.TiposRecursos TO rolBiblioteca;
GRANT SELECT, INSERT, UPDATE ON OBJECT::dbo.Autores TO rolBiblioteca;
GRANT SELECT, INSERT, UPDATE ON OBJECT::dbo.Editoriales TO rolBiblioteca;
GRANT SELECT, INSERT, UPDATE ON OBJECT::dbo.RecursosAutores TO rolBiblioteca;
GRANT SELECT, INSERT, UPDATE ON OBJECT::dbo.RecursosEditoriales TO rolBiblioteca;
GRANT SELECT, INSERT, UPDATE ON OBJECT::dbo.Libros TO rolBiblioteca;
GRANT SELECT, INSERT, UPDATE ON OBJECT::dbo.LibrosLiterarios TO rolBiblioteca;
GRANT SELECT, INSERT, UPDATE ON OBJECT::dbo.LibrosReferencia TO rolBiblioteca;
GRANT SELECT, INSERT, UPDATE ON OBJECT::dbo.Videos TO rolBiblioteca;
GRANT SELECT, INSERT, UPDATE ON OBJECT::dbo.Tesis TO rolBiblioteca;
GRANT SELECT, INSERT, UPDATE ON OBJECT::dbo.MaterialesComplementarios TO rolBiblioteca;
GRANT SELECT, INSERT, UPDATE ON OBJECT::dbo.RecursosElectronicos TO rolBiblioteca;
GRANT SELECT, INSERT, UPDATE ON OBJECT::dbo.Ejemplares TO rolBiblioteca;
GRANT SELECT, INSERT, UPDATE ON OBJECT::dbo.PoliticasPrestamos TO rolBiblioteca;
GRANT SELECT, INSERT, UPDATE ON OBJECT::dbo.Prestamos TO rolBiblioteca;
GRANT SELECT, INSERT, UPDATE ON OBJECT::dbo.DetallesPrestamos TO rolBiblioteca;
GRANT SELECT, INSERT, UPDATE ON OBJECT::dbo.Sanciones TO rolBiblioteca;
GRANT SELECT, INSERT, UPDATE ON OBJECT::dbo.Usuarios TO rolBiblioteca;
GRANT SELECT, INSERT, UPDATE ON OBJECT::dbo.Estudiantes TO rolBiblioteca;
GRANT SELECT, INSERT, UPDATE ON OBJECT::dbo.Maestros TO rolBiblioteca;
GRANT SELECT, INSERT, UPDATE ON OBJECT::dbo.UsuariosTelefonos TO rolBiblioteca;
GRANT SELECT, INSERT, UPDATE ON OBJECT::dbo.Carreras TO rolBiblioteca;

GO
