# Preparação do ambiente SAP

## Pré-requisitos
1. Confirmar acesso autorizado a um sistema SAP com desenvolvimento ABAP.
2. Anotar produto, release, perfil/autorização e modelo de desenvolvimento (ABAP clássico ou ABAP Cloud).
3. Instalar Eclipse e ABAP Development Tools (ADT), conforme guia oficial compatível com a versão.
4. Criar conexão ADT usando credenciais individuais, **sem colocá-las no GitHub**.
5. Validar criação/ativação de um programa simples no pacote de desenvolvimento autorizado.
6. Configurar abapGit onde suportado para sincronizar os objetos com o repositório.

## Observações de compatibilidade
- ABAP Cloud possui restrições a APIs clássicas e modelos de desenvolvimento.
- ALV clássico, Function Modules e determinadas BAPIs podem não estar disponíveis em ABAP Cloud.
- Não prometer execução de objetos sem sistema SAP acessível.
- GitHub Actions neste PR roda validações de repositório e **não compila nem executa ABAP dentro do SAP**.

## Evidências de validação real
Ao implementar programas: guardar descrição da configuração (sem segredos), caso de teste, entrada fictícia, resultado esperado e observado, data, e captura/log com dados sensíveis removidos.

## Referências
- https://learning.sap.com/
- https://developers.sap.com/
- https://community.sap.com/
- https://abapgit.org/
- https://abaplint.org/
