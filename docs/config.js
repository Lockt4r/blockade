// Zugangsdaten für die gemeinsame Galerie (Supabase → Project Settings → API).
// Der "anon" bzw. "publishable" Key ist für Webseiten gedacht und darf öffentlich sein.
// Leer lassen = Bilder werden nur auf dem jeweiligen Gerät gespeichert.
window.BLOCKADE_CONFIG = {
  supabaseUrl: "",   // z. B. "https://abcdefgh.supabase.co"
  supabaseKey: "",   // z. B. "sb_publishable_..." oder der lange "anon"-Key
};
