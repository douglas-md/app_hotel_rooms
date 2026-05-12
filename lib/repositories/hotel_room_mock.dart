import '../models/entities/hotel_room_entity.dart';
import '../models/entities/hotel_room_status.dart';
import '../models/entities/hotel_room_type_entity.dart';

// Lista estática conforme exigido na regra de negócio
final List<HotelRoomEntity> hotelRoomMock = [
  HotelRoomEntity(
    id: '1',
    roomNumber: '101',
    type: HotelRoomTypeEntity(name: 'Standard', capacity: 2),
    estimatedDailyRate: 200.0,
    status: HotelRoomStatus.available,
  ),
  HotelRoomEntity(
    id: '2',
    roomNumber: '102',
    type: HotelRoomTypeEntity(name: 'Standard', capacity: 2),
    estimatedDailyRate: 200.0,
    status: HotelRoomStatus.available,
  ),
  HotelRoomEntity(
    id: '3',
    roomNumber: '201',
    type: HotelRoomTypeEntity(name: 'Luxo', capacity: 3),
    estimatedDailyRate: 450.0,
    status: HotelRoomStatus.available,
  ),
  HotelRoomEntity(
    id: '4',
    roomNumber: '301',
    type: HotelRoomTypeEntity(name: 'Presidential', capacity: 4),
    estimatedDailyRate: 1200.0,
    status: HotelRoomStatus.occupied,
    guestName: 'Douglas Silva', // Um já começa ocupado para testar
  ),
];

// Mock auxiliar para nomes de clientes (para o sorteio aleatório)
final List<String> guestNamesMock = [
  'Ana Beatriz',
  'Carlos Eduardo',
  'Juliana Costa',
  'Ricardo Oliveira',
  'Fernanda Lima',
  'Marcos Souza',
];
