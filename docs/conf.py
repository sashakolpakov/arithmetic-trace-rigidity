from __future__ import annotations

project = "Arithmetic Trace Rigidity"
author = ""
copyright = ""

extensions = ["sphinx.ext.mathjax", "myst_parser"]
myst_enable_extensions = ["dollarmath"]
templates_path = ["_templates"]
exclude_patterns = ["_build", "Thumbs.db", ".DS_Store"]

root_doc = "index"
nitpicky = True
numfig = True
smartquotes = False
math_eqref_format = "({number})"

html_theme = "furo"
html_title = project
html_baseurl = "https://sashakolpakov.github.io/arithmetic-trace-rigidity/"
# Serve only these three generated files from the site root. Readers can
# bookmark the PDFs independently of the changing Git tree.
html_extra_path = [
    "../manuscripts/compact-trace-rigidity.pdf",
    "../manuscripts/trace-gap-companion.pdf",
    "../manuscripts/positive-trace-gap.pdf",
]
html_static_path = ["_static"]
html_css_files = ["custom.css"]
html_show_sourcelink = True
html_show_copyright = False
html_theme_options = {
    "source_repository": "https://github.com/sashakolpakov/arithmetic-trace-rigidity/",
    "source_branch": "main",
    "source_directory": "docs/",
    "footer_icons": [
        {
            "name": "GitHub",
            "url": "https://github.com/sashakolpakov/arithmetic-trace-rigidity",
            "html": """
                <svg stroke="currentColor" fill="currentColor" stroke-width="0"
                     viewBox="0 0 16 16" aria-hidden="true" height="1em"
                     width="1em" xmlns="http://www.w3.org/2000/svg">
                  <path d="M8 0C3.58 0 0 3.64 0 8.13c0 3.59 2.29 6.64 5.47 7.71.4.08.55-.18.55-.39 0-.19-.01-.83-.01-1.51-2.01.38-2.53-.5-2.69-.96-.09-.23-.48-.96-.82-1.15-.28-.15-.68-.53-.01-.54.63-.01 1.08.59 1.23.83.72 1.23 1.87.88 2.33.67.07-.53.28-.88.51-1.08-1.78-.21-3.64-.91-3.64-4.02 0-.89.31-1.62.82-2.19-.08-.21-.36-1.04.08-2.16 0 0 .67-.22 2.2.84A7.5 7.5 0 018 3.91a7.5 7.5 0 012 .27c1.53-1.06 2.2-.84 2.2-.84.44 1.12.16 1.95.08 2.16.51.57.82 1.3.82 2.19 0 3.12-1.87 3.81-3.65 4.02.29.25.54.74.54 1.51 0 1.09-.01 1.97-.01 2.24 0 .21.15.47.55.39A8.05 8.05 0 0016 8.13C16 3.64 12.42 0 8 0z"></path>
                </svg>
            """,
            "class": "",
        }
    ],
}
