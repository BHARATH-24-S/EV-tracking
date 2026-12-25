import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_mbtiles/flutter_map_mbtiles.dart';
import 'package:latlong2/latlong.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

void main() {
  runApp(const EvTrackingApp());
}

class EvTrackingApp extends StatelessWidget {
  const EvTrackingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EV tracking',
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF6FBF8),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00A859),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const FrontPage(),
    );
  }
}

// ---------------- SCREEN 1: FRONT PAGE WITH COLLEGE PHOTO ----------------
class FrontPage extends StatelessWidget {
  const FrontPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFE6F7EE),
              Color(0xFFF8FCFA),
              Color(0xFFE0F2E9),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // 1. Institution Header Badge
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: const Color(0xFF00A859).withValues(alpha: 0.4),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.account_balance,
                        size: 18,
                        color: Color(0xFF00A859),
                      ),
                      SizedBox(width: 8),
                      Text(
                        'ANNA UNIVERSITY  •  CEG',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.4,
                          color: Color(0xFF0E291B),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // 2. College Photo Card
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    'assets/ceg_campus.jpg', // Match your exact file name
                    width: double.infinity,
                    height: 210,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: double.infinity,
                        height: 210,
                        color: const Color(0xFFD1E7DC),
                        alignment: Alignment.center,
                        child: const Text(
                          'Photo not found.\nCheck assets/ceg_campus.jpg in pubspec.yaml',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Color(0xFF0E291B)),
                        ),
                      );
                    },
                  ),
                ),

                const Spacer(flex: 1),

                // 3. Main App Title & Campus Subtitle
                const Text(
                  'EV tracking',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                    color: Color(0xFF0B1F14),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'College of Engineering, Guindy\nAnna University Campus Mobility',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.5,
                    color: Color(0xFF4A6355),
                  ),
                ),

                const Spacer(flex: 1),

                // 4. Quick Feature Highlights Row
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _FeatureBadge(
                      icon: Icons.location_on_outlined,
                      label: 'Live Shuttle',
                    ),
                    _FeatureBadge(
                      icon: Icons.bolt_rounded,
                      label: 'Eco Campus',
                    ),
                    _FeatureBadge(
                      icon: Icons.route_rounded,
                      label: 'CEG Routes',
                    ),
                  ],
                ),

                const Spacer(flex: 1),

                // 5. Button that opens the .mbtiles Map Screen
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CampusMapScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00A859),
                      foregroundColor: Colors.white,
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    icon: const Icon(Icons.map_rounded, size: 22),
                    label: const Text(
                      'Open Campus Map',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FeatureBadge extends StatelessWidget {
  final IconData icon;
  final String label;

  const _FeatureBadge({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFD1E7DC)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFF00A859), size: 24),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2B4236),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------- SCREEN 2: INTERACTIVE .MBTILES MAP ----------------
// ---------------- SCREEN 2: INTERACTIVE .MBTILES MAP ----------------
class CampusMapScreen extends StatefulWidget {
  const CampusMapScreen({super.key});

  @override
  State<CampusMapScreen> createState() => _CampusMapScreenState();
}

class _CampusMapScreenState extends State<CampusMapScreen> {
  final MapController _mapController = MapController();
  MbTilesTileProvider? _tileProvider;
  String? _error;

  // Approximate center of CEG / Anna University, Guindy
  static const LatLng _cegCenter = LatLng(13.0109, 80.2354);

  // Bounding box around CEG campus so users cannot scroll into empty tiles.
  // If your map is larger or smaller, adjust these 2 corner coordinates slightly.
  static final LatLngBounds _cegBounds = LatLngBounds(
    const LatLng(13.0050, 80.2280), // South-West corner
    const LatLng(13.0170, 80.2430), // North-East corner
  );

  @override
  void initState() {
    super.initState();
    _loadMbTiles();
  }

  Future<void> _loadMbTiles() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final dbPath = p.join(dir.path, 'ceg_map.mbtiles');
      final file = File(dbPath);

      if (!await file.exists()) {
        final byteData = await rootBundle.load('assets/ceg_map.mbtiles');
        final bytes = byteData.buffer.asUint8List(
          byteData.offsetInBytes,
          byteData.lengthInBytes,
        );
        await file.writeAsBytes(bytes, flush: true);
      }

      if (mounted) {
        setState(() {
          _tileProvider = MbTilesTileProvider.fromPath(path: dbPath);
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _error = e.toString());
      }
    }
  }

  void _zoomIn() {
    final nextZoom = (_mapController.camera.zoom + 1).clamp(15.0, 20.0);
    _mapController.move(_mapController.camera.center, nextZoom);
  }

  void _zoomOut() {
    final nextZoom = (_mapController.camera.zoom - 1).clamp(15.0, 20.0);
    _mapController.move(_mapController.camera.center, nextZoom);
  }

  @override
  void dispose() {
    _tileProvider?.dispose();
    _mapController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CEG Campus Map'),
        backgroundColor: const Color(0xFF00A859),
        foregroundColor: Colors.white,
      ),
      body: _error != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Text(
                  'Failed to load map:\n$_error',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            )
          : _tileProvider == null
              ? const Center(child: CircularProgressIndicator())
              : Stack(
                  children: [
                    FlutterMap(
                      mapController: _mapController,
                      options: MapOptions(
                        initialCenter: _cegCenter,
                        initialZoom: 16.0,
                        minZoom: 15.0,
                        maxZoom: 20.0,
                        // Locks scrolling strictly inside the campus bounds
                        cameraConstraint: CameraConstraint.contain(
                          bounds: _cegBounds,
                        ),
                      ),
                      children: [
                        TileLayer(
                          tileProvider: _tileProvider!,
                        ),
                      ],
                    ),

                    // On-screen + / - zoom buttons
                    Positioned(
                      right: 16,
                      bottom: 24,
                      child: Column(
                        children: [
                          FloatingActionButton.small(
                            heroTag: 'zoom_in',
                            backgroundColor: Colors.white,
                            foregroundColor: const Color(0xFF00A859),
                            onPressed: _zoomIn,
                            child: const Icon(Icons.add),
                          ),
                          const SizedBox(height: 8),
                          FloatingActionButton.small(
                            heroTag: 'zoom_out',
                            backgroundColor: Colors.white,
                            foregroundColor: const Color(0xFF00A859),
                            onPressed: _zoomOut,
                            child: const Icon(Icons.remove),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
    );
  }
}