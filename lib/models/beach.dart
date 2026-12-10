class Beach {
  final String name;
  final String image;
  final String subtitle;
  final String description;

  const Beach({
    required this.name,
    required this.image,
    required this.subtitle,
    required this.description,
  });
}

const List<Beach> beaches = [
  Beach(
    name: 'Plage Rouge',
    image: 'assets/images/plage_rouge.jpg',
    subtitle: 'Une envie d’évasion',
    description:
        'Découvrez la Plage Rouge et profitez du paysage '
        'méditerranéen de Jijel, entre mer, détente et nature.',
  ),
  Beach(
    name: 'Kotama',
    image: 'assets/images/kotama.jpg',
    subtitle: 'Une pause au bord de l’eau',
    description:
        'La plage Kotama vous invite à profiter du littoral '
        'de Jijel et à partager des moments agréables '
        'en famille ou entre amis.',
  ),
  Beach(
    name: 'Les Aftis',
    image: 'assets/images/aftis.jpg',
    subtitle: 'Entre mer et nature',
    description:
        'Envie d’une parenthèse au bord de la mer ? '
        'Les Aftis invitent à profiter du littoral de Jijel, '
        'entre détente sur le sable et promenade face à l’eau.',
  ),
];
