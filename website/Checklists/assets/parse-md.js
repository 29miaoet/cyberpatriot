import { marked } from "https://cdn.jsdelivr.net/npm/marked@latest/lib/marked.esm.js";
import hljs from "https://cdn.jsdelivr.net/npm/@highlightjs/cdn-assets@latest/es/highlight.js";
import DOMPurify from "https://cdn.jsdelivr.net/npm/dompurify@latest/dist/purify.es.mjs";

import bash from "https://cdn.jsdelivr.net/gh/highlightjs/cdn-release@latest/build/es/languages/bash.min.js";
import yaml from "https://cdn.jsdelivr.net/gh/highlightjs/cdn-release@latest/build/es/languages/yaml.min.js";
import vim from "https://cdn.jsdelivr.net/gh/highlightjs/cdn-release@latest/build/es/languages/vim.min.js";
import powershell from "https://cdn.jsdelivr.net/gh/highlightjs/cdn-release@latest/build/es/languages/powershell.min.js";
import dos from "https://cdn.jsdelivr.net/gh/highlightjs/cdn-release@latest/build/es/languages/dos.min.js";
// Closest match is apache
import cisco from "https://cdn.jsdelivr.net/gh/highlightjs/cdn-release@latest/build/es/languages/apache.min.js";

hljs.registerLanguage("cisco", cisco);
hljs.registerLanguage("vim", vim);
hljs.registerLanguage("dos", dos);
hljs.registerLanguage("powershell", powershell);
hljs.registerLanguage("bash", bash);
hljs.registerLanguage("yaml", yaml);

const content = document.querySelector("[data-markdown]");

async function renderMarkdown() {
  const response = await fetch(content.dataset.markdown);
  if (!response.ok) throw new Error(`HTTP ${response.status}`);

  content.innerHTML = DOMPurify.sanitize(marked.parse(await response.text()));

  content.querySelectorAll("pre code").forEach((code) => {
    hljs.highlightElement(code);

    const button = document.createElement("button");
    button.className = "copy-button";
    button.textContent = "Copy";

    button.addEventListener("click", async () => {
      await navigator.clipboard.writeText(code.textContent);
      button.textContent = "Copied!";
      setTimeout(() => (button.textContent = "Copy"), 1000);
    });

    code.parentElement.append(button);
  });
}

renderMarkdown().catch(console.error);
