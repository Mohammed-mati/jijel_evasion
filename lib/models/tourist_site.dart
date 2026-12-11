class TouristSite {
  final String name;
  final String image;
  final String category;
  final String location;
  final String description;
  final List<String> activities;

  const TouristSite({
    required this.name,
    required this.image,
    required this.category,
    required this.location,
    required this.description,
    required this.activities,
  });
}

const List<TouristSite> touristSites = [
  TouristSite(
    name: 'Grottes merveilleuses',
    image: 'assets/images/grottes_merveilleuses.jpg',
    category: 'Nature',
    location: 'Ziama Mansouriah',
    description:
        'Découvrez les formations rocheuses naturelles '
        'des grottes merveilleuses et leur univers souterrain.',
    activities: [
      'Découverte des grottes',
      'Photographie',
      'Observation des formations rocheuses',
    ],
  ),

  TouristSite(
    name: 'Parc national de Taza',
    image: 'assets/images/parc_taza.jpg',
    category: 'Parc naturel',
    location: 'Jijel',
    description:
        'Explorez un espace naturel remarquable entre '
        'forêts, montagnes et paysages méditerranéens.',
    activities: ['Randonnée', 'Observation de la nature', 'Photographie'],
  ),

  TouristSite(
    name: 'Grand Phare',
    image: 'assets/images/phare.jpg',
    category: 'Patrimoine',
    location: 'Jijel',
    description:
        'Découvrez le patrimoine maritime de Jijel '
        'et admirez les paysages côtiers environnants.',
    activities: [
      'Découverte du patrimoine',
      'Photographie',
      'Observation du littoral',
    ],
  ),

  TouristSite(
    name: 'Corniche jijelienne',
    image: 'assets/images/corniche.jpg',
    category: 'Panorama',
    location: 'Littoral de Jijel',
    description:
        'Découvrez les paysages spectaculaires de la '
        'corniche, entre montagnes et Méditerranée.',
    activities: ['Promenade', 'Photographie', 'Découverte des paysages'],
  ),

  TouristSite(
    name: 'Lac de Beni Belaïd',
    image: 'assets/images/lac_beni_belaid.jpg',
    category: 'Nature',
    location: 'Beni Belaïd',
    description:
        'Découvrez une zone humide naturelle et '
        'observez la biodiversité de la région.',
    activities: [
      'Observation des oiseaux',
      'Découverte de la nature',
      'Photographie',
    ],
  ),

  TouristSite(
    name: 'Port de Ziama Mansouriah',
    image: 'assets/images/port_ziama.jpg',
    category: 'Découverte',
    location: 'Ziama Mansouriah',
    description:
        'Découvrez le charme du port et son environnement '
        'maritime au cœur du littoral méditerranéen.',
    activities: ['Promenade', 'Découverte du port', 'Photographie'],
  ),
];
