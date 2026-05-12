import 'package:flutter/material.dart';
import '../models/entities/hotel_room_entity.dart';
import 'hotel_room_card.dart';

class HotelRoomStatusSection extends StatelessWidget {
  final String title;
  final List<HotelRoomEntity> rooms;
  final String emptyMessage; // Mensagem customizada para quando a lista sumir
  final Function(HotelRoomEntity) onAcceptRoom;

  const HotelRoomStatusSection({
    super.key,
    required this.title,
    required this.rooms,
    required this.emptyMessage,
    required this.onAcceptRoom,
  });

  @override
  Widget build(BuildContext context) {
    return DragTarget<HotelRoomEntity>(
      onWillAcceptWithDetails: (details) => true,
      onAcceptWithDetails: (details) => onAcceptRoom(details.data),
      builder: (context, candidateData, rejectedData) {
        final isHovering = candidateData.isNotEmpty;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          // Garante que a área de drop ocupe espaço na tela
          constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height * 0.4,
          ),
          decoration: BoxDecoration(
            color: isHovering
                ? Colors.blue.withOpacity(0.05)
                : Colors.transparent,
            border: isHovering
                ? Border.all(color: Colors.blueAccent, width: 2)
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  '$title (${rooms.length})',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              if (rooms.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 40,
                    horizontal: 20,
                  ),
                  child: Text(
                    emptyMessage,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontStyle: FontStyle.italic,
                      fontSize: 16,
                    ),
                  ),
                )
              else
                ...rooms.map((room) => HotelRoomCard(room: room)),

              // Espaço extra para facilitar o drop no final da lista
              const SizedBox(height: 60),
            ],
          ),
        );
      },
    );
  }
}
