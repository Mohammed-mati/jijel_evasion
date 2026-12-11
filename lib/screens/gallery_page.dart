import 'package:flutter/material.dart';

import '../models/beach.dart';
import '../models/tourist_site.dart';
import '../theme/app_theme.dart';

class GalleryPhoto {
  final String name;
  final String image;
  final String category;

  const GalleryPhoto({
    required this.name,
    required this.image,
    required this.category,
  });
}

class GalleryPage extends StatefulWidget {
  const GalleryPage({super.key});

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  String categorie = 'Toutes';
  String recherche = '';

  final List<String> categories = ['Toutes', 'Plages', 'Sites touristiques'];

  final List<GalleryPhoto> photos = [
    ...beaches.map(
      (plage) => GalleryPhoto(
        name: plage.name,
        image: plage.image,
        category: 'Plages',
      ),
    ),

    ...touristSites.map(
      (site) => GalleryPhoto(
        name: site.name,
        image: site.image,
        category: 'Sites touristiques',
      ),
    ),
  ];

  List<GalleryPhoto> get photosFiltrees {
    return photos.where((photo) {
      final correspondCategorie =
          categorie == 'Toutes' || photo.category == categorie;

      final correspondRecherche = photo.name.toLowerCase().contains(
        recherche.toLowerCase().trim(),
      );

      return correspondCategorie && correspondRecherche;
    }).toList();
  }

  void ouvrirPhoto(int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            PhotoViewerPage(photos: photosFiltrees, initialIndex: index),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Galerie Premium'), centerTitle: true),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),

        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1500),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                enteteGalerie(),

                const SizedBox(height: 25),

                TextField(
                  onChanged: (valeur) {
                    setState(() {
                      recherche = valeur;
                    });
                  },

                  decoration: const InputDecoration(
                    hintText: 'Rechercher une photo...',
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      color: AppTheme.turquoise,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Wrap(
                  spacing: 12,
                  runSpacing: 12,

                  children: categories.map((element) {
                    return ChoiceChip(
                      label: Text(element),

                      selected: categorie == element,

                      selectedColor: AppTheme.turquoise.withValues(alpha: 0.25),

                      onSelected: (_) {
                        setState(() {
                          categorie = element;
                        });
                      },
                    );
                  }).toList(),
                ),

                const SizedBox(height: 25),

                Text(
                  '${photosFiltrees.length} photos',

                  style: TextStyle(
                    color: colors.onSurface,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                if (photosFiltrees.isEmpty)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(40),

                      child: Column(
                        children: [
                          Icon(
                            Icons.image_search_rounded,
                            size: 70,
                            color: AppTheme.turquoise,
                          ),

                          SizedBox(height: 15),

                          Text('Aucune photo trouvée'),
                        ],
                      ),
                    ),
                  )
                else
                  grillePhotos(),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget enteteGalerie() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),

      decoration: BoxDecoration(
        gradient: AppTheme.premiumGradient,
        borderRadius: BorderRadius.circular(30),
        boxShadow: AppTheme.premiumShadow,
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Icon(
            Icons.photo_library_rounded,
            color: AppTheme.gold,
            size: 50,
          ),

          const SizedBox(height: 15),

          const Text(
            'Jijel en images',

            style: TextStyle(
              color: Colors.white,
              fontSize: 35,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            'Explorez les paysages, les plages et les trésors naturels de Jijel.',

            style: TextStyle(color: Colors.white70, fontSize: 17),
          ),

          const SizedBox(height: 20),

          Text(
            '${photos.length} photos à découvrir',

            style: const TextStyle(
              color: AppTheme.gold,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget grillePhotos() {
    final liste = photosFiltrees;

    return LayoutBuilder(
      builder: (context, constraints) {
        int colonnes = 1;

        if (constraints.maxWidth >= 1200) {
          colonnes = 4;
        } else if (constraints.maxWidth >= 850) {
          colonnes = 3;
        } else if (constraints.maxWidth >= 500) {
          colonnes = 2;
        }

        return GridView.builder(
          shrinkWrap: true,

          physics: const NeverScrollableScrollPhysics(),

          itemCount: liste.length,

          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: colonnes,
            crossAxisSpacing: 18,
            mainAxisSpacing: 18,
            childAspectRatio: 1.25,
          ),

          itemBuilder: (context, index) {
            return cartePhoto(liste[index], index);
          },
        );
      },
    );
  }

  Widget cartePhoto(GalleryPhoto photo, int index) {
    return TweenAnimationBuilder<double>(
      key: ValueKey(photo.image),
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 450),

      builder: (context, valeur, child) {
        return Opacity(
          opacity: valeur,

          child: Transform.scale(scale: 0.95 + valeur * 0.05, child: child),
        );
      },

      child: Material(
        borderRadius: BorderRadius.circular(25),
        clipBehavior: Clip.antiAlias,

        child: InkWell(
          onTap: () => ouvrirPhoto(index),

          child: Stack(
            fit: StackFit.expand,

            children: [
              Hero(
                tag: 'gallery-${photo.image}',

                child: Image.asset(
                  photo.image,
                  fit: BoxFit.cover,

                  errorBuilder: (_, error, stackTrace) {
                    return Container(
                      color: AppTheme.primary,

                      child: const Center(
                        child: Icon(
                          Icons.image_not_supported,
                          color: Colors.white70,
                          size: 60,
                        ),
                      ),
                    );
                  },
                ),
              ),

              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,

                    colors: [Colors.transparent, Colors.black87],
                  ),
                ),
              ),

              Positioned(
                top: 12,
                right: 12,

                child: Container(
                  padding: const EdgeInsets.all(10),

                  decoration: BoxDecoration(
                    color: Colors.black45,
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: const Icon(
                    Icons.fullscreen_rounded,
                    color: Colors.white,
                  ),
                ),
              ),

              Positioned(
                left: 18,
                right: 18,
                bottom: 18,

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      photo.category,

                      style: const TextStyle(
                        color: AppTheme.gold,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      photo.name,

                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,

                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PhotoViewerPage extends StatefulWidget {
  final List<GalleryPhoto> photos;
  final int initialIndex;

  const PhotoViewerPage({
    super.key,
    required this.photos,
    required this.initialIndex,
  });

  @override
  State<PhotoViewerPage> createState() => _PhotoViewerPageState();
}

class _PhotoViewerPageState extends State<PhotoViewerPage> {
  late PageController pageController;
  late int indexActuel;

  @override
  void initState() {
    super.initState();

    indexActuel = widget.initialIndex;

    pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void changerPhoto(int direction) {
    final prochainIndex = indexActuel + direction;

    if (prochainIndex < 0 || prochainIndex >= widget.photos.length) {
      return;
    }

    pageController.animateToPage(
      prochainIndex,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final photo = widget.photos[indexActuel];

    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,

        title: Text(photo.name),

        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),

            child: Center(
              child: Text(
                '${indexActuel + 1} / ${widget.photos.length}',

                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),

      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: pageController,
                itemCount: widget.photos.length,

                onPageChanged: (index) {
                  setState(() {
                    indexActuel = index;
                  });
                },

                itemBuilder: (context, index) {
                  final element = widget.photos[index];

                  return InteractiveViewer(
                    minScale: 1,
                    maxScale: 5,

                    child: Center(
                      child: Hero(
                        tag: 'gallery-${element.image}',

                        child: Image.asset(
                          element.image,
                          fit: BoxFit.contain,

                          errorBuilder: (_, error, stackTrace) {
                            return const Icon(
                              Icons.image_not_supported,
                              color: Colors.white54,
                              size: 100,
                            );
                          },
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                children: [
                  Text(
                    photo.name,
                    textAlign: TextAlign.center,

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    photo.category,

                    style: const TextStyle(color: AppTheme.gold, fontSize: 16),
                  ),

                  const SizedBox(height: 15),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      IconButton(
                        tooltip: 'Photo précédente',

                        onPressed: indexActuel > 0
                            ? () => changerPhoto(-1)
                            : null,

                        icon: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 30,
                        ),

                        color: Colors.white,
                        disabledColor: Colors.white24,
                      ),

                      const SizedBox(width: 35),

                      const Icon(
                        Icons.zoom_in_rounded,
                        color: AppTheme.gold,
                        size: 35,
                      ),

                      const SizedBox(width: 35),

                      IconButton(
                        tooltip: 'Photo suivante',

                        onPressed: indexActuel < widget.photos.length - 1
                            ? () => changerPhoto(1)
                            : null,

                        icon: const Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 30,
                        ),

                        color: Colors.white,
                        disabledColor: Colors.white24,
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'Pincez ou utilisez la molette pour zoomer',

                    textAlign: TextAlign.center,

                    style: TextStyle(color: Colors.white54, fontSize: 13),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
