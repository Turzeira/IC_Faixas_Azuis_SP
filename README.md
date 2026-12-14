# Faixas Azuis — São Paulo

**Iniciação Científica | UNESP | Data Analytics & Geospatial Analysis**

## Visão geral

Projeto de iniciação científica voltado à avaliação da efetividade das Faixas Azuis na cidade de São Paulo, utilizando análise de dados, inteligência geoespacial e visualizações interativas.

## Problema

A implementação das Faixas Azuis trouxe a necessidade de avaliar quantitativamente seus impactos sobre os acidentes envolvendo motociclistas, considerando fatores temporais e geográficos.

## Solução

Desenvolvimento de uma metodologia de análise que integra dados de acidentes de trânsito, informações geográficas e técnicas de processamento espacial para comparar os períodos anteriores e posteriores à implementação das faixas.

## Metodologia

1. Coleta e integração das bases de dados.
2. Tratamento e georreferenciamento das informações.
3. Atribuição espacial de acidentes às Faixas Azuis.
4. Análise de sensibilidade com buffers de 10, 30 e 50 metros.
5. Comparação temporal dos acidentes.
6. Desenvolvimento de mapas, gráficos e indicadores.

## Resultados e entregas

- Mapas interativos das Faixas Azuis existentes e planejadas.
- Análises comparativas de acidentes antes e depois.
- Indicadores de segurança viária.
- Análises por localização, tipo de vítima e gravidade.
- Metodologia de análise espacial replicável.
- Bases estruturadas para futuras pesquisas.

As comparações temporais e espaciais apoiam a avaliação da política pública, mas não demonstram, isoladamente, uma relação causal.


## Visualizações do projeto

### 1. Mapeamento das Faixas Azuis

Visualização geográfica das Faixas Azuis existentes e planejadas,
utilizada como base para a análise espacial do projeto.

![Mapeamento das Faixas Azuis](docs/images/01-mapeamento-faixas-azuis.png)

### 2. Análise comparativa de efetividade

Comparação da evolução dos acidentes antes e depois da implementação
das Faixas Azuis, considerando um buffer de 30 metros.

Na análise apresentada, foram contabilizadas 437 ocorrências antes
e 391 depois, correspondendo a uma redução observada de 10,5%.

Entre as 30 faixas analisadas, 13 apresentaram diminuição,
6 permaneceram neutras e 11 apresentaram aumento.

![Análise comparativa de efetividade](docs/images/02-analise-comparativa-30m.png)

### 3. Distribuição geoespacial dos sinistros

Mapeamento de 86.373 sinistros únicos registrados na base analisada
entre 2015 e 2025, permitindo explorar sua distribuição espacial
e contextualizar os resultados da pesquisa.

![Mapa de sinistros únicos](docs/images/03-mapa-sinistros-unicos.png)

*Visualizações desenvolvidas no projeto com Folium e OpenStreetMap.
Os resultados comparativos não representam, isoladamente,
uma demonstração de causalidade.*


## Tecnologias utilizadas

| Tecnologia | Aplicação |
|---|---|
| Python | Processamento e análise de dados |
| Pandas | Manipulação de bases de dados |
| GeoPandas | Processamento geoespacial |
| Shapely | Operações geométricas |
| Folium | Mapas interativos |
| Matplotlib | Visualização de dados |
| OpenRouteService | Processamento de rotas |

## Estrutura do projeto

| Diretório | Finalidade |
|---|---|
| `analiseDeDados/` | Processamento e análises |
| `geodata/` | Informações geoespaciais |
| `scripts/` | Scripts utilitários |
| `visualizacoes/` | Mapas e visualizações |
| `config/` | Configurações auxiliares |
| `docs/` | Documentação técnica |

## Configuração do ambiente

Recomenda-se utilizar um ambiente virtual Python.

~~~bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
~~~

### Credenciais e segurança

O script de processamento de rotas utiliza a variável de ambiente `OPENROUTESERVICE_API_KEY`.

Configure sua própria chave no ambiente de execução.

O arquivo `.env.example` apresenta a variável necessária, mas não carrega automaticamente seu conteúdo.

Para funcionalidades que utilizam configurações do Streamlit, consulte `.streamlit/secrets.example.toml`.

Credenciais reais não devem ser versionadas.

## Competências aplicadas

- Análise e visualização de dados.
- Pesquisa científica.
- Geoprocessamento e inteligência geoespacial.
- Tratamento e integração de bases de dados.
- Resolução de problemas.
- Desenvolvimento de soluções analíticas.

## Documentação técnica

A documentação original do desenvolvimento científico foi preservada para referência histórica:

[Consultar documentação técnica original](docs/documentacao-tecnica-original.md)

Algumas instruções históricas podem exigir atualização.

## Autor

**Arthur Nunes Ribeiro**

Bacharelado em Sistemas de Informação — UNESP


<!-- homologacao-tecnica-2026 -->

## Compatibilidade e homologação técnica

Em dezembro de 2026, o projeto passou por uma revisão
de compatibilidade, segurança e reprodutibilidade,
preservando os dados e os resultados científicos originais.

- Python 3.12.16.
- Ambiente virtual independente.
- OpenRouteService 2.3.3.
- Dependências homologadas registradas em lockfile.
- Aplicação Streamlit validada no macOS.
- Integração com o endpoint atualizado da API.


### Execução local

Recomenda-se Python 3.12 e um ambiente virtual independente.

**macOS**

```bash
python3.12 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements-macos.lock.txt
bash executar_app.sh
```

**Linux**

```bash
python3.12 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
bash executar_app.sh
```

**Windows**

```powershell
py -3.12 -m venv .venv
.venv/Scripts/python.exe -m pip install -r requirements.txt
./executar_app.bat
```

A aplicação estará disponível em
http://127.0.0.1:8513.

A versão V2 é a versão principal da aplicação.
A V1 permanece preservada para fins históricos.

A homologação foi realizada no macOS.
Windows e Linux ainda não foram homologados.


### Integração com OpenRouteService

A visualização das bases geoespaciais já processadas
não exige uma chave de API pessoal.

O processamento de novas rotas requer uma credencial
própria do OpenRouteService, disponível em:

https://account.heigit.org/manage/key

A credencial deve ser fornecida pela variável de
ambiente `OPENROUTESERVICE_API_KEY`.

Endpoint utilizado:

`https://api.heigit.org/openrouteservice`

Nenhuma credencial real deve ser adicionada ao
código-fonte ou ao repositório.

No macOS, é possível recuperar uma credencial
previamente armazenada no Keychain:

```bash
export OPENROUTESERVICE_API_KEY="$(security find-generic-password -a "$USER" -s "OpenRouteService.Portfolio" -w)"
```

Após a utilização, remova a variável:

```bash
unset OPENROUTESERVICE_API_KEY
```

O conversor realiza operações de gravação.
Antes de processar novas rotas, recomenda-se revisar
os diretórios configurados e trabalhar com cópias
das bases originais.

### Resultados da homologação do conversor

O teste foi realizado com uma rota de referência,
utilizando arquivos temporários e uma consulta real
ao OpenRouteService.

| Validação | Resultado |
| --- | --- |
| Autenticação na API | Aprovada |
| Tempo da consulta de referência | 1,01 segundo |
| Distância calculada | 3,404 km |
| Geometria | LineString |
| Vértices | 90 |
| Sistema de coordenadas | EPSG:4326 |
| Correspondência com a geometria da API | Aprovada |
| Reutilização do cache em memória | Aprovada |
| Novas consultas ao reutilizar o cache | 0 |
| Alterações nas bases científicas versionadas | Nenhuma |

A homologação foi realizada de forma isolada,
sem executar o processamento global das bases
nem substituir os resultados históricos.

Os tempos de resposta são observações pontuais,
não garantias de desempenho.

Os testes não constituem uma nova validação
estatística dos resultados da pesquisa.
