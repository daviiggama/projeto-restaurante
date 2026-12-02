# Laboratório Restaurante SOA

Trabalho final de SOA. O sistema de um restaurante (mesas, categorias, produtos e pedidos) feito de duas formas: um serviço SOAP e uma API REST, cada um com seu banco MySQL.

Segui o material da aula: https://sandro-sa.github.io/projeto-aula-soa/index.html

## Pastas

- `source/restaurante-soap/` projeto Maven do SOAP, com os módulos `dominio`, `aplicacao`, `infraestrutura`, `contrato`, `servidor` e `desktop` (telas Swing)
- `source/restaurante-rest-openapi/` API REST com Spring Boot e OpenAPI
- `cardapio-web/` cardápio digital (HTML, CSS e JS)
- `banco/` script para criar os bancos
- `scripts/` atalhos para rodar o Maven e o Tomcat
- `docs/` e `diagramas/` anotações sobre as camadas e as entidades

## Como rodar

Precisa de JDK 17, Maven, MySQL 8.4 e Tomcat 10.1.

```bash
./scripts/maven.sh clean verify
./scripts/tomcat-soap.sh run
```

- SOAP: `http://localhost:8080/restaurante/soap/mesas?wsdl`
- Cardápio: `http://localhost:8080/restaurante/cardapio/index.html?mesa=1`
- REST: porta 8081, documentação em `/v3/api-docs`

As senhas não estão no repositório, elas vêm de variáveis de ambiente.

## Situação

O build completo passa e os testes também. As telas Swing e o cardápio no navegador não cheguei a testar na mão.
