import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class VideoModel {
  final String id;
  final String title;
  final String videoUrl;
  final String creatorUsername;

  VideoModel({required this.id, required this.title, required this.videoUrl, required this.creatorUsername});

  factory VideoModel.fromMap(Map<String, dynamic> map) {
    return VideoModel(
      id: map['id'],
      title: map['title'],
      videoUrl: map['video_url'],
      creatorUsername: map['creator_username'],
    );
  }
}

class MicroReelsFeed extends StatefulWidget {
  const MicroReelsFeed({super.key});

  @override
  State<MicroReelsFeed> createState() => _MicroReelsFeedState();
}

class _MicroReelsFeedState extends State<MicroReelsFeed> {
  late Future<List<VideoModel>> _videosFuture;
  InterstitialAd? _interstitialAd;
  int _videoCounter = 0;

  @override
  void initState() {
    super.initState();
    _fetchVideos();
    _loadInterstitialAd();
  }

  void _fetchVideos() {
    final supabase = Supabase.instance.client;
    _videosFuture = supabase
        .from('videos')
        .select()
        .order('created_at', ascending: false)
        .then((data) => (data as List).map((x) => VideoModel.fromMap(x)).toList());
  }

  void _loadInterstitialAd() {
    InterstitialAd.load(
      adUnitId: 'ca-app-pub-3940256099942544/1033173712',
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
        },
        onAdFailedToLoad: (error) {
          _interstitialAd = null;
        },
      ),
    );
  }

  void _showAdIfNeeded() {
    _videoCounter++;
    if (_videoCounter >= 5) {
      if (_interstitialAd != null) {
        _interstitialAd!.show();
        _videoCounter = 0;
        _loadInterstitialAd();
      }
    }
  }

  void _showReportDialog(BuildContext context, String videoId) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('Reportar este video', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
                const SizedBox(height: 16),
                ListTile(
                  leading: const Icon(Icons.gavel, color: Colors.amber),
                  title: const Text('Contenido inapropiado o violento'),
                  onTap: () => _submitReport(context, videoId, 'Inapropiado/Violento'),
                ),
                ListTile(
                  leading: const Icon(Icons.copyright, color: Colors.blue),
                  title: const Text('Infracción de derechos de autor (Copyright)'),
                  onTap: () => _submitReport(context, videoId, 'Copyright'),
                ),
                ListTile(
                  leading: const Icon(Icons.report, color: Colors.red),
                  title: const Text('Spam, fraude o información falsa'),
                  onTap: () => _submitReport(context, videoId, 'Spam/Fraude'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _submitReport(BuildContext context, String videoId, String reason) async {
    final supabase = Supabase.instance.client;
    Navigator.pop(context);

    try {
      await supabase.from('reports').insert({
        'video_id': videoId,
        'reporter_email': supabase.auth.currentUser?.email ?? 'anonimo',
        'reason': reason,
      });

      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Reporte recibido. Revisaremos el video en menos de 24 horas.'), backgroundColor: Colors.green),
      );
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: ${e.toString()}')));
    }
  }

  @override
  void dispose() {
    _interstitialAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<VideoModel>>(
        future: _videosFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No hay videos disponibles. ¡Sé el primero en subir uno!'));
          }

          final videos = snapshot.data!;
          return PageView.builder(
            scrollDirection: Axis.vertical,
            onPageChanged: (index) {
              _showAdIfNeeded();
            },
            itemCount: videos.length,
            itemBuilder: (context, index) {
              final video = videos[index];
              return Stack(
                children: [
                  Container(
                    color: Colors.black12,
                    child: const Center(child: Icon(Icons.play_circle_outline, size: 80, color: Colors.grey)),
                  ),
                  Positioned(
                    bottom: 24,
                    left: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('@${video.creatorUsername}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: 4),
                        Text(video.title, style: const TextStyle(fontSize: 14)),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: 24,
                    right: 16,
                    child: Column(
                      children: [
                        const Icon(Icons.favorite, size: 32, color: Colors.white),
                        const Text('123', style: TextStyle(fontSize: 12)),
                        const SizedBox(height: 16),
                        IconButton(
                          icon: const Icon(Icons.flag, size: 32, color: Colors.white70),
                          onPressed: () => _showReportDialog(context, video.id),
                        ),
                        const Text('Reportar', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                  )
                ],
              );
            },
          );
        },
      ),
    );
  }
}
