# Observações

O tutorial é feito para Windows com Eclipse. Fiz no Mac, então algumas coisas mudaram:

- Os scripts `.ps1` ganharam uma versão `.sh` (`scripts/maven.sh`, `scripts/tomcat-soap.sh`, `scripts/configurar-sessao.sh`).
- Usei MySQL 8.4 e Tomcat 10.1 instalados pelo Homebrew, em vez do XAMPP e do servidor do Eclipse.
- As senhas do banco e dos usuários admin e garçom ficam na pasta `.local/`, que não vai para o Git.

Problemas que apareceram no caminho:

- A página `aplicacao-produtos` declara `listarProdutos()` duas vezes e não compila. A página `aplicacao-pedidos` traz a classe `Restaurante` completa e correta, e usei essa.
- No Tomcat, o driver do MySQL não era encontrado. Resolvi com `Class.forName("com.mysql.cj.jdbc.Driver")` em `Contexto.java`.
- O teste `RestHttpTest` do REST só passa depois que a pasta `cardapio-web/` existe.
- O `MySqlLocalTest` só roda com as variáveis `MYSQL_TEST_URL` e `MYSQL_TEST_USER`, por isso aparece como ignorado no build.

Não testei as telas Swing nem o JavaScript do cardápio no navegador. O fluxo de admin e garçom foi conferido por um cliente SOAP em Java.
