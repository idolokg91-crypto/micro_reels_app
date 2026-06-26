CREATE TABLE videos (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  title TEXT NOT NULL,
  video_url TEXT NOT NULL,
  creator_username TEXT NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Insertar un video de prueba
INSERT INTO videos (title, video_url, creator_username)
VALUES (
  '¡Este video viene directamente desde la base de datos en la nube! ☁️',
  'https://assets.mixkit.co/videos/preview/mixkit-tree-with-yellow-flowers-42210-large.mp4',
  '@profe_supabase'
);
