import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';

import '../../ressources/const/app_colors.dart';
import '../../utils/theme_provider.dart';
import '../../views_models/authentification/authentification_viewmodel.dart';
import '../menu/menu_view.dart';

// ─────────────────────────────────────────────────────────────────────────────
// HOME — Vue dédiée au scanneur
// ─────────────────────────────────────────────────────────────────────────────

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int  _assignedTicketsCount = 0; // tickets assignés au scanneur
  int  _scannedTicketsCount  = 0; // tickets déjà scannés (tous temps)
  bool _isLoading            = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadStats());
  }

  // ── Chargement des stats ──────────────────────────────────────────────────

  Future<void> _loadStats() async {
    final authVm = Provider.of<AuthentificationViewmodel>(context, listen: false);
    if (authVm.scanneurConnected?.refScanneur == null) return;

    setState(() => _isLoading = true);
    try {
      // TODO: remplacer par les vrais appels API
      // _assignedTicketsCount = await ticketService.getAssignedCount(scannerId);
      // _scannedTicketsCount  = await ticketService.getScannedCount(scannerId);
      await Future.delayed(const Duration(milliseconds: 600));

      setState(() {
        _assignedTicketsCount = 120;
        _scannedTicketsCount  = 47;
      });
    } catch (_) {
      // gérer l'erreur si besoin
    } finally {
      setState(() => _isLoading = false);
    }
  }

  // ── Ouvrir le scanner ─────────────────────────────────────────────────────

  Future<void> _openScanner() async {
    final authVm = Provider.of<AuthentificationViewmodel>(context, listen: false);
    final scannerId = authVm.scanneurConnected?.refScanneur ?? '';

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => _ScannerScreen(scannerId: scannerId),
      ),
    );

    // Rafraîchir les stats au retour
    _loadStats();
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // BUILD
  // ═══════════════════════════════════════════════════════════════════════════

  @override
  Widget build(BuildContext context) {
    final isDark = Provider.of<ThemeProvider>(context).isDarkMode;

    final double progress = _assignedTicketsCount > 0
        ? (_scannedTicketsCount / _assignedTicketsCount).clamp(0.0, 1.0)
        : 0.0;

    return Scaffold(
      backgroundColor: isDark ? AppColors.black : Colors.white,
      appBar: AppBar(
        title: const Text(''),
        backgroundColor: isDark ? AppColors.black : null,
        iconTheme: IconThemeData(color: isDark ? Colors.white : null),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Icon(
              Icons.notifications_outlined,
              color: isDark ? Colors.white : Colors.black87,
              size: 24,
            ),
          ),
        ],
      ),
      drawer: Drawer(child: MenuView()),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async => _loadStats(),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // ── En-tête ───────────────────────────────────────────────
                Text(
                  'Scanner de tickets',
                  style: GoogleFonts.montserrat(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryBlue,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Vérifiez et validez les tickets QR en temps réel',
                  style: GoogleFonts.montserrat(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 32),

                // ── Statistiques ──────────────────────────────────────────
                if (_isLoading)
                  const Center(child: CircularProgressIndicator())
                else ...[
                  Row(
                    children: [
                      // Tickets assignés
                      Expanded(
                        child: _statCard(
                          label: 'Tickets assignés',
                          value: _assignedTicketsCount,
                          icon: Icons.confirmation_number_outlined,
                          color: AppColors.primaryBlue,
                          isDark: isDark,
                        ),
                      ),
                      const SizedBox(width: 14),
                      // Tickets scannés
                      Expanded(
                        child: _statCard(
                          label: 'Tickets scannés',
                          value: _scannedTicketsCount,
                          icon: Icons.qr_code_scanner,
                          color: Colors.green.shade600,
                          isDark: isDark,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Barre de progression
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.grey.shade800 : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: AppColors.primaryBlue.withOpacity(0.15),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Progression des scans',
                              style: GoogleFonts.montserrat(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: isDark
                                    ? Colors.grey.shade200
                                    : Colors.grey.shade800,
                              ),
                            ),
                            Text(
                              '${(progress * 100).toStringAsFixed(0)} %',
                              style: GoogleFonts.montserrat(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primaryBlue,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 10,
                            backgroundColor:
                            AppColors.primaryBlue.withOpacity(0.12),
                            valueColor: AlwaysStoppedAnimation<Color>(
                              AppColors.primaryBlue,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '$_scannedTicketsCount sur $_assignedTicketsCount tickets scannés',
                          style: GoogleFonts.montserrat(
                            fontSize: 12,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 32),

                // ── Bouton scanner ────────────────────────────────────────
                SizedBox(
                  width: double.infinity,
                  height: 58,
                  child: ElevatedButton.icon(
                    onPressed: _openScanner,
                    icon: const Icon(Icons.qr_code_scanner, size: 26),
                    label: Text(
                      'Scanner un ticket',
                      style: GoogleFonts.montserrat(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryBlue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // ── Info ──────────────────────────────────────────────────
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.grey.shade800 : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.info_outline,
                        color: AppColors.primaryBlue,
                        size: 22,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Le scanner vérifie automatiquement si le ticket existe, '
                              'correspond à l\'événement autorisé et n\'a pas déjà été utilisé.',
                          style: GoogleFonts.montserrat(
                            fontSize: 12,
                            color: isDark
                                ? Colors.grey.shade300
                                : Colors.grey.shade700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── Carte statistique ─────────────────────────────────────────────────────

  Widget _statCard({
    required String label,
    required int value,
    required IconData icon,
    required Color color,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color.withOpacity(0.1), color.withOpacity(0.04)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 36),
          const SizedBox(height: 12),
          Text(
            value.toString(),
            style: GoogleFonts.montserrat(
              fontSize: 34,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: GoogleFonts.montserrat(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: isDark ? Colors.grey.shade300 : Colors.grey.shade700,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// SCANNER SCREEN
// ─────────────────────────────────────────────────────────────────────────────

class _ScannerScreen extends StatefulWidget {
  final String scannerId;
  const _ScannerScreen({required this.scannerId});

  @override
  State<_ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<_ScannerScreen> {
  final MobileScannerController _controller = MobileScannerController();

  bool    _isScanning   = true;
  bool    _isVerifying  = false;
  String? _lastCode;

  // Historique de la session en cours
  final List<Map<String, dynamic>> _history = [];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // ── Détection QR ─────────────────────────────────────────────────────────

  void _onDetect(BarcodeCapture capture) {
    if (!_isScanning || _isVerifying) return;

    final raw = capture.barcodes.firstOrNull?.rawValue;
    if (raw == null || raw == _lastCode) return;

    setState(() {
      _lastCode    = raw;
      _isScanning  = false;
      _isVerifying = true;
    });

    _verifyTicket(raw);
  }

  // ── Vérification du ticket (3 checks indépendants) ────────────────────────

  Future<void> _verifyTicket(String qrCode) async {
    // TODO: remplacer chaque check par le vrai appel API
    // Ex: final ticketExists = await ticketService.exists(qrCode);
    //     final matchesEvent = await ticketService.matchesEvent(qrCode, widget.scannerId);
    //     final notYetUsed   = await ticketService.isUnused(qrCode);
    await Future.delayed(const Duration(milliseconds: 900));

    final bool ticketExists = qrCode.length > 4;
    final bool matchesEvent = qrCode.startsWith('TKP') || qrCode.length > 8;
    final bool notYetUsed   = DateTime.now().millisecond % 5 != 0;
    final bool isValid      = ticketExists && matchesEvent && notYetUsed;

    String? failReason;
    if (!ticketExists)   failReason = 'Ce ticket n\'existe pas dans le système.';
    else if (!matchesEvent) failReason = 'Ce ticket ne correspond pas à votre événement.';
    else if (!notYetUsed)   failReason = 'Ce ticket a déjà été utilisé.';

    setState(() {
      _history.insert(0, {
        'code'        : qrCode,
        'valid'       : isValid,
        'time'        : TimeOfDay.now().format(context),
        'ticketExists': ticketExists,
        'matchesEvent': matchesEvent,
        'notYetUsed'  : notYetUsed,
        'failReason'  : failReason,
      });
      _isVerifying = false;
    });

    if (mounted) {
      _showResult(
        isValid: isValid,
        qrCode: qrCode,
        failReason: failReason,
        ticketExists: ticketExists,
        matchesEvent: matchesEvent,
        notYetUsed: notYetUsed,
      );
    }
  }

  // ── Bottom sheet résultat ─────────────────────────────────────────────────

  void _showResult({
    required bool   isValid,
    required String qrCode,
    required String? failReason,
    required bool   ticketExists,
    required bool   matchesEvent,
    required bool   notYetUsed,
  }) {
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 36),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            // Icône
            Container(
              width: 72, height: 72,
              decoration: BoxDecoration(
                color: isValid ? Colors.green.shade50 : Colors.red.shade50,
                shape: BoxShape.circle,
              ),
              child: Icon(
                isValid ? Icons.check_circle_rounded : Icons.cancel_rounded,
                color: isValid ? Colors.green.shade600 : Colors.red.shade600,
                size: 44,
              ),
            ),
            const SizedBox(height: 14),

            // Titre
            Text(
              isValid ? 'Ticket valide ✓' : 'Ticket invalide',
              style: GoogleFonts.montserrat(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: isValid ? Colors.green.shade700 : Colors.red.shade700,
              ),
            ),
            const SizedBox(height: 6),

            // Message
            Text(
              isValid
                  ? 'L\'accès est autorisé. Toutes les vérifications sont passées.'
                  : failReason ?? 'Ce ticket est invalide.',
              style: GoogleFonts.montserrat(
                fontSize: 13,
                color: Colors.grey.shade600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            // Détail des 3 vérifications
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Détail des vérifications',
                    style: GoogleFonts.montserrat(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Colors.grey.shade700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _checkRow('Ticket existant dans le système', ticketExists),
                  _checkRow('Correspond à l\'événement autorisé', matchesEvent),
                  _checkRow('Ticket non encore utilisé', notYetUsed),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Code QR tronqué
            Text(
              'QR : ${qrCode.length > 30 ? '${qrCode.substring(0, 30)}…' : qrCode}',
              style: GoogleFonts.robotoMono(
                fontSize: 11,
                color: Colors.grey.shade500,
              ),
            ),
            const SizedBox(height: 22),

            // Boutons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);   // ferme bottom sheet
                      Navigator.pop(context);   // retour Home
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Terminer',
                      style: GoogleFonts.montserrat(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      setState(() {
                        _isScanning = true;
                        _lastCode   = null;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryBlue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Scanner suivant',
                      style: GoogleFonts.montserrat(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ── Ligne check ───────────────────────────────────────────────────────────

  Widget _checkRow(String label, bool passed) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(
            passed ? Icons.check_circle : Icons.cancel,
            color: passed ? Colors.green.shade600 : Colors.red.shade500,
            size: 18,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              style: GoogleFonts.montserrat(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.grey.shade700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // BUILD SCANNER SCREEN
  // ═══════════════════════════════════════════════════════════════════════════

  @override
  Widget build(BuildContext context) {
    final isDark     = Provider.of<ThemeProvider>(context).isDarkMode;
    final scannedOk  = _history.where((e) => e['valid'] == true).length;
    final scannedNok = _history.where((e) => e['valid'] == false).length;

    return Scaffold(
      backgroundColor: isDark ? AppColors.black : Colors.white,
      appBar: AppBar(
        title: Text(
          'Scanner un ticket',
          style: GoogleFonts.montserrat(fontWeight: FontWeight.w700),
        ),
        backgroundColor: isDark ? AppColors.black : null,
        iconTheme: IconThemeData(color: isDark ? Colors.white : null),
      ),
      body: Column(
        children: [

          // ── Caméra + viseur ──────────────────────────────────────────
          Expanded(
            flex: 5,
            child: Stack(
              children: [
                MobileScanner(
                  controller: _controller,
                  onDetect: _onDetect,
                  errorBuilder: (_, error, __) => Center(
                    child: Text(
                      'Erreur caméra : $error',
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),
                ),

                // Cadre viseur
                Center(
                  child: Container(
                    width: 220, height: 220,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: _isVerifying
                            ? Colors.orange
                            : AppColors.primaryBlue,
                        width: 3,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),

                // Overlay vérification
                if (_isVerifying)
                  Container(
                    color: Colors.black45,
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const CircularProgressIndicator(color: Colors.white),
                          const SizedBox(height: 14),
                          Text(
                            'Vérification en cours…',
                            style: GoogleFonts.montserrat(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // ── Panneau bas ───────────────────────────────────────────────
          Expanded(
            flex: 3,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
              color: isDark ? AppColors.black : Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // Statut
                  Center(
                    child: Text(
                      _isVerifying
                          ? 'Vérification en cours…'
                          : _isScanning
                          ? 'Pointez la caméra vers le QR code du ticket'
                          : 'Résultat affiché',
                      style: GoogleFonts.montserrat(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Compteurs session
                  Row(
                    children: [
                      Expanded(
                        child: _miniStat(
                          label: 'Valides',
                          value: scannedOk,
                          color: Colors.green.shade600,
                          isDark: isDark,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _miniStat(
                          label: 'Invalides',
                          value: scannedNok,
                          color: Colors.red.shade500,
                          isDark: isDark,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _miniStat(
                          label: 'Session',
                          value: _history.length,
                          color: AppColors.primaryBlue,
                          isDark: isDark,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Historique session
                  if (_history.isNotEmpty) ...[
                    Text(
                      'Derniers scans',
                      style: GoogleFonts.montserrat(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Colors.grey.shade500,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Expanded(
                      child: ListView.separated(
                        itemCount: _history.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 4),
                        itemBuilder: (_, i) {
                          final item = _history[i];
                          final code = item['code'].toString();
                          return Row(
                            children: [
                              Icon(
                                item['valid'] == true
                                    ? Icons.check_circle
                                    : Icons.cancel,
                                size: 15,
                                color: item['valid'] == true
                                    ? Colors.green.shade600
                                    : Colors.red.shade500,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  code.length > 28
                                      ? '${code.substring(0, 28)}…'
                                      : code,
                                  style: GoogleFonts.robotoMono(
                                    fontSize: 11,
                                    color: isDark
                                        ? Colors.grey.shade400
                                        : Colors.grey.shade700,
                                  ),
                                ),
                              ),
                              Text(
                                item['time'].toString(),
                                style: GoogleFonts.montserrat(
                                  fontSize: 10,
                                  color: Colors.grey.shade500,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Mini compteur ─────────────────────────────────────────────────────────

  Widget _miniStat({
    required String label,
    required int    value,
    required Color  color,
    required bool   isDark,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Text(
            value.toString(),
            style: GoogleFonts.montserrat(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          Text(
            label,
            style: GoogleFonts.montserrat(
              fontSize: 10,
              color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}