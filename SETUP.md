# Configuração do Databricks Asset Bundle

## ✅ O que foi configurado

Seu repositório agora está pronto para usar Databricks Asset Bundle (DAB) com a estrutura medalhão:

### 📁 Estrutura Criada
```
src/
├── bronze/        → Ingestão de dados brutos
├── silver/        → Transformação e limpeza
└── gold/          → Agregações de negócio

resources/
└── jobs.yml       → Definição de 3 jobs (bronze → silver → gold)

databricks.yml    → Configuração principal do DAB
```

### 🔧 Configuração do DAB

**Variáveis disponíveis:**
- `catalog`: Catálogo Unity (padrão: main)
- `schema`: Schema (padrão: lakehouse_dev/lakehouse_prod)
- `spark_version`: Versão Spark (padrão: 14.3.x-scala2.12)
- `node_type_id`: Tipo de nó (padrão: i3.xlarge)

**Targets:**
- `dev`: Development com schema `lakehouse_dev`
- `prod`: Production com schema `lakehouse_prod`

**Jobs:**
1. `bronze_ingestion_job` - Ingestão com `bronze_ingestao.py`
2. `silver_transformation_job` - Transformação com `03_silver.py`
3. `gold_aggregation_job` - Agregação com `04_gold.py`

## 🔐 Próximos Passos

### 1. Configurar Autenticação

**Opção A: Interativa (Recomendado)**
```bash
databricks configure --token
```

**Opção B: Variáveis de Ambiente**
```bash
export DATABRICKS_HOST=https://seu-workspace.cloud.databricks.com
export DATABRICKS_TOKEN=dapi...
```

**Opção C: Arquivo de Configuração**
Crie `~/.databricks/config`:
```
[DEFAULT]
host = https://seu-workspace.cloud.databricks.com
token = dapi...
```

### 2. Validar Bundle
```bash
databricks bundle validate --target dev
```

### 3. Deploy
```bash
databricks bundle deploy --target dev
```

### 4. Executar Pipeline
```bash
# Executar job específico
databricks bundle run bronze_ingestion_job --target dev

# Ou executar via UI após deploy
```

## 📊 Customizações

### Mudar versão do Spark
Edite `databricks.yml`:
```yaml
variables:
  spark_version:
    default: 15.0.x-scala2.12
```

### Adicionar novo job
Crie nova entrada em `resources/jobs.yml`:
```yaml
resources:
  jobs:
    my_new_job:
      name: Meu Novo Job
      tasks:
        - task_key: minha_task
          notebook_task:
            notebook_path: ${workspace.root_path}/src/camada/notebook
```

### Customizar recursos de compute
Edite `resources/jobs.yml` para cada job:
```yaml
new_cluster:
  spark_version: ${var.spark_version}
  node_type_id: ${var.node_type_id}
  num_workers: 4  # Aumentar workers
```

## 🆘 Troubleshooting

**Erro: "Host not configured"**
→ Configure autenticação (ver seção 1 acima)

**Erro: "Failed to validate bundle"**
→ Execute com `--strict` para mais detalhes:
```bash
databricks bundle validate --strict --target dev
```

**Erro: "Resource not found"**
→ Verifique que os notebooks existem em `src/`

## 📚 Referências

- [Databricks Asset Bundles](https://docs.databricks.com/dev-tools/bundles/)
- [Databricks CLI](https://github.com/databricks/cli)
- [Bundle Examples](https://github.com/databricks/bundle-examples)
