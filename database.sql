-- ============================================
-- EJECUTAR EN: Supabase → SQL Editor
-- ============================================

-- 1. Tabla usuarios
CREATE TABLE IF NOT EXISTS usuarios (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  email VARCHAR(255),
  nombre VARCHAR(255),
  rol VARCHAR(50) NOT NULL DEFAULT 'limpiaparabrisas',
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 2. Tabla personas (limpiaparabrisas)
CREATE TABLE IF NOT EXISTS personas (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  usuario_id UUID NOT NULL REFERENCES usuarios(id) ON DELETE CASCADE,
  nombre VARCHAR(255) NOT NULL,
  edad INTEGER,
  zona VARCHAR(255),
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 3. Tabla organizaciones (ONG/Municipio)
CREATE TABLE IF NOT EXISTS organizaciones (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  usuario_id UUID NOT NULL REFERENCES usuarios(id) ON DELETE CASCADE,
  nombre VARCHAR(255),
  organizacion VARCHAR(255),
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 4. Tabla oportunidades
CREATE TABLE IF NOT EXISTS oportunidades (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  titulo VARCHAR(255) NOT NULL,
  descripcion TEXT,
  organizacion VARCHAR(255),
  contacto VARCHAR(255),
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 5. Tabla atenciones
CREATE TABLE IF NOT EXISTS atenciones (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  persona_id UUID NOT NULL REFERENCES personas(id) ON DELETE CASCADE,
  oportunidad_id UUID REFERENCES oportunidades(id),
  fecha DATE DEFAULT CURRENT_DATE,
  observaciones TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ============================================
-- RLS: desactivar para pruebas rápidas
-- (en producción activar y crear policies)
-- ============================================
ALTER TABLE usuarios       DISABLE ROW LEVEL SECURITY;
ALTER TABLE personas       DISABLE ROW LEVEL SECURITY;
ALTER TABLE organizaciones DISABLE ROW LEVEL SECURITY;
ALTER TABLE oportunidades  DISABLE ROW LEVEL SECURITY;
ALTER TABLE atenciones     DISABLE ROW LEVEL SECURITY;

-- ============================================
-- DATOS DE PRUEBA — Oportunidades
-- ============================================
INSERT INTO oportunidades (titulo, descripcion, organizacion, contacto) VALUES
('Capacitación laboral gratuita',
 'Talleres de carpintería y electricidad para personas en situación vulnerable. Duración: 3 meses.',
 'ONG Manos Unidas', '987-654-321'),
('Apoyo alimentario semanal',
 'Entrega de canasta básica todos los viernes de 9am a 12pm en el local central.',
 'Municipalidad de Lima', '01-432-1234'),
('Atención médica gratuita',
 'Consultas médicas generales sin costo. Se entrega medicamento básico incluido.',
 'Cruz Roja Peruana', 'salud@cruzroja.pe'),
('Apoyo escolar para hijos',
 'Refuerzo escolar gratuito de lunes a viernes para hijos en edad escolar.',
 'ONG Futuro Brillante', '956-789-012'),
('Microcrédito para emprendimiento',
 'Préstamos de hasta S/500 sin interés para emprendimientos pequeños.',
 'Banco de la Nación', '01-311-9000');
