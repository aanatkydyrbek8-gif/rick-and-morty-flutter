import 'package:flutter/material.dart';

void main() => runApp(const CharacterApp());

class CharacterApp extends StatelessWidget {
  const CharacterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Characters',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF24242A),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF8BCF9A),
          surface: Color(0xFF414149),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF24242A),
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),
        useMaterial3: true,
      ),
      home: const CharacterListScreen(),
    );
  }
}

class Character {
  const Character({
    required this.name,
    required this.status,
    required this.species,
    required this.location,
    required this.origin,
    required this.imageId,
    this.galleryIds = const [],
  });

  final String name;
  final String status;
  final String species;
  final String location;
  final String origin;
  final int imageId;
  final List<int> galleryIds;

  String get image =>
      'https://rickandmortyapi.com/api/character/avatar/$imageId.jpeg';
}

const characters = <Character>[
  Character(
    name: 'Rick Sanchez',
    status: 'Alive',
    species: 'Human',
    location: 'Earth (Replacement Dimension)',
    origin: 'Earth (C-137)',
    imageId: 1,
    galleryIds: [1, 8, 15, 19, 48, 72],
  ),
  Character(
    name: 'Morty Smith',
    status: 'Alive',
    species: 'Human',
    location: 'Earth (Replacement Dimension)',
    origin: 'Earth (C-137)',
    imageId: 2,
    galleryIds: [2, 14, 27, 48],
  ),
  Character(
    name: 'Summer Smith',
    status: 'Alive',
    species: 'Human',
    location: 'Earth (Replacement Dimension)',
    origin: 'Earth (Replacement Dimension)',
    imageId: 3,
    galleryIds: [3, 41, 58],
  ),
  Character(
    name: 'Beth Smith',
    status: 'Alive',
    species: 'Human',
    location: 'Earth (Replacement Dimension)',
    origin: 'Earth (Replacement Dimension)',
    imageId: 4,
    galleryIds: [4, 38, 57],
  ),
  Character(
    name: 'Jerry Smith',
    status: 'Alive',
    species: 'Human',
    location: 'Earth (Replacement Dimension)',
    origin: 'Earth (Replacement Dimension)',
    imageId: 5,
    galleryIds: [5, 40, 68],
  ),
  Character(
    name: 'Abadango Cluster Princess',
    status: 'Alive',
    species: 'Alien',
    location: 'Abadango',
    origin: 'Abadango',
    imageId: 6,
    galleryIds: [6],
  ),
  Character(
    name: 'Aqua Morty',
    status: 'unknown',
    species: 'Humanoid',
    location: 'Citadel of Ricks',
    origin: 'unknown',
    imageId: 21,
    galleryIds: [21],
  ),
  Character(
    name: 'Armagheadon',
    status: 'Alive',
    species: 'Alien',
    location: 'Signus 5 Expanse',
    origin: 'unknown',
    imageId: 25,
    galleryIds: [25],
  ),
  Character(
    name: 'Birdperson',
    status: 'Alive',
    species: 'Alien',
    location: 'Planet Squanch',
    origin: 'Bird World',
    imageId: 47,
    galleryIds: [47, 74],
  ),
];

class CharacterListScreen extends StatefulWidget {
  const CharacterListScreen({super.key});

  @override
  State<CharacterListScreen> createState() => _CharacterListScreenState();
}

class _CharacterListScreenState extends State<CharacterListScreen> {
  final _searchController = TextEditingController();
  bool _searching = false;
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final visibleCharacters = characters
        .where(
          (character) =>
              character.name.toLowerCase().contains(_query.toLowerCase()),
        )
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: _searching
            ? TextField(
                controller: _searchController,
                autofocus: true,
                onChanged: (value) => setState(() => _query = value),
                style: const TextStyle(color: Colors.white, fontSize: 19),
                decoration: const InputDecoration(
                  hintText: 'Search characters',
                  hintStyle: TextStyle(color: Colors.white54),
                  border: InputBorder.none,
                ),
              )
            : const Text(
                'Characters',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
              ),
        actions: [
          IconButton(
            tooltip: _searching ? 'Close search' : 'Search',
            icon: Icon(_searching ? Icons.close : Icons.search, size: 28),
            onPressed: () {
              setState(() {
                _searching = !_searching;
                if (!_searching) {
                  _query = '';
                  _searchController.clear();
                }
              });
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: visibleCharacters.isEmpty
          ? const Center(
              child: Text(
                'No characters found',
                style: TextStyle(color: Colors.white70),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
              itemCount: visibleCharacters.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) => CharacterListCard(
                character: visibleCharacters[index],
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => CharacterDetailScreen(
                      character: visibleCharacters[index],
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}

class CharacterListCard extends StatelessWidget {
  const CharacterListCard({
    required this.character,
    required this.onTap,
    super.key,
  });
  final Character character;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFF414149),
      borderRadius: BorderRadius.circular(9),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 226,
          child: Row(
            children: [
              Expanded(
                flex: 4,
                child: NetworkCharacterImage(url: character.image),
              ),
              Expanded(
                flex: 5,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 12, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        character.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          height: 1.1,
                        ),
                      ),
                      const SizedBox(height: 7),
                      Row(
                        children: [
                          Container(
                            width: 9,
                            height: 9,
                            decoration: BoxDecoration(
                              color: _statusColor(character.status),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              '${character.status} · ${character.species}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFFE2E2E5),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      const _FieldLabel('Last known location:'),
                      const SizedBox(height: 4),
                      Text(
                        character.location,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.25,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 13),
                      const _FieldLabel('Origin:'),
                      const SizedBox(height: 4),
                      Text(
                        character.origin,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.25,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CharacterDetailScreen extends StatelessWidget {
  const CharacterDetailScreen({required this.character, super.key});
  final Character character;

  @override
  Widget build(BuildContext context) {
    final gallery = character.galleryIds.isEmpty
        ? [character.imageId]
        : character.galleryIds;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          character.name.split(' ').first,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.close, size: 27),
            onPressed: () => Navigator.of(context).pop(),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
        itemCount: gallery.length,
        itemBuilder: (context, index) {
          final imageId = gallery[index];
          final isPrimary = index == 0;
          final variantTitle = isPrimary
              ? character.name
              : (character.name.startsWith('Rick')
                    ? _rickVariantNames[index % _rickVariantNames.length]
                    : '${character.name.split(' ').first} Variant');
          final variantLocation = isPrimary
              ? character.location
              : (character.name.startsWith('Rick') && index == 2
                    ? 'Citadel of Ricks'
                    : character.origin);
          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              color: const Color(0xFF414149),
              borderRadius: BorderRadius.circular(9),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AspectRatio(
                  aspectRatio: 1.02,
                  child: NetworkCharacterImage(
                    url:
                        'https://rickandmortyapi.com/api/character/avatar/$imageId.jpeg',
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 11, 14, 13),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        variantTitle,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        variantLocation,
                        style: const TextStyle(
                          fontSize: 15,
                          color: Color(0xFFE2E2E5),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

const _rickVariantNames = [
  'Rick Sanchez',
  'Adjudicator Rick',
  'Cronenberg Rick',
  'Cyclops Rick',
  'Doofus Rick',
  'Evil Rick',
];

class NetworkCharacterImage extends StatelessWidget {
  const NetworkCharacterImage({required this.url, super.key});
  final String url;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => const ColoredBox(
        color: Color(0xFF33333A),
        child: Center(
          child: Icon(Icons.person, size: 54, color: Colors.white38),
        ),
      ),
      loadingBuilder: (context, child, progress) => progress == null
          ? child
          : const ColoredBox(
              color: Color(0xFF33333A),
              child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
            ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: const TextStyle(color: Color(0xFFB9B9C0), fontSize: 14),
  );
}

Color _statusColor(String status) => switch (status.toLowerCase()) {
  'alive' => const Color(0xFF69D17E),
  'dead' => const Color(0xFFE65E5E),
  _ => const Color(0xFFB9B9C0),
};
