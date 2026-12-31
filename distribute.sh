#!/bin/bash
# Recompose all template CLAUDE.md files from prompt fragments.
# Each line below is both the manifest entry and the invocation for one template.
# tooling-playbooks is excluded — hand-written Ansible-specific CLAUDE.md.

set -euo pipefail

cd "$(dirname "$0")"
BASE="$(cd ..; pwd)"

compose() {
    local template=$1; shift
    ./compose.sh "$BASE/$template" "$@"
}

SW=prompts/software
ME=prompts/mech-elec

# software templates
compose python-base               $SW/CLAUDE.md $SW/language/python-base.md
compose python-circuitpython      $SW/CLAUDE.md $SW/language/python-base.md $SW/project-types/python-circuitpython.md
compose python-fastapi            $SW/CLAUDE.md $SW/language/python-base.md $SW/project-types/python-fastapi.md
compose python-fastapi-tortoise   $SW/CLAUDE.md $SW/language/python-base.md $SW/project-types/python-fastapi.md
compose python-mcp-server         $SW/CLAUDE.md $SW/language/python-base.md $SW/project-types/python-mcp-server.md
compose python-ml-pipeline        $SW/CLAUDE.md $SW/language/python-base.md $SW/project-types/python-ml-pipeline.md
compose python-pydantic-ai        $SW/CLAUDE.md $SW/language/python-base.md $SW/project-types/python-pydantic-ai.md
compose rust-base                 $SW/CLAUDE.md $SW/language/rust-base.md
compose rust-embassy              $SW/CLAUDE.md $SW/language/rust-base.md $SW/project-types/rust-embassy.md
compose typescript-base           $SW/CLAUDE.md $SW/language/typescript-base.md
compose typescript-ecommerce-medusa $SW/CLAUDE.md $SW/language/typescript-base.md $SW/project-types/typescript-ecommerce-medusa.md
compose typescript-nestjs-typeorm $SW/CLAUDE.md $SW/language/typescript-base.md $SW/project-types/typescript-nestjs-typeorm.md
compose typescript-react-web      $SW/CLAUDE.md $SW/language/typescript-base.md $SW/project-types/typescript-react.md
compose typescript-react-mobile   $SW/CLAUDE.md $SW/language/typescript-base.md $SW/project-types/typescript-react.md

# mech-elec templates
compose electrical-pcb            $ME/CLAUDE.md $ME/electrical/base.md
compose mechanical-model          $ME/CLAUDE.md $ME/mechanical/base.md
compose industrial-design         $ME/CLAUDE.md $ME/industrial/base.md
