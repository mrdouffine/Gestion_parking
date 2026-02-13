import '../entities/parking.dart';

abstract class ParkingRepository {
  Future<List<Parking>> getParkings();
  Future<Parking?> getParkingById(String id);
  Future<List<Parking>> searchParkings(String query);
}
