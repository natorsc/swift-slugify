# Slugify

Uma ferramenta de linha de comando escrita com a [linguagem de programação Swift](https://www.swift.org) que converte qualquer texto em um **slug amigável para URLs**, com suporte completo a **Unicode** e **remoção de diacríticos**.

---

## ✨ Funcionalidades

* Converte caracteres Unicode para seus equivalentes em **alfabeto latino** (ex.: `é → e`, `ç → c`, `你好 → ni hao`).
* Remove **acentos e diacríticos**.
* Substitui caracteres **não alfanuméricos** por um separador configurável.
* **Agrupa separadores consecutivos** em apenas um.
* Remove separadores no **início e no final** do slug.
* Opção para **preservar letras maiúsculas e minúsculas**.

## 🛠️ Uso

```bash
USAGE: slugify [OPTIONS] <text>

ARGUMENTS:
  <text>                Texto que será convertido em slug (use aspas se contiver espaços).

OPTIONS:
  -s  --separator       Define o separador: `-` (padrão) ou `_`.
  -p  --preserve-case   Mantém maiúsculas/minúsculas originais em vez de converter para minúsculas.
  -h  --help`           Exibe a ajuda.
```

### Exemplos

```bash
# Uso básico.
slugify "Hello World"
# → hello-world

# Caracteres acentuados e especiais.
slugify "Olá, como vai você?"
# → ola-como-vai-voce

# Usando underline como separador.
slugify -s _ "Olá, como vai você?"
# → ola_como_vai_voce

# Separadores múltiplos e espaços extras são reduzidos.
slugify "  Título -- Especial  "
# → titulo-especial

# Preservar maiúsculas e minúsculas.
slugify -p "Hello World"
# → Hello-World

# CJK e scripts mistos.
slugify "東京 2025"
# → dong-jing-2025
```

## 🚀 Instalação

### Compilando

#### 📦 Requisitos

- Swift `6.0+` instalado no Linux, macOS ou Microsoft Windows.
- [Swift Argument Parser](https://swiftpackageindex.com/apple/swift-argument-parser/documentation).

Clone o repositório e compile com o Swift Package Manager:

```bash
git clone https://github.com/natorsc/slugify.git
cd slugify
swift build -c release
```

O binário estará disponível em:

```bash
.build/release/slugify
```

#### Opcional

Copie o binário para um diretório que esteja no `PATH` do seu sistema operacional.

Exemplo:

```bash
cp .build/release/slugify ~/.local/bin/slugify
```

Caso o diretório não esteja no `PATH` dos sistema operacional edite o arquivo `nano ~/.zshrc` ou `nano ~/.bashrc` e adicione:

```bash
export PATH="$HOME/.local/bin:$PATH"
```

Aplique as mudanças:

```bash
source ~/.zshrc
```

Ou:

```bash
source ~/.bashrc
```

> No Microsoft Windows salve o arquivo executário e alguma pasta e adicione no `PATH` do sistema com o aplicativo **Environment Variables** (Variáveis de Ambiente).

---

## 📝 Licença

Este projeto está licenciado sob a [MIT License](LICENSE).
