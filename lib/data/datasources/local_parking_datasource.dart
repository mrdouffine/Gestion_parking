import '../../domain/entities/parking.dart';
import '../../domain/repositories/parking_repository.dart';


class LocalParkingDataSource implements ParkingRepository {
  static const List<Parking> _parkings = [
    Parking(
      id: '1',
      name: 'Parking Centre Commercial Akwa',
      address: 'Rue Joss, Akwa, Douala',
      pricePerHour: 500,
      rating: 4.5,
      reviewCount: 128,
      imageUrl: 'assets/images/parkings/parking_1.png',
      isAssetImage: true,
      isOpen: true,
      statusText: 'Ouvert',
      distance: '5 min • 350m',
      services: ['Camera', 'Covered', 'Handicap'],
      description: 'Parking moderne et sécurisé situé au cœur du quartier des affaires d\'Akwa. Accès direct au centre commercial, surveillance 24h/24 par caméra et gardien.',
      latitude: 4.0435,
      longitude: 9.6966,
    ),
    Parking(
      id: '2',
      name: 'Parking Sous-sol Bonanjo',
      address: 'Boulevard de la Liberté, Bonanjo, Douala',
      pricePerHour: 750,
      rating: 4.8,
      reviewCount: 256,
      imageUrl: 'assets/images/parkings/parking_2.png',
      isAssetImage: true,
      isOpen: true,
      statusText: 'Ouvert',
      distance: '8 min • 600m',
      services: ['Electric', 'Camera', 'Covered', 'Handicap'],
      description: 'Parking souterrain premium avec bornes de recharge électrique. Situé dans le quartier administratif de Bonanjo, idéal pour les professionnels.',
      latitude: 4.0500,
      longitude: 9.6890,
    ),
    Parking(
      id: '3',
      name: 'Parking Marché Central',
      address: 'Avenue du Président Ahidjo, Douala',
      pricePerHour: 300,
      rating: 3.9,
      reviewCount: 89,
      imageUrl: 'assets/images/parkings/parking_3.png',
      isAssetImage: true,
      isOpen: true,
      statusText: 'Ouvert',
      distance: '3 min • 200m',
      services: ['Camera'],
      description: 'Grand parking extérieur à proximité du Marché Central de Douala. Tarifs abordables, idéal pour les courses rapides.',
      latitude: 4.0480,
      longitude: 9.7050,
    ),
    Parking(
      id: '4',
      name: 'Parking Mall Douala Grand',
      address: 'Rue du Roi Akwa, Douala',
      pricePerHour: 600,
      rating: 4.6,
      reviewCount: 312,
      imageUrl: 'assets/images/parkings/parking_4.png',
      isAssetImage: true,
      isOpen: true,
      statusText: 'Ouvert',
      distance: '10 min • 800m',
      services: ['Electric', 'Camera', 'Covered', 'Handicap'],
      description: 'Parking couvert du Douala Grand Mall. Structure moderne sur 3 niveaux avec accès direct aux boutiques et restaurants.',
      latitude: 4.0550,
      longitude: 9.7200,
    ),
    Parking(
      id: '5',
      name: 'Parking Aéroport International',
      address: 'Aéroport de Douala, BP 3131',
      pricePerHour: 1000,
      rating: 4.3,
      reviewCount: 445,
      imageUrl: 'assets/images/parkings/parking_5.png',
      isAssetImage: true,
      isOpen: true,
      statusText: 'Ouvert 24h/24',
      distance: '25 min • 10km',
      services: ['Electric', 'Camera', 'Covered', 'Handicap'],
      description: 'Parking longue durée de l\'aéroport international de Douala. Navette gratuite vers les terminaux, surveillance permanente.',
      latitude: 4.0060,
      longitude: 9.7194,
    ),
    Parking(
      id: '6',
      name: 'Parking Rooftop Bonapriso',
      address: 'Rue Castelnau, Bonapriso, Douala',
      pricePerHour: 800,
      rating: 4.7,
      reviewCount: 67,
      imageUrl: 'assets/images/parkings/parking_6.png',
      isAssetImage: true,
      isOpen: true,
      statusText: 'Ouvert',
      distance: '12 min • 1.2km',
      services: ['Camera', 'Covered'],
      description: 'Parking en terrasse avec vue panoramique sur la ville. Situé dans le quartier résidentiel huppé de Bonapriso.',
      latitude: 4.0250,
      longitude: 9.6920,
    ),
    Parking(
      id: '7',
      name: 'Parking Hôpital Laquintinie',
      address: 'Boulevard de la République, Douala',
      pricePerHour: 200,
      rating: 3.5,
      reviewCount: 45,
      imageUrl: 'assets/images/parkings/parking_3.png',
      isAssetImage: true,
      isOpen: true,
      statusText: 'Ouvert',
      distance: '15 min • 1.5km',
      services: ['Handicap'],
      description: 'Parking extérieur gratuit les 30 premières minutes pour les visiteurs de l\'hôpital. Places réservées personnes à mobilité réduite.',
      latitude: 4.0380,
      longitude: 9.7100,
    ),
    Parking(
      id: '8',
      name: 'Parking Gare de Bessengue',
      address: 'Quartier Bessengue, Douala',
      pricePerHour: 350,
      rating: 4.0,
      reviewCount: 156,
      imageUrl: 'assets/images/parkings/parking_1.png',
      isAssetImage: true,
      isOpen: false,
      statusText: 'Complet',
      distance: '7 min • 500m',
      services: ['Camera'],
      description: 'Parking de la gare ferroviaire de Bessengue. Idéal pour les voyageurs en correspondance. Actuellement complet.',
      latitude: 4.0600,
      longitude: 9.7300,
    ),
    Parking(
      id: '9',
      name: 'Parking Stade de la Réunification',
      address: 'Route de Bonabéri, Douala',
      pricePerHour: 400,
      rating: 4.2,
      reviewCount: 520,
      imageUrl: 'assets/images/parkings/parking_5.png',
      isAssetImage: true,
      isOpen: true,
      statusText: 'Ouvert',
      distance: '20 min • 3km',
      services: ['Camera', 'Covered'],
      description: 'Immense parking du stade de la Réunification. Capacité de 2000 véhicules. Prix spéciaux les jours de match.',
      latitude: 4.0650,
      longitude: 9.7500,
    ),
    Parking(
      id: '10',
      name: 'Parking Résidence Ancienne Douala',
      address: 'Rue Temple, Deido, Douala',
      pricePerHour: 250,
      rating: 3.8,
      reviewCount: 34,
      imageUrl: 'assets/images/parkings/parking_6.png',
      isAssetImage: true,
      isOpen: false,
      statusText: 'Fermé',
      distance: '18 min • 2.5km',
      services: [],
      description: 'Petit parking de quartier dans le vieux Deido. Fermé pour rénovation, réouverture prévue prochainement.',
      latitude: 4.0700,
      longitude: 9.6800,
    ),
  ];

  @override
  Future<List<Parking>> getParkings() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _parkings;
  }

  @override
  Future<Parking?> getParkingById(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      return _parkings.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<Parking>> searchParkings(String query) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final q = query.toLowerCase();
    return _parkings.where((p) =>
      p.name.toLowerCase().contains(q) ||
      p.address.toLowerCase().contains(q)
    ).toList();
  }
}
