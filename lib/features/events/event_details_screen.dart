import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../themes/app_colours.dart';
import '../../models/event.dart';

class EventDetailsScreen extends StatelessWidget {
  final Event event;
  final Function(int)? onTabChange;

  const EventDetailsScreen({super.key, required this.event, this.onTabChange});

  @override
  Widget build(BuildContext context) {
    bool isVirtual = event.location.toLowerCase().contains("virtual");

    return Scaffold(
      backgroundColor: AppColours.primary,
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Event Details",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500, fontSize: 18),
        ),
        actions: [
          const Icon(Icons.bookmark_border, color: Colors.black),
          const SizedBox(width: 16),
          const Icon(Icons.share_outlined, color: Colors.black),
          const SizedBox(width: 16),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColours.navBarBackground,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColours.navBarSelected,
        unselectedItemColor: Colors.white54,
        currentIndex: 4,
        onTap: (index) {
          Navigator.pop(context);
          if (onTabChange != null) onTabChange!(index);
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.mic_none), label: "Podcasts"),
          BottomNavigationBarItem(icon: Icon(Icons.videocam_outlined), label: "Videos"),
          BottomNavigationBarItem(icon: Icon(Icons.people_outline), label: "Guests"),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: "Events"),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "Profile"),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    CachedNetworkImage(
                      imageUrl: event.imageUrl,
                      height: 250,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(color: AppColours.navBarBackground),
                      errorWidget: (context, url, error) => const Icon(Icons.error),
                    ),
                    Positioned(
                      left: 16,
                      bottom: 16,
                      child: Row(
                        children: [
                          _buildHeaderBadge(isVirtual ? "Online" : "In-Person", AppColours.walkthroughBlue, Icons.public),
                          const SizedBox(width: 8),
                          _buildHeaderBadge(
                            event.isPaid ? "Paid" : "Free",
                            event.isPaid ? Colors.amber : AppColours.walkthroughGreen,
                            event.isPaid ? Icons.confirmation_number : Icons.check_circle,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 32, 20, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildInfoTile(Icons.calendar_today, "Date", event.fullFormattedDate),
                      _buildInfoTile(Icons.access_time, "Time", event.time),

                      _buildInfoTile(Icons.location_on, "Location", isVirtual ? "Virtual Event - Link will be sent after registration" : event.location),

                      if (event.isPaid) _buildInfoTile(Icons.monetization_on, "Ticket Price", event.price),

                      const SizedBox(height: 24),

                      Row(
                        children: [
                          Expanded(
                            child: SizedBox(
                              height: 44,
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColours.splashAccent,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                ),
                                child: const Text(
                                  "Register Now",
                                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: SizedBox(
                              height: 44,
                              child: OutlinedButton.icon(
                                onPressed: () {},
                                icon: const Icon(Icons.calendar_today_outlined, color: Colors.black, size: 16),
                                label: const Text(
                                  "Add to Calendar",
                                  style: TextStyle(color: Colors.black, fontSize: 13, fontWeight: FontWeight.w500),
                                ),
                                style: OutlinedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  side: BorderSide.none,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 32),
                      const Text(
                        "About this event",
                        style: TextStyle(color: AppColours.mutedForeground, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),
                      Text(event.description, style: TextStyle(color: AppColours.mutedForeground.withValues(alpha: 0.8), height: 1.5, fontSize: 14)),

                      const SizedBox(height: 32),
                      const Text(
                        "Speakers",
                        style: TextStyle(color: AppColours.mutedForeground, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 16),

                      ..._buildSpeakersList(),

                      if (!isVirtual) ...[
                        const SizedBox(height: 32),
                        const Text(
                          "Location",
                          style: TextStyle(color: AppColours.mutedForeground, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 16),
                        _buildMapPlaceholder(event.location),
                      ],

                      const SizedBox(height: 120),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColours.primary.withValues(alpha: 0), AppColours.primary],
                ),
              ),
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColours.splashAccent,
                  minimumSize: const Size(double.infinity, 54),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(
                  event.isPaid ? "Register - ${event.price}" : "Register for Free",
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildSpeakersList() {
    if (event.title.contains("Virtual Career Fair")) {
      return [
        _buildSpeakerCard("Chidi Nwosu", "VP of Engineering, CloudScale", "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400"),
        _buildSpeakerCard("Fatima Hassan", "AI Research Lead, Google DeepMind", "https://images.unsplash.com/photo-1531123897727-8f129e1688ce?w=400"),
      ];
    } else if (event.title.contains("AI Workshop")) {
      return [_buildSpeakerCard("Fatima Hassan", "AI Research Lead, Google DeepMind", "https://images.unsplash.com/photo-1531123897727-8f129e1688ce?w=400")];
    } else if (event.title.contains("Product Design Masterclass")) {
      return [_buildSpeakerCard("Zainab Mohammed", "Product Designer, Figma", "https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=400")];
    } else if (event.title.contains("TechNaija Summit")) {
      return [
        _buildSpeakerCard("Amaka Okonkwo", "Founder & CEO, PayFlex Africa", "https://images.unsplash.com/photo-1580489944761-15a19d654956?w=400"),
        _buildSpeakerCard("Chidi Nwosu", "VP of Engineering, CloudScale", "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400"),
        _buildSpeakerCard("Zainab Mohammed", "Product Designer, Figma", "https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=400"),
        _buildSpeakerCard("Fatima Hassan", "AI Research Lead, Google DeepMind", "https://images.unsplash.com/photo-1531123897727-8f129e1688ce?w=400"),
      ];
    }
    return [
      _buildSpeakerCard("Amaka Okonkwo", "Founder & CEO, PayFlex Africa", "https://images.unsplash.com/photo-1580489944761-15a19d654956?w=400"),
      _buildSpeakerCard("Kofi Mensah", "Co-founder, AgriTech Ghana", "https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=400"),
    ];
  }

  Widget _buildHeaderBadge(String text, Color color, IconData icon) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
    child: Row(
      children: [
        Icon(icon, size: 14, color: Colors.white),
        const SizedBox(width: 4),
        Text(
          text,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
        ),
      ],
    ),
  );

  Widget _buildInfoTile(IconData icon, String title, String value) => Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
    child: Row(
      children: [
        Icon(icon, color: AppColours.splashAccent, size: 20),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(color: Colors.grey, fontSize: 11)),
              Text(
                value,
                style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _buildSpeakerCard(String name, String role, String imageUrl) => Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
    child: Row(
      children: [
        CircleAvatar(radius: 26, backgroundImage: CachedNetworkImageProvider(imageUrl)),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 15),
              ),
              Text(role, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
        ),
        const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 14),
      ],
    ),
  );

  Widget _buildMapPlaceholder(String location) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(32),
    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(16)),
    child: Column(
      children: [
        const Icon(Icons.location_on_outlined, color: Colors.grey, size: 32),
        const SizedBox(height: 8),
        Text(
          location,
          style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.w500),
          textAlign: TextAlign.center,
        ),
        const Text("Map view would appear here in production", style: TextStyle(color: Colors.grey, fontSize: 11)),
      ],
    ),
  );
}
