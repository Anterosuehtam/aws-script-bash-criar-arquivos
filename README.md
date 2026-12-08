# Script Bash: criação automatizada de arquivos em lote

> Laboratório de desafio da **Escola da Nuvem**, feito numa instância **Amazon EC2** (Amazon Linux 2) na AWS.

![AWS](https://img.shields.io/badge/AWS-EC2-FF9900?logo=amazonaws&logoColor=white)
![Bash](https://img.shields.io/badge/Shell-Bash-4EAA25?logo=gnubash&logoColor=white)
![Linux](https://img.shields.io/badge/Amazon%20Linux-2-232F3E?logo=linux&logoColor=white)
![Status](https://img.shields.io/badge/resultado-1%2F1-brightgreen)

## Sobre o projeto

Script em Shell Bash que cria lotes de **25 arquivos vazios** numerados (`matheus1`, `matheus2`, …). A cada nova execução, o script descobre sozinho o maior número que já existe e cria o lote seguinte, sem nenhum número fixo no código.

📄 **Relatório completo com prints, passo a passo:** [relatorio-desafio-script-bash.pdf](relatorio-desafio-script-bash.pdf)

## Requisitos do desafio

- [x] Criar 25 arquivos vazios (0 KB) com o comando `touch`
- [x] Nomes no padrão `<seuNome><número>`
- [x] Cada execução cria o próximo lote, começando do maior número existente
- [x] Números gerados por automação, sem nada digitado manualmente no código
- [x] Validar o resultado com `ls -l`

## Ambiente

| Item | Valor |
|---|---|
| Nuvem | AWS (laboratório da Escola da Nuvem) |
| Região | `us-west-2` |
| Serviço | Amazon EC2 |
| Sistema | Amazon Linux 2 |
| Acesso | SSH pelo PuTTY, com chave `.ppk` |

## Como funciona

O script [`criar_arquivos.sh`](criar_arquivos.sh) faz três coisas:

1. **Descobre o maior número já existente.** Percorre os arquivos `matheus*`, remove o prefixo com `${arquivo#$NOME}`, confirma que sobrou só número (`=~ ^[0-9]+$`) e guarda o maior.
2. **Calcula o próximo lote** com aritmética do Bash: início = maior + 1 e fim = maior + 25.
3. **Cria os arquivos** com `seq` + `touch` e mostra o intervalo criado.

## Como executar

```bash
mkdir desafio-bash && cd desafio-bash
nano criar_arquivos.sh          # cole o conteúdo do script
chmod +x criar_arquivos.sh      # dá permissão de execução
./criar_arquivos.sh             # Criados: matheus1 até matheus25
./criar_arquivos.sh             # Criados: matheus26 até matheus50
ls -lv                          # listagem longa em ordem numérica
ls matheus* | wc -l             # 50
```

## Resultado

| Execução | Arquivos criados |
|---|---|
| 1ª | `matheus1` → `matheus25` |
| 2ª | `matheus26` → `matheus50` |
| Total | **50 arquivos de 0 bytes** |

Laboratório enviado com **nota 1/1**.

## Conceitos praticados

- Acesso remoto por SSH com par de chaves (PuTTY)
- Comandos Linux: `whoami`, `pwd`, `mkdir`, `cd`, `ls -l`, `cat`, `wc -l`, `nano`
- Permissões com `chmod +x`
- Bash: variáveis, `for`, `if`, expansão de parâmetros, regex, aritmética `$(( ))`, `seq`

---

Feito por **Matheus Antero**, estudante da Escola da Nuvem · [github.com/Anterosuehtam](https://github.com/Anterosuehtam)
