# 🚀 MicroReels App - Plataforma de Micro-Cursos

¡Bienvenido al repositorio de **MicroReels App**! Una aplicación móvil nativa desarrollada en **Flutter** y potenciada por **Supabase**, diseñada con un feed vertical infinito para el aprendizaje rápido a través de micro-videos, monetización integrada y despliegue automatizado.

---

## 🛠️ Arquitectura del Proyecto

* **Frontend:** Flutter 3.24.x (Dart 3.4+)
* **Backend & Base de Datos:** Supabase (Auth, PostgreSQL, Realtime)
* **Monetización:** Google AdMob (Anuncios Intersticiales)
* **CI/CD / Despliegue:** GitHub Actions (Compilación y firma automática en hosts x86_64)

---

## 🚀 Despliegue Automatizado (CI/CD)

Este proyecto está configurado para que **no tengas que compilar ni firmar la app a mano**. Gracias a GitHub Actions, el flujo de publicación es 100% automático:

```text
Tu Código ──> git push ──> GitHub Actions ──> Compilación y Firma (.aab) ──> Google Play Store (Internal) 🚀
```
