# Segurança do laboratório
## Controles implementados
A02: antes a carga chegava diretamente ao INSERT após confirmação. Depois, AUTHORITY-CHECK S_TABU_NAM com TABLE ZFIN_CLIENTE e ZFIN_CONTA e ACTVT 02, antes de qualquer DML. Falha em qualquer check encerra a execução. S_TABU_NAM é um objeto padrão de autorização por nome de tabela; a disponibilidade e configuração devem ser verificadas pelo administrador SAP. Não conceder acesso amplo apenas para executar o laboratório. Avaliar objeto de negócio dedicado em implantação real. Simulação permanece sem gravação.
A12: antes o ALV exibia texto técnico da exceção; depois mensagem genérica. Diagnóstico detalhado somente em ambiente autorizado; não foi implementado log persistente.
## Riscos residuais
Reports de leitura e FM ainda não têm controles explícitos por registro; autorização de execução e acesso devem ser definidos antes de uso. BAPI depende de controles do sistema e não deve consultar dados reais. Open SQL estático com parâmetros reduz risco de injeção, não comprova segurança integral. Carga usa COMMIT/ROLLBACK; concorrência será revisada no PR 24. Não executar em produção. Nenhuma credencial deve ser versionada. Proteção main e histórico Git ainda não auditados.
## Cenários previstos (não executados em SAP)
| ID | Given | When | Then |
|---|---|---|---|
| SEC01 | sem autorização | simular | nenhuma gravação |
| SEC02 | sem autorização de cliente | gravar | rejeitar antes de DML |
| SEC03 | autorização cliente, sem conta | gravar | rejeitar antes de DML |
| SEC04 | autorização de ambas e massa fictícia | gravar | carga conforme regras existentes |
| SEC05 | erro SQL | gravar | rollback |
| SEC06 | exceção SALV | exibir | mensagem genérica |
## Evidências
CI estático pendente; testes de autorização exigem usuários de teste e SAP autorizado. Verificar SU53 e STAUTHTRACE conforme permissões, sem publicar dados sensíveis. Não confundir controles de tabela com autorização de negócio.
