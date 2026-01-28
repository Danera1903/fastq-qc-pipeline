# 🧬 FASTQ Quality Control Pipeline

Pipeline automatizado de controle de qualidade para arquivos FASTQ usando Nextflow, FastQC e MultiQC.

![Nextflow](https://img.shields.io/badge/Nextflow-25.10.3-23B2A2?logo=nextflow)
![FastQC](https://img.shields.io/badge/FastQC-latest-green)
![MultiQC](https://img.shields.io/badge/MultiQC-latest-blue)

## 📋 Sobre o Projeto

Pipeline de bioinformática desenvolvido para automatizar a análise de qualidade de dados de sequenciamento de nova geração (NGS). Utiliza workflow management system (Nextflow) para orquestrar ferramentas padrão da indústria, garantindo reprodutibilidade e escalabilidade.

## ✨ Funcionalidades

- ✅ **Análise automatizada** de múltiplos arquivos FASTQ
- ✅ **Processamento paralelo** para melhor performance
- ✅ **Relatórios individuais** (FastQC) por amostra
- ✅ **Relatório consolidado** (MultiQC) com visualizações interativas
- ✅ **Pipeline reprodutível** e versionado
- ✅ **Fácil escalabilidade** para centenas de amostras

## 🔬 Workflow
```
Arquivos FASTQ
    ↓
FastQC (análise individual)
    ↓
MultiQC (consolidação)
    ↓
Relatório HTML interativo
```

## 📊 Métricas Analisadas

- **Sequence Quality Scores** - Qualidade por base
- **Per Base Sequence Content** - Composição nucleotídica
- **GC Content Distribution** - Distribuição do conteúdo GC
- **Sequence Length Distribution** - Distribuição de tamanhos
- **Duplication Levels** - Níveis de duplicação
- **Overrepresented Sequences** - Sequências super-representadas
- **Adapter Content** - Contaminação por adaptadores

## 🚀 Como Usar

### Pré-requisitos

- Nextflow (≥ 25.10.3)
- Java (≥ 11)
- FastQC
- MultiQC
- Python 3

### Instalação das Dependências

**Ubuntu/WSL:**
```bash
# Instalar Java
sudo apt update
sudo apt install openjdk-17-jdk

# Instalar Nextflow
curl -s https://get.nextflow.io | bash
sudo mv nextflow /usr/local/bin/

# Instalar FastQC
sudo apt install fastqc

# Instalar MultiQC
pip3 install multiqc
```

### Executar o Pipeline

1. **Clone o repositório:**
```bash
git clone https://github.com/Danera1903/fastq-qc-pipeline.git
cd fastq-qc-pipeline
```

2. **Adicione seus arquivos FASTQ na pasta `data/`:**
```bash
cp /caminho/seus/arquivos/*.fastq.gz data/
```

3. **Execute o pipeline:**
```bash
nextflow run main.nf
```

4. **Visualize os resultados:**
   - Relatórios individuais: `results/fastqc/`
   - Relatório consolidado: `results/multiqc_report.html`

### Parâmetros Customizáveis
```bash
# Especificar diretório diferente para reads
nextflow run main.nf --reads "/outro/caminho/*.fastq.gz"

# Especificar diretório de saída diferente
nextflow run main.nf --outdir "/outro/caminho/results"

# Combinar parâmetros
nextflow run main.nf --reads "data/*.fq.gz" --outdir "output"
```

## 📁 Estrutura do Projeto
```
fastq-qc-pipeline/
├── main.nf              # Pipeline principal Nextflow
├── data/                # Arquivos FASTQ de entrada
│   ├── sample1.fastq.gz
│   └── sample2.fastq.gz
├── results/             # Resultados da análise
│   ├── fastqc/          # Relatórios FastQC individuais
│   └── multiqc_report.html  # Relatório consolidado
├── docs/                # Documentação adicional
├── work/                # Diretório de trabalho Nextflow (temporário)
└── README.md
```

## 🎯 Casos de Uso

- Análise de qualidade de RNA-seq
- Controle de qualidade de WGS (Whole Genome Sequencing)
- Validação de dados de ChIP-seq
- QC de metagenômica
- Avaliação de dados de amplicon sequencing

## 📈 Exemplo de Resultados

O relatório MultiQC gerado inclui:

- **Dashboard interativo** com todas as métricas
- **Gráficos de qualidade** por amostra e consolidados
- **Tabelas de estatísticas** exportáveis
- **Comparação entre amostras** em um único arquivo HTML

## 🛠️ Tecnologias Utilizadas

- **Nextflow** - Workflow management system
- **FastQC** - Ferramenta de análise de qualidade
- **MultiQC** - Agregação de relatórios
- **Groovy** - Linguagem de scripting do Nextflow

## 🧪 Dados de Teste

O repositório inclui arquivos FASTQ de exemplo na pasta `data/` para testar o pipeline sem necessidade de dados reais.

## 🎓 Sobre o Desenvolvedor

Pipeline desenvolvido por Daniel, graduado em **Biomedicina** e graduando em **Sistemas de Informação**, com interesse em bioinformática, análise de dados genômicos e desenvolvimento de workflows automatizados.

## 📚 Referências

- [Nextflow Documentation](https://www.nextflow.io/docs/latest/)
- [FastQC Documentation](https://www.bioinformatics.babraham.ac.uk/projects/fastqc/)
- [MultiQC Documentation](https://multiqc.info/)

## 📝 Licença

Este projeto está sob a licença MIT.

## 🤝 Contribuições

Contribuições são bem-vindas! Sinta-se à vontade para:
- Reportar bugs
- Sugerir melhorias
- Adicionar novos processos ao pipeline
- Enviar pull requests

---

⭐ Se este projeto foi útil para você, considere dar uma estrela!