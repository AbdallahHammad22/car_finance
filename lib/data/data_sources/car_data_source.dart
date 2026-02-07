import '../models/car_model.dart';

class CarDataSource {
  static const List<CarModel> featuredCars = [
    CarModel(
      id: '1',
      brand: 'Tesla',
      name: 'Model S',
      year: 2024,
      price: 3500000,
      imageUrl:
          'https://www.tesla.com/ownersmanual/images/GUID-4093BF66-0327-4CF4-9EE6-0A2EC255A261-online-en-US.png',
    ),
    CarModel(
      id: '2',
      brand: 'BMW',
      name: 'X6 M',
      year: 2023,
      price: 5200000,
      imageUrl:
          'https://vehicle.img.dealerlink.co.za/1600x,q90/vehicle/1VmLod/mC9yPe/65ba11216ed260.51419931.jpg',
    ),
    CarModel(
      id: '3',
      brand: 'Mercedes',
      name: 'AMG GT',
      year: 2024,
      price: 6000000,
      imageUrl:
          'https://vehicle-images.dealerinspire.com/ef31-11001046/thumbnails/large/W1KRJ8AB8TF009992/a77c0832922625e6419128ba8595dca8.jpg',
    ),
    CarModel(
      id: '6',
      brand: 'Porsche',
      name: 'Cayenne',
      year: 2026,
      price: 7434000,
      imageUrl:
          'https://vehicle-images.dealerinspire.com/49fd-11002694/thumbnails/large/WP1AM2AY5TDA30115/ea5ac0fca11286703a2c35e4c12247d1.jpg',
    ),
    CarModel(
      id: '7',
      brand: 'BMW',
      name: 'X6',
      year: 2026,
      price: 7700000,
      imageUrl:
          'https://vehicle-images.dealerinspire.com/stock-images/chrome/3f522ae35b965de42183910bc0bfacaf.png',
    ),
    CarModel(
      id: '8',
      brand: 'Audi',
      name: 'A8',
      year: 2026,
      price: 9350000,
      imageUrl:
          'https://platform.cstatic-images.com/in/v2/stock_photos/f589b630-0f69-4735-88c5-7d244df9c8cf/6f7d98e9-108d-4231-874e-7053273d6ec0.png',
    ),
    CarModel(
      id: '11',
      brand: 'Mercedes',
      name: 'GLE',
      year: 2025,
      price: 8100000,
      imageUrl:
          'https://ymimg1.b8cdn.com/resized/car_model/12499/pictures/15977236/webp_listing_main_01.webp',
    ),
    CarModel(
      id: '12',
      brand: 'Land Rover',
      name: 'Range Rover Sport',
      year: 2024,
      price: 8500000,
      imageUrl:
          'https://hips.hearstapps.com/hmg-prod/images/2023-land-rover-range-rover-sport-first-edition-101-1663595727.jpg?crop=0.841xw:0.712xh;0.123xw,0.137xh&resize=1200:*',
    ),
    CarModel(
      id: '13',
      brand: 'Lexus',
      name: 'RX',
      year: 2026,
      price: 4500000,
      imageUrl: 'https://imgd.aeplcdn.com/1056x594/n/zbh9jab_1657989.jpg?q=80',
    ),
    CarModel(
      id: '14',
      brand: 'BMW',
      name: 'X5',
      year: 2026,
      price: 8750000,
      imageUrl:
          'https://imgd.aeplcdn.com/1920x1080/n/cw/ec/152681/x5-exterior-front-view-2.jpeg?isig=0&q=80&q=80',
    ),
  ];

  static const List<CarModel> popularModels = [
    CarModel(
      id: '4',
      brand: 'Hyundai',
      name: 'Tucson',
      year: 2025,
      price: 2250000,
      imageUrl:
          'https://i.bstr.es/drivingeco/2020/09/nuevo-Hyundai-Tucson-3.jpg',
    ),
    CarModel(
      id: '5',
      brand: 'Toyota',
      name: 'Corolla',
      year: 2024,
      price: 1200000,
      imageUrl:
          'https://motorgy.b-cdn.net/live/CarImages/02502334-cdde-4b2c-bb0f-8c6f4d076e60.jpg',
    ),
    CarModel(
      id: '9',
      brand: 'Nissan',
      name: 'Sunny',
      year: 2026,
      price: 645000,
      imageUrl:
          'https://uaecarupdate.com/wp-content/uploads/2026/01/nissan-sunny-2026-exterior-uae.jpg',
    ),
    CarModel(
      id: '10',
      brand: 'Chery',
      name: 'Arrizo 5',
      year: 2026,
      price: 655000,
      imageUrl:
          'https://s3.eu-central-1.amazonaws.com/v3-cfs.motory.com/vehicle-used/l-1761563448.4232-68ff533867542.webp',
    ),
    CarModel(
      id: '15',
      brand: 'Hyundai',
      name: 'Elantra',
      year: 2025,
      price: 1300000,
      imageUrl: 'https://dealerimages.dealereprocess.com/image/upload/3643719',
    ),
    CarModel(
      id: '16',
      brand: 'Chevrolet',
      name: 'Optra',
      year: 2026,
      price: 769900,
      imageUrl:
          'https://geyushi.com/storage/media/2022/22157d1a08032306843638a4510130a1.jpeg',
    ),
    CarModel(
      id: '17',
      brand: 'Kia',
      name: 'Seltos',
      year: 2025,
      price: 1800000,
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/6/6c/Kia_Seltos_SP2_PE_Snow_White_Pearl_%2817%29_%28cropped%29.jpg',
    ),
    CarModel(
      id: '18',
      brand: 'MG',
      name: 'ZS',
      year: 2025,
      price: 1100000,
      imageUrl: 'https://www.mgmotorlatam.com/img/MG-ZS/MG-ZS-RED.png',
    ),
    CarModel(
      id: '19',
      brand: 'Toyota',
      name: 'RAV4',
      year: 2025,
      price: 2500000,
      imageUrl:
          'https://www.topgear.com/sites/default/files/2024/09/Toyota-RAV4-Hybrid-036.jpg',
    ),
    CarModel(
      id: '20',
      brand: 'Volkswagen',
      name: 'Tiguan',
      year: 2025,
      price: 2200000,
      imageUrl:
          'https://imgd.aeplcdn.com/1920x1080/n/cw/ec/53123/tiguan-exterior-right-front-three-quarter-4.jpeg?q=80&q=80',
    ),
  ];

  Future<List<CarModel>> getFeaturedCars() async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate delay
    return featuredCars;
  }

  Future<List<CarModel>> getPopularCars() async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate delay
    return popularModels;
  }

  Future<List<CarModel>> getAllCars() async {
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate delay
    return [...featuredCars, ...popularModels];
  }
}
