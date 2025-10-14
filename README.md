# 🚗 Análise de Dados - Faixas Azuis de São Paulo

## 📋 Descrição do Projeto

Este projeto tem como objetivo **analisar a efetividade das faixas azuis implementadas na cidade de São Paulo**, através de uma análise comparativa dos acidentes de trânsito antes e depois da implementação dessas faixas. O projeto combina **análise espacial avançada** com **visualização interativa** para fornecer insights sobre o impacto das faixas azuis na segurança viária.

### 🎯 Objetivos Principais

1. **Mapeamento das Faixas Azuis**: Criar mapas interativos em HTML e shapefiles para visualização e compartilhamento das localizações das faixas azuis
2. **Análise de Efetividade**: Avaliar o impacto das faixas azuis na redução de acidentes de trânsito
3. **Análise Espacial**: Utilizar diferentes buffers (10m, 30m, 50m) para análise espacial robusta
4. **Visualização de Dados**: Gerar mapas interativos, gráficos e relatórios para comunicação dos resultados

## 🗂️ Estrutura do Projeto

```
IC-AnaliseDeDados-Faixas-Azuis-SP/
├── analiseDeDados/                    # 📊 Análise principal de dados
│   ├── AcidentesFaixaAzul/            # Dados e análises das faixas azuis
│   │   ├── Dados-Faixa-Azul/          # Dados CSV das faixas
│   │   ├── ShapeFile-Faixas_Azuis/    # Geometrias das faixas
│   │   └── cache/                     # Cache de dados processados
│   ├── Scripts/                       # Scripts organizados por categoria
│   │   ├── Analise/                   # Scripts de análise e gráficos
│   │   ├── GeracaoCSV/                # Scripts para gerar CSVs de acidentes
│   │   └── GeracaoMapas/              # Scripts para gerar mapas
│   ├── base_motocicleta_filtrada (5).csv  # Base de dados de acidentes
│   └── config.py                      # Configurações centralizadas
├── geodata/                           # 🌍 Dados geoespaciais
│   ├── dados_rotas_sentido_1.geojson  # Faixas azuis - sentido 1
│   ├── dados_rotas_sentido_2.geojson  # Faixas azuis - sentido 2
│   └── dados_rotas_futuras.geojson    # Faixas azuis futuras
├── scripts/                           # 🛠️ Scripts utilitários
│   ├── gerar_mapa.py                  # Gerador de mapas interativos
│   ├── gerar_mapa_shapefile.py        # Gerador de shapefiles
│   └── converter_csv_to_geodf.py      # Conversor de dados
├── visualizacoes/                     # 📊 Mapas e visualizações geradas
│   └── mapa_faixas_azuis_completo.html
└── config/                            # ⚙️ Configurações do sistema
    └── logger_config.py
```

## 🚀 Como Gerar os Mapas

### 1. **Mapa Interativo HTML das Faixas Azuis**

Para gerar um mapa interativo completo das faixas azuis em formato HTML:

```bash
# Navegar para a pasta scripts
cd scripts

# Executar o gerador de mapa interativo
python gerar_mapa.py
```

**Resultado**: O mapa será salvo em `visualizacoes/mapa_faixas_azuis_completo.html`

**Características do mapa**:
- 🗺️ Visualização interativa das faixas azuis existentes (azul) e futuras (verde)
- 📏 Informações de extensão total por faixa
- 📅 Datas de implementação
- 🖱️ Tooltips informativos ao passar o mouse
- 🔍 Zoom e navegação interativa

### 2. **Shapefiles para Compartilhamento**

Para gerar shapefiles que podem ser compartilhados e utilizados em softwares GIS:

```bash
# Navegar para a pasta scripts
cd scripts

# Executar o gerador de shapefiles
python gerar_mapa_shapefile.py
```

**Resultado**: Shapefiles serão salvos na pasta `shapefiles/`:
- `faixas_existentes.shp` - Faixas azuis já implementadas
- `faixas_futuras.shp` - Faixas azuis planejadas

**Arquivos gerados**:
- `.shp` - Geometrias das faixas
- `.dbf` - Tabela de atributos
- `.shx` - Índice espacial
- `.prj` - Informações de projeção
- `.cpg` - Codificação de caracteres

### 3. **Mapas de Análise de Acidentes**

Para gerar mapas de análise dos acidentes antes e depois da implementação:

```bash
# Navegar para a pasta de geração de mapas
cd analiseDeDados/Scripts/GeracaoMapas

# Gerar todos os mapas de uma vez
python gerar_todos_os_mapas.py

# Ou gerar mapas individuais
python gerar_mapa_acidentes_antes_10m.py    # Acidentes antes - buffer 10m
python gerar_mapa_acidentes_depois_10m.py   # Acidentes depois - buffer 10m
python gerar_mapa_comparativo_10m.py        # Comparativo - buffer 10m
```

**Tipos de mapas gerados**:
- 📘 **Mapas ANTES**: Faixas azuis com intensidade de acidentes antes da implementação
- 📕 **Mapas DEPOIS**: Faixas azuis com intensidade de acidentes depois da implementação
- 📊 **Mapas Comparativos**: Análise visual da efetividade (verde=redução, vermelho=aumento)

## 📊 Análise de Dados

### **Metodologia de Análise**

O projeto utiliza uma **metodologia híbrida inclusiva** para análise espacial:

1. **Filtragem por Logradouro**: Atribuição baseada no nome da rua/avenida
2. **Validação Espacial**: Uso de buffers diferenciados (10m, 30m, 50m)
3. **Tratamento Específico por Faixa**:
   - **Minhocão**: Apenas logradouro (sem validação espacial)
   - **Corredor Norte-Sul**: Estratégia inclusiva
   - **Outras faixas**: Buffer para validação espacial

### **Execução da Análise Completa**

```bash
# Navegar para a pasta principal de análise
cd analiseDeDados

# Executar análise completa (recomendado)
python executar_analise_completa.py

# Ou executar passo a passo:

# 1. Gerar CSVs de acidentes atribuídos
cd Scripts/GeracaoCSV
python gerar_csv_acidentes_atribuidos_inclusivo_hibrido_10m.py
python gerar_csv_acidentes_atribuidos_inclusivo_hibrido_30m.py
python gerar_csv_acidentes_atribuidos_inclusivo_hibrido_50m.py

# 2. Executar análises estatísticas
cd ../Analise
python analise_graficos_csv_hibrido_10m.py
python analise_graficos_csv_hibrido_30m.py
python analise_graficos_csv_hibrido_50m.py

# 3. Gerar mapas de análise
cd ../GeracaoMapas
python gerar_todos_os_mapas.py
```

### **Tipos de Análise Realizadas**

- 📈 **Distribuição Temporal**: Comparação antes vs. depois da implementação
- 📊 **Efetividade por Faixa**: Cálculo de redução/aumento percentual
- 👥 **Análise por Tipo de Vítima**: Motorista, passageiro, pedestre
- ⚠️ **Análise por Gravidade**: Fatal, grave, leve
- 🏆 **Rankings**: Top 5 faixas com maior redução/aumento
- 🗺️ **Análise Espacial**: Distribuição geográfica dos acidentes

## 🔧 Instalação e Configuração

### **Pré-requisitos**

- Python 3.8 ou superior
- Dependências listadas em `requirements.txt`

### **Instalação das Dependências**

```bash
# Instalar dependências principais
pip install -r requirements.txt

# Ou instalar dependências específicas
pip install pandas geopandas folium matplotlib seaborn numpy shapely scipy
```

### **Verificação da Estrutura**

```bash
# Verificar se todos os arquivos necessários estão presentes
cd analiseDeDados
python config.py
```

## 📁 Arquivos de Saída

### **Mapas Interativos**
- `mapa_faixas_azuis_completo.html` - Mapa completo das faixas azuis
- `mapa_acidentes_antes_[buffer]m.html` - Acidentes antes da implementação
- `mapa_acidentes_depois_[buffer]m.html` - Acidentes depois da implementação
- `mapa_comparativo_[buffer]m.html` - Análise comparativa

### **Shapefiles**
- `faixas_existentes.shp` - Faixas azuis implementadas
- `faixas_futuras.shp` - Faixas azuis planejadas

### **Dados Processados**
- `acidentes_atribuidos_faixas_azuis_inclusivo_hibrido_[buffer]m.csv`
- `estatisticas_csv_hibrido_[buffer]m.csv`

## 🎯 Principais Resultados

### **Insights sobre Efetividade**
- Identificação das faixas azuis mais efetivas na redução de acidentes
- Análise temporal do impacto da implementação
- Comparação entre diferentes tipos de vítimas e gravidade dos acidentes

### **Visualizações Espaciais**
- Mapas interativos para análise geográfica
- Identificação de padrões espaciais nos acidentes
- Comparação visual antes vs. depois da implementação

### **Dados para Pesquisa**
- Base de dados estruturada para análises futuras
- Metodologia replicável para outras cidades
- Shapefiles para uso em softwares GIS

## 🔍 Interpretação dos Resultados

### **Cores dos Mapas**
- 🔵 **Azul**: Faixas azuis existentes
- 🟢 **Verde**: Faixas azuis futuras/planejadas
- 🔴 **Vermelho**: Áreas com aumento de acidentes
- 🟢 **Verde**: Áreas com redução de acidentes
- 🟠 **Laranja**: Áreas neutras (sem mudança significativa)

### **Buffers de Análise**
- **10m**: Análise de alta precisão espacial
- **30m**: Análise balanceada (recomendada)
- **50m**: Análise inclusiva para capturar mais acidentes

## 📞 Suporte e Troubleshooting

### **Problemas Comuns**

1. **Erro: "Arquivo não encontrado"**
   ```bash
   # Verificar estrutura do projeto
   python config.py
   ```

2. **Erro: "Dependências não encontradas"**
   ```bash
   # Reinstalar dependências
   pip install -r requirements.txt
   ```

3. **Mapas não carregam**
   - Verificar se os arquivos HTML foram gerados
   - Testar em navegador diferente
   - Verificar caminhos dos arquivos

### **Logs e Debugging**

O projeto utiliza sistema de logging configurado em `config/logger_config.py` para facilitar o debugging e monitoramento dos processos.

## 📚 Referências Técnicas

- **Sistema de Coordenadas**: SIRGAS 2000 (EPSG:31983)
- **Bibliotecas Principais**: Geopandas, Folium, Matplotlib, Pandas
- **Metodologia**: Análise espacial híbrida inclusiva
- **Dados**: Base de acidentes de trânsito de São Paulo

## 🎯 Próximos Passos

1. **Análise dos Resultados**: Abrir os mapas HTML no navegador e analisar os CSVs
2. **Interpretação**: Identificar padrões e insights sobre a efetividade das faixas azuis
3. **Compartilhamento**: Utilizar os shapefiles para análises em softwares GIS
4. **Relatórios**: Documentar descobertas e propor melhorias

---

**Desenvolvido para análise da efetividade das faixas azuis na cidade de São Paulo** 🚗💙

*Este projeto combina análise de dados espaciais com visualização interativa para fornecer insights sobre o impacto das faixas azuis na segurança viária da cidade de São Paulo.*
