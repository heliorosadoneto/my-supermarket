# My Supermarket

Aplicativo de supermercado em Flutter: navegação por abas, lista de produtos, carrinho, login e checkout. Pensado para uso em **celular e web**, com visual em verde e telas fluidas.

## Telas do app

| Home | Produtos | Carrinho |
|------|----------|----------|
| ![Tela Home](docs/screenshots/tela_home.png) | ![Tela Produtos](docs/screenshots/tela_produtos.png) | ![Tela Carrinho](docs/screenshots/tela_carrinho.png) |

---

## O que o app faz (resumo)

- **Tela inicial (Home):** banner que passa sozinho em slide, campo de busca e uma lista “Em promoção” com 4 produtos.
- **Produtos:** grade de produtos com foto, nome, preço e botão para adicionar ao carrinho (ou +/− quando já tiver quantidade). Ao tocar em um produto, abre um **modal** com detalhes (foto, preço, descrição e mesmo botão de carrinho).
- **Carrinho:** lista do que foi adicionado, com +/− por item, total e botão **Finalizar compra**.
- **Login / Cadastro:** telas de entrada e “Cadastrar com Google” (fluxo visual/demo).
- **Checkout:** escolha entre “Pegar no local” ou “Entregar”; se entregar, endereço e horário; depois forma de pagamento (Pix, Cartão, Na entrega) e resumo.

Tudo é **apenas visual e com dados mock**: não há backend real, só demonstração da interface e do fluxo.

---

## Principais telas

### 1. Home

- Barra de busca no topo (ao tocar, vai para a tela de Produtos).
- Banner em carrossel que troca sozinho a cada alguns segundos.
- Seção **“Em promoção”** com 4 produtos em slide horizontal (também com passagem automática).
- Rodapé com navegação: **Home**, **Produtos**, **Perfil**.

### 2. Produtos

- Campo de busca no topo.
- Grade de cards (foto, nome, preço, botão Carrinho ou +/−).
- Ícone do carrinho no canto superior com badge da quantidade.
- Toque no card abre o modal de **detalhe do produto** (foto, valor, descrição e carrinho).

### 3. Carrinho

- Lista de itens com foto, nome, preço unitário, quantidade (+/−) e subtotal.
- Total geral e botão **Finalizar compra**.
- Se não estiver “logado”, o app leva para a tela de login; depois pode seguir para o checkout.

### 4. Navegação (rodapé)

- Barra fixa na parte de baixo com três abas: **Home**, **Produtos**, **Perfil**.
- Fundo verde suave e bordas arredondadas; ícones e textos ajustados ao tema.

---

## Prints das telas (detalhe)

**Home** — Banner em slide, campo de busca e lista "Em promoção".

![Tela Home](docs/screenshots/tela_home.png)

**Produtos** — Grade de produtos com foto, preço e botão do carrinho.

![Tela Produtos](docs/screenshots/tela_produtos.png)

**Carrinho** — Lista de itens, totais e botão Finalizar compra.

![Tela Carrinho](docs/screenshots/tela_carrinho.png)

---

## Como rodar o projeto

### Pré-requisitos

- [Flutter](https://docs.flutter.dev/get-started/install) instalado (versão estável).

### Comandos

```bash
# Entrar na pasta do projeto
cd app_supermercado

# Baixar dependências
flutter pub get

# Rodar no Chrome (web)
flutter run -d chrome

# Ou em um dispositivo/emulador Android ou iOS
flutter run
```

Para gerar os prints, rode o app, navegue até cada tela e capture a tela (por exemplo, ferramenta de screenshot do sistema ou do navegador). Salve em `docs/screenshots/` com os nomes sugeridos.

---

## Estrutura do projeto (resumo)

- **`lib/core/`** – Cores, tema, tamanhos, widgets comuns (botão, campo de texto, shimmer).
- **`lib/features/`** – Uma pasta por funcionalidade (home, products, cart, auth, checkout), cada uma com camadas **data** (mock), **domain** (entidades e regras) e **presentation** (telas e bloc/cubit).
- **`lib/config/`** – Rotas (GoRouter com abas no rodapé) e injeção de dependências (GetIt).

O app segue uma **Clean Architecture** em Flutter: Bloc/Cubit para estado, repositórios com dados mock e tema centralizado em verde.

---

## Tecnologias principais

- **Flutter** (Dart)
- **flutter_bloc** – estado (carrinho, produtos, auth, checkout)
- **go_router** – rotas e abas
- **get_it** – injeção de dependências
- **cached_network_image** – imagens (placeholders dos produtos/banners)
- **fpdart** – `Either` nos repositórios

---

## Licença

Projeto de demonstração. Use e adapte como quiser.
