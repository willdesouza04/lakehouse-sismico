# Lakehouse Sismico - Databricks Asset Bundle

Databricks Asset Bundle (DAB) project para gerenciar um lakehouse de dados de terremotos usando o padrão medalhão (bronze → silver → gold).

## Estrutura do Projeto

```
lakehouse-sismico/
├── databricks.yml              # Configuração principal do DAB
├── resources/
│   └── jobs.yml               # Definição de jobs (bronze → silver → gold)
├── src/
│   ├── bronze/
│   │   └── bronze_ingestao.py # Ingestão de dados brutos
│   ├── silver/
│   │   └── 03_silver.py       # Transformação & limpeza de dados
│   └── gold/
│       └── 04_gold.py         # Agregações de negócio
└── .databricks/               # Config local do Databricks CLI
```

## Setup

### Pré-requisitos

1. **Databricks CLI** - Instale a versão mais recente:
   ```bash
   pip install databricks-cli
   ```

2. **Databricks Account** - Tenha as credenciais do workspace prontas

### Autenticação

Configure as variáveis de ambiente:

```bash
export DATABRICKS_HOST=https://seu-workspace.cloud.databricks.com
export DATABRICKS_TOKEN=dapi...
```

Ou configure via:
```bash
databricks configure --token
```

## Deploy

### Validar Bundle

```bash
databricks bundle validate --target dev
```

### Deploy para Development

```bash
databricks bundle deploy --target dev
```

### Deploy para Production

```bash
databricks bundle deploy --target prod
```

## Executar Workflows

### Executar o pipeline completo

```bash
databricks bundle run bronze_ingestion_job --target dev
```

O pipeline executa em ordem:
1. **Bronze**: Ingestão de dados brutos
2. **Silver**: Transformação & limpeza
3. **Gold**: Agregações de negócio

## Configuração

### Variáveis

Edite `databricks.yml` para customizar:

- `catalog`: Nome do Unity Catalog (padrão: main)
- `schema`: Nome do schema (padrão: lakehouse_dev/lakehouse_prod)
- `spark_version`: Versão do Spark (padrão: 14.3.x)
- `node_type_id`: Tipo de compute (padrão: i3.xlarge)

## Documentação

- [Databricks Asset Bundles](https://docs.databricks.com/dev-tools/bundles/)
- [Bundle Examples](https://github.com/databricks/bundle-examples)
