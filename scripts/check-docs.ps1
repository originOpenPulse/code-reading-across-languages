$ErrorActionPreference = "Stop"

$required = @(
  "README.md",
  "LICENSE",
  "CONTRIBUTING.md",
  "QUALITY.md",
  "ROADMAP.md",
  "00-map/why-many-languages.md",
  "00-map/content-gap-analysis.md",
  "00-map/glossary.md",
  "00-map/reading-checklist.md",
  "00-map/type-system-map.md",
  "01-values-and-types/primitives.md",
  "01-values-and-types/references.md",
  "02-syntax-and-symbols/symbols-and-declarations.md",
  "03-control-flow-and-concurrency/async-sync-concurrency.md",
  "04-runtime-and-memory/runtime-memory-model.md",
  "05-modules-and-ecosystem/modules-build-ecosystem.md",
  "06-code-reading-labs/lab-plan.md",
  "06-code-reading-labs/minimal-implementations.md",
  "07-error-handling/error-handling.md",
  "08-abstraction-and-generics/abstraction-and-generics.md",
  "09-testing-debugging-logging/testing-debugging-logging.md",
  "10-standard-library-and-idioms/standard-library-and-idioms.md",
  "real-repo-reading/README.md",
  "real-repo-reading/java-thealgorithms-note.md",
  "real-repo-reading/python-thealgorithms-note.md",
  "real-repo-reading/rust-rustlings-note.md",
  "real-repo-reading/typescript-type-challenges-note.md",
  "templates/code-reading-note.md",
  "templates/language-comparison-card.md"
)

$missing = $required | Where-Object { -not (Test-Path $_) }
if ($missing.Count -gt 0) {
  Write-Error ("Missing required files: " + ($missing -join ", "))
}

$mdFiles = Get-ChildItem -Recurse -Filter "*.md" | Where-Object {
  $_.FullName -notmatch "\\.git\\" -and $_.FullName -notmatch "\\.github\\"
}

foreach ($file in $mdFiles) {
  $text = Get-Content -Encoding UTF8 $file.FullName -Raw
  if ($text -notmatch "^#\s+") {
    Write-Error "Markdown file has no H1: $($file.FullName)"
  }
  if ($text -match "TODO|FIXME|待补") {
    Write-Error "Markdown file contains unfinished marker: $($file.FullName)"
  }
}

Write-Host "Documentation check passed. Files checked: $($mdFiles.Count)"
