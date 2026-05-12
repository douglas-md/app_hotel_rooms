# 🏨 Hotel Management System - Flutter Drag & Drop

Uma aplicação robusta de gestão hoteleira desenvolvida para demonstrar manipulação avançada de estado, interações por gestos (Drag & Drop) e design responsivo. O sistema permite gerenciar a disponibilidade de quartos de forma visual e intuitiva.

## 📱 Visualização do Projeto

O sistema adapta-se automaticamente ao tamanho da tela:
- **Desktop/Web**: Colunas de status exibidas lado a lado para máxima produtividade.
- **Mobile**: Layout em lista vertical otimizado para o toque.

## ✨ Funcionalidades Principais

- **Sistema de Check-in/out Dinâmico**: Movimentação de quartos entre estados via Drag & Drop.
- **Geração Aleatória de Hóspedes**: Ao ocupar um quarto, o sistema simula a entrada de um cliente buscando dados aleatórios em um repositório mock.
- **Feedback em Tempo Real**: Notificações visuais (SnackBars) e indicadores de estado vazio.
- **Clean Architecture Simplificada**: Separação clara entre modelos de dados, repositórios e componentes de interface.

## 🛠️ Tecnologias e Widgets Utilizados

- **`Draggable` & `DragTarget`**: Para a implementação da mecânica de arrastar e soltar.
- **`LayoutBuilder`**: Para garantir a responsividade entre Mobile e Web/Desktop.
- **`StatefulWidget` & `setState`**: Para gerenciamento de estado reativo.
- **`Dart:Math`**: Para a lógica de sorteio de hóspedes.
- **`Material Design 3`**: UI moderna e limpa.

## 📂 Estrutura de Pastas

```text
lib/
 ├── components/           # Widgets de UI (Cards e Seções)
 ├── models/
 │    └── entities/        # Classes de dados e Enums
 ├── repositories/         # Fonte de dados estática (Mock)
 └── pages/                # Telas principais da aplicação
 ```

## 🚀 Como Executar o Projeto

1. Pré-requisitos: Ter o Flutter instalado em sua máquina.

2. Clone o repositório:

git clone https://github.com/douglas-md/app_hotel_rooms.

3. Instale as dependências:

flutter pub get

4. Execute o App:

flutter run

## 🧠 Lógica de Negócio Destacada

A função principal de movimentação (_moverQuarto) garante a integridade dos dados ao realizar o sorteio do hóspede apenas quando o status é alterado para occupied:
```
if (novoStatus == HotelRoomStatus.occupied) {
  final random = Random();
  quarto.guestName = guestNamesMock[random.nextInt(guestNamesMock.length)];
} else {
  quarto.guestName = null; // Limpa os dados no Check-out
}
```

## 📄 Estudo de Caso

Este projeto faz parte de um estudo sobre interações complexas em Flutter, focando em como facilitar a experiência do usuário (UX) em sistemas administrativos de alta rotatividade.