# Plataforma de Apoyo — Limpiaparabrisas

## Paso 1 — Supabase
1. Entra a https://app.supabase.com → tu proyecto → SQL Editor
2. Pega y ejecuta TODO el contenido de `database.sql`
3. Listo, las tablas y datos de prueba quedan creados

## Paso 2 — Subir a GitHub
```bash
git init
git add .
git commit -m "feat: sistema completo limpiaparabrisas"
git branch -M main
git remote add origin https://github.com/TU_USUARIO/limpiaparabrisas.git
git push -u origin main
```

## Paso 3 — Vercel (despliegue automático)
1. Entra a https://vercel.com → Add New Project
2. Importa tu repositorio GitHub
3. Click en Deploy → Vercel genera tu URL pública

## Paso 4 — GitHub Actions (CI/CD)
En tu repo GitHub → Settings → Secrets → Actions, agrega:
- `VERCEL_TOKEN` → https://vercel.com/account/tokens
- `VERCEL_ORG_ID` → Vercel → Settings → General
- `VERCEL_PROJECT_ID` → tu proyecto Vercel → Settings → General

A partir de aquí, cada `git push` a main despliega automáticamente.

## Flujo de usuarios
- **Limpiaparabrisas**: Login → Dashboard → Oportunidades / Historial / Perfil
- **ONG / Municipio**: Login → Panel con lista de personas y buscador
