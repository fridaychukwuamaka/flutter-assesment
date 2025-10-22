import '../../gen/assets.gen.dart';

class DoctorEntity {
  const DoctorEntity({
    required this.name,
    required this.yoe,
    required this.rating,
    required this.reviewCount,
    required this.image,
    required this.specialty,
  });

  final String name;
  final int yoe;
  final double rating;
  final int reviewCount;
  final String image;
  final String specialty;
}

final List<DoctorEntity> nearestDoctors = [
  DoctorEntity(
    name: 'Clark Mark',
    yoe: 4,
    specialty: 'Dentist',
    rating: 4.8,
    reviewCount: 40,
    image: Assets.images.doc2.path,
  ),
  DoctorEntity(
    name: 'White Mond',
    yoe: 15,
    rating: 4.9,
    specialty: 'Neurologist',
    reviewCount: 404,
    image: Assets.images.doc3.path,
  ),
  DoctorEntity(
    name: 'Wilson Herwitz',
    yoe: 4,
    rating: 4.8,
    specialty: 'General Practitioner',
    reviewCount: 40,
    image: Assets.images.doc5.path,
  ),
];
