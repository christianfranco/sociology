#!/bin/bash
# Publica o site no GitHub Pages.
# Uso: bash publicar_github.sh
# Requer: git configurado e repositório GitHub criado.

set -e
cd "$(dirname "$0")"

echo "=== Publicador GitHub Pages ==="
echo ""

# Sincronizar ficheiros de investigação
echo "[1/4] A sincronizar ficheiros de investigação..."
RESEARCH="../research"
DOCS="docs"

cp "$RESEARCH/espiritismo.md"                         "$DOCS/espiritismo/visao_geral.md"
cp "$RESEARCH/espiritismo_2.md"                       "$DOCS/espiritismo/estudo_aprofundado.md"
cp "$RESEARCH/probabilidade_alma.md"                  "$DOCS/espiritismo/probabilidade_alma.md"
cp "$RESEARCH/falacia_obra_kardec_prova_espiritos.md" "$DOCS/espiritismo/falacia_prova_obra.md"
cp "$RESEARCH/provas_manipulacao_feb.md"              "$DOCS/filologia/provas_manipulacao_feb.md"
cp "$RESEARCH/cotejo_perguntas_chave_LE.md"           "$DOCS/filologia/cotejo_perguntas_chave.md"
cp "$RESEARCH/traducao_feb_achados.md"                "$DOCS/filologia/achados_traducao_feb.md"
cp "$RESEARCH/comparacao_traducoes_LE.md"             "$DOCS/filologia/comparacao_traducoes.md"
cp "$RESEARCH/estado_novo_feb_1944.md"                "$DOCS/filologia/estado_novo_feb_1944.md"
cp "$RESEARCH/estoicismo_livro_dos_espiritos.md"      "$DOCS/filosofia/estoicismo_le.md"
cp "$RESEARCH/capitalismo_modo_producao.md"           "$DOCS/marxismo/capitalismo_espiritismo.md"
cp "$RESEARCH/capitalismo_modo_producao_secular.md"   "$DOCS/marxismo/capitalismo_secular.md"
cp "$RESEARCH/guerra_ira_2025_2026_marxismo.md"       "$DOCS/marxismo/guerra_ira_2025.md"
cp "../docs/bibliografy.md"                           "$DOCS/referencias/bibliography.md"
cp "../docs/glossary.md"                              "$DOCS/referencias/glossary.md"
cp "../docs/history.md"                               "$DOCS/referencias/history.md"

echo "      Ficheiros sincronizados."

# Build do site
echo "[2/4] A construir o site..."
mkdocs build --clean
echo "      Build concluído."

# Commit e push
echo "[3/4] A publicar no GitHub..."
git add -A
git commit -m "Actualização do site — $(date '+%Y-%m-%d %H:%M')" || echo "      Nada para commitar."
git push origin main
echo "      Push concluído."

# Deploy para GitHub Pages
echo "[4/4] A fazer deploy para GitHub Pages..."
mkdocs gh-deploy --force
echo ""
echo "=== PUBLICADO ==="
echo "URL: $(grep site_url mkdocs.yml | awk '{print $2}')"
