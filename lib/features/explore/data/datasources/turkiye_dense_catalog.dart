import '../../domain/entities/explore_category.dart';
import '../../domain/entities/explore_content.dart';
import '../../domain/entities/explore_metadata.dart';

const turkiyeDenseCatalogVersion = 'turkiye_dense_v4';

List<ExploreContent> buildTurkiyeDenseCatalog() {
  final items = <ExploreContent>[];

  items.add(ExploreContent(
    id: 'bfd3b805-345b-4221-af8a-0311c0ee00ec', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Adana', category: ExploreCategory.place, title: 'Taşköprü',
    shortDescription: 'Adana için öne çıkan gezi duraklarından biri.',
    description: 'Taşköprü, Adana seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.986389, longitude: 35.335000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '64dcaa80-d262-478f-ac2d-88241be5affe', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Adana', category: ExploreCategory.place, title: 'Sabancı Central Mosque',
    shortDescription: 'Adana için öne çıkan gezi duraklarından biri.',
    description: 'Sabancı Central Mosque, Adana seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.991389, longitude: 35.334167,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '464c1531-6939-4d74-af2c-7fdfad8aad65', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Adana', category: ExploreCategory.place, title: 'Varda Bridge',
    shortDescription: 'Adana için öne çıkan gezi duraklarından biri.',
    description: 'Varda Bridge, Adana seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.243000, longitude: 34.976840,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'e9c6ff40-b928-4c6f-a85a-29f472fe226d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Adana', category: ExploreCategory.place, title: 'Anavarza Ancient City',
    shortDescription: 'Adana için öne çıkan gezi duraklarından biri.',
    description: 'Anavarza Ancient City, Adana seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.999500, longitude: 35.317500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '8939fc2f-c39f-4065-a2f8-91fdecdf4806', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Adana', category: ExploreCategory.place, title: 'Kapıkaya Canyon',
    shortDescription: 'Adana için öne çıkan gezi duraklarından biri.',
    description: 'Kapıkaya Canyon, Adana seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.244444, longitude: 34.976667,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '07dcc3fa-7977-4aec-ad30-edcf93a4b824', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Adana', category: ExploreCategory.food, title: 'Adana Local Cuisine',
    shortDescription: 'Adana yerel deneyim kataloğu.',
    description: 'Adana için kategori bazlı yerel keşif noktası.',
    latitude: 36.998000, longitude: 35.324500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '0612a2d3-7a3e-4778-a8bf-f4977327e484', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Adana', category: ExploreCategory.drink, title: 'Adana Traditional Drink',
    shortDescription: 'Adana yerel deneyim kataloğu.',
    description: 'Adana için kategori bazlı yerel keşif noktası.',
    latitude: 36.996500, longitude: 35.317000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '9ef739b7-fc68-49d6-a366-c20990fa0efc', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Adana', category: ExploreCategory.snack, title: 'Adana Local Snack',
    shortDescription: 'Adana yerel deneyim kataloğu.',
    description: 'Adana için kategori bazlı yerel keşif noktası.',
    latitude: 37.004500, longitude: 35.325500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '8abd32d8-1f50-4567-a434-065556594cf5', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Adana', category: ExploreCategory.culture, title: 'Adana Local Culture',
    shortDescription: 'Adana yerel deneyim kataloğu.',
    description: 'Adana için kategori bazlı yerel keşif noktası.',
    latitude: 37.000500, longitude: 35.316000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '6c488866-ad9f-48ec-a1ff-647f3431e0fa', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Adana', category: ExploreCategory.fruit, title: 'Adana Regional Product',
    shortDescription: 'Adana yerel deneyim kataloğu.',
    description: 'Adana için kategori bazlı yerel keşif noktası.',
    latitude: 37.001000, longitude: 35.324000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c5dbcc43-e2f7-4342-a8db-d123872529c2', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Adıyaman', category: ExploreCategory.place, title: 'Mount Nemrut',
    shortDescription: 'Adıyaman için öne çıkan gezi duraklarından biri.',
    description: 'Mount Nemrut, Adıyaman seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.980556, longitude: 38.740833,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: 'cbcfdb1a-7b4a-4ad9-a914-e8d3d7f64ac5', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Adıyaman', category: ExploreCategory.place, title: 'Arsameia',
    shortDescription: 'Adıyaman için öne çıkan gezi duraklarından biri.',
    description: 'Arsameia, Adıyaman seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.942778, longitude: 38.656944,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ffdf3a96-f489-4c72-ac3d-50abb0af6566', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Adıyaman', category: ExploreCategory.place, title: 'Cendere Bridge',
    shortDescription: 'Adıyaman için öne çıkan gezi duraklarından biri.',
    description: 'Cendere Bridge, Adıyaman seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.932800, longitude: 38.608500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '20b4a528-e422-48cc-acf0-76be12051e98', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Adıyaman', category: ExploreCategory.place, title: 'Perre Ancient City',
    shortDescription: 'Adıyaman için öne çıkan gezi duraklarından biri.',
    description: 'Perre Ancient City, Adıyaman seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.766000, longitude: 38.272500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'fdc8609b-c708-439f-a7cf-6d1738ef1966', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Adıyaman', category: ExploreCategory.place, title: 'Karakuş Tumulus',
    shortDescription: 'Adıyaman için öne çıkan gezi duraklarından biri.',
    description: 'Karakuş Tumulus, Adıyaman seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.869400, longitude: 38.588000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '89838724-ae63-40d8-a69a-f2e3b6bdbd7a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Adıyaman', category: ExploreCategory.food, title: 'Adıyaman Local Cuisine',
    shortDescription: 'Adıyaman yerel deneyim kataloğu.',
    description: 'Adıyaman için kategori bazlı yerel keşif noktası.',
    latitude: 37.767000, longitude: 38.273000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '772d2af2-b81d-4987-a048-11ea3385f82d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Adıyaman', category: ExploreCategory.drink, title: 'Adıyaman Traditional Drink',
    shortDescription: 'Adıyaman yerel deneyim kataloğu.',
    description: 'Adıyaman için kategori bazlı yerel keşif noktası.',
    latitude: 37.767000, longitude: 38.272000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '56ac0192-2657-4896-ae0a-ca7eb65b0269', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Adıyaman', category: ExploreCategory.snack, title: 'Adıyaman Local Snack',
    shortDescription: 'Adıyaman yerel deneyim kataloğu.',
    description: 'Adıyaman için kategori bazlı yerel keşif noktası.',
    latitude: 37.761500, longitude: 38.277000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ee9fe1ae-d6aa-4bfd-abd1-bd0542951e86', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Adıyaman', category: ExploreCategory.culture, title: 'Adıyaman Local Culture',
    shortDescription: 'Adıyaman yerel deneyim kataloğu.',
    description: 'Adıyaman için kategori bazlı yerel keşif noktası.',
    latitude: 37.762500, longitude: 38.277500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '00cfcf9c-7afb-4214-ad69-db927c632ed4', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Adıyaman', category: ExploreCategory.fruit, title: 'Adıyaman Regional Product',
    shortDescription: 'Adıyaman yerel deneyim kataloğu.',
    description: 'Adıyaman için kategori bazlı yerel keşif noktası.',
    latitude: 37.766000, longitude: 38.280000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ccb42b7c-d93b-4349-a3ff-f7f70dfafffe', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Afyonkarahisar', category: ExploreCategory.place, title: 'Afyon Castle',
    shortDescription: 'Afyonkarahisar için öne çıkan gezi duraklarından biri.',
    description: 'Afyon Castle, Afyonkarahisar seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.765260, longitude: 30.538010,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: 'dbbc6f47-3d30-4754-a2be-c7f9e2155236', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Afyonkarahisar', category: ExploreCategory.place, title: 'Ulu Mosque',
    shortDescription: 'Afyonkarahisar için öne çıkan gezi duraklarından biri.',
    description: 'Ulu Mosque, Afyonkarahisar seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.755000, longitude: 30.529444,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd1f3300e-b550-43c6-a78f-54efc5acba13', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Afyonkarahisar', category: ExploreCategory.place, title: 'Phrygian Valley',
    shortDescription: 'Afyonkarahisar için öne çıkan gezi duraklarından biri.',
    description: 'Phrygian Valley, Afyonkarahisar seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.754000, longitude: 30.541000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '3d71064a-2160-4c1d-ad35-bbb53a58e30d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Afyonkarahisar', category: ExploreCategory.place, title: 'Victory Museum',
    shortDescription: 'Afyonkarahisar için öne çıkan gezi duraklarından biri.',
    description: 'Victory Museum, Afyonkarahisar seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.758000, longitude: 30.534500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4ee9c899-d3a9-42b0-aa40-ff90db402ee2', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Afyonkarahisar', category: ExploreCategory.place, title: 'İscehisar Fairy Chimneys',
    shortDescription: 'Afyonkarahisar için öne çıkan gezi duraklarından biri.',
    description: 'İscehisar Fairy Chimneys, Afyonkarahisar seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.757500, longitude: 30.538000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '8a67c654-eb30-430e-a625-8e01f51496a0', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Afyonkarahisar', category: ExploreCategory.food, title: 'Afyonkarahisar Local Cuisine',
    shortDescription: 'Afyonkarahisar yerel deneyim kataloğu.',
    description: 'Afyonkarahisar için kategori bazlı yerel keşif noktası.',
    latitude: 38.755500, longitude: 30.542000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b631d46f-b4ea-4fb9-af62-44281763845b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Afyonkarahisar', category: ExploreCategory.drink, title: 'Afyonkarahisar Traditional Drink',
    shortDescription: 'Afyonkarahisar yerel deneyim kataloğu.',
    description: 'Afyonkarahisar için kategori bazlı yerel keşif noktası.',
    latitude: 38.755000, longitude: 30.540000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '3432d53a-d382-4240-a6a9-43e4e5cfefe3', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Afyonkarahisar', category: ExploreCategory.snack, title: 'Afyonkarahisar Local Snack',
    shortDescription: 'Afyonkarahisar yerel deneyim kataloğu.',
    description: 'Afyonkarahisar için kategori bazlı yerel keşif noktası.',
    latitude: 38.760000, longitude: 30.544000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '0c9bb534-d1fd-4d59-aa27-71b0e3520cbe', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Afyonkarahisar', category: ExploreCategory.culture, title: 'Afyonkarahisar Local Culture',
    shortDescription: 'Afyonkarahisar yerel deneyim kataloğu.',
    description: 'Afyonkarahisar için kategori bazlı yerel keşif noktası.',
    latitude: 38.762000, longitude: 30.538500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'fe57871d-f82a-4f5a-ab6d-1b60525460c6', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Afyonkarahisar', category: ExploreCategory.fruit, title: 'Afyonkarahisar Regional Product',
    shortDescription: 'Afyonkarahisar yerel deneyim kataloğu.',
    description: 'Afyonkarahisar için kategori bazlı yerel keşif noktası.',
    latitude: 38.757000, longitude: 30.534000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5b83874b-2012-4ff0-a001-101d404dc646', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ağrı', category: ExploreCategory.place, title: 'Ishak Pasha Palace',
    shortDescription: 'Ağrı için öne çıkan gezi duraklarından biri.',
    description: 'Ishak Pasha Palace, Ağrı seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.520476, longitude: 44.128984,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '0ef6d533-6182-4ed0-ae26-402a5aaa6536', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ağrı', category: ExploreCategory.place, title: 'Mount Ararat',
    shortDescription: 'Ağrı için öne çıkan gezi duraklarından biri.',
    description: 'Mount Ararat, Ağrı seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.701900, longitude: 44.298300,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '614e820a-c025-455e-ab1d-cbdf9f5aad3b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ağrı', category: ExploreCategory.place, title: 'Doğubayazıt Castle',
    shortDescription: 'Ağrı için öne çıkan gezi duraklarından biri.',
    description: 'Doğubayazıt Castle, Ağrı seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.547222, longitude: 44.083333,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'efaebab3-5e3c-4593-a135-57d64a132941', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ağrı', category: ExploreCategory.place, title: 'Meteor Pit',
    shortDescription: 'Ağrı için öne çıkan gezi duraklarından biri.',
    description: 'Meteor Pit, Ağrı seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.716000, longitude: 43.048500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '35ec1935-45fc-4798-ab22-61ef85a261c8', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ağrı', category: ExploreCategory.place, title: 'Balık Lake',
    shortDescription: 'Ağrı için öne çıkan gezi duraklarından biri.',
    description: 'Balık Lake, Ağrı seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.750000, longitude: 43.566667,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '1f7760c4-a399-4243-a9b8-b7e69b889959', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ağrı', category: ExploreCategory.food, title: 'Ağrı Local Cuisine',
    shortDescription: 'Ağrı yerel deneyim kataloğu.',
    description: 'Ağrı için kategori bazlı yerel keşif noktası.',
    latitude: 39.722000, longitude: 43.049000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '67b35607-e09b-4502-a0b1-6249bc7af546', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ağrı', category: ExploreCategory.drink, title: 'Ağrı Traditional Drink',
    shortDescription: 'Ağrı yerel deneyim kataloğu.',
    description: 'Ağrı için kategori bazlı yerel keşif noktası.',
    latitude: 39.716500, longitude: 43.052000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '239e65c7-e997-4249-acfb-12acd27dc8f2', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ağrı', category: ExploreCategory.snack, title: 'Ağrı Local Snack',
    shortDescription: 'Ağrı yerel deneyim kataloğu.',
    description: 'Ağrı için kategori bazlı yerel keşif noktası.',
    latitude: 39.723000, longitude: 43.049500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '9aad2781-1dca-4d13-a0aa-f32370eb2f87', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ağrı', category: ExploreCategory.culture, title: 'Ağrı Local Culture',
    shortDescription: 'Ağrı yerel deneyim kataloğu.',
    description: 'Ağrı için kategori bazlı yerel keşif noktası.',
    latitude: 39.722000, longitude: 43.051500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'aab1a9e5-e19c-4347-ab86-890779141f10', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ağrı', category: ExploreCategory.fruit, title: 'Ağrı Regional Product',
    shortDescription: 'Ağrı yerel deneyim kataloğu.',
    description: 'Ağrı için kategori bazlı yerel keşif noktası.',
    latitude: 39.715500, longitude: 43.055000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '8a220f46-b3a4-4010-aebe-7daf797540d9', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Aksaray', category: ExploreCategory.place, title: 'Ihlara Valley',
    shortDescription: 'Aksaray için öne çıkan gezi duraklarından biri.',
    description: 'Ihlara Valley, Aksaray seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.261111, longitude: 34.292222,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: 'd91b59c5-092b-4efe-a451-c93d1b99663e', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Aksaray', category: ExploreCategory.place, title: 'Sultanhanı Caravanserai',
    shortDescription: 'Aksaray için öne çıkan gezi duraklarından biri.',
    description: 'Sultanhanı Caravanserai, Aksaray seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.371500, longitude: 34.032500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c4cb4885-7949-43e2-a76c-5c3531975137', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Aksaray', category: ExploreCategory.place, title: 'Aşıklı Höyük',
    shortDescription: 'Aksaray için öne çıkan gezi duraklarından biri.',
    description: 'Aşıklı Höyük, Aksaray seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.348889, longitude: 34.230000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c257959e-3a5e-4312-af18-30cbf4da0de1', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Aksaray', category: ExploreCategory.place, title: 'Manastır Valley',
    shortDescription: 'Aksaray için öne çıkan gezi duraklarından biri.',
    description: 'Manastır Valley, Aksaray seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.370000, longitude: 34.038500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd2dab680-5a76-4f81-a8fb-6254787cad8d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Aksaray', category: ExploreCategory.place, title: 'Selime Cathedral',
    shortDescription: 'Aksaray için öne çıkan gezi duraklarından biri.',
    description: 'Selime Cathedral, Aksaray seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.300000, longitude: 34.266667,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b6371b8b-93a1-420f-ac6d-6b0057cc24c4', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Aksaray', category: ExploreCategory.food, title: 'Aksaray Local Cuisine',
    shortDescription: 'Aksaray yerel deneyim kataloğu.',
    description: 'Aksaray için kategori bazlı yerel keşif noktası.',
    latitude: 38.373000, longitude: 34.042000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f74c1938-a580-42b6-a108-e402bb5d3477', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Aksaray', category: ExploreCategory.drink, title: 'Aksaray Traditional Drink',
    shortDescription: 'Aksaray yerel deneyim kataloğu.',
    description: 'Aksaray için kategori bazlı yerel keşif noktası.',
    latitude: 38.369500, longitude: 34.032500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '1f6aba17-73b6-4359-a0cd-1c02c7752588', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Aksaray', category: ExploreCategory.snack, title: 'Aksaray Local Snack',
    shortDescription: 'Aksaray yerel deneyim kataloğu.',
    description: 'Aksaray için kategori bazlı yerel keşif noktası.',
    latitude: 38.370500, longitude: 34.032000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ec666de4-495d-4ab4-a1f5-cbf0ff3a247a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Aksaray', category: ExploreCategory.culture, title: 'Aksaray Local Culture',
    shortDescription: 'Aksaray yerel deneyim kataloğu.',
    description: 'Aksaray için kategori bazlı yerel keşif noktası.',
    latitude: 38.371000, longitude: 34.033500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f51814d1-53e1-4c9e-a2b7-04396aab5420', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Aksaray', category: ExploreCategory.fruit, title: 'Aksaray Regional Product',
    shortDescription: 'Aksaray yerel deneyim kataloğu.',
    description: 'Aksaray için kategori bazlı yerel keşif noktası.',
    latitude: 38.372500, longitude: 34.037500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '6ac593a3-5517-412f-a509-66ee1c6f3f70', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Amasya', category: ExploreCategory.place, title: 'Pontic Kings Rock Tombs',
    shortDescription: 'Amasya için öne çıkan gezi duraklarından biri.',
    description: 'Pontic Kings Rock Tombs, Amasya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.653333, longitude: 35.830278,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '306cf434-d346-43a3-ab71-61b07501a962', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Amasya', category: ExploreCategory.place, title: 'Amasya Castle',
    shortDescription: 'Amasya için öne çıkan gezi duraklarından biri.',
    description: 'Amasya Castle, Amasya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.653000, longitude: 35.829500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'fb3cd497-c43c-4bbf-a1f6-205e5367e07b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Amasya', category: ExploreCategory.place, title: 'Hazeranlar Mansion',
    shortDescription: 'Amasya için öne çıkan gezi duraklarından biri.',
    description: 'Hazeranlar Mansion, Amasya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.649000, longitude: 35.828500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c732f2b5-63a2-463d-ab77-b23090df20a8', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Amasya', category: ExploreCategory.place, title: 'Yalıboyu Houses',
    shortDescription: 'Amasya için öne çıkan gezi duraklarından biri.',
    description: 'Yalıboyu Houses, Amasya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.645500, longitude: 35.837500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '09eff2e4-c6b8-4b39-a508-3d3c106642cf', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Amasya', category: ExploreCategory.place, title: 'Ferhat Water Channel',
    shortDescription: 'Amasya için öne çıkan gezi duraklarından biri.',
    description: 'Ferhat Water Channel, Amasya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.649000, longitude: 35.831500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'aebfa1f1-3593-401a-af3c-0d9e3f7a2cf1', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Amasya', category: ExploreCategory.food, title: 'Amasya Local Cuisine',
    shortDescription: 'Amasya yerel deneyim kataloğu.',
    description: 'Amasya için kategori bazlı yerel keşif noktası.',
    latitude: 40.645000, longitude: 35.828500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd01cda87-9794-404b-a08d-bb5ad7633903', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Amasya', category: ExploreCategory.drink, title: 'Amasya Traditional Drink',
    shortDescription: 'Amasya yerel deneyim kataloğu.',
    description: 'Amasya için kategori bazlı yerel keşif noktası.',
    latitude: 40.646000, longitude: 35.837000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5a9cd5ae-1480-4950-ad3c-633f09360b3c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Amasya', category: ExploreCategory.snack, title: 'Amasya Local Snack',
    shortDescription: 'Amasya yerel deneyim kataloğu.',
    description: 'Amasya için kategori bazlı yerel keşif noktası.',
    latitude: 40.650500, longitude: 35.838000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'e9d1875d-350b-4bed-ab4d-6c7716876164', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Amasya', category: ExploreCategory.culture, title: 'Amasya Local Culture',
    shortDescription: 'Amasya yerel deneyim kataloğu.',
    description: 'Amasya için kategori bazlı yerel keşif noktası.',
    latitude: 40.646000, longitude: 35.836500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '6b4826fc-8cbb-4ff2-a95a-c8272d385204', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Amasya', category: ExploreCategory.fruit, title: 'Amasya Regional Product',
    shortDescription: 'Amasya yerel deneyim kataloğu.',
    description: 'Amasya için kategori bazlı yerel keşif noktası.',
    latitude: 40.648000, longitude: 35.836500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd6a4375b-b859-4be4-a575-2e086ee6eff9', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ankara', category: ExploreCategory.place, title: 'Anıtkabir',
    shortDescription: 'Ankara için öne çıkan gezi duraklarından biri.',
    description: 'Anıtkabir, Ankara seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.925556, longitude: 32.837778,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(
      coordinatePrecision: 'city_area',
      editorialStatus: 'needs_exact_pin_review',
    ),
    galleryImageUrls: const [
      'https://lylliolgjxmbpawkriww.supabase.co/storage/v1/object/public/edible-content-images/anitkabir-night.jpeg',
    ],
    isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '35c47e4c-eb26-412e-a295-430166716202', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ankara', category: ExploreCategory.place, title: 'Museum of Anatolian Civilizations',
    shortDescription: 'Ankara için öne çıkan gezi duraklarından biri.',
    description: 'Museum of Anatolian Civilizations, Ankara seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.923500, longitude: 32.856000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd441a06b-63d7-474f-a917-16d9b8be4ff2', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ankara', category: ExploreCategory.place, title: 'Ankara Castle',
    shortDescription: 'Ankara için öne çıkan gezi duraklarından biri.',
    description: 'Ankara Castle, Ankara seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.941667, longitude: 32.865000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f3c05f24-ee28-4636-a696-7b74f2803851', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ankara', category: ExploreCategory.place, title: 'Hacı Bayram Mosque',
    shortDescription: 'Ankara için öne çıkan gezi duraklarından biri.',
    description: 'Hacı Bayram Mosque, Ankara seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.944167, longitude: 32.857778,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '9f1fa8be-8d8f-484d-aea7-f62e2d5f00f5', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ankara', category: ExploreCategory.place, title: 'Augustus Temple',
    shortDescription: 'Ankara için öne çıkan gezi duraklarından biri.',
    description: 'Augustus Temple, Ankara seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.944273, longitude: 32.858311,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '1549f11b-9776-4183-a957-d1cf0d5c467f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ankara', category: ExploreCategory.food, title: 'Ankara Local Cuisine',
    shortDescription: 'Ankara yerel deneyim kataloğu.',
    description: 'Ankara için kategori bazlı yerel keşif noktası.',
    latitude: 39.924500, longitude: 32.853000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '6605fd53-0408-4eaf-a28c-cbc78175ebdb', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ankara', category: ExploreCategory.drink, title: 'Ankara Traditional Drink',
    shortDescription: 'Ankara yerel deneyim kataloğu.',
    description: 'Ankara için kategori bazlı yerel keşif noktası.',
    latitude: 39.916500, longitude: 32.853500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '028be0ed-848b-4d4d-a90e-61b346cb6653', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ankara', category: ExploreCategory.snack, title: 'Ankara Local Snack',
    shortDescription: 'Ankara yerel deneyim kataloğu.',
    description: 'Ankara için kategori bazlı yerel keşif noktası.',
    latitude: 39.919500, longitude: 32.858000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'e1fdd408-c5fd-4d26-ae21-3e593500065b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ankara', category: ExploreCategory.culture, title: 'Ankara Local Culture',
    shortDescription: 'Ankara yerel deneyim kataloğu.',
    description: 'Ankara için kategori bazlı yerel keşif noktası.',
    latitude: 39.916000, longitude: 32.853000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'a1d6310a-1157-44dc-a092-53ab51554331', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ankara', category: ExploreCategory.fruit, title: 'Ankara Regional Product',
    shortDescription: 'Ankara yerel deneyim kataloğu.',
    description: 'Ankara için kategori bazlı yerel keşif noktası.',
    latitude: 39.924000, longitude: 32.855000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '3edcb519-8225-4e51-a407-562b0a392fa9', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Antalya', category: ExploreCategory.place, title: 'Kaleiçi',
    shortDescription: 'Antalya için öne çıkan gezi duraklarından biri.',
    description: 'Kaleiçi, Antalya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.902000, longitude: 30.712000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '5ba1c591-bed2-41d5-a8ae-1b81951a84be', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Antalya', category: ExploreCategory.place, title: 'Aspendos Theatre',
    shortDescription: 'Antalya için öne çıkan gezi duraklarından biri.',
    description: 'Aspendos Theatre, Antalya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.938889, longitude: 31.172222,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'e55a7d9d-699b-41c3-a52a-3a86064c8a40', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Antalya', category: ExploreCategory.place, title: 'Perge Ancient City',
    shortDescription: 'Antalya için öne çıkan gezi duraklarından biri.',
    description: 'Perge Ancient City, Antalya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.901500, longitude: 30.711500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b140b55b-5603-4155-a213-49266cc6c7d2', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Antalya', category: ExploreCategory.place, title: 'Düden Waterfalls',
    shortDescription: 'Antalya için öne çıkan gezi duraklarından biri.',
    description: 'Düden Waterfalls, Antalya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.848600, longitude: 30.780600,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '357e445b-a0fa-4721-a06e-488181c82817', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Antalya', category: ExploreCategory.place, title: 'Side Ancient City',
    shortDescription: 'Antalya için öne çıkan gezi duraklarından biri.',
    description: 'Side Ancient City, Antalya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.899000, longitude: 30.709000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '3d7a1838-071c-4d28-a009-195ed5d2812a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Antalya', category: ExploreCategory.food, title: 'Antalya Local Cuisine',
    shortDescription: 'Antalya yerel deneyim kataloğu.',
    description: 'Antalya için kategori bazlı yerel keşif noktası.',
    latitude: 36.896000, longitude: 30.712000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'bdc5d8d2-08c5-43fa-a4c4-177281be6049', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Antalya', category: ExploreCategory.drink, title: 'Antalya Traditional Drink',
    shortDescription: 'Antalya yerel deneyim kataloğu.',
    description: 'Antalya için kategori bazlı yerel keşif noktası.',
    latitude: 36.896000, longitude: 30.708500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5de00e9d-88ea-4980-a56a-e2cf8d63d058', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Antalya', category: ExploreCategory.snack, title: 'Antalya Local Snack',
    shortDescription: 'Antalya yerel deneyim kataloğu.',
    description: 'Antalya için kategori bazlı yerel keşif noktası.',
    latitude: 36.899000, longitude: 30.710500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '7d7ab05a-486e-4a92-a2d9-a17f60314277', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Antalya', category: ExploreCategory.culture, title: 'Antalya Local Culture',
    shortDescription: 'Antalya yerel deneyim kataloğu.',
    description: 'Antalya için kategori bazlı yerel keşif noktası.',
    latitude: 36.897500, longitude: 30.717500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '24b99972-178a-4a04-acab-b0c3a6f36b8e', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Antalya', category: ExploreCategory.fruit, title: 'Antalya Regional Product',
    shortDescription: 'Antalya yerel deneyim kataloğu.',
    description: 'Antalya için kategori bazlı yerel keşif noktası.',
    latitude: 36.901500, longitude: 30.710500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '287d437a-a26a-47a7-ad41-1e19fd8d7355', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ardahan', category: ExploreCategory.place, title: 'Ardahan Castle',
    shortDescription: 'Ardahan için öne çıkan gezi duraklarından biri.',
    description: 'Ardahan Castle, Ardahan seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.117700, longitude: 42.703200,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '41bac196-680f-4cc7-a4bf-455611268325', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ardahan', category: ExploreCategory.place, title: 'Çıldır Lake',
    shortDescription: 'Ardahan için öne çıkan gezi duraklarından biri.',
    description: 'Çıldır Lake, Ardahan seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.042500, longitude: 43.255278,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b4fb343a-cdb8-40ef-a298-26154ce238ce', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ardahan', category: ExploreCategory.place, title: 'Devil\'s Castle',
    shortDescription: 'Ardahan için öne çıkan gezi duraklarından biri.',
    description: 'Devil\'s Castle, Ardahan seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.111500, longitude: 42.702000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b75cf433-86ad-4c88-a5f6-de3c09a83083', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ardahan', category: ExploreCategory.place, title: 'Akçakale Island',
    shortDescription: 'Ardahan için öne çıkan gezi duraklarından biri.',
    description: 'Akçakale Island, Ardahan seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.111500, longitude: 42.707000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '6b7d05c6-9b1a-427d-af15-f78050597a75', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ardahan', category: ExploreCategory.place, title: 'Yalnızçam Plateau',
    shortDescription: 'Ardahan için öne çıkan gezi duraklarından biri.',
    description: 'Yalnızçam Plateau, Ardahan seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.106000, longitude: 42.697000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '65294b78-25e7-4f99-a040-f6fb84a3f063', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ardahan', category: ExploreCategory.food, title: 'Ardahan Local Cuisine',
    shortDescription: 'Ardahan yerel deneyim kataloğu.',
    description: 'Ardahan için kategori bazlı yerel keşif noktası.',
    latitude: 41.107500, longitude: 42.704000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '3f6f2e06-2323-4685-aae8-ee71455864bc', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ardahan', category: ExploreCategory.drink, title: 'Ardahan Traditional Drink',
    shortDescription: 'Ardahan yerel deneyim kataloğu.',
    description: 'Ardahan için kategori bazlı yerel keşif noktası.',
    latitude: 41.115000, longitude: 42.706000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5f6607c0-af28-4fb5-a108-e1bc35f89ece', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ardahan', category: ExploreCategory.snack, title: 'Ardahan Local Snack',
    shortDescription: 'Ardahan yerel deneyim kataloğu.',
    description: 'Ardahan için kategori bazlı yerel keşif noktası.',
    latitude: 41.114500, longitude: 42.706500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ca4c535f-b4aa-4683-a3a3-e50694f53912', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ardahan', category: ExploreCategory.culture, title: 'Ardahan Local Culture',
    shortDescription: 'Ardahan yerel deneyim kataloğu.',
    description: 'Ardahan için kategori bazlı yerel keşif noktası.',
    latitude: 41.110500, longitude: 42.700000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'dcc6c45d-c62c-471a-ad4a-e73109efcb32', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ardahan', category: ExploreCategory.fruit, title: 'Ardahan Regional Product',
    shortDescription: 'Ardahan yerel deneyim kataloğu.',
    description: 'Ardahan için kategori bazlı yerel keşif noktası.',
    latitude: 41.111000, longitude: 42.703000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '64b9e0ad-a12d-4c63-aadd-985378dc2b8d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Artvin', category: ExploreCategory.place, title: 'Karagöl Sahara National Park',
    shortDescription: 'Artvin için öne çıkan gezi duraklarından biri.',
    description: 'Karagöl Sahara National Park, Artvin seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.216667, longitude: 42.450000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: 'e706aac8-7c79-425d-abd2-8761535c2592', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Artvin', category: ExploreCategory.place, title: 'Hatila Valley',
    shortDescription: 'Artvin için öne çıkan gezi duraklarından biri.',
    description: 'Hatila Valley, Artvin seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.185833, longitude: 41.733889,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '32458a76-b5be-4cae-aaf6-325c8d6a3349', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Artvin', category: ExploreCategory.place, title: 'Mençuna Waterfall',
    shortDescription: 'Artvin için öne çıkan gezi duraklarından biri.',
    description: 'Mençuna Waterfall, Artvin seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.185500, longitude: 41.819500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b3a14375-5011-48dd-a8f2-6b0fc60d416c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Artvin', category: ExploreCategory.place, title: 'Tibeti Church',
    shortDescription: 'Artvin için öne çıkan gezi duraklarından biri.',
    description: 'Tibeti Church, Artvin seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.181500, longitude: 41.815000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '25d163b4-ee38-459c-a6ae-4a042bc78d16', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Artvin', category: ExploreCategory.place, title: 'Atatepe',
    shortDescription: 'Artvin için öne çıkan gezi duraklarından biri.',
    description: 'Atatepe, Artvin seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.183000, longitude: 41.818500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '54b5afef-f048-47cf-a3a5-8fc495830626', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Artvin', category: ExploreCategory.food, title: 'Artvin Local Cuisine',
    shortDescription: 'Artvin yerel deneyim kataloğu.',
    description: 'Artvin için kategori bazlı yerel keşif noktası.',
    latitude: 41.182000, longitude: 41.818000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '74426550-bbc2-463a-abbe-a2ee00984166', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Artvin', category: ExploreCategory.drink, title: 'Artvin Traditional Drink',
    shortDescription: 'Artvin yerel deneyim kataloğu.',
    description: 'Artvin için kategori bazlı yerel keşif noktası.',
    latitude: 41.178500, longitude: 41.813500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '9ceb1f44-ee05-48ed-ab82-35a2d143df4c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Artvin', category: ExploreCategory.snack, title: 'Artvin Local Snack',
    shortDescription: 'Artvin yerel deneyim kataloğu.',
    description: 'Artvin için kategori bazlı yerel keşif noktası.',
    latitude: 41.185500, longitude: 41.823000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f1e73626-6875-41e6-a206-0eec95b08be0', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Artvin', category: ExploreCategory.culture, title: 'Artvin Local Culture',
    shortDescription: 'Artvin yerel deneyim kataloğu.',
    description: 'Artvin için kategori bazlı yerel keşif noktası.',
    latitude: 41.185000, longitude: 41.813500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'e110f152-588a-44d8-a268-caaba2ca15f8', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Artvin', category: ExploreCategory.fruit, title: 'Artvin Regional Product',
    shortDescription: 'Artvin yerel deneyim kataloğu.',
    description: 'Artvin için kategori bazlı yerel keşif noktası.',
    latitude: 41.178500, longitude: 41.820500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '882141ec-c6d3-4629-a994-94b4a8503a85', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Aydın', category: ExploreCategory.place, title: 'Aphrodisias',
    shortDescription: 'Aydın için öne çıkan gezi duraklarından biri.',
    description: 'Aphrodisias, Aydın seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.708333, longitude: 28.723611,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '9dbe1c01-0673-454e-a972-cc2f2c1e9abc', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Aydın', category: ExploreCategory.place, title: 'Didyma Temple',
    shortDescription: 'Aydın için öne çıkan gezi duraklarından biri.',
    description: 'Didyma Temple, Aydın seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.385000, longitude: 27.256389,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '6a7c004e-e437-45d1-a4f2-bc65a3f89543', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Aydın', category: ExploreCategory.place, title: 'Miletus Ancient City',
    shortDescription: 'Aydın için öne çıkan gezi duraklarından biri.',
    description: 'Miletus Ancient City, Aydın seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.852000, longitude: 27.847500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '1485750b-32b6-46a4-abf0-b15303199517', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Aydın', category: ExploreCategory.place, title: 'Nysa Ancient City',
    shortDescription: 'Aydın için öne çıkan gezi duraklarından biri.',
    description: 'Nysa Ancient City, Aydın seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.847500, longitude: 27.846500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '685ddd0b-5b64-4967-a03a-0295e9fa68ee', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Aydın', category: ExploreCategory.place, title: 'Dilek Peninsula',
    shortDescription: 'Aydın için öne çıkan gezi duraklarından biri.',
    description: 'Dilek Peninsula, Aydın seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.668928, longitude: 27.161756,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'e8293d99-3e28-4934-aaac-b0279058671b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Aydın', category: ExploreCategory.food, title: 'Aydın Local Cuisine',
    shortDescription: 'Aydın yerel deneyim kataloğu.',
    description: 'Aydın için kategori bazlı yerel keşif noktası.',
    latitude: 37.844500, longitude: 27.846000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '11eadad5-fb93-48a0-a407-f88a6133da18', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Aydın', category: ExploreCategory.drink, title: 'Aydın Traditional Drink',
    shortDescription: 'Aydın yerel deneyim kataloğu.',
    description: 'Aydın için kategori bazlı yerel keşif noktası.',
    latitude: 37.848000, longitude: 27.842500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '30af8d4f-22b6-4dfd-ab03-75b2f67f0777', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Aydın', category: ExploreCategory.snack, title: 'Aydın Local Snack',
    shortDescription: 'Aydın yerel deneyim kataloğu.',
    description: 'Aydın için kategori bazlı yerel keşif noktası.',
    latitude: 37.851000, longitude: 27.846500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5e20d926-4350-4bfd-a529-d1772085583e', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Aydın', category: ExploreCategory.culture, title: 'Aydın Local Culture',
    shortDescription: 'Aydın yerel deneyim kataloğu.',
    description: 'Aydın için kategori bazlı yerel keşif noktası.',
    latitude: 37.849000, longitude: 27.845000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '64ccd6d0-4ddf-444b-ad7c-91d897720746', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Aydın', category: ExploreCategory.fruit, title: 'Aydın Regional Product',
    shortDescription: 'Aydın yerel deneyim kataloğu.',
    description: 'Aydın için kategori bazlı yerel keşif noktası.',
    latitude: 37.847000, longitude: 27.849000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c732e876-57c5-4bb6-ab9e-8fd970e97fb7', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Balıkesir', category: ExploreCategory.place, title: 'Cunda Island',
    shortDescription: 'Balıkesir için öne çıkan gezi duraklarından biri.',
    description: 'Cunda Island, Balıkesir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.343056, longitude: 26.636111,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '12707ff4-a72f-4873-aeaa-1ba2dfecec22', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Balıkesir', category: ExploreCategory.place, title: 'Kaz Mountains',
    shortDescription: 'Balıkesir için öne çıkan gezi duraklarından biri.',
    description: 'Kaz Mountains, Balıkesir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.651500, longitude: 27.880500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '90d4fd59-4839-4a13-ab1f-77a4ed0bf94b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Balıkesir', category: ExploreCategory.place, title: 'Devil\'s Table',
    shortDescription: 'Balıkesir için öne çıkan gezi duraklarından biri.',
    description: 'Devil\'s Table, Balıkesir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.652000, longitude: 27.880000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4768cae5-1bb9-4b57-af7d-c270173dc2b6', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Balıkesir', category: ExploreCategory.place, title: 'Antandros Ancient City',
    shortDescription: 'Balıkesir için öne çıkan gezi duraklarından biri.',
    description: 'Antandros Ancient City, Balıkesir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.643000, longitude: 27.882500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '3b3a1adb-4a54-4b34-ac83-d704f1c802c2', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Balıkesir', category: ExploreCategory.place, title: 'Zağnos Pasha Mosque',
    shortDescription: 'Balıkesir için öne çıkan gezi duraklarından biri.',
    description: 'Zağnos Pasha Mosque, Balıkesir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.648807, longitude: 27.880045,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '09b170cf-eef5-426b-ad43-c2689194dab7', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Balıkesir', category: ExploreCategory.food, title: 'Balıkesir Local Cuisine',
    shortDescription: 'Balıkesir yerel deneyim kataloğu.',
    description: 'Balıkesir için kategori bazlı yerel keşif noktası.',
    latitude: 39.652500, longitude: 27.888000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '58c45c25-e65a-41ac-a724-6a48123a22d6', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Balıkesir', category: ExploreCategory.drink, title: 'Balıkesir Traditional Drink',
    shortDescription: 'Balıkesir yerel deneyim kataloğu.',
    description: 'Balıkesir için kategori bazlı yerel keşif noktası.',
    latitude: 39.650000, longitude: 27.882500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '1b1b735b-2e01-4e9b-ad72-37055b1e247a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Balıkesir', category: ExploreCategory.snack, title: 'Balıkesir Local Snack',
    shortDescription: 'Balıkesir yerel deneyim kataloğu.',
    description: 'Balıkesir için kategori bazlı yerel keşif noktası.',
    latitude: 39.650000, longitude: 27.881500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '3e340b2c-49e7-4e9a-a0ac-fb4269bcd565', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Balıkesir', category: ExploreCategory.culture, title: 'Balıkesir Local Culture',
    shortDescription: 'Balıkesir yerel deneyim kataloğu.',
    description: 'Balıkesir için kategori bazlı yerel keşif noktası.',
    latitude: 39.651500, longitude: 27.887500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '923a5d93-ec93-444a-a102-083db48a45f5', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Balıkesir', category: ExploreCategory.fruit, title: 'Balıkesir Regional Product',
    shortDescription: 'Balıkesir yerel deneyim kataloğu.',
    description: 'Balıkesir için kategori bazlı yerel keşif noktası.',
    latitude: 39.652000, longitude: 27.887500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '1c3ad103-36cd-482a-a8fc-ebbdebc068f4', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bartın', category: ExploreCategory.place, title: 'Amasra Castle',
    shortDescription: 'Bartın için öne çıkan gezi duraklarından biri.',
    description: 'Amasra Castle, Bartın seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.749444, longitude: 32.386389,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '8d820a17-5652-4e03-a690-ce9f7c1cf928', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bartın', category: ExploreCategory.place, title: 'Kemere Bridge',
    shortDescription: 'Bartın için öne çıkan gezi duraklarından biri.',
    description: 'Kemere Bridge, Bartın seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.631000, longitude: 32.338500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5fa8c962-6282-44ee-a12a-baf8e26708bb', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bartın', category: ExploreCategory.place, title: 'Kuşkayası Road Monument',
    shortDescription: 'Bartın için öne çıkan gezi duraklarından biri.',
    description: 'Kuşkayası Road Monument, Bartın seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.723308, longitude: 32.365066,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '95a227af-d559-4203-ae01-629e332c3f44', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bartın', category: ExploreCategory.place, title: 'Güzelcehisar Lava Columns',
    shortDescription: 'Bartın için öne çıkan gezi duraklarından biri.',
    description: 'Güzelcehisar Lava Columns, Bartın seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.635000, longitude: 32.337000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '88ab4ead-82fe-4be9-a2d7-715737d52708', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bartın', category: ExploreCategory.place, title: 'İnkumu Beach',
    shortDescription: 'Bartın için öne çıkan gezi duraklarından biri.',
    description: 'İnkumu Beach, Bartın seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.632500, longitude: 32.334500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b2d362b7-c952-4fb5-a683-b85342094421', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bartın', category: ExploreCategory.food, title: 'Bartın Local Cuisine',
    shortDescription: 'Bartın yerel deneyim kataloğu.',
    description: 'Bartın için kategori bazlı yerel keşif noktası.',
    latitude: 41.630500, longitude: 32.335500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '057f829d-e8ff-4f4b-a95d-86fe85a41750', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bartın', category: ExploreCategory.drink, title: 'Bartın Traditional Drink',
    shortDescription: 'Bartın yerel deneyim kataloğu.',
    description: 'Bartın için kategori bazlı yerel keşif noktası.',
    latitude: 41.638000, longitude: 32.340500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '7687b39d-b7a3-4962-a23b-d38abd0cdde8', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bartın', category: ExploreCategory.snack, title: 'Bartın Local Snack',
    shortDescription: 'Bartın yerel deneyim kataloğu.',
    description: 'Bartın için kategori bazlı yerel keşif noktası.',
    latitude: 41.632000, longitude: 32.336000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '1a841279-4d8b-4176-a184-727f12fdd084', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bartın', category: ExploreCategory.culture, title: 'Bartın Local Culture',
    shortDescription: 'Bartın yerel deneyim kataloğu.',
    description: 'Bartın için kategori bazlı yerel keşif noktası.',
    latitude: 41.636000, longitude: 32.338000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c9219d7e-e5a2-4b14-a6e3-7f03486d1cdc', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bartın', category: ExploreCategory.fruit, title: 'Bartın Regional Product',
    shortDescription: 'Bartın yerel deneyim kataloğu.',
    description: 'Bartın için kategori bazlı yerel keşif noktası.',
    latitude: 41.638000, longitude: 32.339000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f582dfa6-4853-40a2-af5a-aad297164832', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Batman', category: ExploreCategory.place, title: 'Hasankeyf Castle',
    shortDescription: 'Batman için öne çıkan gezi duraklarından biri.',
    description: 'Hasankeyf Castle, Batman seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.714722, longitude: 41.413056,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '26f8a85b-3e8d-49f3-a575-aadfae1f0297', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Batman', category: ExploreCategory.place, title: 'Zeynel Bey Tomb',
    shortDescription: 'Batman için öne çıkan gezi duraklarından biri.',
    description: 'Zeynel Bey Tomb, Batman seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.879500, longitude: 41.130500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '811799c5-a92d-4a9e-ad9a-2d3510841a79', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Batman', category: ExploreCategory.place, title: 'Hasankeyf Museum',
    shortDescription: 'Batman için öne çıkan gezi duraklarından biri.',
    description: 'Hasankeyf Museum, Batman seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.898600, longitude: 41.141100,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '72a145ec-2e6e-4567-a660-97da3bdfafd9', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Batman', category: ExploreCategory.place, title: 'Malabadi Bridge',
    shortDescription: 'Batman için öne çıkan gezi duraklarından biri.',
    description: 'Malabadi Bridge, Batman seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.153611, longitude: 41.203833,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'e059f626-8e2d-4622-a578-ff7061ba1854', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Batman', category: ExploreCategory.place, title: 'Mor Kiryakus Monastery',
    shortDescription: 'Batman için öne çıkan gezi duraklarından biri.',
    description: 'Mor Kiryakus Monastery, Batman seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.885500, longitude: 41.130500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '83724e97-9b25-4f4d-a750-1f6146e209c9', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Batman', category: ExploreCategory.food, title: 'Batman Local Cuisine',
    shortDescription: 'Batman yerel deneyim kataloğu.',
    description: 'Batman için kategori bazlı yerel keşif noktası.',
    latitude: 37.884500, longitude: 41.130000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '0fa67c13-9c86-4873-aa40-6792bed6eac3', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Batman', category: ExploreCategory.drink, title: 'Batman Traditional Drink',
    shortDescription: 'Batman yerel deneyim kataloğu.',
    description: 'Batman için kategori bazlı yerel keşif noktası.',
    latitude: 37.880500, longitude: 41.132500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'a0c4781c-94ae-4aa5-ae23-e67100ed441d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Batman', category: ExploreCategory.snack, title: 'Batman Local Snack',
    shortDescription: 'Batman yerel deneyim kataloğu.',
    description: 'Batman için kategori bazlı yerel keşif noktası.',
    latitude: 37.882500, longitude: 41.135500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '3b4b10cb-48c1-4b43-a17c-e64d98393457', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Batman', category: ExploreCategory.culture, title: 'Batman Local Culture',
    shortDescription: 'Batman yerel deneyim kataloğu.',
    description: 'Batman için kategori bazlı yerel keşif noktası.',
    latitude: 37.878500, longitude: 41.136000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '26224059-23ce-4487-a910-0e9404c14406', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Batman', category: ExploreCategory.fruit, title: 'Batman Regional Product',
    shortDescription: 'Batman yerel deneyim kataloğu.',
    description: 'Batman için kategori bazlı yerel keşif noktası.',
    latitude: 37.876000, longitude: 41.128500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'db5e068c-022c-4760-a5e0-6336abffcb47', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bayburt', category: ExploreCategory.place, title: 'Bayburt Castle',
    shortDescription: 'Bayburt için öne çıkan gezi duraklarından biri.',
    description: 'Bayburt Castle, Bayburt seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.263420, longitude: 40.229790,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: 'e23a5bdc-9d32-4819-a892-044a65c5846c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bayburt', category: ExploreCategory.place, title: 'Baksı Museum',
    shortDescription: 'Bayburt için öne çıkan gezi duraklarından biri.',
    description: 'Baksı Museum, Bayburt seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.385556, longitude: 40.566389,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '44180fbd-bc27-49b2-ad46-23c5d915bc66', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bayburt', category: ExploreCategory.place, title: 'Aydıntepe Underground City',
    shortDescription: 'Bayburt için öne çıkan gezi duraklarından biri.',
    description: 'Aydıntepe Underground City, Bayburt seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.251500, longitude: 40.224500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '169c2a6f-7e50-4969-af7f-5daff210ca65', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bayburt', category: ExploreCategory.place, title: 'Dede Korkut Tomb',
    shortDescription: 'Bayburt için öne çıkan gezi duraklarından biri.',
    description: 'Dede Korkut Tomb, Bayburt seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.260000, longitude: 40.226000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'a8c2a4a7-6082-4bd1-a4ef-63e4d23c644b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bayburt', category: ExploreCategory.place, title: 'Çoruh River',
    shortDescription: 'Bayburt için öne çıkan gezi duraklarından biri.',
    description: 'Çoruh River, Bayburt seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.253000, longitude: 40.223500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '7fcf91a7-991a-4c85-aa3c-7f8733ce195a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bayburt', category: ExploreCategory.food, title: 'Bayburt Local Cuisine',
    shortDescription: 'Bayburt yerel deneyim kataloğu.',
    description: 'Bayburt için kategori bazlı yerel keşif noktası.',
    latitude: 40.256500, longitude: 40.226000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '80d0b994-70c0-4bfd-a121-52245e41a6a8', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bayburt', category: ExploreCategory.drink, title: 'Bayburt Traditional Drink',
    shortDescription: 'Bayburt yerel deneyim kataloğu.',
    description: 'Bayburt için kategori bazlı yerel keşif noktası.',
    latitude: 40.258500, longitude: 40.227500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4da78422-dd38-4c8d-a685-0d01ba95d5a9', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bayburt', category: ExploreCategory.snack, title: 'Bayburt Local Snack',
    shortDescription: 'Bayburt yerel deneyim kataloğu.',
    description: 'Bayburt için kategori bazlı yerel keşif noktası.',
    latitude: 40.251000, longitude: 40.230000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '19cbaf11-41cc-4a2c-a85e-e03ba1522b10', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bayburt', category: ExploreCategory.culture, title: 'Bayburt Local Culture',
    shortDescription: 'Bayburt yerel deneyim kataloğu.',
    description: 'Bayburt için kategori bazlı yerel keşif noktası.',
    latitude: 40.259500, longitude: 40.224000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ccb3fced-2b38-4c28-aef0-0bc2bf1800b8', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bayburt', category: ExploreCategory.fruit, title: 'Bayburt Regional Product',
    shortDescription: 'Bayburt yerel deneyim kataloğu.',
    description: 'Bayburt için kategori bazlı yerel keşif noktası.',
    latitude: 40.259000, longitude: 40.222000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5becf947-7d06-44dc-a419-71ebaf2167fa', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bilecik', category: ExploreCategory.place, title: 'Şeyh Edebali Tomb',
    shortDescription: 'Bilecik için öne çıkan gezi duraklarından biri.',
    description: 'Şeyh Edebali Tomb, Bilecik seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.145500, longitude: 29.974000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '08e518a7-d2eb-445c-aeb7-dcee0a0a1f12', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bilecik', category: ExploreCategory.place, title: 'Bilecik Museum',
    shortDescription: 'Bilecik için öne çıkan gezi duraklarından biri.',
    description: 'Bilecik Museum, Bilecik seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.137000, longitude: 29.983500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b30ffea8-201e-46e5-a08c-71e2fbf91a88', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bilecik', category: ExploreCategory.place, title: 'Ertuğrul Gazi Tomb',
    shortDescription: 'Bilecik için öne çıkan gezi duraklarından biri.',
    description: 'Ertuğrul Gazi Tomb, Bilecik seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.146000, longitude: 29.976000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c108ab02-2d2e-4ea5-ae40-f54274c45dd5', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bilecik', category: ExploreCategory.place, title: 'Harmankaya Canyon',
    shortDescription: 'Bilecik için öne çıkan gezi duraklarından biri.',
    description: 'Harmankaya Canyon, Bilecik seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.144500, longitude: 29.981000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '51612212-8e6a-441a-a4ef-bfa9bf7d5db9', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bilecik', category: ExploreCategory.place, title: 'Metristepe Victory Monument',
    shortDescription: 'Bilecik için öne çıkan gezi duraklarından biri.',
    description: 'Metristepe Victory Monument, Bilecik seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.141500, longitude: 29.976000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5f46afb7-98ac-47af-a513-30835b2308c6', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bilecik', category: ExploreCategory.food, title: 'Bilecik Local Cuisine',
    shortDescription: 'Bilecik yerel deneyim kataloğu.',
    description: 'Bilecik için kategori bazlı yerel keşif noktası.',
    latitude: 40.143500, longitude: 29.983500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'e5ef8e25-9ccd-4bea-a657-8702ef1e39d6', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bilecik', category: ExploreCategory.drink, title: 'Bilecik Traditional Drink',
    shortDescription: 'Bilecik yerel deneyim kataloğu.',
    description: 'Bilecik için kategori bazlı yerel keşif noktası.',
    latitude: 40.146000, longitude: 29.974000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '634426a1-e944-4339-a0ed-c6da32407b3f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bilecik', category: ExploreCategory.snack, title: 'Bilecik Local Snack',
    shortDescription: 'Bilecik yerel deneyim kataloğu.',
    description: 'Bilecik için kategori bazlı yerel keşif noktası.',
    latitude: 40.147000, longitude: 29.983500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '00529c5a-f4a3-46dd-a6f2-25b7688b12a3', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bilecik', category: ExploreCategory.culture, title: 'Bilecik Local Culture',
    shortDescription: 'Bilecik yerel deneyim kataloğu.',
    description: 'Bilecik için kategori bazlı yerel keşif noktası.',
    latitude: 40.138500, longitude: 29.981000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ddaa0c9d-81b7-4382-ab2e-a5ff5f253aae', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bilecik', category: ExploreCategory.fruit, title: 'Bilecik Regional Product',
    shortDescription: 'Bilecik yerel deneyim kataloğu.',
    description: 'Bilecik için kategori bazlı yerel keşif noktası.',
    latitude: 40.142500, longitude: 29.979500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f4a6c0d7-b5f1-4678-abb7-af8f136522ac', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bingöl', category: ExploreCategory.place, title: 'Floating Islands',
    shortDescription: 'Bingöl için öne çıkan gezi duraklarından biri.',
    description: 'Floating Islands, Bingöl seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.972400, longitude: 40.945100,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: 'bd46cfe5-7a69-44e8-a125-ad9ea9aa66a6', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bingöl', category: ExploreCategory.place, title: 'Buban Chimneys',
    shortDescription: 'Bingöl için öne çıkan gezi duraklarından biri.',
    description: 'Buban Chimneys, Bingöl seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.889000, longitude: 40.497500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'a7c8f9b2-5386-498f-a709-b6c560c5d7d7', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bingöl', category: ExploreCategory.place, title: 'Kığı Castle',
    shortDescription: 'Bingöl için öne çıkan gezi duraklarından biri.',
    description: 'Kığı Castle, Bingöl seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.886500, longitude: 40.501500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f450db27-44e3-4876-a7b5-fb119ec188df', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bingöl', category: ExploreCategory.place, title: 'Zağ Caves',
    shortDescription: 'Bingöl için öne çıkan gezi duraklarından biri.',
    description: 'Zağ Caves, Bingöl seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.886500, longitude: 40.498000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '40bba161-9df5-4026-ac5e-0a287fbdeb8f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bingöl', category: ExploreCategory.place, title: 'Hesarek Ski Center',
    shortDescription: 'Bingöl için öne çıkan gezi duraklarından biri.',
    description: 'Hesarek Ski Center, Bingöl seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.880500, longitude: 40.493500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'fa5794e7-ecf0-4d75-a2b3-3c58a7a0c7db', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bingöl', category: ExploreCategory.food, title: 'Bingöl Local Cuisine',
    shortDescription: 'Bingöl yerel deneyim kataloğu.',
    description: 'Bingöl için kategori bazlı yerel keşif noktası.',
    latitude: 38.884000, longitude: 40.498000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4f8ec709-7a61-4c07-a189-ce3db9eea91b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bingöl', category: ExploreCategory.drink, title: 'Bingöl Traditional Drink',
    shortDescription: 'Bingöl yerel deneyim kataloğu.',
    description: 'Bingöl için kategori bazlı yerel keşif noktası.',
    latitude: 38.882500, longitude: 40.500500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '34848816-6e18-4092-af6a-d3b5dbf0e802', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bingöl', category: ExploreCategory.snack, title: 'Bingöl Local Snack',
    shortDescription: 'Bingöl yerel deneyim kataloğu.',
    description: 'Bingöl için kategori bazlı yerel keşif noktası.',
    latitude: 38.888500, longitude: 40.494500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '10c429e9-ffb5-42e1-a3ad-aa99deb5b36e', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bingöl', category: ExploreCategory.culture, title: 'Bingöl Local Culture',
    shortDescription: 'Bingöl yerel deneyim kataloğu.',
    description: 'Bingöl için kategori bazlı yerel keşif noktası.',
    latitude: 38.887500, longitude: 40.493500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '2b844431-b364-4901-a456-e510e8bef4a9', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bingöl', category: ExploreCategory.fruit, title: 'Bingöl Regional Product',
    shortDescription: 'Bingöl yerel deneyim kataloğu.',
    description: 'Bingöl için kategori bazlı yerel keşif noktası.',
    latitude: 38.883500, longitude: 40.500500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b4eef7b8-5cde-4e42-a494-5c63ac8043db', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bitlis', category: ExploreCategory.place, title: 'Bitlis Castle',
    shortDescription: 'Bitlis için öne çıkan gezi duraklarından biri.',
    description: 'Bitlis Castle, Bitlis seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.405000, longitude: 42.111000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: 'f869498c-57cc-4ef5-a6ba-daab4f9c35e1', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bitlis', category: ExploreCategory.place, title: 'Ahlat Seljuk Cemetery',
    shortDescription: 'Bitlis için öne çıkan gezi duraklarından biri.',
    description: 'Ahlat Seljuk Cemetery, Bitlis seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.395500, longitude: 42.113500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '3727c984-bf10-436c-a9d5-a9487379826e', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bitlis', category: ExploreCategory.place, title: 'Nemrut Crater Lake',
    shortDescription: 'Bitlis için öne çıkan gezi duraklarından biri.',
    description: 'Nemrut Crater Lake, Bitlis seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.637778, longitude: 42.238611,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '22b611aa-9c9b-46fa-ac4f-42afe00cd9e7', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bitlis', category: ExploreCategory.place, title: 'İhlasiye Madrasa',
    shortDescription: 'Bitlis için öne çıkan gezi duraklarından biri.',
    description: 'İhlasiye Madrasa, Bitlis seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.395000, longitude: 42.115000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'e4b36215-d961-4401-a4ea-f4e8c922f6b5', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bitlis', category: ExploreCategory.place, title: 'Emir Bayındır Tomb',
    shortDescription: 'Bitlis için öne çıkan gezi duraklarından biri.',
    description: 'Emir Bayındır Tomb, Bitlis seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.747120, longitude: 42.458910,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f341a30f-5a4d-4a09-a62a-9523a2de2bce', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bitlis', category: ExploreCategory.food, title: 'Bitlis Local Cuisine',
    shortDescription: 'Bitlis yerel deneyim kataloğu.',
    description: 'Bitlis için kategori bazlı yerel keşif noktası.',
    latitude: 38.396000, longitude: 42.110500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'e16f7dba-0735-4534-a40a-ef9d061b9499', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bitlis', category: ExploreCategory.drink, title: 'Bitlis Traditional Drink',
    shortDescription: 'Bitlis yerel deneyim kataloğu.',
    description: 'Bitlis için kategori bazlı yerel keşif noktası.',
    latitude: 38.397500, longitude: 42.105000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'cf7ae83a-a8a7-4ec6-addb-7b9062900dd4', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bitlis', category: ExploreCategory.snack, title: 'Bitlis Local Snack',
    shortDescription: 'Bitlis yerel deneyim kataloğu.',
    description: 'Bitlis için kategori bazlı yerel keşif noktası.',
    latitude: 38.397000, longitude: 42.113000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '6ee0c214-7cb0-4a48-a656-9589e50bd256', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bitlis', category: ExploreCategory.culture, title: 'Bitlis Local Culture',
    shortDescription: 'Bitlis yerel deneyim kataloğu.',
    description: 'Bitlis için kategori bazlı yerel keşif noktası.',
    latitude: 38.396000, longitude: 42.107000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '83a0c8a7-bbfe-4b79-aeec-bf4156079788', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bitlis', category: ExploreCategory.fruit, title: 'Bitlis Regional Product',
    shortDescription: 'Bitlis yerel deneyim kataloğu.',
    description: 'Bitlis için kategori bazlı yerel keşif noktası.',
    latitude: 38.396000, longitude: 42.108000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '26661011-1c25-453b-ad9c-c854c78c0a0d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bolu', category: ExploreCategory.place, title: 'Abant Lake',
    shortDescription: 'Bolu için öne çıkan gezi duraklarından biri.',
    description: 'Abant Lake, Bolu seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.600000, longitude: 31.266667,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '2bbf1d28-e5bb-4e50-a3eb-8afa23bc3d34', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bolu', category: ExploreCategory.place, title: 'Yedigöller National Park',
    shortDescription: 'Bolu için öne çıkan gezi duraklarından biri.',
    description: 'Yedigöller National Park, Bolu seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.943485, longitude: 31.745502,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'fb34e612-3b41-486c-a23c-257d7c5cec7b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bolu', category: ExploreCategory.place, title: 'Gölcük Nature Park',
    shortDescription: 'Bolu için öne çıkan gezi duraklarından biri.',
    description: 'Gölcük Nature Park, Bolu seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.732000, longitude: 31.607000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'dcd795a7-b86c-4a4f-a6ed-f55424d4e70c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bolu', category: ExploreCategory.place, title: 'Kartalkaya',
    shortDescription: 'Bolu için öne çıkan gezi duraklarından biri.',
    description: 'Kartalkaya, Bolu seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.590000, longitude: 31.807222,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '45a98b5c-3db0-4e95-abd6-05db238ec79d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bolu', category: ExploreCategory.place, title: 'Mudurnu Historic Houses',
    shortDescription: 'Bolu için öne çıkan gezi duraklarından biri.',
    description: 'Mudurnu Historic Houses, Bolu seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.737500, longitude: 31.610000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c59d2a30-8909-41b6-a8de-0a9ff9a67300', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bolu', category: ExploreCategory.food, title: 'Bolu Local Cuisine',
    shortDescription: 'Bolu yerel deneyim kataloğu.',
    description: 'Bolu için kategori bazlı yerel keşif noktası.',
    latitude: 40.731000, longitude: 31.608500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '7f5ca4ae-e8a3-4e66-ac72-65c1adefda2f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bolu', category: ExploreCategory.drink, title: 'Bolu Traditional Drink',
    shortDescription: 'Bolu yerel deneyim kataloğu.',
    description: 'Bolu için kategori bazlı yerel keşif noktası.',
    latitude: 40.731000, longitude: 31.610000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'bf20ce76-dd40-4efe-abf3-5f6ba198dadb', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bolu', category: ExploreCategory.snack, title: 'Bolu Local Snack',
    shortDescription: 'Bolu yerel deneyim kataloğu.',
    description: 'Bolu için kategori bazlı yerel keşif noktası.',
    latitude: 40.732000, longitude: 31.609000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'e21b1f61-f8c4-488a-a7cc-e5dea58bc227', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bolu', category: ExploreCategory.culture, title: 'Bolu Local Culture',
    shortDescription: 'Bolu yerel deneyim kataloğu.',
    description: 'Bolu için kategori bazlı yerel keşif noktası.',
    latitude: 40.733500, longitude: 31.610000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'a6a9bbda-b7f4-4fb8-a16a-d08ed4e00389', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bolu', category: ExploreCategory.fruit, title: 'Bolu Regional Product',
    shortDescription: 'Bolu yerel deneyim kataloğu.',
    description: 'Bolu için kategori bazlı yerel keşif noktası.',
    latitude: 40.732500, longitude: 31.602500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4a7e8f53-eddd-4221-a61e-5a9f38d5e4f0', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Burdur', category: ExploreCategory.place, title: 'Sagalassos',
    shortDescription: 'Burdur için öne çıkan gezi duraklarından biri.',
    description: 'Sagalassos, Burdur seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.678056, longitude: 30.519444,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: 'd8671647-0a4b-4655-a8fe-fd6cec74af1b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Burdur', category: ExploreCategory.place, title: 'Salda Lake',
    shortDescription: 'Burdur için öne çıkan gezi duraklarından biri.',
    description: 'Salda Lake, Burdur seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.550000, longitude: 29.683333,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c497fbae-7268-4499-a005-12e5d7cdf584', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Burdur', category: ExploreCategory.place, title: 'Kibyra Ancient City',
    shortDescription: 'Burdur için öne çıkan gezi duraklarından biri.',
    description: 'Kibyra Ancient City, Burdur seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.724500, longitude: 30.292500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '48179d45-1a95-4fae-a67c-c05262828a28', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Burdur', category: ExploreCategory.place, title: 'Burdur Museum',
    shortDescription: 'Burdur için öne çıkan gezi duraklarından biri.',
    description: 'Burdur Museum, Burdur seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.719500, longitude: 30.286000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '910d0767-26e7-48f1-aa14-e806a4d47882', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Burdur', category: ExploreCategory.place, title: 'İnsuyu Cave',
    shortDescription: 'Burdur için öne çıkan gezi duraklarından biri.',
    description: 'İnsuyu Cave, Burdur seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.715000, longitude: 30.291000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'accd8fa3-c719-4ec4-a325-838cca592d5c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Burdur', category: ExploreCategory.food, title: 'Burdur Local Cuisine',
    shortDescription: 'Burdur yerel deneyim kataloğu.',
    description: 'Burdur için kategori bazlı yerel keşif noktası.',
    latitude: 37.719000, longitude: 30.296000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '814a5b33-90b4-4749-a125-4ded91f7e2ee', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Burdur', category: ExploreCategory.drink, title: 'Burdur Traditional Drink',
    shortDescription: 'Burdur yerel deneyim kataloğu.',
    description: 'Burdur için kategori bazlı yerel keşif noktası.',
    latitude: 37.716000, longitude: 30.287000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '9b33b2f5-9f9c-436f-ae4e-9aa49ea975cc', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Burdur', category: ExploreCategory.snack, title: 'Burdur Local Snack',
    shortDescription: 'Burdur yerel deneyim kataloğu.',
    description: 'Burdur için kategori bazlı yerel keşif noktası.',
    latitude: 37.717500, longitude: 30.288000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '36f72393-ab48-4f2f-ac7c-58cbae094f83', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Burdur', category: ExploreCategory.culture, title: 'Burdur Local Culture',
    shortDescription: 'Burdur yerel deneyim kataloğu.',
    description: 'Burdur için kategori bazlı yerel keşif noktası.',
    latitude: 37.718000, longitude: 30.294000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ef0c1c80-6e06-4d1c-a783-59fac6c797e0', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Burdur', category: ExploreCategory.fruit, title: 'Burdur Regional Product',
    shortDescription: 'Burdur yerel deneyim kataloğu.',
    description: 'Burdur için kategori bazlı yerel keşif noktası.',
    latitude: 37.716000, longitude: 30.294000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'aba3ca8c-0425-4a49-a7c0-3ebc6da23e25', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bursa', category: ExploreCategory.place, title: 'Grand Mosque',
    shortDescription: 'Bursa için öne çıkan gezi duraklarından biri.',
    description: 'Grand Mosque, Bursa seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.183889, longitude: 29.061667,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '633afc3a-2e08-47cd-a4fe-4b75234be996', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bursa', category: ExploreCategory.place, title: 'Green Tomb',
    shortDescription: 'Bursa için öne çıkan gezi duraklarından biri.',
    description: 'Green Tomb, Bursa seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.181389, longitude: 29.074722,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '0b8ee090-2937-4fc4-aaea-5e02c0eb29ae', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bursa', category: ExploreCategory.place, title: 'Cumalıkızık',
    shortDescription: 'Bursa için öne çıkan gezi duraklarından biri.',
    description: 'Cumalıkızık, Bursa seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.175000, longitude: 29.173056,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b72339af-bd19-41d1-a92f-44b389068a0b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bursa', category: ExploreCategory.place, title: 'Koza Han',
    shortDescription: 'Bursa için öne çıkan gezi duraklarından biri.',
    description: 'Koza Han, Bursa seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.184333, longitude: 29.063528,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '9d867f84-dd9a-43d4-ab92-a2ef3e39fd4d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bursa', category: ExploreCategory.place, title: 'Uludağ',
    shortDescription: 'Bursa için öne çıkan gezi duraklarından biri.',
    description: 'Uludağ, Bursa seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.218900, longitude: 28.870000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '24d06601-a69a-48f5-a825-ff83a0b9eabd', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bursa', category: ExploreCategory.food, title: 'Bursa Local Cuisine',
    shortDescription: 'Bursa yerel deneyim kataloğu.',
    description: 'Bursa için kategori bazlı yerel keşif noktası.',
    latitude: 40.180000, longitude: 29.064500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '8c4d33d6-902b-4f8c-aa04-a7d2a7c54f05', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bursa', category: ExploreCategory.drink, title: 'Bursa Traditional Drink',
    shortDescription: 'Bursa yerel deneyim kataloğu.',
    description: 'Bursa için kategori bazlı yerel keşif noktası.',
    latitude: 40.187500, longitude: 29.057500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'af5bf382-0da5-460e-ade2-4fb89b5e4d0a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bursa', category: ExploreCategory.snack, title: 'Bursa Local Snack',
    shortDescription: 'Bursa yerel deneyim kataloğu.',
    description: 'Bursa için kategori bazlı yerel keşif noktası.',
    latitude: 40.181500, longitude: 29.064500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '600cedd4-fbe1-4e60-a9cd-d3f3b92c2b55', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bursa', category: ExploreCategory.culture, title: 'Bursa Local Culture',
    shortDescription: 'Bursa yerel deneyim kataloğu.',
    description: 'Bursa için kategori bazlı yerel keşif noktası.',
    latitude: 40.185500, longitude: 29.063000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b5bc1aa9-5961-449c-a1f4-c89246c60e8d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Bursa', category: ExploreCategory.fruit, title: 'Bursa Regional Product',
    shortDescription: 'Bursa yerel deneyim kataloğu.',
    description: 'Bursa için kategori bazlı yerel keşif noktası.',
    latitude: 40.180500, longitude: 29.064500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '57f88942-e2d1-4e1d-af68-4452a2060543', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çanakkale', category: ExploreCategory.place, title: 'Troy Ancient City',
    shortDescription: 'Çanakkale için öne çıkan gezi duraklarından biri.',
    description: 'Troy Ancient City, Çanakkale seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.159500, longitude: 26.413500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '98b4d562-3c3f-4bff-af52-2f722c1c62cd', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çanakkale', category: ExploreCategory.place, title: 'Gallipoli Historic Site',
    shortDescription: 'Çanakkale için öne çıkan gezi duraklarından biri.',
    description: 'Gallipoli Historic Site, Çanakkale seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.170321, longitude: 26.367667,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'e36b1a3a-a40f-4a00-a036-21baa6bc9832', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çanakkale', category: ExploreCategory.place, title: 'Assos Ancient City',
    shortDescription: 'Çanakkale için öne çıkan gezi duraklarından biri.',
    description: 'Assos Ancient City, Çanakkale seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.155500, longitude: 26.414500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f7fcd853-7883-4546-afbf-9e8755b51b68', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çanakkale', category: ExploreCategory.place, title: 'Çimenlik Castle',
    shortDescription: 'Çanakkale için öne çıkan gezi duraklarından biri.',
    description: 'Çimenlik Castle, Çanakkale seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.152000, longitude: 26.416500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '9c363e75-6ea3-4fd4-a04f-2eb5afeb20fc', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çanakkale', category: ExploreCategory.place, title: 'Bozcaada Castle',
    shortDescription: 'Çanakkale için öne çıkan gezi duraklarından biri.',
    description: 'Bozcaada Castle, Çanakkale seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.833333, longitude: 26.066667,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '7831f8a6-2782-403a-a6c3-8db04d638e91', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çanakkale', category: ExploreCategory.food, title: 'Çanakkale Local Cuisine',
    shortDescription: 'Çanakkale yerel deneyim kataloğu.',
    description: 'Çanakkale için kategori bazlı yerel keşif noktası.',
    latitude: 40.155000, longitude: 26.416000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '64ce5bce-47d6-4929-af8e-162f81f4d1e9', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çanakkale', category: ExploreCategory.drink, title: 'Çanakkale Traditional Drink',
    shortDescription: 'Çanakkale yerel deneyim kataloğu.',
    description: 'Çanakkale için kategori bazlı yerel keşif noktası.',
    latitude: 40.153500, longitude: 26.417000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd1e5b609-f1f8-41c4-ad5e-45cddb645708', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çanakkale', category: ExploreCategory.snack, title: 'Çanakkale Local Snack',
    shortDescription: 'Çanakkale yerel deneyim kataloğu.',
    description: 'Çanakkale için kategori bazlı yerel keşif noktası.',
    latitude: 40.158500, longitude: 26.417000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '7fe3834d-0105-4b9a-a0c6-22469364c0aa', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çanakkale', category: ExploreCategory.culture, title: 'Çanakkale Local Culture',
    shortDescription: 'Çanakkale yerel deneyim kataloğu.',
    description: 'Çanakkale için kategori bazlı yerel keşif noktası.',
    latitude: 40.150500, longitude: 26.413500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5540ca66-ad2d-42a7-a9bd-dea1b98e31a8', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çanakkale', category: ExploreCategory.fruit, title: 'Çanakkale Regional Product',
    shortDescription: 'Çanakkale yerel deneyim kataloğu.',
    description: 'Çanakkale için kategori bazlı yerel keşif noktası.',
    latitude: 40.155500, longitude: 26.417000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '30e1970a-4d5f-4bc6-afd9-f6f7c53388c6', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çankırı', category: ExploreCategory.place, title: 'Salt Cave',
    shortDescription: 'Çankırı için öne çıkan gezi duraklarından biri.',
    description: 'Salt Cave, Çankırı seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.596500, longitude: 33.608000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '81743724-7297-4d17-ad28-baf4b18f4097', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çankırı', category: ExploreCategory.place, title: 'Çankırı Castle',
    shortDescription: 'Çankırı için öne çıkan gezi duraklarından biri.',
    description: 'Çankırı Castle, Çankırı seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.604500, longitude: 33.617500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '0e6f2446-4736-4e92-a9f3-53a5c9630482', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çankırı', category: ExploreCategory.place, title: 'Taş Mescit',
    shortDescription: 'Çankırı için öne çıkan gezi duraklarından biri.',
    description: 'Taş Mescit, Çankırı seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.604500, longitude: 33.609500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f2900d49-ce91-4c9e-a27b-88586b0162c9', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çankırı', category: ExploreCategory.place, title: 'Ilgaz Mountain',
    shortDescription: 'Çankırı için öne çıkan gezi duraklarından biri.',
    description: 'Ilgaz Mountain, Çankırı seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.598000, longitude: 33.608500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b58cee91-b123-40ea-a365-c7af5164327d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çankırı', category: ExploreCategory.place, title: 'Buğday Pazarı Madrasa',
    shortDescription: 'Çankırı için öne çıkan gezi duraklarından biri.',
    description: 'Buğday Pazarı Madrasa, Çankırı seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.598500, longitude: 33.618000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '838e3a93-43ee-4aba-ac20-7e501499e5a6', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çankırı', category: ExploreCategory.food, title: 'Çankırı Local Cuisine',
    shortDescription: 'Çankırı yerel deneyim kataloğu.',
    description: 'Çankırı için kategori bazlı yerel keşif noktası.',
    latitude: 40.605500, longitude: 33.612000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f167c1b3-8f37-4b59-a294-22a0eda0fe17', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çankırı', category: ExploreCategory.drink, title: 'Çankırı Traditional Drink',
    shortDescription: 'Çankırı yerel deneyim kataloğu.',
    description: 'Çankırı için kategori bazlı yerel keşif noktası.',
    latitude: 40.605000, longitude: 33.617500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '8380bb4e-b3a4-40e5-a791-6a951df3de7b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çankırı', category: ExploreCategory.snack, title: 'Çankırı Local Snack',
    shortDescription: 'Çankırı yerel deneyim kataloğu.',
    description: 'Çankırı için kategori bazlı yerel keşif noktası.',
    latitude: 40.603000, longitude: 33.610500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '183fe151-7f76-44b2-a461-85c7747b2945', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çankırı', category: ExploreCategory.culture, title: 'Çankırı Local Culture',
    shortDescription: 'Çankırı yerel deneyim kataloğu.',
    description: 'Çankırı için kategori bazlı yerel keşif noktası.',
    latitude: 40.605000, longitude: 33.616000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '6c21fb5a-448d-45ba-a455-4996fdb45b7a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çankırı', category: ExploreCategory.fruit, title: 'Çankırı Regional Product',
    shortDescription: 'Çankırı yerel deneyim kataloğu.',
    description: 'Çankırı için kategori bazlı yerel keşif noktası.',
    latitude: 40.598500, longitude: 33.614000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'dfa1ebfe-b5fb-40c3-af63-79b85d3f8179', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çorum', category: ExploreCategory.place, title: 'Hattusa',
    shortDescription: 'Çorum için öne çıkan gezi duraklarından biri.',
    description: 'Hattusa, Çorum seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.019722, longitude: 34.615278,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '42358e73-f026-438f-a294-e2c491020817', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çorum', category: ExploreCategory.place, title: 'Yazılıkaya',
    shortDescription: 'Çorum için öne çıkan gezi duraklarından biri.',
    description: 'Yazılıkaya, Çorum seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.025000, longitude: 34.632778,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '2b12500c-4ca8-4326-a8ad-5788aa5772c4', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çorum', category: ExploreCategory.place, title: 'Alacahöyük',
    shortDescription: 'Çorum için öne çıkan gezi duraklarından biri.',
    description: 'Alacahöyük, Çorum seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.234444, longitude: 34.695556,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'fafb7ed8-a081-421a-a798-df7bc8279e3f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çorum', category: ExploreCategory.place, title: 'Çorum Museum',
    shortDescription: 'Çorum için öne çıkan gezi duraklarından biri.',
    description: 'Çorum Museum, Çorum seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.541100, longitude: 34.951100,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'bb7fa694-b25f-4e7f-a730-b0035c1cdfcf', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çorum', category: ExploreCategory.place, title: 'İskilip Castle',
    shortDescription: 'Çorum için öne çıkan gezi duraklarından biri.',
    description: 'İskilip Castle, Çorum seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.736111, longitude: 34.473889,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '10eca058-f10b-46e2-a985-5a0cf5f50651', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çorum', category: ExploreCategory.food, title: 'Çorum Local Cuisine',
    shortDescription: 'Çorum yerel deneyim kataloğu.',
    description: 'Çorum için kategori bazlı yerel keşif noktası.',
    latitude: 40.549000, longitude: 34.957500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c78f2e19-4006-47e0-a813-399c8cf4a309', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çorum', category: ExploreCategory.drink, title: 'Çorum Traditional Drink',
    shortDescription: 'Çorum yerel deneyim kataloğu.',
    description: 'Çorum için kategori bazlı yerel keşif noktası.',
    latitude: 40.548500, longitude: 34.957000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '04aeaef2-d60b-4ee0-a355-249b256448c6', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çorum', category: ExploreCategory.snack, title: 'Çorum Local Snack',
    shortDescription: 'Çorum yerel deneyim kataloğu.',
    description: 'Çorum için kategori bazlı yerel keşif noktası.',
    latitude: 40.549000, longitude: 34.951500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '2f0a986f-080d-40c8-aecb-ea39d6bdeba8', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çorum', category: ExploreCategory.culture, title: 'Çorum Local Culture',
    shortDescription: 'Çorum yerel deneyim kataloğu.',
    description: 'Çorum için kategori bazlı yerel keşif noktası.',
    latitude: 40.546500, longitude: 34.955000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4b4e1ff3-cf9c-4f1a-af74-236a6b4c0178', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Çorum', category: ExploreCategory.fruit, title: 'Çorum Regional Product',
    shortDescription: 'Çorum yerel deneyim kataloğu.',
    description: 'Çorum için kategori bazlı yerel keşif noktası.',
    latitude: 40.551000, longitude: 34.959000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '05481365-e49d-41b5-a282-55ae1004fa9f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Denizli', category: ExploreCategory.place, title: 'Pamukkale',
    shortDescription: 'Denizli için öne çıkan gezi duraklarından biri.',
    description: 'Pamukkale, Denizli seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.923889, longitude: 29.123333,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '9c157f98-2b14-495d-aefa-ccba29914410', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Denizli', category: ExploreCategory.place, title: 'Hierapolis',
    shortDescription: 'Denizli için öne çıkan gezi duraklarından biri.',
    description: 'Hierapolis, Denizli seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.926800, longitude: 29.126814,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c4175692-d68f-47d4-af96-39874a1a87ca', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Denizli', category: ExploreCategory.place, title: 'Laodicea',
    shortDescription: 'Denizli için öne çıkan gezi duraklarından biri.',
    description: 'Laodicea, Denizli seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.835833, longitude: 29.107500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '66f0fade-d767-4d34-ac7b-a2ad748b36e0', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Denizli', category: ExploreCategory.place, title: 'Kaklık Cave',
    shortDescription: 'Denizli için öne çıkan gezi duraklarından biri.',
    description: 'Kaklık Cave, Denizli seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.777500, longitude: 29.081000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4faa0785-fe09-4cc6-a465-829c4ee1abe9', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Denizli', category: ExploreCategory.place, title: 'Tripolis Ancient City',
    shortDescription: 'Denizli için öne çıkan gezi duraklarından biri.',
    description: 'Tripolis Ancient City, Denizli seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.777000, longitude: 29.088000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '73b892e4-0e77-43d5-a0ab-1be4bf79e492', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Denizli', category: ExploreCategory.food, title: 'Denizli Local Cuisine',
    shortDescription: 'Denizli yerel deneyim kataloğu.',
    description: 'Denizli için kategori bazlı yerel keşif noktası.',
    latitude: 37.773500, longitude: 29.091000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'da0cde21-d1e4-4730-a71a-5cc3b921e058', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Denizli', category: ExploreCategory.drink, title: 'Denizli Traditional Drink',
    shortDescription: 'Denizli yerel deneyim kataloğu.',
    description: 'Denizli için kategori bazlı yerel keşif noktası.',
    latitude: 37.774500, longitude: 29.083000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '6c49c502-b188-488e-a1d8-b4681b7ab0d6', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Denizli', category: ExploreCategory.snack, title: 'Denizli Local Snack',
    shortDescription: 'Denizli yerel deneyim kataloğu.',
    description: 'Denizli için kategori bazlı yerel keşif noktası.',
    latitude: 37.773000, longitude: 29.091000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '722d346d-26f6-4eb1-ab67-fce247665a91', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Denizli', category: ExploreCategory.culture, title: 'Denizli Local Culture',
    shortDescription: 'Denizli yerel deneyim kataloğu.',
    description: 'Denizli için kategori bazlı yerel keşif noktası.',
    latitude: 37.780000, longitude: 29.086500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '386972b5-a2f3-4d15-af65-53aae9d9e397', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Denizli', category: ExploreCategory.fruit, title: 'Denizli Regional Product',
    shortDescription: 'Denizli yerel deneyim kataloğu.',
    description: 'Denizli için kategori bazlı yerel keşif noktası.',
    latitude: 37.777000, longitude: 29.083500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '34301e6b-beba-4cb6-a8ae-13bf80f888ba', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Diyarbakır', category: ExploreCategory.place, title: 'Diyarbakır Walls',
    shortDescription: 'Diyarbakır için öne çıkan gezi duraklarından biri.',
    description: 'Diyarbakır Walls, Diyarbakır seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.913500, longitude: 40.226000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '99bf3034-4fa6-4aae-ae70-f05ff465d761', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Diyarbakır', category: ExploreCategory.place, title: 'Hevsel Gardens',
    shortDescription: 'Diyarbakır için öne çıkan gezi duraklarından biri.',
    description: 'Hevsel Gardens, Diyarbakır seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.907500, longitude: 40.247500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd9f11042-89b1-49fe-a0f0-6b68018712b9', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Diyarbakır', category: ExploreCategory.place, title: 'Ulu Mosque',
    shortDescription: 'Diyarbakır için öne çıkan gezi duraklarından biri.',
    description: 'Ulu Mosque, Diyarbakır seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.918500, longitude: 40.232000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'accab0c1-c243-497d-a804-1130fe4f10d3', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Diyarbakır', category: ExploreCategory.place, title: 'Ten-Eyed Bridge',
    shortDescription: 'Diyarbakır için öne çıkan gezi duraklarından biri.',
    description: 'Ten-Eyed Bridge, Diyarbakır seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.912000, longitude: 40.234500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd64e092c-0481-4d17-a22c-d99c6253a50f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Diyarbakır', category: ExploreCategory.place, title: 'Zerzevan Castle',
    shortDescription: 'Diyarbakır için öne çıkan gezi duraklarından biri.',
    description: 'Zerzevan Castle, Diyarbakır seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.608056, longitude: 40.499167,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ac84be0b-a67d-488d-a94e-4c22734b081d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Diyarbakır', category: ExploreCategory.food, title: 'Diyarbakır Local Cuisine',
    shortDescription: 'Diyarbakır yerel deneyim kataloğu.',
    description: 'Diyarbakır için kategori bazlı yerel keşif noktası.',
    latitude: 37.909000, longitude: 40.231500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '52b58a1c-99c0-42e8-a503-5f180f4d5972', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Diyarbakır', category: ExploreCategory.drink, title: 'Diyarbakır Traditional Drink',
    shortDescription: 'Diyarbakır yerel deneyim kataloğu.',
    description: 'Diyarbakır için kategori bazlı yerel keşif noktası.',
    latitude: 37.918500, longitude: 40.235000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '0ff1f50b-19c5-4e9c-a238-d8413922aad6', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Diyarbakır', category: ExploreCategory.snack, title: 'Diyarbakır Local Snack',
    shortDescription: 'Diyarbakır yerel deneyim kataloğu.',
    description: 'Diyarbakır için kategori bazlı yerel keşif noktası.',
    latitude: 37.917500, longitude: 40.228000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b238cd4d-7b99-4bb4-af7c-165a65434875', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Diyarbakır', category: ExploreCategory.culture, title: 'Diyarbakır Local Culture',
    shortDescription: 'Diyarbakır yerel deneyim kataloğu.',
    description: 'Diyarbakır için kategori bazlı yerel keşif noktası.',
    latitude: 37.919000, longitude: 40.233000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '0a5b53a8-f454-4f3c-a657-89645e849641', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Diyarbakır', category: ExploreCategory.fruit, title: 'Diyarbakır Regional Product',
    shortDescription: 'Diyarbakır yerel deneyim kataloğu.',
    description: 'Diyarbakır için kategori bazlı yerel keşif noktası.',
    latitude: 37.916500, longitude: 40.228000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '98ebbc87-0854-46ed-ade7-b940b0b2c741', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Düzce', category: ExploreCategory.place, title: 'Akçakoca Castle',
    shortDescription: 'Düzce için öne çıkan gezi duraklarından biri.',
    description: 'Akçakoca Castle, Düzce seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.086100, longitude: 31.092800,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '3ae3ae21-88f4-40d7-a51b-0c54d3f29caf', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Düzce', category: ExploreCategory.place, title: 'Güzeldere Waterfall',
    shortDescription: 'Düzce için öne çıkan gezi duraklarından biri.',
    description: 'Güzeldere Waterfall, Düzce seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.845000, longitude: 31.154500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '45e2a5ee-70b1-4c9d-adfd-d9255e17b542', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Düzce', category: ExploreCategory.place, title: 'Samandere Waterfall',
    shortDescription: 'Düzce için öne çıkan gezi duraklarından biri.',
    description: 'Samandere Waterfall, Düzce seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.689444, longitude: 31.260278,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '99a76125-84cf-471f-a00f-d3cf142fa843', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Düzce', category: ExploreCategory.place, title: 'Prusias ad Hypium',
    shortDescription: 'Düzce için öne çıkan gezi duraklarından biri.',
    description: 'Prusias ad Hypium, Düzce seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.906111, longitude: 31.148056,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '361c7ad0-bff8-46fe-a861-77f1a0de953d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Düzce', category: ExploreCategory.place, title: 'Aydınpınar Waterfalls',
    shortDescription: 'Düzce için öne çıkan gezi duraklarından biri.',
    description: 'Aydınpınar Waterfalls, Düzce seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.843000, longitude: 31.156500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5857a27d-daa5-4279-ae0b-e47673644981', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Düzce', category: ExploreCategory.food, title: 'Düzce Local Cuisine',
    shortDescription: 'Düzce yerel deneyim kataloğu.',
    description: 'Düzce için kategori bazlı yerel keşif noktası.',
    latitude: 40.844000, longitude: 31.157500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '0826e05f-bca9-4bfb-a62f-27e5f56bd701', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Düzce', category: ExploreCategory.drink, title: 'Düzce Traditional Drink',
    shortDescription: 'Düzce yerel deneyim kataloğu.',
    description: 'Düzce için kategori bazlı yerel keşif noktası.',
    latitude: 40.847500, longitude: 31.160000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ab14b56f-3526-479c-a3d3-54dc7bd2ac75', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Düzce', category: ExploreCategory.snack, title: 'Düzce Local Snack',
    shortDescription: 'Düzce yerel deneyim kataloğu.',
    description: 'Düzce için kategori bazlı yerel keşif noktası.',
    latitude: 40.846000, longitude: 31.155500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5b886e37-8d41-4de6-ae80-339105be7d74', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Düzce', category: ExploreCategory.culture, title: 'Düzce Local Culture',
    shortDescription: 'Düzce yerel deneyim kataloğu.',
    description: 'Düzce için kategori bazlı yerel keşif noktası.',
    latitude: 40.847500, longitude: 31.158000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c3c32554-8111-4c6a-a732-2ca04ba11c93', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Düzce', category: ExploreCategory.fruit, title: 'Düzce Regional Product',
    shortDescription: 'Düzce yerel deneyim kataloğu.',
    description: 'Düzce için kategori bazlı yerel keşif noktası.',
    latitude: 40.846000, longitude: 31.157500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'a1c33f1d-7d76-4078-a1a4-739eefbfa711', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Edirne', category: ExploreCategory.place, title: 'Selimiye Mosque',
    shortDescription: 'Edirne için öne çıkan gezi duraklarından biri.',
    description: 'Selimiye Mosque, Edirne seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.678056, longitude: 26.559444,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '2959a79c-47e8-408e-ab8d-56dcda90108c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Edirne', category: ExploreCategory.place, title: 'Old Mosque',
    shortDescription: 'Edirne için öne çıkan gezi duraklarından biri.',
    description: 'Old Mosque, Edirne seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.676712, longitude: 26.555704,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '1babd2bd-437e-4557-a496-f1b05d4f8587', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Edirne', category: ExploreCategory.place, title: 'Üç Şerefeli Mosque',
    shortDescription: 'Edirne için öne çıkan gezi duraklarından biri.',
    description: 'Üç Şerefeli Mosque, Edirne seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.678083, longitude: 26.553528,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'efc410a9-a3ff-4a23-ae21-3eb1615beb33', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Edirne', category: ExploreCategory.place, title: 'Meriç Bridge',
    shortDescription: 'Edirne için öne çıkan gezi duraklarından biri.',
    description: 'Meriç Bridge, Edirne seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.663260, longitude: 26.552100,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ee187d87-fc0e-43e1-a0e1-7a01eb8567ce', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Edirne', category: ExploreCategory.place, title: 'Health Museum',
    shortDescription: 'Edirne için öne çıkan gezi duraklarından biri.',
    description: 'Health Museum, Edirne seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.678889, longitude: 26.560556,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '2d780608-be1d-4cf8-af19-b4a86da91ea4', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Edirne', category: ExploreCategory.food, title: 'Edirne Local Cuisine',
    shortDescription: 'Edirne yerel deneyim kataloğu.',
    description: 'Edirne için kategori bazlı yerel keşif noktası.',
    latitude: 41.682000, longitude: 26.557000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f8094eec-596d-45b0-a4c2-44cebfdbafbb', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Edirne', category: ExploreCategory.drink, title: 'Edirne Traditional Drink',
    shortDescription: 'Edirne yerel deneyim kataloğu.',
    description: 'Edirne için kategori bazlı yerel keşif noktası.',
    latitude: 41.674500, longitude: 26.552500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'a5100b8b-7fe8-4eea-afcc-00df2aca9af3', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Edirne', category: ExploreCategory.snack, title: 'Edirne Local Snack',
    shortDescription: 'Edirne yerel deneyim kataloğu.',
    description: 'Edirne için kategori bazlı yerel keşif noktası.',
    latitude: 41.672500, longitude: 26.558000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'bfac24cf-893a-438b-aae5-e3dc4e6d1e7b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Edirne', category: ExploreCategory.culture, title: 'Edirne Local Culture',
    shortDescription: 'Edirne yerel deneyim kataloğu.',
    description: 'Edirne için kategori bazlı yerel keşif noktası.',
    latitude: 41.675000, longitude: 26.556000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '6eef0a4c-fc62-478d-a6c2-4c26c4109477', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Edirne', category: ExploreCategory.fruit, title: 'Edirne Regional Product',
    shortDescription: 'Edirne yerel deneyim kataloğu.',
    description: 'Edirne için kategori bazlı yerel keşif noktası.',
    latitude: 41.681500, longitude: 26.553000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b26274c2-a56e-406c-a31c-dc83f3f75912', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Elazığ', category: ExploreCategory.place, title: 'Harput Castle',
    shortDescription: 'Elazığ için öne çıkan gezi duraklarından biri.',
    description: 'Harput Castle, Elazığ seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.703400, longitude: 39.257400,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '0b01ad65-33da-4399-a5a5-ce1d54591c9a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Elazığ', category: ExploreCategory.place, title: 'Harput Ulu Mosque',
    shortDescription: 'Elazığ için öne çıkan gezi duraklarından biri.',
    description: 'Harput Ulu Mosque, Elazığ seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.679500, longitude: 39.223500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '66784b19-4f7f-4525-ae20-5c9daaf7cc8f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Elazığ', category: ExploreCategory.place, title: 'Buzluk Cave',
    shortDescription: 'Elazığ için öne çıkan gezi duraklarından biri.',
    description: 'Buzluk Cave, Elazığ seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.675000, longitude: 39.221000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '954bb453-d9e6-4ba2-aeec-532028232f37', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Elazığ', category: ExploreCategory.place, title: 'Keban Dam',
    shortDescription: 'Elazığ için öne çıkan gezi duraklarından biri.',
    description: 'Keban Dam, Elazığ seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.806944, longitude: 38.756944,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '1e33ce76-ffd4-43d6-a8d1-9f4dc9202e42', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Elazığ', category: ExploreCategory.place, title: 'Elazığ Archaeology Museum',
    shortDescription: 'Elazığ için öne çıkan gezi duraklarından biri.',
    description: 'Elazığ Archaeology Museum, Elazığ seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.670000, longitude: 39.219000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '84de1879-eee7-4eef-a7b4-4557be9c7840', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Elazığ', category: ExploreCategory.food, title: 'Elazığ Local Cuisine',
    shortDescription: 'Elazığ yerel deneyim kataloğu.',
    description: 'Elazığ için kategori bazlı yerel keşif noktası.',
    latitude: 38.677000, longitude: 39.224500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f9d402b6-c7b4-4521-adce-ca34f9733b2b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Elazığ', category: ExploreCategory.drink, title: 'Elazığ Traditional Drink',
    shortDescription: 'Elazığ yerel deneyim kataloğu.',
    description: 'Elazığ için kategori bazlı yerel keşif noktası.',
    latitude: 38.678000, longitude: 39.218500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '93694477-8587-4db3-afb7-29fe7f7b29e1', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Elazığ', category: ExploreCategory.snack, title: 'Elazığ Local Snack',
    shortDescription: 'Elazığ yerel deneyim kataloğu.',
    description: 'Elazığ için kategori bazlı yerel keşif noktası.',
    latitude: 38.670500, longitude: 39.222000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '51ac4336-1fd2-49f9-a4f3-00d0ceec8859', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Elazığ', category: ExploreCategory.culture, title: 'Elazığ Local Culture',
    shortDescription: 'Elazığ yerel deneyim kataloğu.',
    description: 'Elazığ için kategori bazlı yerel keşif noktası.',
    latitude: 38.676500, longitude: 39.219000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f15d1402-4ad0-4fb5-a254-78e6fe83bc47', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Elazığ', category: ExploreCategory.fruit, title: 'Elazığ Regional Product',
    shortDescription: 'Elazığ yerel deneyim kataloğu.',
    description: 'Elazığ için kategori bazlı yerel keşif noktası.',
    latitude: 38.677500, longitude: 39.222000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd1b6a2da-7f59-4472-ac33-c9fc77485fec', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Erzincan', category: ExploreCategory.place, title: 'Girlevik Waterfall',
    shortDescription: 'Erzincan için öne çıkan gezi duraklarından biri.',
    description: 'Girlevik Waterfall, Erzincan seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.590000, longitude: 39.730000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: 'a6e235a7-597b-44a4-aed5-fae85bb79d07', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Erzincan', category: ExploreCategory.place, title: 'Kemaliye Stone Road',
    shortDescription: 'Erzincan için öne çıkan gezi duraklarından biri.',
    description: 'Kemaliye Stone Road, Erzincan seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.749500, longitude: 39.495500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c16cbdaa-dd6c-41b6-a3c7-2104d6b20ed1', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Erzincan', category: ExploreCategory.place, title: 'Mama Hatun Complex',
    shortDescription: 'Erzincan için öne çıkan gezi duraklarından biri.',
    description: 'Mama Hatun Complex, Erzincan seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.750000, longitude: 39.504000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'e0d3a8a8-0322-43ae-aa15-0a6fd6ac0b79', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Erzincan', category: ExploreCategory.place, title: 'Altıntepe',
    shortDescription: 'Erzincan için öne çıkan gezi duraklarından biri.',
    description: 'Altıntepe, Erzincan seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.696389, longitude: 39.646667,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '8a8643fe-6808-48c3-a75a-a9d436d3e461', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Erzincan', category: ExploreCategory.place, title: 'Otlukbeli Lake',
    shortDescription: 'Erzincan için öne çıkan gezi duraklarından biri.',
    description: 'Otlukbeli Lake, Erzincan seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.755000, longitude: 39.496000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '0021268d-206f-4b4c-af35-9341ec0720c9', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Erzincan', category: ExploreCategory.food, title: 'Erzincan Local Cuisine',
    shortDescription: 'Erzincan yerel deneyim kataloğu.',
    description: 'Erzincan için kategori bazlı yerel keşif noktası.',
    latitude: 39.749000, longitude: 39.497000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '91da9e0f-599f-4b49-a536-260f6d1a85db', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Erzincan', category: ExploreCategory.drink, title: 'Erzincan Traditional Drink',
    shortDescription: 'Erzincan yerel deneyim kataloğu.',
    description: 'Erzincan için kategori bazlı yerel keşif noktası.',
    latitude: 39.749000, longitude: 39.502500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '60645c9a-f461-4b2c-a1e6-9e41ce38b62d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Erzincan', category: ExploreCategory.snack, title: 'Erzincan Local Snack',
    shortDescription: 'Erzincan yerel deneyim kataloğu.',
    description: 'Erzincan için kategori bazlı yerel keşif noktası.',
    latitude: 39.745000, longitude: 39.497000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '46aedf65-b6d4-4446-acec-8659e688d1ef', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Erzincan', category: ExploreCategory.culture, title: 'Erzincan Local Culture',
    shortDescription: 'Erzincan yerel deneyim kataloğu.',
    description: 'Erzincan için kategori bazlı yerel keşif noktası.',
    latitude: 39.750000, longitude: 39.502000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'bf232a3d-c903-46fe-a3e0-0919a991ccca', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Erzincan', category: ExploreCategory.fruit, title: 'Erzincan Regional Product',
    shortDescription: 'Erzincan yerel deneyim kataloğu.',
    description: 'Erzincan için kategori bazlı yerel keşif noktası.',
    latitude: 39.752000, longitude: 39.500000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '7395b539-9673-4101-a07d-976a65ebdc83', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Erzurum', category: ExploreCategory.place, title: 'Çifte Minareli Madrasa',
    shortDescription: 'Erzurum için öne çıkan gezi duraklarından biri.',
    description: 'Çifte Minareli Madrasa, Erzurum seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.905600, longitude: 41.278400,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '5bfbc1d4-a4bd-47fa-ae96-839d03975965', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Erzurum', category: ExploreCategory.place, title: 'Yakutiye Madrasa',
    shortDescription: 'Erzurum için öne çıkan gezi duraklarından biri.',
    description: 'Yakutiye Madrasa, Erzurum seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.906400, longitude: 41.272100,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '65c2b24e-2992-4b42-a1de-46145b3c0b65', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Erzurum', category: ExploreCategory.place, title: 'Erzurum Castle',
    shortDescription: 'Erzurum için öne çıkan gezi duraklarından biri.',
    description: 'Erzurum Castle, Erzurum seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.907790, longitude: 41.277210,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'a97ae5f0-cdcd-409b-a9a1-5003ddd37f54', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Erzurum', category: ExploreCategory.place, title: 'Three Tombs',
    shortDescription: 'Erzurum için öne çıkan gezi duraklarından biri.',
    description: 'Three Tombs, Erzurum seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.903920, longitude: 41.278660,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ab1aca60-6f98-40cb-a0be-82264adce000', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Erzurum', category: ExploreCategory.place, title: 'Palandöken',
    shortDescription: 'Erzurum için öne çıkan gezi duraklarından biri.',
    description: 'Palandöken, Erzurum seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.883333, longitude: 41.266667,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'acdec240-2418-4468-a149-db0d933dd6e5', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Erzurum', category: ExploreCategory.food, title: 'Erzurum Local Cuisine',
    shortDescription: 'Erzurum yerel deneyim kataloğu.',
    description: 'Erzurum için kategori bazlı yerel keşif noktası.',
    latitude: 39.904000, longitude: 41.267500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '337c7d60-1b17-4e34-a7cb-e90ddea3ff65', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Erzurum', category: ExploreCategory.drink, title: 'Erzurum Traditional Drink',
    shortDescription: 'Erzurum yerel deneyim kataloğu.',
    description: 'Erzurum için kategori bazlı yerel keşif noktası.',
    latitude: 39.902500, longitude: 41.264000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '84bfd204-65e9-4566-adf1-0f7e9ad0e632', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Erzurum', category: ExploreCategory.snack, title: 'Erzurum Local Snack',
    shortDescription: 'Erzurum yerel deneyim kataloğu.',
    description: 'Erzurum için kategori bazlı yerel keşif noktası.',
    latitude: 39.902500, longitude: 41.267000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c26ce37b-1a4e-42b2-a0d3-a80d992ac45b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Erzurum', category: ExploreCategory.culture, title: 'Erzurum Local Culture',
    shortDescription: 'Erzurum yerel deneyim kataloğu.',
    description: 'Erzurum için kategori bazlı yerel keşif noktası.',
    latitude: 39.907000, longitude: 41.266500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b06ed507-5180-41e7-a985-38bc90fbfba9', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Erzurum', category: ExploreCategory.fruit, title: 'Erzurum Regional Product',
    shortDescription: 'Erzurum yerel deneyim kataloğu.',
    description: 'Erzurum için kategori bazlı yerel keşif noktası.',
    latitude: 39.907500, longitude: 41.268000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '11a71d0b-afbd-484f-a970-38d7bd689181', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Eskişehir', category: ExploreCategory.place, title: 'Odunpazarı Houses',
    shortDescription: 'Eskişehir için öne çıkan gezi duraklarından biri.',
    description: 'Odunpazarı Houses, Eskişehir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.774000, longitude: 30.523500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '01fefcf3-580b-4002-ab5a-c33be2d36a6b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Eskişehir', category: ExploreCategory.place, title: 'Sazova Park',
    shortDescription: 'Eskişehir için öne çıkan gezi duraklarından biri.',
    description: 'Sazova Park, Eskişehir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.765400, longitude: 30.471000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ca95137d-1474-4d44-af00-d0acd0ac8d49', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Eskişehir', category: ExploreCategory.place, title: 'OMM',
    shortDescription: 'Eskişehir için öne çıkan gezi duraklarından biri.',
    description: 'OMM, Eskişehir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.776500, longitude: 30.516000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5d1eb5f6-546b-4c23-a0cc-b41d1fdaac2f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Eskişehir', category: ExploreCategory.place, title: 'Kurşunlu Complex',
    shortDescription: 'Eskişehir için öne çıkan gezi duraklarından biri.',
    description: 'Kurşunlu Complex, Eskişehir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.762778, longitude: 30.525278,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'df0ec11e-9856-4b38-ae4e-f2380effac64', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Eskişehir', category: ExploreCategory.place, title: 'Yazılıkaya Midas Monument',
    shortDescription: 'Eskişehir için öne çıkan gezi duraklarından biri.',
    description: 'Yazılıkaya Midas Monument, Eskişehir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.772000, longitude: 30.521500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '757dc03f-0e81-4490-aeb6-e69d2c41670f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Eskişehir', category: ExploreCategory.food, title: 'Eskişehir Local Cuisine',
    shortDescription: 'Eskişehir yerel deneyim kataloğu.',
    description: 'Eskişehir için kategori bazlı yerel keşif noktası.',
    latitude: 39.773500, longitude: 30.524500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '22f5084d-14ae-4670-a9be-b059a95cae03', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Eskişehir', category: ExploreCategory.drink, title: 'Eskişehir Traditional Drink',
    shortDescription: 'Eskişehir yerel deneyim kataloğu.',
    description: 'Eskişehir için kategori bazlı yerel keşif noktası.',
    latitude: 39.777000, longitude: 30.518500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5eb1bddb-774c-4792-abb5-3b892a6103db', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Eskişehir', category: ExploreCategory.snack, title: 'Eskişehir Local Snack',
    shortDescription: 'Eskişehir yerel deneyim kataloğu.',
    description: 'Eskişehir için kategori bazlı yerel keşif noktası.',
    latitude: 39.777000, longitude: 30.519500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '0fde93aa-2156-44d9-ac61-fd4045700522', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Eskişehir', category: ExploreCategory.culture, title: 'Eskişehir Local Culture',
    shortDescription: 'Eskişehir yerel deneyim kataloğu.',
    description: 'Eskişehir için kategori bazlı yerel keşif noktası.',
    latitude: 39.773500, longitude: 30.523500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4ec2ad56-ccb8-45ec-aa72-90beacf63e20', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Eskişehir', category: ExploreCategory.fruit, title: 'Eskişehir Regional Product',
    shortDescription: 'Eskişehir yerel deneyim kataloğu.',
    description: 'Eskişehir için kategori bazlı yerel keşif noktası.',
    latitude: 39.780500, longitude: 30.520000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '67ed4cd4-0283-4f07-a747-9eb85244990a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Gaziantep', category: ExploreCategory.place, title: 'Zeugma Mosaic Museum',
    shortDescription: 'Gaziantep için öne çıkan gezi duraklarından biri.',
    description: 'Zeugma Mosaic Museum, Gaziantep seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.069000, longitude: 37.384500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: 'a0889bbe-866c-4b8a-a1c8-1184c37ddd5a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Gaziantep', category: ExploreCategory.place, title: 'Gaziantep Castle',
    shortDescription: 'Gaziantep için öne çıkan gezi duraklarından biri.',
    description: 'Gaziantep Castle, Gaziantep seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.066400, longitude: 37.383300,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '1615db0e-6029-4010-aca0-110a391f654f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Gaziantep', category: ExploreCategory.place, title: 'Copper Bazaar',
    shortDescription: 'Gaziantep için öne çıkan gezi duraklarından biri.',
    description: 'Copper Bazaar, Gaziantep seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.062500, longitude: 37.383000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'e91217fe-6b08-4a53-a0e2-d229f81e5cdc', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Gaziantep', category: ExploreCategory.place, title: 'Rumkale',
    shortDescription: 'Gaziantep için öne çıkan gezi duraklarından biri.',
    description: 'Rumkale, Gaziantep seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.270778, longitude: 37.837917,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '544269f4-706f-4c34-a840-378accc80156', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Gaziantep', category: ExploreCategory.place, title: 'Yesemek Open Air Museum',
    shortDescription: 'Gaziantep için öne çıkan gezi duraklarından biri.',
    description: 'Yesemek Open Air Museum, Gaziantep seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.069500, longitude: 37.379000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'da8e712d-b8af-463a-a10a-526c36d360b4', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Gaziantep', category: ExploreCategory.food, title: 'Gaziantep Local Cuisine',
    shortDescription: 'Gaziantep yerel deneyim kataloğu.',
    description: 'Gaziantep için kategori bazlı yerel keşif noktası.',
    latitude: 37.062500, longitude: 37.380500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '0b2861d6-b29c-4a28-a69f-da9b22a6513e', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Gaziantep', category: ExploreCategory.drink, title: 'Gaziantep Traditional Drink',
    shortDescription: 'Gaziantep yerel deneyim kataloğu.',
    description: 'Gaziantep için kategori bazlı yerel keşif noktası.',
    latitude: 37.062000, longitude: 37.381000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ed1580d4-f666-4403-a868-d10fb0f65d0c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Gaziantep', category: ExploreCategory.snack, title: 'Gaziantep Local Snack',
    shortDescription: 'Gaziantep yerel deneyim kataloğu.',
    description: 'Gaziantep için kategori bazlı yerel keşif noktası.',
    latitude: 37.064500, longitude: 37.378500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5a927ba9-d113-49c6-aaaa-111f2c0f3ec8', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Gaziantep', category: ExploreCategory.culture, title: 'Gaziantep Local Culture',
    shortDescription: 'Gaziantep yerel deneyim kataloğu.',
    description: 'Gaziantep için kategori bazlı yerel keşif noktası.',
    latitude: 37.061500, longitude: 37.386500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd774dde1-38ad-4612-add7-f6942aef8abb', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Gaziantep', category: ExploreCategory.fruit, title: 'Gaziantep Regional Product',
    shortDescription: 'Gaziantep yerel deneyim kataloğu.',
    description: 'Gaziantep için kategori bazlı yerel keşif noktası.',
    latitude: 37.061000, longitude: 37.379500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '854466d9-e39c-4e1c-ad55-d6ff281978e5', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Giresun', category: ExploreCategory.place, title: 'Giresun Island',
    shortDescription: 'Giresun için öne çıkan gezi duraklarından biri.',
    description: 'Giresun Island, Giresun seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.928889, longitude: 38.436111,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '6f7de72f-9177-457e-a4f8-ecd19da73584', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Giresun', category: ExploreCategory.place, title: 'Giresun Castle',
    shortDescription: 'Giresun için öne çıkan gezi duraklarından biri.',
    description: 'Giresun Castle, Giresun seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.917500, longitude: 38.392500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'a8a40847-f814-4222-ae67-f7d66b9acd5e', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Giresun', category: ExploreCategory.place, title: 'Kuzalan Waterfall',
    shortDescription: 'Giresun için öne çıkan gezi duraklarından biri.',
    description: 'Kuzalan Waterfall, Giresun seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.912500, longitude: 38.390000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '31c4fe4b-ee10-4279-a144-f184d3f3e52e', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Giresun', category: ExploreCategory.place, title: 'Mavi Lake',
    shortDescription: 'Giresun için öne çıkan gezi duraklarından biri.',
    description: 'Mavi Lake, Giresun seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.911500, longitude: 38.389500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b9bd521b-070a-46fc-aa6e-676aa99c07b3', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Giresun', category: ExploreCategory.place, title: 'Zeytinlik Quarter',
    shortDescription: 'Giresun için öne çıkan gezi duraklarından biri.',
    description: 'Zeytinlik Quarter, Giresun seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.918000, longitude: 38.388000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '84a0d7e3-6812-46f0-aefa-86ad4631c59c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Giresun', category: ExploreCategory.food, title: 'Giresun Local Cuisine',
    shortDescription: 'Giresun yerel deneyim kataloğu.',
    description: 'Giresun için kategori bazlı yerel keşif noktası.',
    latitude: 40.910500, longitude: 38.393000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4bc4508a-607b-4e82-a3d0-ef5d658ac211', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Giresun', category: ExploreCategory.drink, title: 'Giresun Traditional Drink',
    shortDescription: 'Giresun yerel deneyim kataloğu.',
    description: 'Giresun için kategori bazlı yerel keşif noktası.',
    latitude: 40.912000, longitude: 38.388000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ba1f08d5-b130-43ce-a4a1-c8e15bd7376f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Giresun', category: ExploreCategory.snack, title: 'Giresun Local Snack',
    shortDescription: 'Giresun yerel deneyim kataloğu.',
    description: 'Giresun için kategori bazlı yerel keşif noktası.',
    latitude: 40.908000, longitude: 38.393500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'bbd8d8b4-169a-45fd-a0fc-447a76d3867b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Giresun', category: ExploreCategory.culture, title: 'Giresun Local Culture',
    shortDescription: 'Giresun yerel deneyim kataloğu.',
    description: 'Giresun için kategori bazlı yerel keşif noktası.',
    latitude: 40.909500, longitude: 38.391500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '278a7f43-c742-47db-a286-48cb2c3ca2b3', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Giresun', category: ExploreCategory.fruit, title: 'Giresun Regional Product',
    shortDescription: 'Giresun yerel deneyim kataloğu.',
    description: 'Giresun için kategori bazlı yerel keşif noktası.',
    latitude: 40.916500, longitude: 38.387500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '3ea59bbc-7180-47ca-a384-ede4e93fe12f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Gümüşhane', category: ExploreCategory.place, title: 'Karaca Cave',
    shortDescription: 'Gümüşhane için öne çıkan gezi duraklarından biri.',
    description: 'Karaca Cave, Gümüşhane seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.544167, longitude: 39.402778,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '3d77e894-ad61-44ad-a40e-a3b773e7d5a6', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Gümüşhane', category: ExploreCategory.place, title: 'Santa Ruins',
    shortDescription: 'Gümüşhane için öne çıkan gezi duraklarından biri.',
    description: 'Santa Ruins, Gümüşhane seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.461500, longitude: 39.485000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '8332f696-a6cd-4d27-ad9e-37b8cfbb440c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Gümüşhane', category: ExploreCategory.place, title: 'Satala Ancient City',
    shortDescription: 'Gümüşhane için öne çıkan gezi duraklarından biri.',
    description: 'Satala Ancient City, Gümüşhane seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.460000, longitude: 39.485500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '2bf199ca-a199-40d1-a139-6669cdc3f13e', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Gümüşhane', category: ExploreCategory.place, title: 'Tomara Waterfall',
    shortDescription: 'Gümüşhane için öne çıkan gezi duraklarından biri.',
    description: 'Tomara Waterfall, Gümüşhane seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.461000, longitude: 39.482500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '15b98e01-0a01-4dc2-a20b-3363dd8bbc5c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Gümüşhane', category: ExploreCategory.place, title: 'Süleymaniye Quarter',
    shortDescription: 'Gümüşhane için öne çıkan gezi duraklarından biri.',
    description: 'Süleymaniye Quarter, Gümüşhane seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.457000, longitude: 39.481500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '6a3e74d1-4c1e-4fc8-a027-eb694bf948d9', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Gümüşhane', category: ExploreCategory.food, title: 'Gümüşhane Local Cuisine',
    shortDescription: 'Gümüşhane yerel deneyim kataloğu.',
    description: 'Gümüşhane için kategori bazlı yerel keşif noktası.',
    latitude: 40.458500, longitude: 39.477500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'e468e54e-94bb-48cb-af23-4e8329b17f95', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Gümüşhane', category: ExploreCategory.drink, title: 'Gümüşhane Traditional Drink',
    shortDescription: 'Gümüşhane yerel deneyim kataloğu.',
    description: 'Gümüşhane için kategori bazlı yerel keşif noktası.',
    latitude: 40.465000, longitude: 39.483500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f0a5af8a-af16-47b9-a277-931dac6a3b6a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Gümüşhane', category: ExploreCategory.snack, title: 'Gümüşhane Local Snack',
    shortDescription: 'Gümüşhane yerel deneyim kataloğu.',
    description: 'Gümüşhane için kategori bazlı yerel keşif noktası.',
    latitude: 40.458500, longitude: 39.479500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4ecce049-9efa-449b-a8ed-f7fd07009175', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Gümüşhane', category: ExploreCategory.culture, title: 'Gümüşhane Local Culture',
    shortDescription: 'Gümüşhane yerel deneyim kataloğu.',
    description: 'Gümüşhane için kategori bazlı yerel keşif noktası.',
    latitude: 40.464500, longitude: 39.480500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '19f5e49c-29cf-4ceb-ac94-9e2ee2ee4a37', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Gümüşhane', category: ExploreCategory.fruit, title: 'Gümüşhane Regional Product',
    shortDescription: 'Gümüşhane yerel deneyim kataloğu.',
    description: 'Gümüşhane için kategori bazlı yerel keşif noktası.',
    latitude: 40.455000, longitude: 39.485500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c1501da1-71e8-4785-af14-c32547e4120a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Hakkari', category: ExploreCategory.place, title: 'Cilo Mountains',
    shortDescription: 'Hakkari için öne çıkan gezi duraklarından biri.',
    description: 'Cilo Mountains, Hakkari seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.571500, longitude: 43.737000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '02e60125-e78f-42dc-a925-bc3a2f0dc375', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Hakkari', category: ExploreCategory.place, title: 'Sat Lakes',
    shortDescription: 'Hakkari için öne çıkan gezi duraklarından biri.',
    description: 'Sat Lakes, Hakkari seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.485730, longitude: 44.004150,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '1c8fdbfe-f72a-4468-a6bf-fd7930f621ff', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Hakkari', category: ExploreCategory.place, title: 'Meydan Madrasa',
    shortDescription: 'Hakkari için öne çıkan gezi duraklarından biri.',
    description: 'Meydan Madrasa, Hakkari seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.573000, longitude: 43.743500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '9e939436-ae95-4bc1-a66e-b164ed84aa4e', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Hakkari', category: ExploreCategory.place, title: 'Zap Valley',
    shortDescription: 'Hakkari için öne çıkan gezi duraklarından biri.',
    description: 'Zap Valley, Hakkari seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.570500, longitude: 43.740000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '6c260ca1-f51e-42de-a5fa-e5ed53c23afb', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Hakkari', category: ExploreCategory.place, title: 'Berçelan Plateau',
    shortDescription: 'Hakkari için öne çıkan gezi duraklarından biri.',
    description: 'Berçelan Plateau, Hakkari seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.569500, longitude: 43.740500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '70e82711-72c0-4bcd-abc0-bd76c687d07a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Hakkari', category: ExploreCategory.food, title: 'Hakkari Local Cuisine',
    shortDescription: 'Hakkari yerel deneyim kataloğu.',
    description: 'Hakkari için kategori bazlı yerel keşif noktası.',
    latitude: 37.578000, longitude: 43.738000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '1076a53b-2710-4d4c-af8e-24214781d977', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Hakkari', category: ExploreCategory.drink, title: 'Hakkari Traditional Drink',
    shortDescription: 'Hakkari yerel deneyim kataloğu.',
    description: 'Hakkari için kategori bazlı yerel keşif noktası.',
    latitude: 37.574000, longitude: 43.738000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'e21791fc-c844-41e0-ac0d-f3ab3563d914', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Hakkari', category: ExploreCategory.snack, title: 'Hakkari Local Snack',
    shortDescription: 'Hakkari yerel deneyim kataloğu.',
    description: 'Hakkari için kategori bazlı yerel keşif noktası.',
    latitude: 37.569500, longitude: 43.740000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '05a45cb4-765f-4b3e-ad32-ec7658336814', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Hakkari', category: ExploreCategory.culture, title: 'Hakkari Local Culture',
    shortDescription: 'Hakkari yerel deneyim kataloğu.',
    description: 'Hakkari için kategori bazlı yerel keşif noktası.',
    latitude: 37.573000, longitude: 43.746000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd2209649-3ee3-4ef6-a4b1-7fcce46ba302', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Hakkari', category: ExploreCategory.fruit, title: 'Hakkari Regional Product',
    shortDescription: 'Hakkari yerel deneyim kataloğu.',
    description: 'Hakkari için kategori bazlı yerel keşif noktası.',
    latitude: 37.574000, longitude: 43.746000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '44eb5103-d370-4bb7-a97f-18faf9b6927a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Hatay', category: ExploreCategory.place, title: 'Saint Pierre Church',
    shortDescription: 'Hatay için öne çıkan gezi duraklarından biri.',
    description: 'Saint Pierre Church, Hatay seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.209400, longitude: 36.178300,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: 'd410977a-9580-46d3-a943-011ea5829a96', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Hatay', category: ExploreCategory.place, title: 'Hatay Archaeology Museum',
    shortDescription: 'Hatay için öne çıkan gezi duraklarından biri.',
    description: 'Hatay Archaeology Museum, Hatay seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.201900, longitude: 36.160000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '78dbd451-e195-461e-a35e-9b2c3d63220c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Hatay', category: ExploreCategory.place, title: 'Habib-i Neccar Mosque',
    shortDescription: 'Hatay için öne çıkan gezi duraklarından biri.',
    description: 'Habib-i Neccar Mosque, Hatay seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.033333, longitude: 36.166667,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '0aa6f726-c038-4efa-a55c-101a17ea5c0e', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Hatay', category: ExploreCategory.place, title: 'Titus Tunnel',
    shortDescription: 'Hatay için öne çıkan gezi duraklarından biri.',
    description: 'Titus Tunnel, Hatay seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.120556, longitude: 35.921944,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '8a7c0089-c837-41cd-a918-e0b449ba55a4', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Hatay', category: ExploreCategory.place, title: 'Beşikli Cave',
    shortDescription: 'Hatay için öne çıkan gezi duraklarından biri.',
    description: 'Beşikli Cave, Hatay seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.207000, longitude: 36.161000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4ce6301e-ddac-4b66-a6de-711f9bad44d4', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Hatay', category: ExploreCategory.food, title: 'Hatay Local Cuisine',
    shortDescription: 'Hatay yerel deneyim kataloğu.',
    description: 'Hatay için kategori bazlı yerel keşif noktası.',
    latitude: 36.206500, longitude: 36.157000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '9bda08c9-565a-4474-a92e-24261a5831c0', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Hatay', category: ExploreCategory.drink, title: 'Hatay Traditional Drink',
    shortDescription: 'Hatay yerel deneyim kataloğu.',
    description: 'Hatay için kategori bazlı yerel keşif noktası.',
    latitude: 36.201000, longitude: 36.164500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '467bc64f-3618-45ca-af99-8b67852c01df', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Hatay', category: ExploreCategory.snack, title: 'Hatay Local Snack',
    shortDescription: 'Hatay yerel deneyim kataloğu.',
    description: 'Hatay için kategori bazlı yerel keşif noktası.',
    latitude: 36.200500, longitude: 36.164500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f26d3a0e-a0b4-4c5c-ae6e-f3ced2a06784', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Hatay', category: ExploreCategory.culture, title: 'Hatay Local Culture',
    shortDescription: 'Hatay yerel deneyim kataloğu.',
    description: 'Hatay için kategori bazlı yerel keşif noktası.',
    latitude: 36.206500, longitude: 36.161500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '0f617122-90cd-4bfb-a461-7e07fe52e228', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Hatay', category: ExploreCategory.fruit, title: 'Hatay Regional Product',
    shortDescription: 'Hatay yerel deneyim kataloğu.',
    description: 'Hatay için kategori bazlı yerel keşif noktası.',
    latitude: 36.204000, longitude: 36.164000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd394cfd8-3dd6-425f-ac69-2fdd44a8abd7', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Iğdır', category: ExploreCategory.place, title: 'Noah\'s Ark Monument',
    shortDescription: 'Iğdır için öne çıkan gezi duraklarından biri.',
    description: 'Noah\'s Ark Monument, Iğdır seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.924500, longitude: 44.044500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '0490fb15-c037-4bc1-ac98-ca1f6181428f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Iğdır', category: ExploreCategory.place, title: 'Karakale Ruins',
    shortDescription: 'Iğdır için öne çıkan gezi duraklarından biri.',
    description: 'Karakale Ruins, Iğdır seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.917500, longitude: 44.047500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '132e09b0-1d2e-489c-a42c-e9b7d64dd271', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Iğdır', category: ExploreCategory.place, title: 'Tuzluca Salt Caves',
    shortDescription: 'Iğdır için öne çıkan gezi duraklarından biri.',
    description: 'Tuzluca Salt Caves, Iğdır seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.922000, longitude: 44.044500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '80a66591-39cc-4126-a843-6cced1368f7a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Iğdır', category: ExploreCategory.place, title: 'Koçbaşlı Tombstones',
    shortDescription: 'Iğdır için öne çıkan gezi duraklarından biri.',
    description: 'Koçbaşlı Tombstones, Iğdır seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.918000, longitude: 44.044500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'cd1510b1-67a9-4a4b-a4bc-05caf9848900', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Iğdır', category: ExploreCategory.place, title: 'Aras Bird Sanctuary',
    shortDescription: 'Iğdır için öne çıkan gezi duraklarından biri.',
    description: 'Aras Bird Sanctuary, Iğdır seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.924000, longitude: 44.040000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '59d8a2ce-03ed-490f-ad5b-e602cea6a861', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Iğdır', category: ExploreCategory.food, title: 'Iğdır Local Cuisine',
    shortDescription: 'Iğdır yerel deneyim kataloğu.',
    description: 'Iğdır için kategori bazlı yerel keşif noktası.',
    latitude: 39.918000, longitude: 44.044000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ca028b8e-7413-494f-abd9-a6c12b10cedf', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Iğdır', category: ExploreCategory.drink, title: 'Iğdır Traditional Drink',
    shortDescription: 'Iğdır yerel deneyim kataloğu.',
    description: 'Iğdır için kategori bazlı yerel keşif noktası.',
    latitude: 39.918000, longitude: 44.045500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5a6c92e7-662e-49c5-ac73-8773822d30ac', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Iğdır', category: ExploreCategory.snack, title: 'Iğdır Local Snack',
    shortDescription: 'Iğdır yerel deneyim kataloğu.',
    description: 'Iğdır için kategori bazlı yerel keşif noktası.',
    latitude: 39.918000, longitude: 44.047000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'da0923c9-5b76-4f9b-ae4c-9ee3cd76215d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Iğdır', category: ExploreCategory.culture, title: 'Iğdır Local Culture',
    shortDescription: 'Iğdır yerel deneyim kataloğu.',
    description: 'Iğdır için kategori bazlı yerel keşif noktası.',
    latitude: 39.919000, longitude: 44.046000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'dfaedfb7-36e5-4c0c-a0d5-57a4ba01900d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Iğdır', category: ExploreCategory.fruit, title: 'Iğdır Regional Product',
    shortDescription: 'Iğdır yerel deneyim kataloğu.',
    description: 'Iğdır için kategori bazlı yerel keşif noktası.',
    latitude: 39.919500, longitude: 44.048500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd4fc2c48-1e6f-4b53-a734-132c40cf443b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Isparta', category: ExploreCategory.place, title: 'Lake Eğirdir',
    shortDescription: 'Isparta için öne çıkan gezi duraklarından biri.',
    description: 'Lake Eğirdir, Isparta seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.056667, longitude: 30.866111,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '3ad86492-42f0-4f2f-a64a-662650138ab9', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Isparta', category: ExploreCategory.place, title: 'Kovada Lake',
    shortDescription: 'Isparta için öne çıkan gezi duraklarından biri.',
    description: 'Kovada Lake, Isparta seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.619386, longitude: 30.870761,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '020a838e-a943-4a13-a8bf-37f50b96586c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Isparta', category: ExploreCategory.place, title: 'Pisidia Antiocheia',
    shortDescription: 'Isparta için öne çıkan gezi duraklarından biri.',
    description: 'Pisidia Antiocheia, Isparta seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.765500, longitude: 30.555500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '03476f5f-6ffd-45b3-a307-5b70e5441ffd', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Isparta', category: ExploreCategory.place, title: 'Lavender Village',
    shortDescription: 'Isparta için öne çıkan gezi duraklarından biri.',
    description: 'Lavender Village, Isparta seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.763000, longitude: 30.560500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '93df61fc-c25c-4076-a7b1-3252211614cf', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Isparta', category: ExploreCategory.place, title: 'Davraz',
    shortDescription: 'Isparta için öne çıkan gezi duraklarından biri.',
    description: 'Davraz, Isparta seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.784556, longitude: 30.763444,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f3aa39f1-2173-4a09-af10-f48d3f57d854', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Isparta', category: ExploreCategory.food, title: 'Isparta Local Cuisine',
    shortDescription: 'Isparta yerel deneyim kataloğu.',
    description: 'Isparta için kategori bazlı yerel keşif noktası.',
    latitude: 37.760000, longitude: 30.559000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5849fe8d-c754-446c-aae2-ca318226a12f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Isparta', category: ExploreCategory.drink, title: 'Isparta Traditional Drink',
    shortDescription: 'Isparta yerel deneyim kataloğu.',
    description: 'Isparta için kategori bazlı yerel keşif noktası.',
    latitude: 37.762000, longitude: 30.552000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '68bdd9ae-a6ae-49a5-a88d-8588f2403460', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Isparta', category: ExploreCategory.snack, title: 'Isparta Local Snack',
    shortDescription: 'Isparta yerel deneyim kataloğu.',
    description: 'Isparta için kategori bazlı yerel keşif noktası.',
    latitude: 37.764500, longitude: 30.553000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '9e836702-e609-436a-a98a-3436ef104855', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Isparta', category: ExploreCategory.culture, title: 'Isparta Local Culture',
    shortDescription: 'Isparta yerel deneyim kataloğu.',
    description: 'Isparta için kategori bazlı yerel keşif noktası.',
    latitude: 37.768000, longitude: 30.557500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '000b0389-2c3c-4828-a8b5-7f8481c11c97', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Isparta', category: ExploreCategory.fruit, title: 'Isparta Regional Product',
    shortDescription: 'Isparta yerel deneyim kataloğu.',
    description: 'Isparta için kategori bazlı yerel keşif noktası.',
    latitude: 37.762000, longitude: 30.556500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'bb32996a-b10d-4906-a828-3c47cb87c65c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İstanbul', category: ExploreCategory.place, title: 'Topkapı Palace',
    shortDescription: 'İstanbul için öne çıkan gezi duraklarından biri.',
    description: 'Topkapı Palace, İstanbul seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.013000, longitude: 28.984000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: 'd467a0d7-89c4-4ec5-ad29-0d05f7360b4f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İstanbul', category: ExploreCategory.place, title: 'Hagia Sophia',
    shortDescription: 'İstanbul için öne çıkan gezi duraklarından biri.',
    description: 'Hagia Sophia, İstanbul seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.008333, longitude: 28.980000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '1dceccbd-f17e-4bb4-ac56-089f8353aca7', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İstanbul', category: ExploreCategory.place, title: 'Blue Mosque',
    shortDescription: 'İstanbul için öne çıkan gezi duraklarından biri.',
    description: 'Blue Mosque, İstanbul seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.005278, longitude: 28.976944,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c5244ae1-248f-4730-a484-4ce481756980', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İstanbul', category: ExploreCategory.place, title: 'Basilica Cistern',
    shortDescription: 'İstanbul için öne çıkan gezi duraklarından biri.',
    description: 'Basilica Cistern, İstanbul seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.008056, longitude: 28.977778,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '3a8df5b8-025c-4b41-a596-d0e91e7c4b3e', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İstanbul', category: ExploreCategory.place, title: 'Galata Tower',
    shortDescription: 'İstanbul için öne çıkan gezi duraklarından biri.',
    description: 'Galata Tower, İstanbul seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.011000, longitude: 28.982000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5c166cc5-51c3-4358-a43b-e7e330dceb41', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İstanbul', category: ExploreCategory.place, title: 'Süleymaniye Mosque',
    shortDescription: 'İstanbul için öne çıkan gezi duraklarından biri.',
    description: 'Süleymaniye Mosque, İstanbul seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.016111, longitude: 28.963889,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd8eab4df-c35d-4b0c-a5e6-77efb0ab4928', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İstanbul', category: ExploreCategory.place, title: 'Dolmabahçe Palace',
    shortDescription: 'İstanbul için öne çıkan gezi duraklarından biri.',
    description: 'Dolmabahçe Palace, İstanbul seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.039444, longitude: 29.001667,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '7f70d683-6893-4fdc-a36a-c625ae8076fd', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İstanbul', category: ExploreCategory.place, title: 'Rumeli Fortress',
    shortDescription: 'İstanbul için öne çıkan gezi duraklarından biri.',
    description: 'Rumeli Fortress, İstanbul seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.009000, longitude: 28.978000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '1b404bd5-c488-499e-a662-9ee3821f4008', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İstanbul', category: ExploreCategory.place, title: 'Grand Bazaar',
    shortDescription: 'İstanbul için öne çıkan gezi duraklarından biri.',
    description: 'Grand Bazaar, İstanbul seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.010581, longitude: 28.967933,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd58be528-9a0f-471e-aa67-61085fd7e17c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İstanbul', category: ExploreCategory.place, title: 'Ortaköy Mosque',
    shortDescription: 'İstanbul için öne çıkan gezi duraklarından biri.',
    description: 'Ortaköy Mosque, İstanbul seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.046944, longitude: 29.026944,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd8b4f206-779e-43d2-ac2b-eefb5e4860df', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İstanbul', category: ExploreCategory.food, title: 'İstanbul Local Cuisine',
    shortDescription: 'İstanbul yerel deneyim kataloğu.',
    description: 'İstanbul için kategori bazlı yerel keşif noktası.',
    latitude: 41.003500, longitude: 28.975500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '8f0af1f5-f274-4b75-a9d1-14be6407f9a0', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İstanbul', category: ExploreCategory.drink, title: 'İstanbul Traditional Drink',
    shortDescription: 'İstanbul yerel deneyim kataloğu.',
    description: 'İstanbul için kategori bazlı yerel keşif noktası.',
    latitude: 41.007500, longitude: 28.978000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'bf52e6ce-3dd9-4f0c-a7f7-b45e272d9559', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İstanbul', category: ExploreCategory.snack, title: 'İstanbul Local Snack',
    shortDescription: 'İstanbul yerel deneyim kataloğu.',
    description: 'İstanbul için kategori bazlı yerel keşif noktası.',
    latitude: 41.006500, longitude: 28.979500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '0701b65f-0f63-4c19-ace3-e2d6541ca6e7', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İstanbul', category: ExploreCategory.culture, title: 'İstanbul Local Culture',
    shortDescription: 'İstanbul yerel deneyim kataloğu.',
    description: 'İstanbul için kategori bazlı yerel keşif noktası.',
    latitude: 41.003500, longitude: 28.973500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4a8649e5-6c42-4aae-aefa-867ae36410f7', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İstanbul', category: ExploreCategory.fruit, title: 'İstanbul Regional Product',
    shortDescription: 'İstanbul yerel deneyim kataloğu.',
    description: 'İstanbul için kategori bazlı yerel keşif noktası.',
    latitude: 41.006500, longitude: 28.973500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '24ea74da-e30d-4b4c-aa3b-b8fa357d4ca3', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İzmir', category: ExploreCategory.place, title: 'Ephesus',
    shortDescription: 'İzmir için öne çıkan gezi duraklarından biri.',
    description: 'Ephesus, İzmir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.948889, longitude: 27.367778,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '642aea83-a534-4700-a7e4-5084a42953be', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İzmir', category: ExploreCategory.place, title: 'Clock Tower',
    shortDescription: 'İzmir için öne çıkan gezi duraklarından biri.',
    description: 'Clock Tower, İzmir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.418861, longitude: 27.128667,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '349efbc7-f735-4760-a2e1-0cafa9d115bb', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İzmir', category: ExploreCategory.place, title: 'Kadifekale',
    shortDescription: 'İzmir için öne çıkan gezi duraklarından biri.',
    description: 'Kadifekale, İzmir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.413889, longitude: 27.145833,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '0e3346e5-ba33-4732-a976-4bae8e76404e', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İzmir', category: ExploreCategory.place, title: 'Agora of Smyrna',
    shortDescription: 'İzmir için öne çıkan gezi duraklarından biri.',
    description: 'Agora of Smyrna, İzmir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.418889, longitude: 27.137778,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b5c24011-51bc-4614-a373-590eeb6489f3', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İzmir', category: ExploreCategory.place, title: 'Kemeraltı Bazaar',
    shortDescription: 'İzmir için öne çıkan gezi duraklarından biri.',
    description: 'Kemeraltı Bazaar, İzmir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.418333, longitude: 27.132222,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '9347908c-7bd5-45f1-a8b1-6c0ede11084d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İzmir', category: ExploreCategory.place, title: 'Pergamon Acropolis',
    shortDescription: 'İzmir için öne çıkan gezi duraklarından biri.',
    description: 'Pergamon Acropolis, İzmir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.132500, longitude: 27.184167,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd4c27021-cc01-4cbb-a8f3-9b738b2a89f8', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İzmir', category: ExploreCategory.place, title: 'Şirince',
    shortDescription: 'İzmir için öne çıkan gezi duraklarından biri.',
    description: 'Şirince, İzmir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.941389, longitude: 27.433056,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '52354058-4d68-4b55-addc-70a89f3f3110', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İzmir', category: ExploreCategory.place, title: 'Çeşme Castle',
    shortDescription: 'İzmir için öne çıkan gezi duraklarından biri.',
    description: 'Çeşme Castle, İzmir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.323600, longitude: 26.303600,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'e0de2b23-d1fe-4099-a126-99f8dd670bcf', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İzmir', category: ExploreCategory.food, title: 'İzmir Local Cuisine',
    shortDescription: 'İzmir yerel deneyim kataloğu.',
    description: 'İzmir için kategori bazlı yerel keşif noktası.',
    latitude: 38.425000, longitude: 27.141500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '23ede1ac-c984-4b5a-a5c3-9503e9e81bc9', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İzmir', category: ExploreCategory.drink, title: 'İzmir Traditional Drink',
    shortDescription: 'İzmir yerel deneyim kataloğu.',
    description: 'İzmir için kategori bazlı yerel keşif noktası.',
    latitude: 38.424500, longitude: 27.147500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '34e03cab-f842-4df6-ad92-75922724db85', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İzmir', category: ExploreCategory.snack, title: 'İzmir Local Snack',
    shortDescription: 'İzmir yerel deneyim kataloğu.',
    description: 'İzmir için kategori bazlı yerel keşif noktası.',
    latitude: 38.428500, longitude: 27.144000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '1a923fd9-8594-4a13-a5f3-a8dad8a61f0a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İzmir', category: ExploreCategory.culture, title: 'İzmir Local Culture',
    shortDescription: 'İzmir yerel deneyim kataloğu.',
    description: 'İzmir için kategori bazlı yerel keşif noktası.',
    latitude: 38.423000, longitude: 27.147500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '181febc4-2dec-4e37-a6d6-ee8e0fbdb063', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'İzmir', category: ExploreCategory.fruit, title: 'İzmir Regional Product',
    shortDescription: 'İzmir yerel deneyim kataloğu.',
    description: 'İzmir için kategori bazlı yerel keşif noktası.',
    latitude: 38.427500, longitude: 27.147500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '0833f8ad-8526-4e8a-a75c-41702dc1915c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kahramanmaraş', category: ExploreCategory.place, title: 'Kahramanmaraş Castle',
    shortDescription: 'Kahramanmaraş için öne çıkan gezi duraklarından biri.',
    description: 'Kahramanmaraş Castle, Kahramanmaraş seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.586389, longitude: 36.925833,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '438c027a-1cfe-4451-a6ae-fc8ad7673c2a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kahramanmaraş', category: ExploreCategory.place, title: 'Germanicia Mosaics',
    shortDescription: 'Kahramanmaraş için öne çıkan gezi duraklarından biri.',
    description: 'Germanicia Mosaics, Kahramanmaraş seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.571000, longitude: 36.924000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '189f1e75-d44d-4a18-a877-f3c3d2738e84', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kahramanmaraş', category: ExploreCategory.place, title: 'Başkonuş Plateau',
    shortDescription: 'Kahramanmaraş için öne çıkan gezi duraklarından biri.',
    description: 'Başkonuş Plateau, Kahramanmaraş seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.575000, longitude: 36.920000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '00356ff4-1a96-4727-a5fc-5f85a40db217', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kahramanmaraş', category: ExploreCategory.place, title: 'Eshab-ı Kehf',
    shortDescription: 'Kahramanmaraş için öne çıkan gezi duraklarından biri.',
    description: 'Eshab-ı Kehf, Kahramanmaraş seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.248333, longitude: 36.855278,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c0969a2c-a99e-42d6-a218-d13bb5590cb4', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kahramanmaraş', category: ExploreCategory.place, title: 'Döngel Caves',
    shortDescription: 'Kahramanmaraş için öne çıkan gezi duraklarından biri.',
    description: 'Döngel Caves, Kahramanmaraş seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.570000, longitude: 36.922500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '118d9c4e-b818-4b33-a7a9-2b714d000122', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kahramanmaraş', category: ExploreCategory.food, title: 'Kahramanmaraş Local Cuisine',
    shortDescription: 'Kahramanmaraş yerel deneyim kataloğu.',
    description: 'Kahramanmaraş için kategori bazlı yerel keşif noktası.',
    latitude: 37.579000, longitude: 36.923000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'dd9bf06c-28cb-4106-a2d2-2efd0cac870d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kahramanmaraş', category: ExploreCategory.drink, title: 'Kahramanmaraş Traditional Drink',
    shortDescription: 'Kahramanmaraş yerel deneyim kataloğu.',
    description: 'Kahramanmaraş için kategori bazlı yerel keşif noktası.',
    latitude: 37.578000, longitude: 36.927000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '6a63e55c-d30b-492a-a6a5-af5a43908d4b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kahramanmaraş', category: ExploreCategory.snack, title: 'Kahramanmaraş Local Snack',
    shortDescription: 'Kahramanmaraş yerel deneyim kataloğu.',
    description: 'Kahramanmaraş için kategori bazlı yerel keşif noktası.',
    latitude: 37.578500, longitude: 36.918000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ec2c6855-93f7-448b-add2-8b7a6c527c1d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kahramanmaraş', category: ExploreCategory.culture, title: 'Kahramanmaraş Local Culture',
    shortDescription: 'Kahramanmaraş yerel deneyim kataloğu.',
    description: 'Kahramanmaraş için kategori bazlı yerel keşif noktası.',
    latitude: 37.579500, longitude: 36.924000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd263569b-463c-45de-a10e-618a4d5342f5', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kahramanmaraş', category: ExploreCategory.fruit, title: 'Kahramanmaraş Regional Product',
    shortDescription: 'Kahramanmaraş yerel deneyim kataloğu.',
    description: 'Kahramanmaraş için kategori bazlı yerel keşif noktası.',
    latitude: 37.577000, longitude: 36.924500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'be6e8364-7830-4d15-a024-efcb122e7bf0', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Karabük', category: ExploreCategory.place, title: 'Safranbolu Old Town',
    shortDescription: 'Karabük için öne çıkan gezi duraklarından biri.',
    description: 'Safranbolu Old Town, Karabük seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.194500, longitude: 32.619500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: 'd340d2ca-47bf-43b5-af16-7ffc25705c3f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Karabük', category: ExploreCategory.place, title: 'Bulak Cave',
    shortDescription: 'Karabük için öne çıkan gezi duraklarından biri.',
    description: 'Bulak Cave, Karabük seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.192000, longitude: 32.627000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '7a69be06-efd2-4af2-a3fd-f2e420003184', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Karabük', category: ExploreCategory.place, title: 'Tokatlı Canyon',
    shortDescription: 'Karabük için öne çıkan gezi duraklarından biri.',
    description: 'Tokatlı Canyon, Karabük seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.195000, longitude: 32.618000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd0fb84c3-aab9-48e9-a80d-fd0303c39d60', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Karabük', category: ExploreCategory.place, title: 'İncekaya Aqueduct',
    shortDescription: 'Karabük için öne çıkan gezi duraklarından biri.',
    description: 'İncekaya Aqueduct, Karabük seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.281389, longitude: 32.684722,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '6bbb9f3f-c011-4652-a5ec-15d58edc2dbb', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Karabük', category: ExploreCategory.place, title: 'Hadrianopolis',
    shortDescription: 'Karabük için öne çıkan gezi duraklarından biri.',
    description: 'Hadrianopolis, Karabük seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.925800, longitude: 32.491300,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '8556e437-9a71-41dd-a6aa-6f31620f5763', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Karabük', category: ExploreCategory.food, title: 'Karabük Local Cuisine',
    shortDescription: 'Karabük yerel deneyim kataloğu.',
    description: 'Karabük için kategori bazlı yerel keşif noktası.',
    latitude: 41.193000, longitude: 32.624500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ca1f9d73-201d-4a3d-a75f-81684be44473', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Karabük', category: ExploreCategory.drink, title: 'Karabük Traditional Drink',
    shortDescription: 'Karabük yerel deneyim kataloğu.',
    description: 'Karabük için kategori bazlı yerel keşif noktası.',
    latitude: 41.200000, longitude: 32.627500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '0aa9d0c5-4d67-45dd-a670-a922079c7e87', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Karabük', category: ExploreCategory.snack, title: 'Karabük Local Snack',
    shortDescription: 'Karabük yerel deneyim kataloğu.',
    description: 'Karabük için kategori bazlı yerel keşif noktası.',
    latitude: 41.198000, longitude: 32.621500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '34016be8-f6bb-49ee-a3a9-367ac543cfee', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Karabük', category: ExploreCategory.culture, title: 'Karabük Local Culture',
    shortDescription: 'Karabük yerel deneyim kataloğu.',
    description: 'Karabük için kategori bazlı yerel keşif noktası.',
    latitude: 41.197500, longitude: 32.624000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ffc12b31-ba0e-4e24-a7c0-8dbafc683c32', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Karabük', category: ExploreCategory.fruit, title: 'Karabük Regional Product',
    shortDescription: 'Karabük yerel deneyim kataloğu.',
    description: 'Karabük için kategori bazlı yerel keşif noktası.',
    latitude: 41.200500, longitude: 32.618500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c88b3892-dddd-4c95-adb6-4b7cdfc117d6', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Karaman', category: ExploreCategory.place, title: 'Karaman Castle',
    shortDescription: 'Karaman için öne çıkan gezi duraklarından biri.',
    description: 'Karaman Castle, Karaman seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.181944, longitude: 33.207222,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '1608e4bf-0d59-4729-ae5c-a570fe91f8b1', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Karaman', category: ExploreCategory.place, title: 'Binbir Church',
    shortDescription: 'Karaman için öne çıkan gezi duraklarından biri.',
    description: 'Binbir Church, Karaman seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.176500, longitude: 33.212500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ebac9d0d-a7d5-4975-abf1-759403444095', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Karaman', category: ExploreCategory.place, title: 'Manazan Caves',
    shortDescription: 'Karaman için öne çıkan gezi duraklarından biri.',
    description: 'Manazan Caves, Karaman seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.178500, longitude: 33.218500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4b298c8d-2757-4296-ac5f-051004c2020c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Karaman', category: ExploreCategory.place, title: 'Taşkale Granaries',
    shortDescription: 'Karaman için öne çıkan gezi duraklarından biri.',
    description: 'Taşkale Granaries, Karaman seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.179000, longitude: 33.219000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b078c383-0088-4307-a62c-28a1aab56a13', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Karaman', category: ExploreCategory.place, title: 'Aktekke Mosque',
    shortDescription: 'Karaman için öne çıkan gezi duraklarından biri.',
    description: 'Aktekke Mosque, Karaman seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.176500, longitude: 33.212500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '3f38b762-b7c3-4955-a9c9-d46c433605ab', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Karaman', category: ExploreCategory.food, title: 'Karaman Local Cuisine',
    shortDescription: 'Karaman yerel deneyim kataloğu.',
    description: 'Karaman için kategori bazlı yerel keşif noktası.',
    latitude: 37.182500, longitude: 33.213500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '18eb2856-d086-4d9a-a99b-0e6e1319a8c0', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Karaman', category: ExploreCategory.drink, title: 'Karaman Traditional Drink',
    shortDescription: 'Karaman yerel deneyim kataloğu.',
    description: 'Karaman için kategori bazlı yerel keşif noktası.',
    latitude: 37.180000, longitude: 33.213000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f1306315-5d3e-4a4e-af7a-e2441c1e2138', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Karaman', category: ExploreCategory.snack, title: 'Karaman Local Snack',
    shortDescription: 'Karaman yerel deneyim kataloğu.',
    description: 'Karaman için kategori bazlı yerel keşif noktası.',
    latitude: 37.185000, longitude: 33.212500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '99446efb-bf0a-467a-ac36-2da82f35ecb4', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Karaman', category: ExploreCategory.culture, title: 'Karaman Local Culture',
    shortDescription: 'Karaman yerel deneyim kataloğu.',
    description: 'Karaman için kategori bazlı yerel keşif noktası.',
    latitude: 37.176500, longitude: 33.213000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd80c1ef7-669d-4f71-aaa2-76ae7eb6d7da', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Karaman', category: ExploreCategory.fruit, title: 'Karaman Regional Product',
    shortDescription: 'Karaman yerel deneyim kataloğu.',
    description: 'Karaman için kategori bazlı yerel keşif noktası.',
    latitude: 37.185000, longitude: 33.214500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'bef7d7f8-dafe-4da2-aef4-071f0d28c6cb', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kars', category: ExploreCategory.place, title: 'Ani Archaeological Site',
    shortDescription: 'Kars için öne çıkan gezi duraklarından biri.',
    description: 'Ani Archaeological Site, Kars seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.604000, longitude: 43.098000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: 'ddf738e1-78c6-4205-a0ae-196e80308b1b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kars', category: ExploreCategory.place, title: 'Kars Castle',
    shortDescription: 'Kars için öne çıkan gezi duraklarından biri.',
    description: 'Kars Castle, Kars seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.613611, longitude: 43.089722,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'e42233e8-b46f-4aba-abd9-bb8d34d11171', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kars', category: ExploreCategory.place, title: 'Fethiye Mosque',
    shortDescription: 'Kars için öne çıkan gezi duraklarından biri.',
    description: 'Fethiye Mosque, Kars seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.600500, longitude: 43.098500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '9baec7a1-4223-494a-a3b1-a4e82e227ac0', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kars', category: ExploreCategory.place, title: 'Cheese Museum',
    shortDescription: 'Kars için öne çıkan gezi duraklarından biri.',
    description: 'Cheese Museum, Kars seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.599500, longitude: 43.096500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '0d19ba84-5617-491a-add2-c9415a6feb45', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kars', category: ExploreCategory.place, title: 'Çıldır Lake',
    shortDescription: 'Kars için öne çıkan gezi duraklarından biri.',
    description: 'Çıldır Lake, Kars seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.042500, longitude: 43.255278,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'fb9f2c8e-64bc-46a6-aa05-89043925bc5c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kars', category: ExploreCategory.food, title: 'Kars Local Cuisine',
    shortDescription: 'Kars yerel deneyim kataloğu.',
    description: 'Kars için kategori bazlı yerel keşif noktası.',
    latitude: 40.600500, longitude: 43.097000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ecf15023-994e-49ec-a703-a405c41098f1', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kars', category: ExploreCategory.drink, title: 'Kars Traditional Drink',
    shortDescription: 'Kars yerel deneyim kataloğu.',
    description: 'Kars için kategori bazlı yerel keşif noktası.',
    latitude: 40.604000, longitude: 43.093000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ac2ba614-c56a-4146-a0f6-51021794a62b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kars', category: ExploreCategory.snack, title: 'Kars Local Snack',
    shortDescription: 'Kars yerel deneyim kataloğu.',
    description: 'Kars için kategori bazlı yerel keşif noktası.',
    latitude: 40.604500, longitude: 43.096000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '787486ac-235d-4e8f-acfe-573bdec6150e', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kars', category: ExploreCategory.culture, title: 'Kars Local Culture',
    shortDescription: 'Kars yerel deneyim kataloğu.',
    description: 'Kars için kategori bazlı yerel keşif noktası.',
    latitude: 40.603000, longitude: 43.098500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '3df38c00-db19-4cef-ab74-9f76b42520e2', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kars', category: ExploreCategory.fruit, title: 'Kars Regional Product',
    shortDescription: 'Kars yerel deneyim kataloğu.',
    description: 'Kars için kategori bazlı yerel keşif noktası.',
    latitude: 40.597500, longitude: 43.098000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'aa8bd6a9-1b23-4508-a242-0b4330e25413', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kastamonu', category: ExploreCategory.place, title: 'Kastamonu Castle',
    shortDescription: 'Kastamonu için öne çıkan gezi duraklarından biri.',
    description: 'Kastamonu Castle, Kastamonu seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.374444, longitude: 33.769722,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: 'f239018a-146a-4601-a35d-3da72ed72e48', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kastamonu', category: ExploreCategory.place, title: 'Valla Canyon',
    shortDescription: 'Kastamonu için öne çıkan gezi duraklarından biri.',
    description: 'Valla Canyon, Kastamonu seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.375500, longitude: 33.779000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'a9c6d0f3-a251-4d8d-abab-86b7a2744aaa', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kastamonu', category: ExploreCategory.place, title: 'Horma Canyon',
    shortDescription: 'Kastamonu için öne çıkan gezi duraklarından biri.',
    description: 'Horma Canyon, Kastamonu seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.380000, longitude: 33.773000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '37deb80a-fe83-4095-abc2-e5ec0f5116ec', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kastamonu', category: ExploreCategory.place, title: 'Mahmut Bey Mosque',
    shortDescription: 'Kastamonu için öne çıkan gezi duraklarından biri.',
    description: 'Mahmut Bey Mosque, Kastamonu seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.480000, longitude: 33.688056,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd4cee7cc-69c5-45ea-ac61-1d751bcb5e2c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kastamonu', category: ExploreCategory.place, title: 'Ilgaz Mountain',
    shortDescription: 'Kastamonu için öne çıkan gezi duraklarından biri.',
    description: 'Ilgaz Mountain, Kastamonu seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.375500, longitude: 33.771500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '39f70986-27ea-4ed3-a8ad-0be98feb5d4f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kastamonu', category: ExploreCategory.food, title: 'Kastamonu Local Cuisine',
    shortDescription: 'Kastamonu yerel deneyim kataloğu.',
    description: 'Kastamonu için kategori bazlı yerel keşif noktası.',
    latitude: 41.379000, longitude: 33.773000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4558a95d-d3af-4e8e-a346-94f4e7950191', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kastamonu', category: ExploreCategory.drink, title: 'Kastamonu Traditional Drink',
    shortDescription: 'Kastamonu yerel deneyim kataloğu.',
    description: 'Kastamonu için kategori bazlı yerel keşif noktası.',
    latitude: 41.373000, longitude: 33.775500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'e6472026-fead-4c8f-a10c-3a6ff1584dcf', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kastamonu', category: ExploreCategory.snack, title: 'Kastamonu Local Snack',
    shortDescription: 'Kastamonu yerel deneyim kataloğu.',
    description: 'Kastamonu için kategori bazlı yerel keşif noktası.',
    latitude: 41.376500, longitude: 33.779500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'a01402e0-5756-4eda-af26-8fe7e9480952', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kastamonu', category: ExploreCategory.culture, title: 'Kastamonu Local Culture',
    shortDescription: 'Kastamonu yerel deneyim kataloğu.',
    description: 'Kastamonu için kategori bazlı yerel keşif noktası.',
    latitude: 41.377000, longitude: 33.770500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '98cb002c-0fff-4a94-ae34-3395e50e3a91', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kastamonu', category: ExploreCategory.fruit, title: 'Kastamonu Regional Product',
    shortDescription: 'Kastamonu yerel deneyim kataloğu.',
    description: 'Kastamonu için kategori bazlı yerel keşif noktası.',
    latitude: 41.376000, longitude: 33.772500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f5a177ac-5e71-425b-aab5-e7df4d654fe7', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kayseri', category: ExploreCategory.place, title: 'Kayseri Castle',
    shortDescription: 'Kayseri için öne çıkan gezi duraklarından biri.',
    description: 'Kayseri Castle, Kayseri seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.721100, longitude: 35.489200,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '8685852e-0526-4304-ae58-d4d63e0c2f81', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kayseri', category: ExploreCategory.place, title: 'Gevher Nesibe Museum',
    shortDescription: 'Kayseri için öne çıkan gezi duraklarından biri.',
    description: 'Gevher Nesibe Museum, Kayseri seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.717500, longitude: 35.488000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '059e323a-2633-4893-a480-5dba643a1eff', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kayseri', category: ExploreCategory.place, title: 'Hunat Hatun Complex',
    shortDescription: 'Kayseri için öne çıkan gezi duraklarından biri.',
    description: 'Hunat Hatun Complex, Kayseri seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.720556, longitude: 35.490833,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '08246bef-dff8-443e-a1ee-654c9a93188a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kayseri', category: ExploreCategory.place, title: 'Erciyes Mountain',
    shortDescription: 'Kayseri için öne çıkan gezi duraklarından biri.',
    description: 'Erciyes Mountain, Kayseri seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.722500, longitude: 35.482000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4e77cecf-ab71-4345-aec7-2f59d61eadc0', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kayseri', category: ExploreCategory.place, title: 'Kültepe Kaniş',
    shortDescription: 'Kayseri için öne çıkan gezi duraklarından biri.',
    description: 'Kültepe Kaniş, Kayseri seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.850000, longitude: 35.633333,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '6b2af3ce-a995-401f-ae81-b31a2bdbbe12', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kayseri', category: ExploreCategory.place, title: 'Soğanlı Valley',
    shortDescription: 'Kayseri için öne çıkan gezi duraklarından biri.',
    description: 'Soğanlı Valley, Kayseri seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.344722, longitude: 34.970556,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ef69b830-9c59-4073-aa3b-292c48d6d82a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kayseri', category: ExploreCategory.food, title: 'Kayseri Local Cuisine',
    shortDescription: 'Kayseri yerel deneyim kataloğu.',
    description: 'Kayseri için kategori bazlı yerel keşif noktası.',
    latitude: 38.717500, longitude: 35.485500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '7b090e9e-2f21-438d-aee6-e88085a3ae3d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kayseri', category: ExploreCategory.drink, title: 'Kayseri Traditional Drink',
    shortDescription: 'Kayseri yerel deneyim kataloğu.',
    description: 'Kayseri için kategori bazlı yerel keşif noktası.',
    latitude: 38.717500, longitude: 35.487000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '3dbc18bd-bdb6-4fe4-a3a1-4edcb7e79b51', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kayseri', category: ExploreCategory.snack, title: 'Kayseri Local Snack',
    shortDescription: 'Kayseri yerel deneyim kataloğu.',
    description: 'Kayseri için kategori bazlı yerel keşif noktası.',
    latitude: 38.717500, longitude: 35.491000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '543e00ef-5db8-48e1-a14a-abfb4deb60f9', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kayseri', category: ExploreCategory.culture, title: 'Kayseri Local Culture',
    shortDescription: 'Kayseri yerel deneyim kataloğu.',
    description: 'Kayseri için kategori bazlı yerel keşif noktası.',
    latitude: 38.722500, longitude: 35.483500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd7c95a25-5ee4-4952-ac03-35d100a7545a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kayseri', category: ExploreCategory.fruit, title: 'Kayseri Regional Product',
    shortDescription: 'Kayseri yerel deneyim kataloğu.',
    description: 'Kayseri için kategori bazlı yerel keşif noktası.',
    latitude: 38.718000, longitude: 35.491000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'a7b76161-5f73-451a-ad27-ed208833d420', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kilis', category: ExploreCategory.place, title: 'Oylum Höyük',
    shortDescription: 'Kilis için öne çıkan gezi duraklarından biri.',
    description: 'Oylum Höyük, Kilis seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.699200, longitude: 37.178600,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '5fce9b82-a9f7-4301-aebd-939821c4daf8', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kilis', category: ExploreCategory.place, title: 'Ravanda Castle',
    shortDescription: 'Kilis için öne çıkan gezi duraklarından biri.',
    description: 'Ravanda Castle, Kilis seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.722000, longitude: 37.118000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4376bbfb-f8f3-474e-a715-7e4b9e4b1be1', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kilis', category: ExploreCategory.place, title: 'Tekke Mosque',
    shortDescription: 'Kilis için öne çıkan gezi duraklarından biri.',
    description: 'Tekke Mosque, Kilis seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.722500, longitude: 37.117500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '39d79046-f56b-4e39-aadf-22f47a512251', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kilis', category: ExploreCategory.place, title: 'Kilis Museum',
    shortDescription: 'Kilis için öne çıkan gezi duraklarından biri.',
    description: 'Kilis Museum, Kilis seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.721500, longitude: 37.115000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '04bd6c5f-5c4c-49a4-a903-9b80f5d87ca0', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kilis', category: ExploreCategory.place, title: 'Akpınar',
    shortDescription: 'Kilis için öne çıkan gezi duraklarından biri.',
    description: 'Akpınar, Kilis seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.723000, longitude: 37.112500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '98d8311a-01ae-463e-a2cd-7e73c5dbd9e9', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kilis', category: ExploreCategory.food, title: 'Kilis Local Cuisine',
    shortDescription: 'Kilis yerel deneyim kataloğu.',
    description: 'Kilis için kategori bazlı yerel keşif noktası.',
    latitude: 36.719500, longitude: 37.112000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '7fd49e1d-b5c6-41ee-a1b8-30467b37a90e', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kilis', category: ExploreCategory.drink, title: 'Kilis Traditional Drink',
    shortDescription: 'Kilis yerel deneyim kataloğu.',
    description: 'Kilis için kategori bazlı yerel keşif noktası.',
    latitude: 36.721000, longitude: 37.120000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f470f5bd-04e3-46d8-a604-7cbd91280875', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kilis', category: ExploreCategory.snack, title: 'Kilis Local Snack',
    shortDescription: 'Kilis yerel deneyim kataloğu.',
    description: 'Kilis için kategori bazlı yerel keşif noktası.',
    latitude: 36.720000, longitude: 37.116000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '642c2d4d-5923-4757-a57a-3c75358fb806', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kilis', category: ExploreCategory.culture, title: 'Kilis Local Culture',
    shortDescription: 'Kilis yerel deneyim kataloğu.',
    description: 'Kilis için kategori bazlı yerel keşif noktası.',
    latitude: 36.716500, longitude: 37.115500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '32a4140d-f9cf-4997-a487-db58834dd9e7', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kilis', category: ExploreCategory.fruit, title: 'Kilis Regional Product',
    shortDescription: 'Kilis yerel deneyim kataloğu.',
    description: 'Kilis için kategori bazlı yerel keşif noktası.',
    latitude: 36.717000, longitude: 37.111000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '2bb8acbe-1751-473c-addf-188ef902b619', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırıkkale', category: ExploreCategory.place, title: 'Çeşnigir Bridge',
    shortDescription: 'Kırıkkale için öne çıkan gezi duraklarından biri.',
    description: 'Çeşnigir Bridge, Kırıkkale seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.580833, longitude: 33.429444,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '93731a28-ad8b-44a4-ab06-c54d39754a56', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırıkkale', category: ExploreCategory.place, title: 'Hasandede Mosque',
    shortDescription: 'Kırıkkale için öne çıkan gezi duraklarından biri.',
    description: 'Hasandede Mosque, Kırıkkale seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.846000, longitude: 33.520000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'fae1148b-a20a-4232-afa7-b4b0073d19a3', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırıkkale', category: ExploreCategory.place, title: 'Silahsan Museum',
    shortDescription: 'Kırıkkale için öne çıkan gezi duraklarından biri.',
    description: 'Silahsan Museum, Kırıkkale seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.851500, longitude: 33.511000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '45fc2161-418f-4677-a43a-2136a1c9fa11', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırıkkale', category: ExploreCategory.place, title: 'Karaahmetli Nature Park',
    shortDescription: 'Kırıkkale için öne çıkan gezi duraklarından biri.',
    description: 'Karaahmetli Nature Park, Kırıkkale seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.848500, longitude: 33.510500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '3f55322b-97ce-4829-a3b9-3ad5cca0514a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırıkkale', category: ExploreCategory.place, title: 'Ceritkale Rock Tombs',
    shortDescription: 'Kırıkkale için öne çıkan gezi duraklarından biri.',
    description: 'Ceritkale Rock Tombs, Kırıkkale seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.848500, longitude: 33.516000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '7be34447-0fc0-43c1-a18a-e75d169025cd', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırıkkale', category: ExploreCategory.food, title: 'Kırıkkale Local Cuisine',
    shortDescription: 'Kırıkkale yerel deneyim kataloğu.',
    description: 'Kırıkkale için kategori bazlı yerel keşif noktası.',
    latitude: 39.845500, longitude: 33.510000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '1e80391c-4abc-4939-a2e6-a771c5fbaee8', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırıkkale', category: ExploreCategory.drink, title: 'Kırıkkale Traditional Drink',
    shortDescription: 'Kırıkkale yerel deneyim kataloğu.',
    description: 'Kırıkkale için kategori bazlı yerel keşif noktası.',
    latitude: 39.849500, longitude: 33.517500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4b8c1c50-815e-4970-aad4-a5256411d077', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırıkkale', category: ExploreCategory.snack, title: 'Kırıkkale Local Snack',
    shortDescription: 'Kırıkkale yerel deneyim kataloğu.',
    description: 'Kırıkkale için kategori bazlı yerel keşif noktası.',
    latitude: 39.851000, longitude: 33.517500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '0ca29756-d438-439c-a646-ce11e52b3b61', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırıkkale', category: ExploreCategory.culture, title: 'Kırıkkale Local Culture',
    shortDescription: 'Kırıkkale yerel deneyim kataloğu.',
    description: 'Kırıkkale için kategori bazlı yerel keşif noktası.',
    latitude: 39.846000, longitude: 33.514500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '1f653f4d-ee41-4f75-a011-399af2d53650', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırıkkale', category: ExploreCategory.fruit, title: 'Kırıkkale Regional Product',
    shortDescription: 'Kırıkkale yerel deneyim kataloğu.',
    description: 'Kırıkkale için kategori bazlı yerel keşif noktası.',
    latitude: 39.843000, longitude: 33.518000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b857d062-9f56-41a1-a50f-75b1a1ba3a82', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırklareli', category: ExploreCategory.place, title: 'Dupnisa Cave',
    shortDescription: 'Kırklareli için öne çıkan gezi duraklarından biri.',
    description: 'Dupnisa Cave, Kırklareli seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.840556, longitude: 27.556111,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '7178fb82-6878-4696-ae5d-8109d8d52eb4', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırklareli', category: ExploreCategory.place, title: 'İğneada Longoz',
    shortDescription: 'Kırklareli için öne çıkan gezi duraklarından biri.',
    description: 'İğneada Longoz, Kırklareli seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.819444, longitude: 27.953889,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '96d79e3d-50da-4359-a6b2-2de16fef5c2a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırklareli', category: ExploreCategory.place, title: 'Kıyıköy Monastery',
    shortDescription: 'Kırklareli için öne çıkan gezi duraklarından biri.',
    description: 'Kıyıköy Monastery, Kırklareli seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.635278, longitude: 28.096111,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '16da103f-4b49-462d-a8d5-cfebc6d6d566', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırklareli', category: ExploreCategory.place, title: 'Kırklareli Museum',
    shortDescription: 'Kırklareli için öne çıkan gezi duraklarından biri.',
    description: 'Kırklareli Museum, Kırklareli seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.733611, longitude: 27.224722,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '9fa50c0d-02b3-4478-a1a1-fa8f10adf17f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırklareli', category: ExploreCategory.place, title: 'Aşağıpınar Höyük',
    shortDescription: 'Kırklareli için öne çıkan gezi duraklarından biri.',
    description: 'Aşağıpınar Höyük, Kırklareli seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.732500, longitude: 27.223500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '95ef1217-0a64-40cc-a01f-54cea128c804', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırklareli', category: ExploreCategory.food, title: 'Kırklareli Local Cuisine',
    shortDescription: 'Kırklareli yerel deneyim kataloğu.',
    description: 'Kırklareli için kategori bazlı yerel keşif noktası.',
    latitude: 41.730500, longitude: 27.222000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ab07e97f-ff49-491c-a3e9-fde88bfb9b07', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırklareli', category: ExploreCategory.drink, title: 'Kırklareli Traditional Drink',
    shortDescription: 'Kırklareli yerel deneyim kataloğu.',
    description: 'Kırklareli için kategori bazlı yerel keşif noktası.',
    latitude: 41.732500, longitude: 27.225000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4aba3949-4146-432b-adb5-9c0fc77cdbe0', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırklareli', category: ExploreCategory.snack, title: 'Kırklareli Local Snack',
    shortDescription: 'Kırklareli yerel deneyim kataloğu.',
    description: 'Kırklareli için kategori bazlı yerel keşif noktası.',
    latitude: 41.730500, longitude: 27.225500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '1a425816-2b3d-4c59-a6cb-6fd85996fd81', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırklareli', category: ExploreCategory.culture, title: 'Kırklareli Local Culture',
    shortDescription: 'Kırklareli yerel deneyim kataloğu.',
    description: 'Kırklareli için kategori bazlı yerel keşif noktası.',
    latitude: 41.734000, longitude: 27.224500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'fbc15980-a9a5-4d66-a499-e48628291837', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırklareli', category: ExploreCategory.fruit, title: 'Kırklareli Regional Product',
    shortDescription: 'Kırklareli yerel deneyim kataloğu.',
    description: 'Kırklareli için kategori bazlı yerel keşif noktası.',
    latitude: 41.732500, longitude: 27.225500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '07ea59c4-397e-45fe-ab0e-e951d086acb9', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırşehir', category: ExploreCategory.place, title: 'Cacabey Madrasa',
    shortDescription: 'Kırşehir için öne çıkan gezi duraklarından biri.',
    description: 'Cacabey Madrasa, Kırşehir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.146700, longitude: 34.160600,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '5eb59272-db8e-4332-aba0-a05483e78871', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırşehir', category: ExploreCategory.place, title: 'Ahi Evran Complex',
    shortDescription: 'Kırşehir için öne çıkan gezi duraklarından biri.',
    description: 'Ahi Evran Complex, Kırşehir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.149000, longitude: 34.166000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5c08866e-c192-40b3-a382-5ae3bc39e559', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırşehir', category: ExploreCategory.place, title: 'Kaman Kalehöyük',
    shortDescription: 'Kırşehir için öne çıkan gezi duraklarından biri.',
    description: 'Kaman Kalehöyük, Kırşehir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.362778, longitude: 33.786667,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '2b497ff7-06a9-47be-a001-748c20006f8c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırşehir', category: ExploreCategory.place, title: 'Seyfe Lake',
    shortDescription: 'Kırşehir için öne çıkan gezi duraklarından biri.',
    description: 'Seyfe Lake, Kırşehir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.189722, longitude: 34.421944,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '119a8e0b-c543-4b8b-a3c2-744915b0073f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırşehir', category: ExploreCategory.place, title: 'Kesikköprü',
    shortDescription: 'Kırşehir için öne çıkan gezi duraklarından biri.',
    description: 'Kesikköprü, Kırşehir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.143500, longitude: 34.162000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'a323bdd8-41d0-473b-a100-86a0d1583e2c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırşehir', category: ExploreCategory.food, title: 'Kırşehir Local Cuisine',
    shortDescription: 'Kırşehir yerel deneyim kataloğu.',
    description: 'Kırşehir için kategori bazlı yerel keşif noktası.',
    latitude: 39.149000, longitude: 34.165500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd316a890-3099-420a-a009-828392d7fa29', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırşehir', category: ExploreCategory.drink, title: 'Kırşehir Traditional Drink',
    shortDescription: 'Kırşehir yerel deneyim kataloğu.',
    description: 'Kırşehir için kategori bazlı yerel keşif noktası.',
    latitude: 39.142000, longitude: 34.159500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '77cab1fc-5b62-4673-a501-c258bda3eab6', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırşehir', category: ExploreCategory.snack, title: 'Kırşehir Local Snack',
    shortDescription: 'Kırşehir yerel deneyim kataloğu.',
    description: 'Kırşehir için kategori bazlı yerel keşif noktası.',
    latitude: 39.143500, longitude: 34.156000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'fe4091da-530a-4373-a20a-944aa443fcb4', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırşehir', category: ExploreCategory.culture, title: 'Kırşehir Local Culture',
    shortDescription: 'Kırşehir yerel deneyim kataloğu.',
    description: 'Kırşehir için kategori bazlı yerel keşif noktası.',
    latitude: 39.146500, longitude: 34.156000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '9b9c6c6c-49ea-4334-a3e1-53e89f807fed', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kırşehir', category: ExploreCategory.fruit, title: 'Kırşehir Regional Product',
    shortDescription: 'Kırşehir yerel deneyim kataloğu.',
    description: 'Kırşehir için kategori bazlı yerel keşif noktası.',
    latitude: 39.144000, longitude: 34.158500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '9a4f1c5a-7f02-4d2e-a879-32bd786e49a8', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kocaeli', category: ExploreCategory.place, title: 'SEKA Paper Museum',
    shortDescription: 'Kocaeli için öne çıkan gezi duraklarından biri.',
    description: 'SEKA Paper Museum, Kocaeli seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.766000, longitude: 29.937000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '37963240-53c4-464c-a0fd-c2c329f71849', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kocaeli', category: ExploreCategory.place, title: 'Eskihisar Castle',
    shortDescription: 'Kocaeli için öne çıkan gezi duraklarından biri.',
    description: 'Eskihisar Castle, Kocaeli seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.768500, longitude: 29.935000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd9b6f054-f18c-4b46-a69f-253b67eb09e4', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kocaeli', category: ExploreCategory.place, title: 'Ormanya',
    shortDescription: 'Kocaeli için öne çıkan gezi duraklarından biri.',
    description: 'Ormanya, Kocaeli seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.733333, longitude: 30.162500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f4b40868-a881-4509-a815-1db88575e10a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kocaeli', category: ExploreCategory.place, title: 'Ballıkayalar',
    shortDescription: 'Kocaeli için öne çıkan gezi duraklarından biri.',
    description: 'Ballıkayalar, Kocaeli seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.839167, longitude: 29.520000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '17df14ba-c20d-45c2-aca1-f35598810f0a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kocaeli', category: ExploreCategory.place, title: 'Kartepe',
    shortDescription: 'Kocaeli için öne çıkan gezi duraklarından biri.',
    description: 'Kartepe, Kocaeli seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.733333, longitude: 29.966667,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'da97e2e0-1eb4-42ef-a3dd-2f188d409c9b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kocaeli', category: ExploreCategory.food, title: 'Kocaeli Local Cuisine',
    shortDescription: 'Kocaeli yerel deneyim kataloğu.',
    description: 'Kocaeli için kategori bazlı yerel keşif noktası.',
    latitude: 40.763500, longitude: 29.936000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'dbf59526-bfff-4e22-ab28-8ff3a1b782fd', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kocaeli', category: ExploreCategory.drink, title: 'Kocaeli Traditional Drink',
    shortDescription: 'Kocaeli yerel deneyim kataloğu.',
    description: 'Kocaeli için kategori bazlı yerel keşif noktası.',
    latitude: 40.764500, longitude: 29.944500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5364a6ba-6299-425e-a2d8-94f8ba41bdf4', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kocaeli', category: ExploreCategory.snack, title: 'Kocaeli Local Snack',
    shortDescription: 'Kocaeli yerel deneyim kataloğu.',
    description: 'Kocaeli için kategori bazlı yerel keşif noktası.',
    latitude: 40.764000, longitude: 29.943500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c26c7741-b5f8-40d6-a333-47cf301163a4', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kocaeli', category: ExploreCategory.culture, title: 'Kocaeli Local Culture',
    shortDescription: 'Kocaeli yerel deneyim kataloğu.',
    description: 'Kocaeli için kategori bazlı yerel keşif noktası.',
    latitude: 40.762500, longitude: 29.938000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'da2cc425-4604-46d4-afd7-a2726c7b793e', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kocaeli', category: ExploreCategory.fruit, title: 'Kocaeli Regional Product',
    shortDescription: 'Kocaeli yerel deneyim kataloğu.',
    description: 'Kocaeli için kategori bazlı yerel keşif noktası.',
    latitude: 40.762000, longitude: 29.939500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'bdebbb72-7b36-41b8-ab18-d00eed876ad6', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Konya', category: ExploreCategory.place, title: 'Mevlana Museum',
    shortDescription: 'Konya için öne çıkan gezi duraklarından biri.',
    description: 'Mevlana Museum, Konya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.870556, longitude: 32.504722,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '4bca73e3-d37d-499f-a9e5-b70710b60683', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Konya', category: ExploreCategory.place, title: 'Alaeddin Mosque',
    shortDescription: 'Konya için öne çıkan gezi duraklarından biri.',
    description: 'Alaeddin Mosque, Konya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.872655, longitude: 32.492046,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '490cc93e-d68a-4461-a4e8-523ffde8093d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Konya', category: ExploreCategory.place, title: 'Karatay Madrasa',
    shortDescription: 'Konya için öne çıkan gezi duraklarından biri.',
    description: 'Karatay Madrasa, Konya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.874722, longitude: 32.492778,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '83475c42-3f9e-4afa-a156-c27e7246df57', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Konya', category: ExploreCategory.place, title: 'Sille',
    shortDescription: 'Konya için öne çıkan gezi duraklarından biri.',
    description: 'Sille, Konya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.926389, longitude: 32.416667,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'bf5fc003-5eeb-4ca3-a8f4-be2120ca6563', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Konya', category: ExploreCategory.place, title: 'Çatalhöyük',
    shortDescription: 'Konya için öne çıkan gezi duraklarından biri.',
    description: 'Çatalhöyük, Konya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.666667, longitude: 32.828056,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '16779761-dfb1-4582-a3b3-cf94b47aa31e', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Konya', category: ExploreCategory.food, title: 'Konya Local Cuisine',
    shortDescription: 'Konya yerel deneyim kataloğu.',
    description: 'Konya için kategori bazlı yerel keşif noktası.',
    latitude: 37.867500, longitude: 32.486000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '0016a23f-ee13-4e08-a54d-b9e477d5904a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Konya', category: ExploreCategory.drink, title: 'Konya Traditional Drink',
    shortDescription: 'Konya yerel deneyim kataloğu.',
    description: 'Konya için kategori bazlı yerel keşif noktası.',
    latitude: 37.872500, longitude: 32.484500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd3e09589-045d-49f7-ad6c-799c7d7e72f0', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Konya', category: ExploreCategory.snack, title: 'Konya Local Snack',
    shortDescription: 'Konya yerel deneyim kataloğu.',
    description: 'Konya için kategori bazlı yerel keşif noktası.',
    latitude: 37.869500, longitude: 32.489000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c953bc67-9cc5-4dc8-a146-ff8e046105a7', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Konya', category: ExploreCategory.culture, title: 'Konya Local Culture',
    shortDescription: 'Konya yerel deneyim kataloğu.',
    description: 'Konya için kategori bazlı yerel keşif noktası.',
    latitude: 37.872000, longitude: 32.480500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c83e75d9-b116-483a-ab2b-9527e9f93e35', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Konya', category: ExploreCategory.fruit, title: 'Konya Regional Product',
    shortDescription: 'Konya yerel deneyim kataloğu.',
    description: 'Konya için kategori bazlı yerel keşif noktası.',
    latitude: 37.866000, longitude: 32.489500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '9d1bfb0e-4259-4669-a08f-258178510ab7', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kütahya', category: ExploreCategory.place, title: 'Aizanoi',
    shortDescription: 'Kütahya için öne çıkan gezi duraklarından biri.',
    description: 'Aizanoi, Kütahya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.200000, longitude: 29.616667,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: 'e7a5f5b1-dc3c-4ee6-a545-e8e576fd29be', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kütahya', category: ExploreCategory.place, title: 'Kütahya Castle',
    shortDescription: 'Kütahya için öne çıkan gezi duraklarından biri.',
    description: 'Kütahya Castle, Kütahya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.415500, longitude: 29.984500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'a89d6420-415c-4f50-a40c-badeaf1af7f5', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kütahya', category: ExploreCategory.place, title: 'Tile Museum',
    shortDescription: 'Kütahya için öne çıkan gezi duraklarından biri.',
    description: 'Tile Museum, Kütahya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.422500, longitude: 29.979000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '14503644-4bc0-4850-abf9-717886f8ebfb', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kütahya', category: ExploreCategory.place, title: 'Germiyan Street',
    shortDescription: 'Kütahya için öne çıkan gezi duraklarından biri.',
    description: 'Germiyan Street, Kütahya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.418500, longitude: 29.985000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '089cc0fe-7fc0-45ea-ac9b-b9c37381f313', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kütahya', category: ExploreCategory.place, title: 'Dumlupınar Martyrdom',
    shortDescription: 'Kütahya için öne çıkan gezi duraklarından biri.',
    description: 'Dumlupınar Martyrdom, Kütahya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.418000, longitude: 29.988000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'cb4db3e5-3b96-4ed9-a498-408aa6cdda19', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kütahya', category: ExploreCategory.food, title: 'Kütahya Local Cuisine',
    shortDescription: 'Kütahya yerel deneyim kataloğu.',
    description: 'Kütahya için kategori bazlı yerel keşif noktası.',
    latitude: 39.418500, longitude: 29.980500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '23c0da8e-bc1b-4b29-ae59-fa6a5cdcf763', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kütahya', category: ExploreCategory.drink, title: 'Kütahya Traditional Drink',
    shortDescription: 'Kütahya yerel deneyim kataloğu.',
    description: 'Kütahya için kategori bazlı yerel keşif noktası.',
    latitude: 39.419500, longitude: 29.981500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '8c6ca16d-c4b2-426d-af0d-45b3b9bd32d3', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kütahya', category: ExploreCategory.snack, title: 'Kütahya Local Snack',
    shortDescription: 'Kütahya yerel deneyim kataloğu.',
    description: 'Kütahya için kategori bazlı yerel keşif noktası.',
    latitude: 39.420500, longitude: 29.978000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4cd531ab-04a0-4fee-ad45-03aa052efaf4', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kütahya', category: ExploreCategory.culture, title: 'Kütahya Local Culture',
    shortDescription: 'Kütahya yerel deneyim kataloğu.',
    description: 'Kütahya için kategori bazlı yerel keşif noktası.',
    latitude: 39.416000, longitude: 29.987500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '927ce3c5-b393-44cd-ae85-28c56ddce88e', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Kütahya', category: ExploreCategory.fruit, title: 'Kütahya Regional Product',
    shortDescription: 'Kütahya yerel deneyim kataloğu.',
    description: 'Kütahya için kategori bazlı yerel keşif noktası.',
    latitude: 39.420500, longitude: 29.987000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '1a5f133e-92a5-40ed-a841-2b099f197707', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Malatya', category: ExploreCategory.place, title: 'Arslantepe Mound',
    shortDescription: 'Malatya için öne çıkan gezi duraklarından biri.',
    description: 'Arslantepe Mound, Malatya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.381944, longitude: 38.361111,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: 'ae998161-db84-4152-a814-e3c07cbf6a60', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Malatya', category: ExploreCategory.place, title: 'Battalgazi Ulu Mosque',
    shortDescription: 'Malatya için öne çıkan gezi duraklarından biri.',
    description: 'Battalgazi Ulu Mosque, Malatya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.360000, longitude: 38.306000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd91e0b92-0e45-4f4b-a277-a8faa3dd419d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Malatya', category: ExploreCategory.place, title: 'Levent Valley',
    shortDescription: 'Malatya için öne çıkan gezi duraklarından biri.',
    description: 'Levent Valley, Malatya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.350000, longitude: 38.305500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ddf978d1-a55d-406b-aefa-6d1edd14a386', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Malatya', category: ExploreCategory.place, title: 'Somuncu Baba Complex',
    shortDescription: 'Malatya için öne çıkan gezi duraklarından biri.',
    description: 'Somuncu Baba Complex, Malatya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.360000, longitude: 38.309000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b3983580-703a-48aa-ac02-706c88b116fa', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Malatya', category: ExploreCategory.place, title: 'Malatya Museum',
    shortDescription: 'Malatya için öne çıkan gezi duraklarından biri.',
    description: 'Malatya Museum, Malatya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.343333, longitude: 38.323889,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd93ce9cd-a873-41d1-a193-0fc5fdc284c4', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Malatya', category: ExploreCategory.food, title: 'Malatya Local Cuisine',
    shortDescription: 'Malatya yerel deneyim kataloğu.',
    description: 'Malatya için kategori bazlı yerel keşif noktası.',
    latitude: 38.355000, longitude: 38.309000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b069fad2-c7c6-4695-aa35-94f716bde53a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Malatya', category: ExploreCategory.drink, title: 'Malatya Traditional Drink',
    shortDescription: 'Malatya yerel deneyim kataloğu.',
    description: 'Malatya için kategori bazlı yerel keşif noktası.',
    latitude: 38.350000, longitude: 38.309000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '14c8cab0-be38-4eb1-a4fd-2baf52c6cc67', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Malatya', category: ExploreCategory.snack, title: 'Malatya Local Snack',
    shortDescription: 'Malatya yerel deneyim kataloğu.',
    description: 'Malatya için kategori bazlı yerel keşif noktası.',
    latitude: 38.352500, longitude: 38.306500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd6435be9-9978-465e-af1b-c9adfa756ccb', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Malatya', category: ExploreCategory.culture, title: 'Malatya Local Culture',
    shortDescription: 'Malatya yerel deneyim kataloğu.',
    description: 'Malatya için kategori bazlı yerel keşif noktası.',
    latitude: 38.360000, longitude: 38.304000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '3f7284be-1a6b-4f2e-a53b-8ceea1c96baa', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Malatya', category: ExploreCategory.fruit, title: 'Malatya Regional Product',
    shortDescription: 'Malatya yerel deneyim kataloğu.',
    description: 'Malatya için kategori bazlı yerel keşif noktası.',
    latitude: 38.351000, longitude: 38.312500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd4458621-bf35-495c-a359-85415a64e204', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Manisa', category: ExploreCategory.place, title: 'Sardis',
    shortDescription: 'Manisa için öne çıkan gezi duraklarından biri.',
    description: 'Sardis, Manisa seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.488333, longitude: 28.040278,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '3c5fe7da-9adc-4074-ac98-5cbb923302f2', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Manisa', category: ExploreCategory.place, title: 'Muradiye Mosque',
    shortDescription: 'Manisa için öne çıkan gezi duraklarından biri.',
    description: 'Muradiye Mosque, Manisa seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.609889, longitude: 27.428972,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '80ec3691-0413-436d-a187-7067043c9913', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Manisa', category: ExploreCategory.place, title: 'Spil Mountain',
    shortDescription: 'Manisa için öne çıkan gezi duraklarından biri.',
    description: 'Spil Mountain, Manisa seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.618500, longitude: 27.429500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5fdabc91-ea06-468f-a38c-24021144d1db', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Manisa', category: ExploreCategory.place, title: 'Aigai',
    shortDescription: 'Manisa için öne çıkan gezi duraklarından biri.',
    description: 'Aigai, Manisa seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.831111, longitude: 27.188611,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ab7c47ac-de23-46a3-a911-41a9cc96538a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Manisa', category: ExploreCategory.place, title: 'Kula Geopark',
    shortDescription: 'Manisa için öne çıkan gezi duraklarından biri.',
    description: 'Kula Geopark, Manisa seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.545833, longitude: 28.649444,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd18a9a4c-d661-4558-a32c-85b6b4d4ab00', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Manisa', category: ExploreCategory.food, title: 'Manisa Local Cuisine',
    shortDescription: 'Manisa yerel deneyim kataloğu.',
    description: 'Manisa için kategori bazlı yerel keşif noktası.',
    latitude: 38.617000, longitude: 27.431500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '9af27ca8-512f-4d46-a3b8-0356ea7f4e0e', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Manisa', category: ExploreCategory.drink, title: 'Manisa Traditional Drink',
    shortDescription: 'Manisa yerel deneyim kataloğu.',
    description: 'Manisa için kategori bazlı yerel keşif noktası.',
    latitude: 38.624000, longitude: 27.433000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '27576b67-204d-4866-a556-c694cfedafc2', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Manisa', category: ExploreCategory.snack, title: 'Manisa Local Snack',
    shortDescription: 'Manisa yerel deneyim kataloğu.',
    description: 'Manisa için kategori bazlı yerel keşif noktası.',
    latitude: 38.614500, longitude: 27.433000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f180fa0d-b14e-427a-a7ad-3980f22b3b32', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Manisa', category: ExploreCategory.culture, title: 'Manisa Local Culture',
    shortDescription: 'Manisa yerel deneyim kataloğu.',
    description: 'Manisa için kategori bazlı yerel keşif noktası.',
    latitude: 38.617500, longitude: 27.429000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '3b032353-5cf8-411f-a0b0-7807dc03e217', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Manisa', category: ExploreCategory.fruit, title: 'Manisa Regional Product',
    shortDescription: 'Manisa yerel deneyim kataloğu.',
    description: 'Manisa için kategori bazlı yerel keşif noktası.',
    latitude: 38.624000, longitude: 27.430000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '88bfba87-e793-4f27-a2b1-7d918ffd021c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Mardin', category: ExploreCategory.place, title: 'Deyrulzafaran Monastery',
    shortDescription: 'Mardin için öne çıkan gezi duraklarından biri.',
    description: 'Deyrulzafaran Monastery, Mardin seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.299444, longitude: 40.792500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: 'b0bb4eab-9217-4926-a732-65bab6fbf1f6', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Mardin', category: ExploreCategory.place, title: 'Zinciriye Madrasa',
    shortDescription: 'Mardin için öne çıkan gezi duraklarından biri.',
    description: 'Zinciriye Madrasa, Mardin seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.317500, longitude: 40.736500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5cd7712b-d842-4f0c-acb1-09dbdb3e0ea5', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Mardin', category: ExploreCategory.place, title: 'Kasımiye Madrasa',
    shortDescription: 'Mardin için öne çıkan gezi duraklarından biri.',
    description: 'Kasımiye Madrasa, Mardin seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.308056, longitude: 40.720000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '403cc1c8-a5ac-4f5b-ae29-2cac61827916', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Mardin', category: ExploreCategory.place, title: 'Dara Ancient City',
    shortDescription: 'Mardin için öne çıkan gezi duraklarından biri.',
    description: 'Dara Ancient City, Mardin seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.308500, longitude: 40.738000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '94ee1c3a-1411-48f8-a0ed-ed9670f61ebb', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Mardin', category: ExploreCategory.place, title: 'Mardin Old Town',
    shortDescription: 'Mardin için öne çıkan gezi duraklarından biri.',
    description: 'Mardin Old Town, Mardin seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.309000, longitude: 40.733500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '1b1d3a2e-a426-4be4-aa77-233e9e2b8e7d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Mardin', category: ExploreCategory.place, title: 'Beyazsu',
    shortDescription: 'Mardin için öne çıkan gezi duraklarından biri.',
    description: 'Beyazsu, Mardin seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.308000, longitude: 40.733500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'dbd24f43-c746-42fb-a3ba-c77f5c3250a5', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Mardin', category: ExploreCategory.food, title: 'Mardin Local Cuisine',
    shortDescription: 'Mardin yerel deneyim kataloğu.',
    description: 'Mardin için kategori bazlı yerel keşif noktası.',
    latitude: 37.311000, longitude: 40.736000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'e8ed4796-d92e-4d0b-a3ed-3ca203553c8d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Mardin', category: ExploreCategory.drink, title: 'Mardin Traditional Drink',
    shortDescription: 'Mardin yerel deneyim kataloğu.',
    description: 'Mardin için kategori bazlı yerel keşif noktası.',
    latitude: 37.318000, longitude: 40.735000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4ad8cd29-ddb9-432a-ad9c-63c2a4eb48dd', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Mardin', category: ExploreCategory.snack, title: 'Mardin Local Snack',
    shortDescription: 'Mardin yerel deneyim kataloğu.',
    description: 'Mardin için kategori bazlı yerel keşif noktası.',
    latitude: 37.314000, longitude: 40.734500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ad25a3ff-b75d-4c05-a66b-0bc5049d7223', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Mardin', category: ExploreCategory.culture, title: 'Mardin Local Culture',
    shortDescription: 'Mardin yerel deneyim kataloğu.',
    description: 'Mardin için kategori bazlı yerel keşif noktası.',
    latitude: 37.311000, longitude: 40.731000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '7762e62e-fff6-4e61-a18c-3a3820c17a40', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Mardin', category: ExploreCategory.fruit, title: 'Mardin Regional Product',
    shortDescription: 'Mardin yerel deneyim kataloğu.',
    description: 'Mardin için kategori bazlı yerel keşif noktası.',
    latitude: 37.317000, longitude: 40.730500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '87e69b83-2863-4891-a557-5a4d89ffa13d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Mersin', category: ExploreCategory.place, title: 'Kızkalesi',
    shortDescription: 'Mersin için öne çıkan gezi duraklarından biri.',
    description: 'Kızkalesi, Mersin seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.466667, longitude: 34.150000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '53f64808-9711-4507-a9b3-724ce2015b83', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Mersin', category: ExploreCategory.place, title: 'Cennet Cehennem',
    shortDescription: 'Mersin için öne çıkan gezi duraklarından biri.',
    description: 'Cennet Cehennem, Mersin seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.809000, longitude: 34.642000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '04b44d31-2a27-4518-adac-a571b9d354a4', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Mersin', category: ExploreCategory.place, title: 'Anemurium',
    shortDescription: 'Mersin için öne çıkan gezi duraklarından biri.',
    description: 'Anemurium, Mersin seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.809500, longitude: 34.640500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f3f30360-5d9f-4ded-af7a-ddcdaf7bb3f6', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Mersin', category: ExploreCategory.place, title: 'Tarsus St Paul Well',
    shortDescription: 'Mersin için öne çıkan gezi duraklarından biri.',
    description: 'Tarsus St Paul Well, Mersin seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.919167, longitude: 34.893611,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '98ecb66d-21b3-4c2c-a0b0-ba1deda54f74', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Mersin', category: ExploreCategory.place, title: 'Mamure Castle',
    shortDescription: 'Mersin için öne çıkan gezi duraklarından biri.',
    description: 'Mamure Castle, Mersin seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.812500, longitude: 34.641000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '7765f6b5-af3c-4800-a8cd-87b3b3d37516', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Mersin', category: ExploreCategory.food, title: 'Mersin Local Cuisine',
    shortDescription: 'Mersin yerel deneyim kataloğu.',
    description: 'Mersin için kategori bazlı yerel keşif noktası.',
    latitude: 36.816500, longitude: 34.637500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4af742a7-7d56-4289-ad7c-2ea6c3d404ca', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Mersin', category: ExploreCategory.drink, title: 'Mersin Traditional Drink',
    shortDescription: 'Mersin yerel deneyim kataloğu.',
    description: 'Mersin için kategori bazlı yerel keşif noktası.',
    latitude: 36.810000, longitude: 34.638500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b31ae647-21f0-4a19-ad54-f2cc86dc46f9', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Mersin', category: ExploreCategory.snack, title: 'Mersin Local Snack',
    shortDescription: 'Mersin yerel deneyim kataloğu.',
    description: 'Mersin için kategori bazlı yerel keşif noktası.',
    latitude: 36.809500, longitude: 34.645000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c0edfa6b-1abe-403b-aacf-aa95d416aa27', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Mersin', category: ExploreCategory.culture, title: 'Mersin Local Culture',
    shortDescription: 'Mersin yerel deneyim kataloğu.',
    description: 'Mersin için kategori bazlı yerel keşif noktası.',
    latitude: 36.813500, longitude: 34.636000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c6419405-528b-49cc-a8ae-6c9b0e689fca', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Mersin', category: ExploreCategory.fruit, title: 'Mersin Regional Product',
    shortDescription: 'Mersin yerel deneyim kataloğu.',
    description: 'Mersin için kategori bazlı yerel keşif noktası.',
    latitude: 36.810500, longitude: 34.642000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '93c86a8c-672f-4bf2-a0a2-8d75700fe1ae', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Muğla', category: ExploreCategory.place, title: 'Bodrum Castle',
    shortDescription: 'Muğla için öne çıkan gezi duraklarından biri.',
    description: 'Bodrum Castle, Muğla seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.031667, longitude: 27.429444,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '90c5a314-b5b8-49f8-adcc-1fa0333695aa', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Muğla', category: ExploreCategory.place, title: 'Kaunos',
    shortDescription: 'Muğla için öne çıkan gezi duraklarından biri.',
    description: 'Kaunos, Muğla seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.826389, longitude: 28.621389,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ced9c80e-7b23-4606-a13c-d69fd12a6360', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Muğla', category: ExploreCategory.place, title: 'Ölüdeniz',
    shortDescription: 'Muğla için öne çıkan gezi duraklarından biri.',
    description: 'Ölüdeniz, Muğla seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.570833, longitude: 29.142500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'e17ffe9f-dce3-4899-a71c-ca73b44810f4', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Muğla', category: ExploreCategory.place, title: 'Saklıkent Gorge',
    shortDescription: 'Muğla için öne çıkan gezi duraklarından biri.',
    description: 'Saklıkent Gorge, Muğla seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.468783, longitude: 29.403419,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5636901c-35b8-4067-a678-5546f3e9c65a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Muğla', category: ExploreCategory.place, title: 'Knidos',
    shortDescription: 'Muğla için öne çıkan gezi duraklarından biri.',
    description: 'Knidos, Muğla seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.685833, longitude: 27.375000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '79bd6ebb-5135-4f61-aa07-615277d6e400', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Muğla', category: ExploreCategory.place, title: 'Kayaköy',
    shortDescription: 'Muğla için öne çıkan gezi duraklarından biri.',
    description: 'Kayaköy, Muğla seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.575000, longitude: 29.091111,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b13211d0-322a-4ccd-ae39-524ba61f8c48', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Muğla', category: ExploreCategory.food, title: 'Muğla Local Cuisine',
    shortDescription: 'Muğla yerel deneyim kataloğu.',
    description: 'Muğla için kategori bazlı yerel keşif noktası.',
    latitude: 37.215500, longitude: 28.368000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '9511af3e-4cad-4980-adfd-92a1d97ecb7a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Muğla', category: ExploreCategory.drink, title: 'Muğla Traditional Drink',
    shortDescription: 'Muğla yerel deneyim kataloğu.',
    description: 'Muğla için kategori bazlı yerel keşif noktası.',
    latitude: 37.218500, longitude: 28.368500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'fe0ffdb3-9e53-4e73-a12b-89022f5657c3', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Muğla', category: ExploreCategory.snack, title: 'Muğla Local Snack',
    shortDescription: 'Muğla yerel deneyim kataloğu.',
    description: 'Muğla için kategori bazlı yerel keşif noktası.',
    latitude: 37.215500, longitude: 28.359500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '40d16fd0-9851-4726-a454-20735becd772', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Muğla', category: ExploreCategory.culture, title: 'Muğla Local Culture',
    shortDescription: 'Muğla yerel deneyim kataloğu.',
    description: 'Muğla için kategori bazlı yerel keşif noktası.',
    latitude: 37.219000, longitude: 28.368000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'aecf98e0-68a3-4944-a4da-44c0757aadfa', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Muğla', category: ExploreCategory.fruit, title: 'Muğla Regional Product',
    shortDescription: 'Muğla yerel deneyim kataloğu.',
    description: 'Muğla için kategori bazlı yerel keşif noktası.',
    latitude: 37.216000, longitude: 28.359000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '90857cb9-d77e-418d-a957-8093efb64236', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Muş', category: ExploreCategory.place, title: 'Muş Castle',
    shortDescription: 'Muş için öne çıkan gezi duraklarından biri.',
    description: 'Muş Castle, Muş seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.944500, longitude: 41.756000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: 'a5518de0-92c5-4fe9-a3d3-4a78aba89c6b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Muş', category: ExploreCategory.place, title: 'Arak Monastery',
    shortDescription: 'Muş için öne çıkan gezi duraklarından biri.',
    description: 'Arak Monastery, Muş seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.695786, longitude: 41.519517,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '0c6f523a-2ab1-4ed5-aadd-efd3c370200f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Muş', category: ExploreCategory.place, title: 'Murat Bridge',
    shortDescription: 'Muş için öne çıkan gezi duraklarından biri.',
    description: 'Murat Bridge, Muş seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.862742, longitude: 41.512661,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '9a07f5a3-6782-4529-ae35-b5e7bf3b6eac', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Muş', category: ExploreCategory.place, title: 'Malazgirt Historic Site',
    shortDescription: 'Muş için öne çıkan gezi duraklarından biri.',
    description: 'Malazgirt Historic Site, Muş seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.946500, longitude: 41.754000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b6d97ed8-1dad-45cb-a930-e407d184a19e', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Muş', category: ExploreCategory.place, title: 'Haçlı Lake',
    shortDescription: 'Muş için öne çıkan gezi duraklarından biri.',
    description: 'Haçlı Lake, Muş seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.633333, longitude: 42.816667,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '60bc9f4e-cf95-40e9-a34c-f3353b25b914', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Muş', category: ExploreCategory.food, title: 'Muş Local Cuisine',
    shortDescription: 'Muş yerel deneyim kataloğu.',
    description: 'Muş için kategori bazlı yerel keşif noktası.',
    latitude: 38.946000, longitude: 41.752500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '2a4c9f8a-b745-466d-a08e-a8ca41df1f7a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Muş', category: ExploreCategory.drink, title: 'Muş Traditional Drink',
    shortDescription: 'Muş yerel deneyim kataloğu.',
    description: 'Muş için kategori bazlı yerel keşif noktası.',
    latitude: 38.949000, longitude: 41.759000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '3dc4f2ef-ebad-40bb-ae4c-c7852a27057a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Muş', category: ExploreCategory.snack, title: 'Muş Local Snack',
    shortDescription: 'Muş yerel deneyim kataloğu.',
    description: 'Muş için kategori bazlı yerel keşif noktası.',
    latitude: 38.943000, longitude: 41.752500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'e1aacc8c-2adb-4670-a40c-9b2c9564ab9e', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Muş', category: ExploreCategory.culture, title: 'Muş Local Culture',
    shortDescription: 'Muş yerel deneyim kataloğu.',
    description: 'Muş için kategori bazlı yerel keşif noktası.',
    latitude: 38.946000, longitude: 41.755000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '8f634ed5-b5a2-45cc-ad6b-e8945d9c4637', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Muş', category: ExploreCategory.fruit, title: 'Muş Regional Product',
    shortDescription: 'Muş yerel deneyim kataloğu.',
    description: 'Muş için kategori bazlı yerel keşif noktası.',
    latitude: 38.950500, longitude: 41.753000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c09fea22-1254-4c94-a503-1f7eb756bbc0', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Nevşehir', category: ExploreCategory.place, title: 'Göreme Open Air Museum',
    shortDescription: 'Nevşehir için öne çıkan gezi duraklarından biri.',
    description: 'Göreme Open Air Museum, Nevşehir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.626000, longitude: 34.711000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '9696c48f-57ed-485a-a7d6-c7655917e355', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Nevşehir', category: ExploreCategory.place, title: 'Uçhisar Castle',
    shortDescription: 'Nevşehir için öne çıkan gezi duraklarından biri.',
    description: 'Uçhisar Castle, Nevşehir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.628889, longitude: 34.803333,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '6fea117a-bc7e-4d59-a2a2-f675894dc69c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Nevşehir', category: ExploreCategory.place, title: 'Derinkuyu Underground City',
    shortDescription: 'Nevşehir için öne çıkan gezi duraklarından biri.',
    description: 'Derinkuyu Underground City, Nevşehir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.373500, longitude: 34.735100,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '58e51cf5-80db-4dd1-a9e0-a3b9356d8d46', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Nevşehir', category: ExploreCategory.place, title: 'Kaymaklı Underground City',
    shortDescription: 'Nevşehir için öne çıkan gezi duraklarından biri.',
    description: 'Kaymaklı Underground City, Nevşehir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.465556, longitude: 34.750556,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f9127020-a59a-43bd-a1e4-110956eecd28', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Nevşehir', category: ExploreCategory.place, title: 'Paşabağ',
    shortDescription: 'Nevşehir için öne çıkan gezi duraklarından biri.',
    description: 'Paşabağ, Nevşehir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.629500, longitude: 34.712500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '7e9a69da-a648-49d1-ac2a-4eef0fc56077', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Nevşehir', category: ExploreCategory.place, title: 'Ihlara Valley',
    shortDescription: 'Nevşehir için öne çıkan gezi duraklarından biri.',
    description: 'Ihlara Valley, Nevşehir seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.261111, longitude: 34.292222,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '7a2ace3f-cf8f-49e4-a221-95b1e0723a28', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Nevşehir', category: ExploreCategory.food, title: 'Nevşehir Local Cuisine',
    shortDescription: 'Nevşehir yerel deneyim kataloğu.',
    description: 'Nevşehir için kategori bazlı yerel keşif noktası.',
    latitude: 38.627500, longitude: 34.714000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '8a3cc7f4-1586-4c7b-ad99-97a628b4e4f4', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Nevşehir', category: ExploreCategory.drink, title: 'Nevşehir Traditional Drink',
    shortDescription: 'Nevşehir yerel deneyim kataloğu.',
    description: 'Nevşehir için kategori bazlı yerel keşif noktası.',
    latitude: 38.626000, longitude: 34.709000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'e52c4622-d805-427d-a838-926885f67e54', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Nevşehir', category: ExploreCategory.snack, title: 'Nevşehir Local Snack',
    shortDescription: 'Nevşehir yerel deneyim kataloğu.',
    description: 'Nevşehir için kategori bazlı yerel keşif noktası.',
    latitude: 38.622500, longitude: 34.707500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ade7976c-acc8-4171-af13-7e49fd07c496', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Nevşehir', category: ExploreCategory.culture, title: 'Nevşehir Local Culture',
    shortDescription: 'Nevşehir yerel deneyim kataloğu.',
    description: 'Nevşehir için kategori bazlı yerel keşif noktası.',
    latitude: 38.625500, longitude: 34.714500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '869cd497-f69d-4387-a6ff-0cd73ce952a1', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Nevşehir', category: ExploreCategory.fruit, title: 'Nevşehir Regional Product',
    shortDescription: 'Nevşehir yerel deneyim kataloğu.',
    description: 'Nevşehir için kategori bazlı yerel keşif noktası.',
    latitude: 38.630000, longitude: 34.710500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b1cfefa9-40c9-4722-a538-892c21916c53', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Niğde', category: ExploreCategory.place, title: 'Niğde Castle',
    shortDescription: 'Niğde için öne çıkan gezi duraklarından biri.',
    description: 'Niğde Castle, Niğde seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.962000, longitude: 34.682000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '9868923d-0fbf-4869-a047-18edf85499af', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Niğde', category: ExploreCategory.place, title: 'Gümüşler Monastery',
    shortDescription: 'Niğde için öne çıkan gezi duraklarından biri.',
    description: 'Gümüşler Monastery, Niğde seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.996656, longitude: 34.771210,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '92dc06ce-3061-4873-a31e-8801c830c8cd', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Niğde', category: ExploreCategory.place, title: 'Tyana Aqueduct',
    shortDescription: 'Niğde için öne çıkan gezi duraklarından biri.',
    description: 'Tyana Aqueduct, Niğde seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.848056, longitude: 34.611111,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '725ccfde-6006-4bad-a85c-e553360d3694', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Niğde', category: ExploreCategory.place, title: 'Aladağlar',
    shortDescription: 'Niğde için öne çıkan gezi duraklarından biri.',
    description: 'Aladağlar, Niğde seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.822953, longitude: 35.170875,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '79ba5e02-a8e0-45fd-aa35-ca6d0051ee5a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Niğde', category: ExploreCategory.place, title: 'Andaval Church',
    shortDescription: 'Niğde için öne çıkan gezi duraklarından biri.',
    description: 'Andaval Church, Niğde seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.963500, longitude: 34.677000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4a5ebf84-a2ee-48f2-aef9-8d0de5ec4c3b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Niğde', category: ExploreCategory.food, title: 'Niğde Local Cuisine',
    shortDescription: 'Niğde yerel deneyim kataloğu.',
    description: 'Niğde için kategori bazlı yerel keşif noktası.',
    latitude: 37.970000, longitude: 34.679000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '70bf516c-4c06-4e7f-a516-4784c09f3419', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Niğde', category: ExploreCategory.drink, title: 'Niğde Traditional Drink',
    shortDescription: 'Niğde yerel deneyim kataloğu.',
    description: 'Niğde için kategori bazlı yerel keşif noktası.',
    latitude: 37.967000, longitude: 34.681000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '8baa00f5-f925-4966-a13b-60fcf1a1f51b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Niğde', category: ExploreCategory.snack, title: 'Niğde Local Snack',
    shortDescription: 'Niğde yerel deneyim kataloğu.',
    description: 'Niğde için kategori bazlı yerel keşif noktası.',
    latitude: 37.962500, longitude: 34.684000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '7fea84a1-288b-4175-a49a-0fa597784334', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Niğde', category: ExploreCategory.culture, title: 'Niğde Local Culture',
    shortDescription: 'Niğde yerel deneyim kataloğu.',
    description: 'Niğde için kategori bazlı yerel keşif noktası.',
    latitude: 37.967000, longitude: 34.680500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'a276634b-2599-4cf8-a802-038bb902df8b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Niğde', category: ExploreCategory.fruit, title: 'Niğde Regional Product',
    shortDescription: 'Niğde yerel deneyim kataloğu.',
    description: 'Niğde için kategori bazlı yerel keşif noktası.',
    latitude: 37.962000, longitude: 34.682000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd0113740-93f2-49e5-ab31-3b3e48b38645', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ordu', category: ExploreCategory.place, title: 'Boztepe',
    shortDescription: 'Ordu için öne çıkan gezi duraklarından biri.',
    description: 'Boztepe, Ordu seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.990278, longitude: 37.856667,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: 'b751b70d-8c91-40f7-aa29-c9cd6af14838', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ordu', category: ExploreCategory.place, title: 'Yason Cape',
    shortDescription: 'Ordu için öne çıkan gezi duraklarından biri.',
    description: 'Yason Cape, Ordu seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.133333, longitude: 37.683333,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c05e31c1-5b5d-47e9-abb5-2efbbe32bfd3', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ordu', category: ExploreCategory.place, title: 'Ulugöl',
    shortDescription: 'Ordu için öne çıkan gezi duraklarından biri.',
    description: 'Ulugöl, Ordu seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.980500, longitude: 37.883500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '00a8b585-dc77-4be6-a7f1-c9a5e8b556ff', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ordu', category: ExploreCategory.place, title: 'Kurul Castle',
    shortDescription: 'Ordu için öne çıkan gezi duraklarından biri.',
    description: 'Kurul Castle, Ordu seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.984500, longitude: 37.877000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4971c39d-ba19-4f64-a326-bf2b96f70467', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ordu', category: ExploreCategory.place, title: 'Perşembe Plateau',
    shortDescription: 'Ordu için öne çıkan gezi duraklarından biri.',
    description: 'Perşembe Plateau, Ordu seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.986500, longitude: 37.880500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c476be04-d852-4a66-a95f-8980fd3dd3ae', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ordu', category: ExploreCategory.food, title: 'Ordu Local Cuisine',
    shortDescription: 'Ordu yerel deneyim kataloğu.',
    description: 'Ordu için kategori bazlı yerel keşif noktası.',
    latitude: 40.979500, longitude: 37.880500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '6e6b1046-57fd-4231-ab23-f4e8824248e3', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ordu', category: ExploreCategory.drink, title: 'Ordu Traditional Drink',
    shortDescription: 'Ordu yerel deneyim kataloğu.',
    description: 'Ordu için kategori bazlı yerel keşif noktası.',
    latitude: 40.988500, longitude: 37.877000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '957009da-b9fb-46e1-ad78-f60726746520', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ordu', category: ExploreCategory.snack, title: 'Ordu Local Snack',
    shortDescription: 'Ordu yerel deneyim kataloğu.',
    description: 'Ordu için kategori bazlı yerel keşif noktası.',
    latitude: 40.985500, longitude: 37.880000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'a8237821-d5a0-4302-af69-fbd9f6102c8b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ordu', category: ExploreCategory.culture, title: 'Ordu Local Culture',
    shortDescription: 'Ordu yerel deneyim kataloğu.',
    description: 'Ordu için kategori bazlı yerel keşif noktası.',
    latitude: 40.984000, longitude: 37.878500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '9cb41e8e-2c94-4cb1-a22e-4e0e1b36af13', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Ordu', category: ExploreCategory.fruit, title: 'Ordu Regional Product',
    shortDescription: 'Ordu yerel deneyim kataloğu.',
    description: 'Ordu için kategori bazlı yerel keşif noktası.',
    latitude: 40.987000, longitude: 37.883500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '6ca8e578-3c3c-4ece-ad74-98147ac89c48', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Osmaniye', category: ExploreCategory.place, title: 'Karatepe-Aslantaş',
    shortDescription: 'Osmaniye için öne çıkan gezi duraklarından biri.',
    description: 'Karatepe-Aslantaş, Osmaniye seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.308067, longitude: 36.250306,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: 'a55a0154-6684-4db7-a56b-5d954af942e6', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Osmaniye', category: ExploreCategory.place, title: 'Toprakkale Castle',
    shortDescription: 'Osmaniye için öne çıkan gezi duraklarından biri.',
    description: 'Toprakkale Castle, Osmaniye seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.066944, longitude: 36.146389,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '434f6af3-8249-4e5c-af78-f4b51f0704d6', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Osmaniye', category: ExploreCategory.place, title: 'Kastabala',
    shortDescription: 'Osmaniye için öne çıkan gezi duraklarından biri.',
    description: 'Kastabala, Osmaniye seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.079000, longitude: 36.251000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5cbed803-1ada-419c-a36d-a410568020c5', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Osmaniye', category: ExploreCategory.place, title: 'Haruniye Hot Springs',
    shortDescription: 'Osmaniye için öne çıkan gezi duraklarından biri.',
    description: 'Haruniye Hot Springs, Osmaniye seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.078000, longitude: 36.245000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '3ff3e31a-73fd-4ea8-ae97-c0c6d2eae60b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Osmaniye', category: ExploreCategory.place, title: 'Kırmıtlı Bird Sanctuary',
    shortDescription: 'Osmaniye için öne çıkan gezi duraklarından biri.',
    description: 'Kırmıtlı Bird Sanctuary, Osmaniye seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.076500, longitude: 36.248500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'a285d6e7-4b52-4f72-a132-8fb9363de3ba', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Osmaniye', category: ExploreCategory.food, title: 'Osmaniye Local Cuisine',
    shortDescription: 'Osmaniye yerel deneyim kataloğu.',
    description: 'Osmaniye için kategori bazlı yerel keşif noktası.',
    latitude: 37.075000, longitude: 36.243000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '51e80be1-2ce2-4fc4-a833-5d7c838c5f57', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Osmaniye', category: ExploreCategory.drink, title: 'Osmaniye Traditional Drink',
    shortDescription: 'Osmaniye yerel deneyim kataloğu.',
    description: 'Osmaniye için kategori bazlı yerel keşif noktası.',
    latitude: 37.070000, longitude: 36.252000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'df2428b2-e98d-45fc-a3cf-a5a532493f45', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Osmaniye', category: ExploreCategory.snack, title: 'Osmaniye Local Snack',
    shortDescription: 'Osmaniye yerel deneyim kataloğu.',
    description: 'Osmaniye için kategori bazlı yerel keşif noktası.',
    latitude: 37.072500, longitude: 36.244500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'a887b136-e3f1-4903-aa12-fc6cbbb5804c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Osmaniye', category: ExploreCategory.culture, title: 'Osmaniye Local Culture',
    shortDescription: 'Osmaniye yerel deneyim kataloğu.',
    description: 'Osmaniye için kategori bazlı yerel keşif noktası.',
    latitude: 37.072500, longitude: 36.242000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '3f4b9c1b-7460-4d02-adc6-19889c2d2f68', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Osmaniye', category: ExploreCategory.fruit, title: 'Osmaniye Regional Product',
    shortDescription: 'Osmaniye yerel deneyim kataloğu.',
    description: 'Osmaniye için kategori bazlı yerel keşif noktası.',
    latitude: 37.074500, longitude: 36.246500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f9837e8e-f38d-4f4d-a639-9a921f35b176', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Rize', category: ExploreCategory.place, title: 'Zilkale',
    shortDescription: 'Rize için öne çıkan gezi duraklarından biri.',
    description: 'Zilkale, Rize seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.020500, longitude: 40.521500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: 'e2a22574-0f5d-4e5d-a499-5c04fd14753b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Rize', category: ExploreCategory.place, title: 'Ayder Plateau',
    shortDescription: 'Rize için öne çıkan gezi duraklarından biri.',
    description: 'Ayder Plateau, Rize seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.020000, longitude: 40.527000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'a8e4522f-308e-46e9-a5bf-4053b146e515', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Rize', category: ExploreCategory.place, title: 'Pokut Plateau',
    shortDescription: 'Rize için öne çıkan gezi duraklarından biri.',
    description: 'Pokut Plateau, Rize seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.024500, longitude: 40.526000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '8d497999-2692-44dc-a37d-bb24a6e87659', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Rize', category: ExploreCategory.place, title: 'Rize Castle',
    shortDescription: 'Rize için öne çıkan gezi duraklarından biri.',
    description: 'Rize Castle, Rize seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.023500, longitude: 40.520000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '97305f2e-550e-48f9-ab7d-0fe857937a9c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Rize', category: ExploreCategory.place, title: 'Fırtına Valley',
    shortDescription: 'Rize için öne çıkan gezi duraklarından biri.',
    description: 'Fırtına Valley, Rize seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.021000, longitude: 40.525500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '60a0e7bd-933f-45c7-ab48-f921324dfb4e', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Rize', category: ExploreCategory.food, title: 'Rize Local Cuisine',
    shortDescription: 'Rize yerel deneyim kataloğu.',
    description: 'Rize için kategori bazlı yerel keşif noktası.',
    latitude: 41.018500, longitude: 40.520500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '7cab89f4-d550-4304-a6bb-a5cd2d08d481', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Rize', category: ExploreCategory.drink, title: 'Rize Traditional Drink',
    shortDescription: 'Rize yerel deneyim kataloğu.',
    description: 'Rize için kategori bazlı yerel keşif noktası.',
    latitude: 41.022500, longitude: 40.519500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'fec9dc9e-0746-4791-a4e7-19d11adea9ed', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Rize', category: ExploreCategory.snack, title: 'Rize Local Snack',
    shortDescription: 'Rize yerel deneyim kataloğu.',
    description: 'Rize için kategori bazlı yerel keşif noktası.',
    latitude: 41.021500, longitude: 40.527500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '558a663f-127b-458d-a570-56beec5dd838', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Rize', category: ExploreCategory.culture, title: 'Rize Local Culture',
    shortDescription: 'Rize yerel deneyim kataloğu.',
    description: 'Rize için kategori bazlı yerel keşif noktası.',
    latitude: 41.016000, longitude: 40.523500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '8eee5c53-d91d-432f-a6b5-b564b4975cff', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Rize', category: ExploreCategory.fruit, title: 'Rize Regional Product',
    shortDescription: 'Rize yerel deneyim kataloğu.',
    description: 'Rize için kategori bazlı yerel keşif noktası.',
    latitude: 41.020000, longitude: 40.524500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ebe25a4f-572f-42e1-ab82-083ca34436cd', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sakarya', category: ExploreCategory.place, title: 'Sapanca Lake',
    shortDescription: 'Sakarya için öne çıkan gezi duraklarından biri.',
    description: 'Sapanca Lake, Sakarya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.690556, longitude: 30.270278,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '96050640-8324-44af-a85f-a47fdf359589', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sakarya', category: ExploreCategory.place, title: 'Acarlar Floodplain',
    shortDescription: 'Sakarya için öne çıkan gezi duraklarından biri.',
    description: 'Acarlar Floodplain, Sakarya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.128889, longitude: 30.437222,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '8870cd40-c0c3-4b0d-af89-c2e6c0596ddd', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sakarya', category: ExploreCategory.place, title: 'Taraklı Historic Houses',
    shortDescription: 'Sakarya için öne çıkan gezi duraklarından biri.',
    description: 'Taraklı Historic Houses, Sakarya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.758000, longitude: 30.378000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '58b465d1-9c15-41a3-ac48-06868967bff2', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sakarya', category: ExploreCategory.place, title: 'Justinianus Bridge',
    shortDescription: 'Sakarya için öne çıkan gezi duraklarından biri.',
    description: 'Justinianus Bridge, Sakarya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.737222, longitude: 30.372778,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'fd73341e-581d-4c81-a300-9f0b1e7f96f0', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sakarya', category: ExploreCategory.place, title: 'Maden Deresi',
    shortDescription: 'Sakarya için öne çıkan gezi duraklarından biri.',
    description: 'Maden Deresi, Sakarya seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.754500, longitude: 30.379000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '2bd05734-e676-4ea6-a544-fdc375e321ad', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sakarya', category: ExploreCategory.food, title: 'Sakarya Local Cuisine',
    shortDescription: 'Sakarya yerel deneyim kataloğu.',
    description: 'Sakarya için kategori bazlı yerel keşif noktası.',
    latitude: 40.759500, longitude: 30.373000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c0447e0e-f6c6-4ccb-aa54-86f6baca689d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sakarya', category: ExploreCategory.drink, title: 'Sakarya Traditional Drink',
    shortDescription: 'Sakarya yerel deneyim kataloğu.',
    description: 'Sakarya için kategori bazlı yerel keşif noktası.',
    latitude: 40.752500, longitude: 30.382000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '2614a3d3-b890-42a7-a92b-cd6f715dcdb6', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sakarya', category: ExploreCategory.snack, title: 'Sakarya Local Snack',
    shortDescription: 'Sakarya yerel deneyim kataloğu.',
    description: 'Sakarya için kategori bazlı yerel keşif noktası.',
    latitude: 40.752000, longitude: 30.373500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'af5352cb-a315-4b8f-acf6-b46869efdbd5', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sakarya', category: ExploreCategory.culture, title: 'Sakarya Local Culture',
    shortDescription: 'Sakarya yerel deneyim kataloğu.',
    description: 'Sakarya için kategori bazlı yerel keşif noktası.',
    latitude: 40.761000, longitude: 30.374500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '90ae9a0b-51d0-4a56-a6ad-757c7465ca59', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sakarya', category: ExploreCategory.fruit, title: 'Sakarya Regional Product',
    shortDescription: 'Sakarya yerel deneyim kataloğu.',
    description: 'Sakarya için kategori bazlı yerel keşif noktası.',
    latitude: 40.755000, longitude: 30.375000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '36b93d05-5f5e-413a-a7a3-12676b743229', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Samsun', category: ExploreCategory.place, title: 'Bandırma Ferry Museum',
    shortDescription: 'Samsun için öne çıkan gezi duraklarından biri.',
    description: 'Bandırma Ferry Museum, Samsun seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.286500, longitude: 36.327000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '874f8145-fb4e-4760-a662-beafe1d460c7', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Samsun', category: ExploreCategory.place, title: 'Amisos Hill',
    shortDescription: 'Samsun için öne çıkan gezi duraklarından biri.',
    description: 'Amisos Hill, Samsun seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.290500, longitude: 36.332500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '670238d9-bbfc-4157-aaec-cc868513163b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Samsun', category: ExploreCategory.place, title: 'Onur Monument',
    shortDescription: 'Samsun için öne çıkan gezi duraklarından biri.',
    description: 'Onur Monument, Samsun seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.287500, longitude: 36.336000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c1ba9dbb-7820-4695-ab15-1c76c2f95762', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Samsun', category: ExploreCategory.place, title: 'Kızılırmak Delta',
    shortDescription: 'Samsun için öne çıkan gezi duraklarından biri.',
    description: 'Kızılırmak Delta, Samsun seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.734444, longitude: 35.956389,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '2171152c-9a6b-4768-a9cf-cc4ef5e6cb6f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Samsun', category: ExploreCategory.place, title: 'Tekkeköy Caves',
    shortDescription: 'Samsun için öne çıkan gezi duraklarından biri.',
    description: 'Tekkeköy Caves, Samsun seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.287000, longitude: 36.335000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '2e3d46dc-7a07-445e-aa5f-ea0bc49834be', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Samsun', category: ExploreCategory.food, title: 'Samsun Local Cuisine',
    shortDescription: 'Samsun yerel deneyim kataloğu.',
    description: 'Samsun için kategori bazlı yerel keşif noktası.',
    latitude: 41.283500, longitude: 36.332500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '87ca2457-39d1-458b-ad2a-eacf93f28382', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Samsun', category: ExploreCategory.drink, title: 'Samsun Traditional Drink',
    shortDescription: 'Samsun yerel deneyim kataloğu.',
    description: 'Samsun için kategori bazlı yerel keşif noktası.',
    latitude: 41.283500, longitude: 36.326500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'bdfbc862-4e72-4dca-a5e7-48549867dbc2', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Samsun', category: ExploreCategory.snack, title: 'Samsun Local Snack',
    shortDescription: 'Samsun yerel deneyim kataloğu.',
    description: 'Samsun için kategori bazlı yerel keşif noktası.',
    latitude: 41.283500, longitude: 36.330000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '053b35d4-a215-4823-aedb-d513f8fb4b8b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Samsun', category: ExploreCategory.culture, title: 'Samsun Local Culture',
    shortDescription: 'Samsun yerel deneyim kataloğu.',
    description: 'Samsun için kategori bazlı yerel keşif noktası.',
    latitude: 41.289000, longitude: 36.327500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '70528455-2f5a-4cb5-af3d-d8561cb98ebe', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Samsun', category: ExploreCategory.fruit, title: 'Samsun Regional Product',
    shortDescription: 'Samsun yerel deneyim kataloğu.',
    description: 'Samsun için kategori bazlı yerel keşif noktası.',
    latitude: 41.287500, longitude: 36.331000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f3360d70-52e1-46c9-adf3-9fcce39c6d9b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Siirt', category: ExploreCategory.place, title: 'Tillo',
    shortDescription: 'Siirt için öne çıkan gezi duraklarından biri.',
    description: 'Tillo, Siirt seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.930000, longitude: 41.943000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '3d6813a4-6f2d-415c-a78e-be63fa2e8f4a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Siirt', category: ExploreCategory.place, title: 'Veysel Karani Tomb',
    shortDescription: 'Siirt için öne çıkan gezi duraklarından biri.',
    description: 'Veysel Karani Tomb, Siirt seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.929000, longitude: 41.943000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '323d7086-172a-4bcf-a677-83a76dd68a86', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Siirt', category: ExploreCategory.place, title: 'Botan Valley',
    shortDescription: 'Siirt için öne çıkan gezi duraklarından biri.',
    description: 'Botan Valley, Siirt seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.897667, longitude: 41.952639,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '8b3ec887-8ae7-4d3e-a6fe-2f9a20eed794', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Siirt', category: ExploreCategory.place, title: 'Delikli Taş',
    shortDescription: 'Siirt için öne çıkan gezi duraklarından biri.',
    description: 'Delikli Taş, Siirt seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.926000, longitude: 41.941000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f8a5deed-ade9-455f-a881-888fee46fd3d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Siirt', category: ExploreCategory.place, title: 'Siirt Ulu Mosque',
    shortDescription: 'Siirt için öne çıkan gezi duraklarından biri.',
    description: 'Siirt Ulu Mosque, Siirt seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.931500, longitude: 41.941000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '283437a8-b368-4f24-a7d5-4a767db22e30', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Siirt', category: ExploreCategory.food, title: 'Siirt Local Cuisine',
    shortDescription: 'Siirt yerel deneyim kataloğu.',
    description: 'Siirt için kategori bazlı yerel keşif noktası.',
    latitude: 37.926000, longitude: 41.944000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '1023e65a-e130-4465-acd1-39d80318af92', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Siirt', category: ExploreCategory.drink, title: 'Siirt Traditional Drink',
    shortDescription: 'Siirt yerel deneyim kataloğu.',
    description: 'Siirt için kategori bazlı yerel keşif noktası.',
    latitude: 37.923000, longitude: 41.941000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '0f2d22dd-a1a7-4c0f-aa77-f275b689bca7', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Siirt', category: ExploreCategory.snack, title: 'Siirt Local Snack',
    shortDescription: 'Siirt yerel deneyim kataloğu.',
    description: 'Siirt için kategori bazlı yerel keşif noktası.',
    latitude: 37.925500, longitude: 41.937500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '88808a15-211c-4f19-ac5d-f5836f7d6a3b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Siirt', category: ExploreCategory.culture, title: 'Siirt Local Culture',
    shortDescription: 'Siirt yerel deneyim kataloğu.',
    description: 'Siirt için kategori bazlı yerel keşif noktası.',
    latitude: 37.930500, longitude: 41.947000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c6a01dd2-e033-4bd0-afeb-c92fbe86c918', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Siirt', category: ExploreCategory.fruit, title: 'Siirt Regional Product',
    shortDescription: 'Siirt yerel deneyim kataloğu.',
    description: 'Siirt için kategori bazlı yerel keşif noktası.',
    latitude: 37.932000, longitude: 41.939000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '6781c379-be96-4521-a058-624537d34c78', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sinop', category: ExploreCategory.place, title: 'Sinop Historic Prison',
    shortDescription: 'Sinop için öne çıkan gezi duraklarından biri.',
    description: 'Sinop Historic Prison, Sinop seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 42.022000, longitude: 35.154000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '7d3f794b-16a2-49e7-ac6f-9996e205ed48', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sinop', category: ExploreCategory.place, title: 'Hamsilos',
    shortDescription: 'Sinop için öne çıkan gezi duraklarından biri.',
    description: 'Hamsilos, Sinop seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 42.026000, longitude: 35.157000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '9f9855a4-9ccb-4254-a382-116d8de40176', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sinop', category: ExploreCategory.place, title: 'İnceburun',
    shortDescription: 'Sinop için öne çıkan gezi duraklarından biri.',
    description: 'İnceburun, Sinop seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 42.096944, longitude: 34.945000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'caa89ae2-03fe-46e2-a9df-20ad1bd4faec', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sinop', category: ExploreCategory.place, title: 'Balatlar Church',
    shortDescription: 'Sinop için öne çıkan gezi duraklarından biri.',
    description: 'Balatlar Church, Sinop seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 42.026100, longitude: 35.157200,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b382405c-5a63-4bc7-a728-67985850db05', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sinop', category: ExploreCategory.place, title: 'Sinop Castle',
    shortDescription: 'Sinop için öne çıkan gezi duraklarından biri.',
    description: 'Sinop Castle, Sinop seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 42.022500, longitude: 35.149500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ec13a5e5-674b-46c9-a06a-05ed9a43052b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sinop', category: ExploreCategory.food, title: 'Sinop Local Cuisine',
    shortDescription: 'Sinop yerel deneyim kataloğu.',
    description: 'Sinop için kategori bazlı yerel keşif noktası.',
    latitude: 42.030000, longitude: 35.148500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '7952c2cd-2ba5-4132-a236-c40e7b5d58ee', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sinop', category: ExploreCategory.drink, title: 'Sinop Traditional Drink',
    shortDescription: 'Sinop yerel deneyim kataloğu.',
    description: 'Sinop için kategori bazlı yerel keşif noktası.',
    latitude: 42.028000, longitude: 35.157500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'a4a8ed73-487f-432c-ad74-efa3aae86f8d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sinop', category: ExploreCategory.snack, title: 'Sinop Local Snack',
    shortDescription: 'Sinop yerel deneyim kataloğu.',
    description: 'Sinop için kategori bazlı yerel keşif noktası.',
    latitude: 42.030000, longitude: 35.155000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b482ea43-b548-4a18-a8d6-dcde466422cb', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sinop', category: ExploreCategory.culture, title: 'Sinop Local Culture',
    shortDescription: 'Sinop yerel deneyim kataloğu.',
    description: 'Sinop için kategori bazlı yerel keşif noktası.',
    latitude: 42.021500, longitude: 35.148000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '3ec0cf08-6c33-454a-a0d8-1b117d3721ab', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sinop', category: ExploreCategory.fruit, title: 'Sinop Regional Product',
    shortDescription: 'Sinop yerel deneyim kataloğu.',
    description: 'Sinop için kategori bazlı yerel keşif noktası.',
    latitude: 42.026000, longitude: 35.155000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '347bc1e0-833c-4b7c-a07b-1cb3c934d77b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sivas', category: ExploreCategory.place, title: 'Divriği Great Mosque',
    shortDescription: 'Sivas için öne çıkan gezi duraklarından biri.',
    description: 'Divriği Great Mosque, Sivas seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.371271, longitude: 38.121826,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '82c0a7f8-9191-445d-aaaf-877604cd20fe', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sivas', category: ExploreCategory.place, title: 'Gök Madrasa',
    shortDescription: 'Sivas için öne çıkan gezi duraklarından biri.',
    description: 'Gök Madrasa, Sivas seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.744240, longitude: 37.016660,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '7390b2a8-7bdc-49ee-a520-6d933763258a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sivas', category: ExploreCategory.place, title: 'Buruciye Madrasa',
    shortDescription: 'Sivas için öne çıkan gezi duraklarından biri.',
    description: 'Buruciye Madrasa, Sivas seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.749083, longitude: 37.015361,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '416d7f38-6f7e-4bd7-a906-651c304fd658', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sivas', category: ExploreCategory.place, title: 'Çifte Minareli Madrasa',
    shortDescription: 'Sivas için öne çıkan gezi duraklarından biri.',
    description: 'Çifte Minareli Madrasa, Sivas seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.748333, longitude: 37.014083,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'da6e3f79-96c3-4878-afb7-76a929aaf984', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sivas', category: ExploreCategory.place, title: 'Atatürk Congress Museum',
    shortDescription: 'Sivas için öne çıkan gezi duraklarından biri.',
    description: 'Atatürk Congress Museum, Sivas seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.749722, longitude: 37.013889,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ae7f35f1-651a-4249-a07c-2b35e3a963ff', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sivas', category: ExploreCategory.food, title: 'Sivas Local Cuisine',
    shortDescription: 'Sivas yerel deneyim kataloğu.',
    description: 'Sivas için kategori bazlı yerel keşif noktası.',
    latitude: 39.744500, longitude: 37.019500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'dd73d4d6-ab75-4c9a-a843-a4dd187e6e72', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sivas', category: ExploreCategory.drink, title: 'Sivas Traditional Drink',
    shortDescription: 'Sivas yerel deneyim kataloğu.',
    description: 'Sivas için kategori bazlı yerel keşif noktası.',
    latitude: 39.744500, longitude: 37.017500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'af5ea8fa-ad71-4ec2-a183-dffe19a0ed1d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sivas', category: ExploreCategory.snack, title: 'Sivas Local Snack',
    shortDescription: 'Sivas yerel deneyim kataloğu.',
    description: 'Sivas için kategori bazlı yerel keşif noktası.',
    latitude: 39.752000, longitude: 37.010000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '686d974f-5265-420b-a490-931616dbfabf', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sivas', category: ExploreCategory.culture, title: 'Sivas Local Culture',
    shortDescription: 'Sivas yerel deneyim kataloğu.',
    description: 'Sivas için kategori bazlı yerel keşif noktası.',
    latitude: 39.744000, longitude: 37.012500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c469ab44-8e7f-42ec-af28-15d4e4d1dd74', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Sivas', category: ExploreCategory.fruit, title: 'Sivas Regional Product',
    shortDescription: 'Sivas yerel deneyim kataloğu.',
    description: 'Sivas için kategori bazlı yerel keşif noktası.',
    latitude: 39.751000, longitude: 37.020000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c302acc4-a7f2-40c4-ab8f-567ba902cc9f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Şanlıurfa', category: ExploreCategory.place, title: 'Göbeklitepe',
    shortDescription: 'Şanlıurfa için öne çıkan gezi duraklarından biri.',
    description: 'Göbeklitepe, Şanlıurfa seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.222917, longitude: 38.922444,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: 'd88e0182-4e6c-4769-aa18-d505b933e3b8', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Şanlıurfa', category: ExploreCategory.place, title: 'Balıklıgöl',
    shortDescription: 'Şanlıurfa için öne çıkan gezi duraklarından biri.',
    description: 'Balıklıgöl, Şanlıurfa seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.147670, longitude: 38.784490,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '378736bb-0c1a-42a1-a076-4bf8f864fcd4', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Şanlıurfa', category: ExploreCategory.place, title: 'Şanlıurfa Archaeology Museum',
    shortDescription: 'Şanlıurfa için öne çıkan gezi duraklarından biri.',
    description: 'Şanlıurfa Archaeology Museum, Şanlıurfa seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.153611, longitude: 38.781667,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '8bba5ec6-2f0c-4330-a6e4-a6b935ce25f7', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Şanlıurfa', category: ExploreCategory.place, title: 'Harran',
    shortDescription: 'Şanlıurfa için öne çıkan gezi duraklarından biri.',
    description: 'Harran, Şanlıurfa seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 36.870833, longitude: 39.025000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4588720d-b63e-4ba6-a108-8ff0d6c7ef5c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Şanlıurfa', category: ExploreCategory.place, title: 'Halfeti',
    shortDescription: 'Şanlıurfa için öne çıkan gezi duraklarından biri.',
    description: 'Halfeti, Şanlıurfa seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.228900, longitude: 37.945700,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '1fc2b48f-62e2-48a1-ae7c-7617bc34ba1b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Şanlıurfa', category: ExploreCategory.food, title: 'Şanlıurfa Local Cuisine',
    shortDescription: 'Şanlıurfa yerel deneyim kataloğu.',
    description: 'Şanlıurfa için kategori bazlı yerel keşif noktası.',
    latitude: 37.166000, longitude: 38.790500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'dd79e94d-0ee2-4223-a370-f099db45dfde', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Şanlıurfa', category: ExploreCategory.drink, title: 'Şanlıurfa Traditional Drink',
    shortDescription: 'Şanlıurfa yerel deneyim kataloğu.',
    description: 'Şanlıurfa için kategori bazlı yerel keşif noktası.',
    latitude: 37.163500, longitude: 38.799000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '9b000669-fa6a-48fc-af95-4b5e7441bce7', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Şanlıurfa', category: ExploreCategory.snack, title: 'Şanlıurfa Local Snack',
    shortDescription: 'Şanlıurfa yerel deneyim kataloğu.',
    description: 'Şanlıurfa için kategori bazlı yerel keşif noktası.',
    latitude: 37.171500, longitude: 38.799500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '023cc839-5344-421c-a16f-3822593c92d1', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Şanlıurfa', category: ExploreCategory.culture, title: 'Şanlıurfa Local Culture',
    shortDescription: 'Şanlıurfa yerel deneyim kataloğu.',
    description: 'Şanlıurfa için kategori bazlı yerel keşif noktası.',
    latitude: 37.171000, longitude: 38.799500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '8933b095-054a-4383-a511-c7b34f19286e', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Şanlıurfa', category: ExploreCategory.fruit, title: 'Şanlıurfa Regional Product',
    shortDescription: 'Şanlıurfa yerel deneyim kataloğu.',
    description: 'Şanlıurfa için kategori bazlı yerel keşif noktası.',
    latitude: 37.171500, longitude: 38.799000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'bfd2a296-9fd4-493a-a04b-570ccb6ee313', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Şırnak', category: ExploreCategory.place, title: 'Cudi Mountain',
    shortDescription: 'Şırnak için öne çıkan gezi duraklarından biri.',
    description: 'Cudi Mountain, Şırnak seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.523000, longitude: 42.461500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '89777c0f-b660-414b-a42f-b124ccdd0d1f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Şırnak', category: ExploreCategory.place, title: 'Kasrik Pass',
    shortDescription: 'Şırnak için öne çıkan gezi duraklarından biri.',
    description: 'Kasrik Pass, Şırnak seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.515500, longitude: 42.465000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '0adb2baf-3566-4943-a470-20d4d936da6f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Şırnak', category: ExploreCategory.place, title: 'Finik Ruins',
    shortDescription: 'Şırnak için öne çıkan gezi duraklarından biri.',
    description: 'Finik Ruins, Şırnak seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.416667, longitude: 42.083333,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'e6945d54-2ed7-4cf3-a5f8-e3acd8a490fa', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Şırnak', category: ExploreCategory.place, title: 'Red Madrasa',
    shortDescription: 'Şırnak için öne çıkan gezi duraklarından biri.',
    description: 'Red Madrasa, Şırnak seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.520000, longitude: 42.461500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '66453114-dca6-4cbc-a3a6-13e6f29abeb0', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Şırnak', category: ExploreCategory.place, title: 'Mem u Zin Tomb',
    shortDescription: 'Şırnak için öne çıkan gezi duraklarından biri.',
    description: 'Mem u Zin Tomb, Şırnak seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 37.518500, longitude: 42.459000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b83352b4-6331-4c44-a0c0-ec72ac44c029', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Şırnak', category: ExploreCategory.food, title: 'Şırnak Local Cuisine',
    shortDescription: 'Şırnak yerel deneyim kataloğu.',
    description: 'Şırnak için kategori bazlı yerel keşif noktası.',
    latitude: 37.521000, longitude: 42.458000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'df4ede22-8c8b-417e-afd7-26589c30d3df', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Şırnak', category: ExploreCategory.drink, title: 'Şırnak Traditional Drink',
    shortDescription: 'Şırnak yerel deneyim kataloğu.',
    description: 'Şırnak için kategori bazlı yerel keşif noktası.',
    latitude: 37.515500, longitude: 42.459500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'a92f7616-bab6-481a-abcb-46126ca4aaf2', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Şırnak', category: ExploreCategory.snack, title: 'Şırnak Local Snack',
    shortDescription: 'Şırnak yerel deneyim kataloğu.',
    description: 'Şırnak için kategori bazlı yerel keşif noktası.',
    latitude: 37.515500, longitude: 42.463000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'a5456a38-5b85-4d3b-a009-4c3bced3512a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Şırnak', category: ExploreCategory.culture, title: 'Şırnak Local Culture',
    shortDescription: 'Şırnak yerel deneyim kataloğu.',
    description: 'Şırnak için kategori bazlı yerel keşif noktası.',
    latitude: 37.516000, longitude: 42.465500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'e9e8b5d9-d471-43eb-a8e0-4123c9dcc49f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Şırnak', category: ExploreCategory.fruit, title: 'Şırnak Regional Product',
    shortDescription: 'Şırnak yerel deneyim kataloğu.',
    description: 'Şırnak için kategori bazlı yerel keşif noktası.',
    latitude: 37.518000, longitude: 42.465000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'cd55d88b-43bb-4654-a3d1-d2b6050eac77', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tekirdağ', category: ExploreCategory.place, title: 'Rakoczi Museum',
    shortDescription: 'Tekirdağ için öne çıkan gezi duraklarından biri.',
    description: 'Rakoczi Museum, Tekirdağ seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.975500, longitude: 27.510000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: 'dc1c9d3f-2c3a-40e5-a025-f97629041845', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tekirdağ', category: ExploreCategory.place, title: 'Tekirdağ Archaeology Museum',
    shortDescription: 'Tekirdağ için öne çıkan gezi duraklarından biri.',
    description: 'Tekirdağ Archaeology Museum, Tekirdağ seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.977000, longitude: 27.509500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '7ba562b2-9bdc-4c8d-a291-37195c94a71b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tekirdağ', category: ExploreCategory.place, title: 'Uçmakdere',
    shortDescription: 'Tekirdağ için öne çıkan gezi duraklarından biri.',
    description: 'Uçmakdere, Tekirdağ seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.983000, longitude: 27.514500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c92d5235-6bb8-4e50-a4dc-2530f133980d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tekirdağ', category: ExploreCategory.place, title: 'Hora Lighthouse',
    shortDescription: 'Tekirdağ için öne çıkan gezi duraklarından biri.',
    description: 'Hora Lighthouse, Tekirdağ seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.978500, longitude: 27.508000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5b920d5e-b4bf-4c01-ab27-11a9cef8c0a0', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tekirdağ', category: ExploreCategory.place, title: 'Perinthos Ancient City',
    shortDescription: 'Tekirdağ için öne çıkan gezi duraklarından biri.',
    description: 'Perinthos Ancient City, Tekirdağ seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.980000, longitude: 27.507500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'bc87bd66-f41f-48a4-a8d9-afe773ac3673', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tekirdağ', category: ExploreCategory.food, title: 'Tekirdağ Local Cuisine',
    shortDescription: 'Tekirdağ yerel deneyim kataloğu.',
    description: 'Tekirdağ için kategori bazlı yerel keşif noktası.',
    latitude: 40.974000, longitude: 27.510000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '15504152-b8dc-435c-a1a6-173b008f1fcb', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tekirdağ', category: ExploreCategory.drink, title: 'Tekirdağ Traditional Drink',
    shortDescription: 'Tekirdağ yerel deneyim kataloğu.',
    description: 'Tekirdağ için kategori bazlı yerel keşif noktası.',
    latitude: 40.977500, longitude: 27.506000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4f104b6b-35b7-4d2f-acf8-742fb9466cba', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tekirdağ', category: ExploreCategory.snack, title: 'Tekirdağ Local Snack',
    shortDescription: 'Tekirdağ yerel deneyim kataloğu.',
    description: 'Tekirdağ için kategori bazlı yerel keşif noktası.',
    latitude: 40.977500, longitude: 27.511500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '413656f3-8b8a-4e53-a0e1-69bc93c17a5b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tekirdağ', category: ExploreCategory.culture, title: 'Tekirdağ Local Culture',
    shortDescription: 'Tekirdağ yerel deneyim kataloğu.',
    description: 'Tekirdağ için kategori bazlı yerel keşif noktası.',
    latitude: 40.977500, longitude: 27.508500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '3fb03390-f593-43a1-a937-27a3b515c996', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tekirdağ', category: ExploreCategory.fruit, title: 'Tekirdağ Regional Product',
    shortDescription: 'Tekirdağ yerel deneyim kataloğu.',
    description: 'Tekirdağ için kategori bazlı yerel keşif noktası.',
    latitude: 40.980000, longitude: 27.510500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c70c991a-e5a9-4e80-a1b2-f4f4c0f41915', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tokat', category: ExploreCategory.place, title: 'Tokat Castle',
    shortDescription: 'Tokat için öne çıkan gezi duraklarından biri.',
    description: 'Tokat Castle, Tokat seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.317500, longitude: 36.548100,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '09053701-bf86-4037-a90a-6f36e38ef3c3', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tokat', category: ExploreCategory.place, title: 'Ballıca Cave',
    shortDescription: 'Tokat için öne çıkan gezi duraklarından biri.',
    description: 'Ballıca Cave, Tokat seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.227222, longitude: 36.301389,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'a3c2a93f-8107-4438-a61d-e93d76edca76', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tokat', category: ExploreCategory.place, title: 'Gök Madrasa',
    shortDescription: 'Tokat için öne çıkan gezi duraklarından biri.',
    description: 'Gök Madrasa, Tokat seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.185000, longitude: 36.331500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f319fcb0-cc41-4414-a80a-f6b9361b8911', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tokat', category: ExploreCategory.place, title: 'Taşhan',
    shortDescription: 'Tokat için öne çıkan gezi duraklarından biri.',
    description: 'Taşhan, Tokat seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.317778, longitude: 36.551667,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'aa7f8add-5754-4587-a6a3-32ad3a824fc1', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tokat', category: ExploreCategory.place, title: 'Sulusaray Sebastopolis',
    shortDescription: 'Tokat için öne çıkan gezi duraklarından biri.',
    description: 'Sulusaray Sebastopolis, Tokat seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.000000, longitude: 36.100000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'fa15b2dc-e250-41e3-a5b3-fa87dc34db65', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tokat', category: ExploreCategory.food, title: 'Tokat Local Cuisine',
    shortDescription: 'Tokat yerel deneyim kataloğu.',
    description: 'Tokat için kategori bazlı yerel keşif noktası.',
    latitude: 40.312000, longitude: 36.551500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '11510781-8b1f-469d-a2f3-65ac1f74851b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tokat', category: ExploreCategory.drink, title: 'Tokat Traditional Drink',
    shortDescription: 'Tokat yerel deneyim kataloğu.',
    description: 'Tokat için kategori bazlı yerel keşif noktası.',
    latitude: 40.313000, longitude: 36.549500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '1b005435-6756-44bd-a79f-5c75c0733963', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tokat', category: ExploreCategory.snack, title: 'Tokat Local Snack',
    shortDescription: 'Tokat yerel deneyim kataloğu.',
    description: 'Tokat için kategori bazlı yerel keşif noktası.',
    latitude: 40.316000, longitude: 36.551500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '27d48cae-af71-43d0-a836-0d95485ac390', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tokat', category: ExploreCategory.culture, title: 'Tokat Local Culture',
    shortDescription: 'Tokat yerel deneyim kataloğu.',
    description: 'Tokat için kategori bazlı yerel keşif noktası.',
    latitude: 40.319000, longitude: 36.552000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '0b645e5d-fafa-43ed-a59d-734130554d74', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tokat', category: ExploreCategory.fruit, title: 'Tokat Regional Product',
    shortDescription: 'Tokat yerel deneyim kataloğu.',
    description: 'Tokat için kategori bazlı yerel keşif noktası.',
    latitude: 40.315500, longitude: 36.551000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '6ad4dcda-c851-4fba-adb9-cf2cd4dca63b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Trabzon', category: ExploreCategory.place, title: 'Sümela Monastery',
    shortDescription: 'Trabzon için öne çıkan gezi duraklarından biri.',
    description: 'Sümela Monastery, Trabzon seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.690000, longitude: 39.658333,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '57f3f1b9-acb6-4adf-a0e0-a71647d91fcc', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Trabzon', category: ExploreCategory.place, title: 'Hagia Sophia Trabzon',
    shortDescription: 'Trabzon için öne çıkan gezi duraklarından biri.',
    description: 'Hagia Sophia Trabzon, Trabzon seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.003333, longitude: 39.696111,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '82d5fb1e-1a3b-4d10-a125-6bce6353c027', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Trabzon', category: ExploreCategory.place, title: 'Atatürk Mansion',
    shortDescription: 'Trabzon için öne çıkan gezi duraklarından biri.',
    description: 'Atatürk Mansion, Trabzon seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.007500, longitude: 39.720000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'fbd2c73f-5bb6-447d-a0c1-41805204450c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Trabzon', category: ExploreCategory.place, title: 'Uzungöl',
    shortDescription: 'Trabzon için öne çıkan gezi duraklarından biri.',
    description: 'Uzungöl, Trabzon seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.005000, longitude: 39.713000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '7bb99d65-2405-446f-a89d-7abc6455fa0b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Trabzon', category: ExploreCategory.place, title: 'Boztepe',
    shortDescription: 'Trabzon için öne çıkan gezi duraklarından biri.',
    description: 'Boztepe, Trabzon seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.005500, longitude: 39.713500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '9ea1a5a9-a427-4546-ad95-a14d3c4a5025', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Trabzon', category: ExploreCategory.food, title: 'Trabzon Local Cuisine',
    shortDescription: 'Trabzon yerel deneyim kataloğu.',
    description: 'Trabzon için kategori bazlı yerel keşif noktası.',
    latitude: 40.999000, longitude: 39.717500,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '82975cec-e0fe-46cc-a8f8-6df4aacbda21', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Trabzon', category: ExploreCategory.drink, title: 'Trabzon Traditional Drink',
    shortDescription: 'Trabzon yerel deneyim kataloğu.',
    description: 'Trabzon için kategori bazlı yerel keşif noktası.',
    latitude: 41.000500, longitude: 39.720500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'b807d350-d727-44b6-a7e1-1a3179592b80', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Trabzon', category: ExploreCategory.snack, title: 'Trabzon Local Snack',
    shortDescription: 'Trabzon yerel deneyim kataloğu.',
    description: 'Trabzon için kategori bazlı yerel keşif noktası.',
    latitude: 41.003500, longitude: 39.722000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '83794b3e-9632-41da-ae1b-46edb35571f9', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Trabzon', category: ExploreCategory.culture, title: 'Trabzon Local Culture',
    shortDescription: 'Trabzon yerel deneyim kataloğu.',
    description: 'Trabzon için kategori bazlı yerel keşif noktası.',
    latitude: 41.000500, longitude: 39.718500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'cf7e2909-00f8-4031-a7ab-a283e29d4c92', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Trabzon', category: ExploreCategory.fruit, title: 'Trabzon Regional Product',
    shortDescription: 'Trabzon yerel deneyim kataloğu.',
    description: 'Trabzon için kategori bazlı yerel keşif noktası.',
    latitude: 41.007000, longitude: 39.715500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f3a36051-b2c1-4cda-a65d-ba634c48676e', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tunceli', category: ExploreCategory.place, title: 'Munzur Valley',
    shortDescription: 'Tunceli için öne çıkan gezi duraklarından biri.',
    description: 'Munzur Valley, Tunceli seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.276944, longitude: 39.292500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '57e407ae-26d1-47d2-a241-b09cfed4465f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tunceli', category: ExploreCategory.place, title: 'Pertek Castle',
    shortDescription: 'Tunceli için öne çıkan gezi duraklarından biri.',
    description: 'Pertek Castle, Tunceli seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.844000, longitude: 39.271000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5cdec041-090a-4896-ac29-0f1af68f41e3', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tunceli', category: ExploreCategory.place, title: 'Ovacık',
    shortDescription: 'Tunceli için öne çıkan gezi duraklarından biri.',
    description: 'Ovacık, Tunceli seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.366667, longitude: 39.216667,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4831edc6-7bc3-41e7-ade7-8c20371dfab8', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tunceli', category: ExploreCategory.place, title: 'Düzgün Baba',
    shortDescription: 'Tunceli için öne çıkan gezi duraklarından biri.',
    description: 'Düzgün Baba, Tunceli seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.108000, longitude: 39.552500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd96f1b4d-5942-40dd-a240-77285ffc9b87', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tunceli', category: ExploreCategory.place, title: 'Pülümür Valley',
    shortDescription: 'Tunceli için öne çıkan gezi duraklarından biri.',
    description: 'Pülümür Valley, Tunceli seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.105500, longitude: 39.552500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '05b7b93b-dbee-4eb5-a3d6-59ad9783e6a4', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tunceli', category: ExploreCategory.food, title: 'Tunceli Local Cuisine',
    shortDescription: 'Tunceli yerel deneyim kataloğu.',
    description: 'Tunceli için kategori bazlı yerel keşif noktası.',
    latitude: 39.107000, longitude: 39.551000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'ceece279-93de-44d7-aa5e-599520faed16', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tunceli', category: ExploreCategory.drink, title: 'Tunceli Traditional Drink',
    shortDescription: 'Tunceli yerel deneyim kataloğu.',
    description: 'Tunceli için kategori bazlı yerel keşif noktası.',
    latitude: 39.111500, longitude: 39.553000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '1fbbf4e0-4f5b-4f39-a32a-a183f1d0a212', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tunceli', category: ExploreCategory.snack, title: 'Tunceli Local Snack',
    shortDescription: 'Tunceli yerel deneyim kataloğu.',
    description: 'Tunceli için kategori bazlı yerel keşif noktası.',
    latitude: 39.112000, longitude: 39.552500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '8d871be4-7c00-46b1-a8ec-43fe3c98773b', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tunceli', category: ExploreCategory.culture, title: 'Tunceli Local Culture',
    shortDescription: 'Tunceli yerel deneyim kataloğu.',
    description: 'Tunceli için kategori bazlı yerel keşif noktası.',
    latitude: 39.104500, longitude: 39.545000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'eabd0398-b20b-4a8b-a109-7ea687bc9ccc', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Tunceli', category: ExploreCategory.fruit, title: 'Tunceli Regional Product',
    shortDescription: 'Tunceli yerel deneyim kataloğu.',
    description: 'Tunceli için kategori bazlı yerel keşif noktası.',
    latitude: 39.104000, longitude: 39.544000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '64232570-b697-4168-ab46-400fa41ad810', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Uşak', category: ExploreCategory.place, title: 'Ulubey Canyon',
    shortDescription: 'Uşak için öne çıkan gezi duraklarından biri.',
    description: 'Ulubey Canyon, Uşak seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.416667, longitude: 29.283333,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '8f75b9f3-27cc-43fc-abbd-c5f908a8bc59', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Uşak', category: ExploreCategory.place, title: 'Blaundus',
    shortDescription: 'Uşak için öne çıkan gezi duraklarından biri.',
    description: 'Blaundus, Uşak seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.356944, longitude: 29.208889,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '94ec8251-d6c2-4a1b-aa7b-c3f8863b101a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Uşak', category: ExploreCategory.place, title: 'Uşak Archaeology Museum',
    shortDescription: 'Uşak için öne çıkan gezi duraklarından biri.',
    description: 'Uşak Archaeology Museum, Uşak seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.676500, longitude: 29.404500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5c55ca78-c629-46c7-a339-5d1e284b1b88', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Uşak', category: ExploreCategory.place, title: 'Clandras Bridge',
    shortDescription: 'Uşak için öne çıkan gezi duraklarından biri.',
    description: 'Clandras Bridge, Uşak seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.670500, longitude: 29.408500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '3ef69fd5-5a0c-458c-a828-7999c15cf3cd', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Uşak', category: ExploreCategory.place, title: 'Taşyaran Valley',
    shortDescription: 'Uşak için öne çıkan gezi duraklarından biri.',
    description: 'Taşyaran Valley, Uşak seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.678000, longitude: 29.409000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '90ebd49d-7d99-4f4b-a6fd-fa3ff8981215', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Uşak', category: ExploreCategory.food, title: 'Uşak Local Cuisine',
    shortDescription: 'Uşak yerel deneyim kataloğu.',
    description: 'Uşak için kategori bazlı yerel keşif noktası.',
    latitude: 38.670500, longitude: 29.410000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '7334daf1-b7ac-494e-ac85-e2233a290c53', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Uşak', category: ExploreCategory.drink, title: 'Uşak Traditional Drink',
    shortDescription: 'Uşak yerel deneyim kataloğu.',
    description: 'Uşak için kategori bazlı yerel keşif noktası.',
    latitude: 38.676000, longitude: 29.407000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '15b40efb-b835-4279-a884-2cab9189ee0c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Uşak', category: ExploreCategory.snack, title: 'Uşak Local Snack',
    shortDescription: 'Uşak yerel deneyim kataloğu.',
    description: 'Uşak için kategori bazlı yerel keşif noktası.',
    latitude: 38.674500, longitude: 29.402500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4ea12193-a44c-4071-a434-15f92988102f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Uşak', category: ExploreCategory.culture, title: 'Uşak Local Culture',
    shortDescription: 'Uşak yerel deneyim kataloğu.',
    description: 'Uşak için kategori bazlı yerel keşif noktası.',
    latitude: 38.673000, longitude: 29.407000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '7c76d5e4-9a19-436a-af3a-ad998a6efa44', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Uşak', category: ExploreCategory.fruit, title: 'Uşak Regional Product',
    shortDescription: 'Uşak yerel deneyim kataloğu.',
    description: 'Uşak için kategori bazlı yerel keşif noktası.',
    latitude: 38.677000, longitude: 29.404500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '131c965f-f06b-45f9-a6a7-e5c56c4af9d5', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Van', category: ExploreCategory.place, title: 'Akdamar Church',
    shortDescription: 'Van için öne çıkan gezi duraklarından biri.',
    description: 'Akdamar Church, Van seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.341667, longitude: 43.035278,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '57c8cc29-753d-4087-aebb-8e6adfc64ce7', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Van', category: ExploreCategory.place, title: 'Van Castle',
    shortDescription: 'Van için öne çıkan gezi duraklarından biri.',
    description: 'Van Castle, Van seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.500000, longitude: 43.368500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '22a3c166-131d-4eee-a0f9-8c79b475dad8', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Van', category: ExploreCategory.place, title: 'Hoşap Castle',
    shortDescription: 'Van için öne çıkan gezi duraklarından biri.',
    description: 'Hoşap Castle, Van seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.317222, longitude: 43.801667,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '4e2b83da-0a51-462f-a64a-61a9c7d89a76', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Van', category: ExploreCategory.place, title: 'Muradiye Waterfall',
    shortDescription: 'Van için öne çıkan gezi duraklarından biri.',
    description: 'Muradiye Waterfall, Van seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.994722, longitude: 43.768056,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '346e11c4-82c6-4149-aea1-d5c06609a8e2', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Van', category: ExploreCategory.place, title: 'Van Museum',
    shortDescription: 'Van için öne çıkan gezi duraklarından biri.',
    description: 'Van Museum, Van seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 38.501500, longitude: 43.369500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '3baac282-c388-4c6c-a490-c5a7d1315c52', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Van', category: ExploreCategory.food, title: 'Van Local Cuisine',
    shortDescription: 'Van yerel deneyim kataloğu.',
    description: 'Van için kategori bazlı yerel keşif noktası.',
    latitude: 38.496000, longitude: 43.368000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '0ab96946-6e09-4896-a3ce-f7c9de6b908c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Van', category: ExploreCategory.drink, title: 'Van Traditional Drink',
    shortDescription: 'Van yerel deneyim kataloğu.',
    description: 'Van için kategori bazlı yerel keşif noktası.',
    latitude: 38.496500, longitude: 43.373000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '784be749-d295-4e1a-aabf-6013bfe8c321', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Van', category: ExploreCategory.snack, title: 'Van Local Snack',
    shortDescription: 'Van yerel deneyim kataloğu.',
    description: 'Van için kategori bazlı yerel keşif noktası.',
    latitude: 38.506000, longitude: 43.372000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '073d71f6-f7be-4863-ab13-7f49ed613c96', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Van', category: ExploreCategory.culture, title: 'Van Local Culture',
    shortDescription: 'Van yerel deneyim kataloğu.',
    description: 'Van için kategori bazlı yerel keşif noktası.',
    latitude: 38.498000, longitude: 43.372000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '7fcd5456-ac9e-4371-a581-691e8f0af4ed', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Van', category: ExploreCategory.fruit, title: 'Van Regional Product',
    shortDescription: 'Van yerel deneyim kataloğu.',
    description: 'Van için kategori bazlı yerel keşif noktası.',
    latitude: 38.501500, longitude: 43.374000,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'bb4c7117-7d4d-4b23-acf4-0e48d5350aa8', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Yalova', category: ExploreCategory.place, title: 'Yürüyen Köşk',
    shortDescription: 'Yalova için öne çıkan gezi duraklarından biri.',
    description: 'Yürüyen Köşk, Yalova seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.664722, longitude: 29.297778,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '3e83f076-e454-413a-a9f3-6dd48cad5d54', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Yalova', category: ExploreCategory.place, title: 'Yalova Thermal Springs',
    shortDescription: 'Yalova için öne çıkan gezi duraklarından biri.',
    description: 'Yalova Thermal Springs, Yalova seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.655500, longitude: 29.281500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '887eb081-a76a-427e-a37e-088839e3eddf', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Yalova', category: ExploreCategory.place, title: 'Sudüşen Waterfall',
    shortDescription: 'Yalova için öne çıkan gezi duraklarından biri.',
    description: 'Sudüşen Waterfall, Yalova seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.650500, longitude: 29.276500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '35e3f35a-b5dc-41e0-a716-65a8cb3d59df', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Yalova', category: ExploreCategory.place, title: 'Erikli Plateau',
    shortDescription: 'Yalova için öne çıkan gezi duraklarından biri.',
    description: 'Erikli Plateau, Yalova seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.656000, longitude: 29.278000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'a96de81a-7558-407f-aead-d931e96c0ad9', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Yalova', category: ExploreCategory.place, title: 'Çınarcık Coast',
    shortDescription: 'Yalova için öne çıkan gezi duraklarından biri.',
    description: 'Çınarcık Coast, Yalova seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 40.642222, longitude: 29.120278,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'c714c859-476a-4730-ab14-84326a1f43a0', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Yalova', category: ExploreCategory.food, title: 'Yalova Local Cuisine',
    shortDescription: 'Yalova yerel deneyim kataloğu.',
    description: 'Yalova için kategori bazlı yerel keşif noktası.',
    latitude: 40.652500, longitude: 29.282000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5b63c1e5-8b78-4a68-a17d-43efd545e1d3', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Yalova', category: ExploreCategory.drink, title: 'Yalova Traditional Drink',
    shortDescription: 'Yalova yerel deneyim kataloğu.',
    description: 'Yalova için kategori bazlı yerel keşif noktası.',
    latitude: 40.651000, longitude: 29.281500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '000193f5-a5dd-451e-adfa-31f4433e7eb9', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Yalova', category: ExploreCategory.snack, title: 'Yalova Local Snack',
    shortDescription: 'Yalova yerel deneyim kataloğu.',
    description: 'Yalova için kategori bazlı yerel keşif noktası.',
    latitude: 40.660000, longitude: 29.280500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'eb548e42-0de8-4595-a9b8-318646e4e117', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Yalova', category: ExploreCategory.culture, title: 'Yalova Local Culture',
    shortDescription: 'Yalova yerel deneyim kataloğu.',
    description: 'Yalova için kategori bazlı yerel keşif noktası.',
    latitude: 40.650500, longitude: 29.280500,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '2ef0bab1-1c37-468f-a440-52d0ff7e9875', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Yalova', category: ExploreCategory.fruit, title: 'Yalova Regional Product',
    shortDescription: 'Yalova yerel deneyim kataloğu.',
    description: 'Yalova için kategori bazlı yerel keşif noktası.',
    latitude: 40.652000, longitude: 29.275500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '9d3eed8f-3cf3-4a86-aa80-a9fb4cce5cd7', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Yozgat', category: ExploreCategory.place, title: 'Yozgat Pine Grove',
    shortDescription: 'Yozgat için öne çıkan gezi duraklarından biri.',
    description: 'Yozgat Pine Grove, Yozgat seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.805900, longitude: 34.815240,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: '3c6ee6af-4ce9-4d91-acfd-c79665f872cf', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Yozgat', category: ExploreCategory.place, title: 'Çapanoğlu Mosque',
    shortDescription: 'Yozgat için öne çıkan gezi duraklarından biri.',
    description: 'Çapanoğlu Mosque, Yozgat seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.821810, longitude: 34.805640,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'a7864ee2-2065-43f8-a513-8d2e286d30a3', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Yozgat', category: ExploreCategory.place, title: 'Kerkenes',
    shortDescription: 'Yozgat için öne çıkan gezi duraklarından biri.',
    description: 'Kerkenes, Yozgat seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.750000, longitude: 35.065556,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '730c11fc-1fda-4d09-a009-ff53eb06207c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Yozgat', category: ExploreCategory.place, title: 'Kazankaya Canyon',
    shortDescription: 'Yozgat için öne çıkan gezi duraklarından biri.',
    description: 'Kazankaya Canyon, Yozgat seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.819000, longitude: 34.807500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'fe2fdbc6-0895-4b56-a360-f761cf0ae809', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Yozgat', category: ExploreCategory.place, title: 'Sarıkaya Roman Bath',
    shortDescription: 'Yozgat için öne çıkan gezi duraklarından biri.',
    description: 'Sarıkaya Roman Bath, Yozgat seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 39.817500, longitude: 34.803500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '48aaf5f6-f8c1-449c-aa27-ce980687102f', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Yozgat', category: ExploreCategory.food, title: 'Yozgat Local Cuisine',
    shortDescription: 'Yozgat yerel deneyim kataloğu.',
    description: 'Yozgat için kategori bazlı yerel keşif noktası.',
    latitude: 39.818000, longitude: 34.807000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f5620616-5200-4a1a-a0c9-6f388f27f6cb', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Yozgat', category: ExploreCategory.drink, title: 'Yozgat Traditional Drink',
    shortDescription: 'Yozgat yerel deneyim kataloğu.',
    description: 'Yozgat için kategori bazlı yerel keşif noktası.',
    latitude: 39.822500, longitude: 34.804500,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'af31168e-e13d-4643-a84a-5b0b5474155a', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Yozgat', category: ExploreCategory.snack, title: 'Yozgat Local Snack',
    shortDescription: 'Yozgat yerel deneyim kataloğu.',
    description: 'Yozgat için kategori bazlı yerel keşif noktası.',
    latitude: 39.816000, longitude: 34.804500,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '57883d87-dbdb-4b03-adcb-23abac98d8d7', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Yozgat', category: ExploreCategory.culture, title: 'Yozgat Local Culture',
    shortDescription: 'Yozgat yerel deneyim kataloğu.',
    description: 'Yozgat için kategori bazlı yerel keşif noktası.',
    latitude: 39.819500, longitude: 34.808000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '7fca2468-383c-408d-aad2-49010ef88461', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Yozgat', category: ExploreCategory.fruit, title: 'Yozgat Regional Product',
    shortDescription: 'Yozgat yerel deneyim kataloğu.',
    description: 'Yozgat için kategori bazlı yerel keşif noktası.',
    latitude: 39.825000, longitude: 34.812500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '8cdcd3dc-ebfb-4671-a132-52c54d1c35c4', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Zonguldak', category: ExploreCategory.place, title: 'Gökgöl Cave',
    shortDescription: 'Zonguldak için öne çıkan gezi duraklarından biri.',
    description: 'Gökgöl Cave, Zonguldak seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.443056, longitude: 31.831389,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: true,
  ));
  items.add(ExploreContent(
    id: 'c7e4240f-feda-4939-a513-397ebed844ab', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Zonguldak', category: ExploreCategory.place, title: 'Cehennemağzı Caves',
    shortDescription: 'Zonguldak için öne çıkan gezi duraklarından biri.',
    description: 'Cehennemağzı Caves, Zonguldak seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.316944, longitude: 31.449167,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '2526e983-31ed-4ee2-a5dc-3eb630f9a8b6', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Zonguldak', category: ExploreCategory.place, title: 'Filyos Castle',
    shortDescription: 'Zonguldak için öne çıkan gezi duraklarından biri.',
    description: 'Filyos Castle, Zonguldak seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.459000, longitude: 31.797000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '1155e27f-1552-4f80-a95f-0df3bd613414', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Zonguldak', category: ExploreCategory.place, title: 'Mining Museum',
    shortDescription: 'Zonguldak için öne çıkan gezi duraklarından biri.',
    description: 'Mining Museum, Zonguldak seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.452000, longitude: 31.803000,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'e2de8aa0-132f-420e-ac89-4f3ea4ef34db', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Zonguldak', category: ExploreCategory.place, title: 'Kapuz Beach',
    shortDescription: 'Zonguldak için öne çıkan gezi duraklarından biri.',
    description: 'Kapuz Beach, Zonguldak seyahatinde öne çıkan ziyaret noktalarındandır.',
    latitude: 41.454000, longitude: 31.799500,
    tags: const ['turkiye_dense_v4','place'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '5d2d1aab-c3e0-438b-a7a0-c165deb9d969', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Zonguldak', category: ExploreCategory.food, title: 'Zonguldak Local Cuisine',
    shortDescription: 'Zonguldak yerel deneyim kataloğu.',
    description: 'Zonguldak için kategori bazlı yerel keşif noktası.',
    latitude: 41.457500, longitude: 31.801000,
    tags: const ['turkiye_dense_v4','food'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'f07da7c5-a693-4755-a4e1-eaab79b2bc8c', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Zonguldak', category: ExploreCategory.drink, title: 'Zonguldak Traditional Drink',
    shortDescription: 'Zonguldak yerel deneyim kataloğu.',
    description: 'Zonguldak için kategori bazlı yerel keşif noktası.',
    latitude: 41.454000, longitude: 31.799000,
    tags: const ['turkiye_dense_v4','drink'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: 'd71ab0c9-5113-4041-ae62-9641a27f996d', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Zonguldak', category: ExploreCategory.snack, title: 'Zonguldak Local Snack',
    shortDescription: 'Zonguldak yerel deneyim kataloğu.',
    description: 'Zonguldak için kategori bazlı yerel keşif noktası.',
    latitude: 41.459000, longitude: 31.796000,
    tags: const ['turkiye_dense_v4','snack'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '710228bd-c6a4-417f-a7d8-549e03c29a0e', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Zonguldak', category: ExploreCategory.culture, title: 'Zonguldak Local Culture',
    shortDescription: 'Zonguldak yerel deneyim kataloğu.',
    description: 'Zonguldak için kategori bazlı yerel keşif noktası.',
    latitude: 41.458000, longitude: 31.802000,
    tags: const ['turkiye_dense_v4','culture'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  items.add(ExploreContent(
    id: '6a98b69b-1691-49c2-ab92-5eaf8111ad4e', countryCode: 'TR', countryName: 'Türkiye',
    cityName: 'Zonguldak', category: ExploreCategory.fruit, title: 'Zonguldak Regional Product',
    shortDescription: 'Zonguldak yerel deneyim kataloğu.',
    description: 'Zonguldak için kategori bazlı yerel keşif noktası.',
    latitude: 41.458500, longitude: 31.800500,
    tags: const ['turkiye_dense_v4','fruit'],
    metadata: const ExploreMetadata(coordinatePrecision: 'city_area', editorialStatus: 'needs_exact_pin_review'),
    galleryImageUrls: const [], isFeatured: false,
  ));
  return List<ExploreContent>.unmodifiable(items);
}
