#!/bin/bash
# Setup script for Databricks Asset Bundle

echo "🚀 Databricks Asset Bundle Setup"
echo "================================"

# Check Databricks CLI
if ! command -v databricks &> /dev/null; then
    echo "❌ Databricks CLI not installed"
    echo "Install with: pip install databricks-cli"
    exit 1
fi

echo "✅ Databricks CLI found"

# Check environment
if [ -z "$DATABRICKS_HOST" ] && [ -z "$DATABRICKS_TOKEN" ]; then
    echo ""
    echo "⚠️  Databricks credentials not configured"
    echo ""
    echo "Configure authentication with one of these methods:"
    echo "1. Interactive: databricks configure --token"
    echo "2. Environment variables:"
    echo "   export DATABRICKS_HOST=https://your-workspace.cloud.databricks.com"
    echo "   export DATABRICKS_TOKEN=dapi..."
    echo "3. Config file: ~/.databricks/config"
    echo ""
fi

# Validate bundle
echo ""
echo "Validating bundle configuration..."
databricks bundle validate --target dev

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Bundle configuration is valid!"
    echo ""
    echo "Next steps:"
    echo "  1. Deploy: databricks bundle deploy --target dev"
    echo "  2. Run: databricks bundle run bronze_ingestion_job --target dev"
else
    echo ""
    echo "❌ Bundle validation failed"
    echo "Check the errors above and fix databricks.yml"
fi
