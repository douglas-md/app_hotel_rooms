import 'hotel_room_status.dart';
import 'hotel_room_type_entity.dart';

class HotelRoomEntity {
  final String id;
  final String roomNumber;
  final HotelRoomTypeEntity type;
  final double estimatedDailyRate;

  // Variáveis mutáveis (sem o 'final') para permitir check-in/out
  String? guestName;
  HotelRoomStatus status;

  HotelRoomEntity({
    required this.id,
    required this.roomNumber,
    required this.type,
    this.guestName,
    required this.estimatedDailyRate,
    required this.status,
  });
}
