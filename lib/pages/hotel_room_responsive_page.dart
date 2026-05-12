import 'dart:math';
import 'package:flutter/material.dart';
import '../models/entities/hotel_room_entity.dart';
import '../models/entities/hotel_room_status.dart';
import '../repositories/hotel_room_mock.dart';
import '../components/hotel_room_status_section.dart';

class HotelRoomResponsivePage extends StatefulWidget {
  const HotelRoomResponsivePage({super.key});

  @override
  State<HotelRoomResponsivePage> createState() =>
      _HotelRoomResponsivePageState();
}

class _HotelRoomResponsivePageState extends State<HotelRoomResponsivePage> {
  late List<HotelRoomEntity> _quartos;

  @override
  void initState() {
    super.initState();
    // Carrega os dados do mock
    _quartos = List.from(hotelRoomMock);
  }

  void _moverQuarto(
    HotelRoomEntity quartoArrastado,
    HotelRoomStatus novoStatus,
  ) {
    // 1. Encontramos o índice exato do quarto na nossa lista real
    final index = _quartos.indexWhere((q) => q.id == quartoArrastado.id);

    if (index != -1) {
      setState(() {
        // 2. Atualizamos o status do quarto diretamente na lista do estado
        _quartos[index].status = novoStatus;

        if (novoStatus == HotelRoomStatus.occupied) {
          // 3. Sorteio Robusto: Buscamos do repositório que você criou
          final random = Random();
          final nomeSorteado =
              guestNamesMock[random.nextInt(guestNamesMock.length)];

          // Atribuímos o nome sorteado
          _quartos[index].guestName = nomeSorteado;

          // Debug para você ver no console se o nome foi gerado
          debugPrint(
            'Sorteado: $nomeSorteado para o quarto ${_quartos[index].roomNumber}',
          );
        } else {
          // Limpa ao desocupar
          _quartos[index].guestName = null;
        }
      });
    }

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Quarto ${_quartos[index].roomNumber} atualizado!'),
        duration: const Duration(milliseconds: 500),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Filtramos as listas baseadas no estado ATUAL de _quartos
    final disponiveis = _quartos
        .where((q) => q.status == HotelRoomStatus.available)
        .toList();
    final ocupados = _quartos
        .where((q) => q.status == HotelRoomStatus.occupied)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestão Hotelaria Mock'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final secaoDisponiveis = HotelRoomStatusSection(
            title: 'Disponíveis',
            rooms: disponiveis,
            emptyMessage: 'Não há quartos disponíveis.',
            onAcceptRoom: (quarto) =>
                _moverQuarto(quarto, HotelRoomStatus.available),
          );

          final secaoOcupados = HotelRoomStatusSection(
            title: 'Ocupados',
            rooms: ocupados,
            emptyMessage: 'Todos os quartos estão disponíveis.',
            onAcceptRoom: (quarto) =>
                _moverQuarto(quarto, HotelRoomStatus.occupied),
          );

          if (constraints.maxWidth < 700) {
            return ListView(
              children: [secaoDisponiveis, const Divider(), secaoOcupados],
            );
          } else {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: SingleChildScrollView(child: secaoDisponiveis)),
                const VerticalDivider(width: 1),
                Expanded(child: SingleChildScrollView(child: secaoOcupados)),
              ],
            );
          }
        },
      ),
    );
  }
}
