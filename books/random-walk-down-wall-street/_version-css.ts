// Version the rendered stylesheet, including when Quarto uses --output-dir.
const output = Deno.env.get("QUARTO_PROJECT_OUTPUT_DIR");
if (!output) throw new Error("Missing Quarto output directory");
const css = await Deno.readFile(`${output}/styles.css`);
const digest = await crypto.subtle.digest("SHA-256", css);
const version = Array.from(new Uint8Array(digest).slice(0, 8),
  byte => byte.toString(16).padStart(2, "0")).join("");

// Refresh all chapters even when only the stylesheet was edited.
for (const dir of [output, `${output}/chapters`]) {
  for await (const entry of Deno.readDir(dir)) {
    if (!entry.isFile || !entry.name.endsWith(".html")) continue;
    const path = `${dir}/${entry.name}`;
    const html = await Deno.readTextFile(path);
    const link = /(<link\b[^>]*\bhref=["'](?:\.\.?\/)*styles\.css)(?:\?v=[\da-f]+)?(?=["'])/i;
    if (!link.test(html)) throw new Error(`Missing styles.css in ${path}`);
    const updated = html.replace(link, `$1?v=${version}`);
    if (updated !== html) await Deno.writeTextFile(path, updated);
  }
}
