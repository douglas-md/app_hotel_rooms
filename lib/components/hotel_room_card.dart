import 'package:flutter/material.dart';
import '../models/entities/hotel_room_entity.dart';
import '../models/entities/hotel_room_status.dart';

class HotelRoomCard extends StatelessWidget {
  final HotelRoomEntity room;

  const HotelRoomCard({super.key, required this.room});

  @override
  Widget build(BuildContext context) {
    return Draggable<HotelRoomEntity>(
      data: room,
      feedback: Material(
        elevation: 8,
        borderRadius: BorderRadius.circular(12),
        child: SizedBox(
          width: MediaQuery.of(context).size.width * 0.8,
          child: _buildCardContent(),
        ),
      ),
      childWhenDragging: Opacity(opacity: 0.3, child: _buildCardContent()),
      child: _buildCardContent(),
    );
  }

  Widget _buildCardContent() {
    final isOccupied = room.status == HotelRoomStatus.occupied;

    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isOccupied
              ? Colors.red.shade100
              : Colors.green.shade100,
          child: Icon(
            isOccupied ? Icons.person : Icons.door_front_door,
            color: isOccupied ? Colors.red : Colors.green,
          ),
        ),
        title: Text(
          'Quarto ${room.roomNumber} - ${room.type.name}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${room.type.capacity} pessoas'),
            // SE ESTIVER OCUPADO, MOSTRA O NOME QUE A PÁGINA SORTEOU
            if (isOccupied && room.guestName != null)
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(
                  'Hóspede: ${room.guestName}',
                  style: const TextStyle(
                    color: Colors.blueAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
        trailing: Text(
          'R\$ ${room.estimatedDailyRate.toStringAsFixed(2)}',
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
