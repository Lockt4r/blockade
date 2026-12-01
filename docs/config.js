// Zugangsdaten für die gemeinsame Galerie (Supabase → Project Settings → API).
// Der "anon" bzw. "publishable" Key ist für Webseiten gedacht und darf öffentlich sein.
// Leer lassen = Bilder werden nur auf dem jeweiligen Gerät gespeichert.
window.BLOCKADE_CONFIG = {
  supabaseUrl: "https://ipoqbgfzhxgqlmrbpiky.supabase.co/rest/v1/",   // z. B. "https://abcdefgh.supabase.co"
  supabaseKey: "sb_publishable_5kMAfOZSjz1MVWsqBFDMfw_WA4Ax7ud",   // z. B. "sb_publishable_..." oder der lange "anon"-Key
};
