; Reemplaza las inyecciones de nvim-treesitter para Liquid (sin ";; extends").
; Igual que las de serie, pero el contenido del template se inyecta según la extensión
; usando la directiva set-lang-by-filetype! definida en lua/plugins/liquid.lua
((template_content) @injection.content
  (#set-lang-by-filetype! "liquid" "html")
  (#set-lang-by-filetype! "js.liquid" "javascript")
  (#set-lang-by-filetype! "css.liquid" "css")
  (#set-lang-by-filetype! "scss.liquid" "scss")
  (#set! injection.combined))

(javascript_statement
  (js_content) @injection.content
  (#set! injection.language "javascript")
  (#set! injection.combined))

(schema_statement
  (json_content) @injection.content
  (#set! injection.language "json")
  (#set! injection.combined))

(style_statement
  (style_content) @injection.content
  (#set! injection.language "css")
  (#set! injection.combined))

((front_matter) @injection.content
  (#set! injection.language "yaml")
  (#offset! @injection.content 1 0 -1 0)
  (#set! injection.include-children))

((comment) @injection.content
  (#set! injection.language "comment"))
