# Registro do laboratório

- Build do SOAP: `scripts/maven.sh -f source/restaurante-soap/pom.xml package` gera `servidor/target/restaurante.war`.
- Tomcat na porta 8080, contexto `restaurante`.
- WSDL de mesas: `http://localhost:8080/restaurante/soap/mesas?wsdl` (401 sem login, 200 como admin).
- O garçom não consegue criar mesa (falha `ACESSO_NEGADO`) e consultar uma mesa que não existe devolve `NAO_ENCONTRADO`.
- Cardápio: `http://localhost:8080/restaurante/cardapio/index.html?mesa=2`
- QR code: `http://localhost:8080/restaurante/api/public/qr?mesa=2` (imagem PNG).
- REST na porta 8081, OpenAPI em `/v3/api-docs`.
