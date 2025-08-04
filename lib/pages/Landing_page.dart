import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() => runApp(const LandingPage());

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Golden Duki',
      debugShowCheckedModeBanner: false,
      home: LandingScreen(),
    );
  }
}

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isWide = width > 900;
    final navFontSize = isWide ? 14.0 : 12.0;

    return Scaffold(
      backgroundColor: Colors.black,
      endDrawer: isWide ? null : _buildMobileDrawer(context),
      body: Stack(
        children: [
          // Background GOLDEN Text
          Positioned(
            left: 50,
            right: 0,
            top: -50,
            bottom: 0,
            child: Align(
              alignment: Alignment.center,
              child: Text(
                'GOLDEN',
                style: GoogleFonts.orbitron(
                  fontSize: isWide ? 120 : 70,
                  letterSpacing: 4,
                  color: const Color(0xFFD4AF37).withAlpha(20),
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),

          // Background DUKI Text (New)
          Positioned(
            right: 50,
            top: -50,
            bottom: 0,
            child: Align(
              alignment: Alignment.center,
              child: Text(
                'DUKI',
                style: GoogleFonts.orbitron(
                  fontSize: isWide ? 120 : 70,
                  letterSpacing: 4,
                  color: Colors.white.withAlpha(20),
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),

          // Navigation Bar
          Positioned(
            top: 40,
            left: 40,
            right: 40,
            child: _buildHeader(context, 24.0, 0.0, navFontSize, isWide),
          ),

          // Bust Statue Image
          // Center(
          //   child: Container(
          //     decoration: BoxDecoration(
          //       boxShadow: [
          //         BoxShadow(
          //           color: const Color(0xFFD4AF37).withOpacity(0.2),
          //           spreadRadius: 20,
          //           blurRadius: 50,
          //           offset: const Offset(0, 0),
          //         ),
          //       ],
          //     ),
          //     child: SizedBox(
          //       height: isWide ? 500 : 300,
          //       child: Image.asset('assets/images/bust.jpeg'),
          //     ),
          //   ),
          // ),

          // Play Now Badge
          Positioned(
            left: 100,
            top: isWide ? 220 : 150,
            child: Image.asset('assets/images/play_badge.jpeg', width: 100),
          ),

          // "POLLO" text on the left (New)
          Positioned(
            left: 60,
            top: isWide ? 380 : 250,
            child: RotatedBox(
              quarterTurns: -1,
              child: Text(
                'POLLO',
                style: GoogleFonts.orbitron(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          // Ticket Info Bottom Left
          Positioned(
            left: 40,
            bottom: 60,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset('assets/images/ticket.jpeg', width: 180),
                const SizedBox(height: 12),
                Text(
                  'DATE\nTUE 14 SEP, 2023\nPLACE\nTHE GREEK THEATRE',
                  style: GoogleFonts.orbitron(
                    color: Colors.white70,
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),

          // The Story (Bottom Right)
          Positioned(
            right: 40,
            bottom: 60,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Image.asset(
                  'assets/images/duki_bust.png',
                  width: 100,
                ), // New image from screenshot
                const SizedBox(height: 16),
                Container(
                  width: 300,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white10,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'THE STORY',
                        style: GoogleFonts.orbitron(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'DUKI BEGAN TO GAIN RECOGNITION FOR HIS APPEARANCES IN RAP BATTLES, SUCH AS EL QUINTO ESCALÓN... ',
                        style: GoogleFonts.orbitron(
                          fontSize: 12,
                          height: 1.4,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.black,
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          DrawerHeader(
            decoration: const BoxDecoration(color: Colors.grey),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'DUKI',
                style: GoogleFonts.orbitron(
                  fontSize: 18.0,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          _DrawerNavItem(label: 'HOME', onTap: () {}),
          _DrawerNavItem(label: 'TICKET', onTap: () {}),
          _DrawerNavItem(label: 'THE STORY', onTap: () {}),
          _DrawerNavItem(label: 'CONCERT', onTap: () {}),
          _DrawerNavItem(label: 'BUY TICKET', onTap: () {}),
        ],
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    double horizontalPadding,
    double verticalPadding,
    double navFontSize,
    bool isWide,
  ) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: verticalPadding,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'STAGESEAT',
            style: GoogleFonts.orbitron(
              fontSize: navFontSize + 2,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (!isWide)
            IconButton(
              icon: const Icon(Icons.menu, color: Colors.white, size: 28),
              onPressed: () => Scaffold.of(context).openEndDrawer(),
            )
          else
            Row(
              children: [
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 32.0,
                  runSpacing: 8.0,
                  children: [
                    _HoverableNavItem(label: 'HOME', onTap: () {}),
                    _HoverableNavItem(label: 'TICKET', onTap: () {}),
                    _HoverableNavItem(label: 'THE STORY', onTap: () {}),
                    _HoverableNavItem(label: 'CONCERT', onTap: () {}),
                    _HoverableNavItem(label: 'CONTACT US', onTap: () {}),
                  ],
                ),
                const SizedBox(width: 24),
                _BuyTicketButton(onTap: () {}),
              ],
            ),
        ],
      ),
    );
  }
}

class _HoverableNavItem extends StatefulWidget {
  final String label;
  final VoidCallback onTap;

  const _HoverableNavItem({required this.label, required this.onTap});

  @override
  _HoverableNavItemState createState() => _HoverableNavItemState();
}

class _HoverableNavItemState extends State<_HoverableNavItem> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Text(
          widget.label,
          style: GoogleFonts.orbitron(
            fontSize: 14,
            color: _isHovering ? const Color(0xFFD4AF37) : Colors.white,
            fontWeight: _isHovering ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}

class _BuyTicketButton extends StatefulWidget {
  final VoidCallback onTap;
  const _BuyTicketButton({required this.onTap});

  @override
  _BuyTicketButtonState createState() => _BuyTicketButtonState();
}

class _BuyTicketButtonState extends State<_BuyTicketButton> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: _isHovering
                ? const Color(0xFFD4AF37).withOpacity(0.1)
                : Colors.transparent,
            border: Border.all(
              color: _isHovering ? const Color(0xFFD4AF37) : Colors.white,
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(50),
          ),
          child: Text(
            'BUY TICKET',
            style: GoogleFonts.orbitron(
              fontSize: 14,
              color: _isHovering ? const Color(0xFFD4AF37) : Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

class _DrawerNavItem extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _DrawerNavItem({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        label,
        style: GoogleFonts.orbitron(
          fontSize: 16.0,
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
      onTap: onTap,
      hoverColor: Colors.white10,
    );
  }
}
