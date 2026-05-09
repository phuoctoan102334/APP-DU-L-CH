import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class UploadAvatarView extends StatefulWidget {
  const UploadAvatarView({super.key});

  @override
  State<UploadAvatarView> createState() => _UploadAvatarViewState();
}

class _UploadAvatarViewState extends State<UploadAvatarView> {
  final List<int> _selectedIndices = [2, 5, 6];

  final List<String> _localImages = [
    'img/picture1.png',
    'img/picture2.png',
    'img/picture3.png',
    'img/picture4.png',
    'img/picture5.png',
    'img/picture6.png',
    'img/picture7.png',
    'img/sydney.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black, size: 28),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Add Photos',
          style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text(
              'DONE',
              style: TextStyle(color: ThemePalette.primary, fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(2.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 2.0,
          mainAxisSpacing: 2.0,
          childAspectRatio: 1.0,
        ),
        itemCount: _localImages.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) return _buildTakePhotoTile();
          final imageIndex = index - 1;
          return _buildImageTile(imageIndex, _selectedIndices.contains(imageIndex));
        },
      ),
    );
  }

  Widget _buildTakePhotoTile() {
    return Container(
      decoration: BoxDecoration(color: Colors.white, border: Border.all(color: ThemePalette.primary, width: 1)),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.camera_alt, color: ThemePalette.primary, size: 30),
          SizedBox(height: 8),
          Text('Take Photo', style: TextStyle(color: ThemePalette.primary, fontSize: 14, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildImageTile(int index, bool isSelected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          if (_selectedIndices.contains(index)) {
            _selectedIndices.remove(index);
          } else {
            _selectedIndices.add(index);
          }
        });
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(_localImages[index], fit: BoxFit.cover),
          Positioned(
            top: 8, right: 8,
            child: Container(
              width: 24, height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? ThemePalette.primary : Colors.white.withOpacity(0.2),
                border: Border.all(color: isSelected ? ThemePalette.primary : Colors.white, width: 2),
              ),
              child: isSelected ? const Icon(Icons.check, size: 16, color: Colors.white) : null,
            ),
          ),
        ],
      ),
    );
  }
}
