import 'package:flutter/material.dart';
import 'package:open_minds/color/AppColors.dart';
import 'package:open_minds/data/utils/section_parser.dart';
import 'package:url_launcher/url_launcher.dart';

class SectionVideoContent extends StatelessWidget {
  final String content;

  const SectionVideoContent({super.key, required this.content});

  String? _getYoutubeId(String url) {
    if (url.isEmpty) return null;
    final regExp = RegExp(r'^.*((youtu.be\/)|(v\/)|(\/u\/\w\/)|(embed\/)|(watch\?))\??v?=?([^#&?]*).*');
    final match = regExp.firstMatch(url);
    return (match != null && match.group(7)!.length == 11) ? match.group(7) : null;
  }

  Future<void> _launchVideo(String url) async {
    final videoId = _getYoutubeId(url);
    if (videoId == null) return;

    final Uri appUri = Uri.parse("vnd.youtube:$videoId");
    final Uri webUri = Uri.parse("https://www.youtube.com/watch?v=$videoId");

    try {
      if (await canLaunchUrl(appUri)) {
        await launchUrl(appUri);
      } else {
        await launchUrl(webUri, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      print("Erreur lancement vidéo: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final video = SectionParser.parseVideo(content);
    final videoUrl = video['url'] ?? '';
    final videoId = _getYoutubeId(videoUrl);
    final thumbnailUrl = videoId != null 
        ? "https://img.youtube.com/vi/$videoId/maxresdefault.jpg"
        : "https://img.youtube.com/vi/placeholder/0.jpg";

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => _launchVideo(videoUrl),
          child: Container(
            height: 220,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF1A2E1A),
              borderRadius: BorderRadius.circular(24),
              image: DecorationImage(
                image: NetworkImage(thumbnailUrl),
                fit: BoxFit.cover,
                opacity: 0.8,
              ),
            ),
            child: Stack(
              children: [
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.play_arrow_rounded, size: 64, color: Colors.white),
                  ),
                ),
                Positioned(
                  bottom: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text("14:32", style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 32),
        Text(
          video['title'] ?? 'Vidéo de formation',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.sessionDarkBlue),
        ),
        const SizedBox(height: 16),
        Text(
          video['description'] ?? '',
          style: const TextStyle(fontSize: 15, color: Color(0xFF4B5563), height: 1.6),
        ),
      ],
    );
  }
}
