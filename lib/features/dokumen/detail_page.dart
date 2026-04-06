import 'dart:io';
import 'package:flutter/material.dart';
import 'package:open_file/open_file.dart';
import '../../models/peraturan_model.dart';
import '../../core/utils/file_utils.dart';
import 'pdf_viewer_page.dart';
import './widgets/detail_info_card.dart';
import './widgets/detail_action_buttons.dart';
import './widgets/hero_section_widget.dart';
import './widgets/abstrak_button_widget.dart';

class DetailPage extends StatefulWidget {
  final Peraturan data;

  const DetailPage({
    super.key,
    required this.data,
  });

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  String? localPath;
  bool loading = false;
  double downloadProgress = 0;
  bool _initialLoading = true;

  final ScrollController _scrollController = ScrollController();
  bool isScrolled = false;

  @override
  void initState() {
    super.initState();

    _initLoad(); // ✅ panggil loading awal

    _scrollController.addListener(() {
      if (_scrollController.offset > 200 && !isScrolled) {
        setState(() => isScrolled = true);
      } else if (_scrollController.offset <= 200 && isScrolled) {
        setState(() => isScrolled = false);
      }
    });
  }

  // ✅ SIMULASI / TUNGGU API
  Future<void> _initLoad() async {
    await Future.delayed(const Duration(seconds: 2));
    // 👉 ganti dengan API call kalau ada

    if (!mounted) return;

    setState(() {
      _initialLoading = false;
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> openPdf() async {
    setState(() {
      loading = true;
      downloadProgress = 0;
    });

    final path = await FileUtils.downloadPdf(
      widget.data.urlDownload,
      '${widget.data.id}.pdf',
          (progress) {
        setState(() {
          downloadProgress = progress;
        });
      },
    );

    if (!mounted) return;

    setState(() {
      localPath = path;
      loading = false;
    });

    if (path == null) {
      _showSnack("Gagal membuka dokumen PDF", Colors.red);
    } else {
      _navigateToPdfViewer(path);
    }
  }

  Future<void> downloadPdf() async {
    setState(() {
      loading = true;
      downloadProgress = 0;
    });

    final path = await FileUtils.downloadPdf(
      widget.data.urlDownload,
      '${widget.data.id}.pdf',
          (progress) {
        setState(() {
          downloadProgress = progress;
        });
      },
    );

    if (!mounted) return;

    setState(() {
      loading = false;
      localPath = path;
    });

    if (path != null && File(path).existsSync()) {
      _showSnack("PDF berhasil diunduh & dibuka", Colors.green);
      await OpenFile.open(path);
    } else {
      _showSnack("Gagal mengunduh PDF", Colors.red);
    }
  }

  void _viewDownloadedPdf() {
    if (localPath != null) {
      _navigateToPdfViewer(localPath!);
    } else {
      _showSnack("Dokumen belum diunduh.", Colors.orange);
    }
  }

  void _navigateToPdfViewer(String filePath) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PdfViewerPage(
          filePath: filePath,
          title: widget.data.judul,
        ),
      ),
    );
  }

  void _showSnack(String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Widget _buildDownloadProgress() {
    if (!loading) return const SizedBox();

    return Container(
      margin: const EdgeInsets.only(top: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Mengunduh Dokumen...",
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: downloadProgress,
            minHeight: 6,
            borderRadius: BorderRadius.circular(10),
          ),
          const SizedBox(height: 8),
          Text(
            "${(downloadProgress * 100).toStringAsFixed(0)} %",
            style: const TextStyle(fontWeight: FontWeight.w500),
          )
        ],
      ),
    );
  }

  Widget _badge(IconData icon, String value, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Text(
            "$value $label",
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsBadges() {
    final viewCount = widget.data.jumlahView;
    final downloadCount = widget.data.jumlahDownload;
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _badge(Icons.remove_red_eye_rounded, viewCount.toString(),
              "Dilihat", Colors.blue),
          const SizedBox(width: 20),
          _badge(Icons.download_rounded, downloadCount.toString(),
              "Diunduh", Colors.green),
        ],
      ),
    );
  }

  Widget _sampulGambar() {
    final coverUrl = widget.data.urlSampul;
    final bool hasImage = coverUrl.trim().isNotEmpty;
    if (!hasImage) return const SizedBox();
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Center(
              child: GestureDetector(
                onTap: () {
                  _coverPreview(coverUrl);
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    coverUrl,
                    height: 280,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _imagePlaceholder(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      color: Colors.grey.shade200,
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(
            Icons.image_not_supported_rounded,
            size: 50,
            color: Colors.grey,
          ),
          SizedBox(height: 10),
          Text(
            "Sampul gambar tidak tersedia",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.grey,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  void _coverPreview(String url) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(backgroundColor: Colors.black),
          body: Center(
            child: InteractiveViewer(
              child: Image.network(url),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: Stack(
        children: [
          CustomScrollView(
            controller: _scrollController,
            slivers: [
              SliverToBoxAdapter(
                child: HeroSectionWidget(
                  title: "Detail Dokumen Hukum",
                  subtitle: widget.data.jenis,
                ),
              ),
              SliverToBoxAdapter(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                    BorderRadius.vertical(top: Radius.circular(24)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        DetailInfoCard(data: widget.data),
                        const SizedBox(height: 24),
                        AbstrakButtonWidget(
                          urlAbstrak: widget.data.urlabstrak,
                          fileName: widget.data.id.toString(),
                        ),
                        const SizedBox(height: 24),
                        DetailActionButtons(
                          loading: loading,
                          localPath: localPath,
                          onOpenPdf: openPdf,
                          onDownloadPdf: downloadPdf,
                          onViewDownloadedPdf: _viewDownloadedPdf,
                        ),
                        _buildDownloadProgress(),
                        const SizedBox(height: 30),
                        _buildStatsBadges(),
                        const SizedBox(height: 30),
                        if (widget.data.urlSampul.isNotEmpty)
                          _sampulGambar(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          if (_initialLoading)
            Container(
              color: Colors.white,
              child: const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 16),
                    Text(
                      "Sedang memuat...",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            left: 16,
            child: Material(
              color: Colors.white.withValues(alpha: 0.9),
              borderRadius: BorderRadius.circular(14),
              elevation: 4,
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () => Navigator.pop(context),
                child: const Padding(
                  padding: EdgeInsets.all(10),
                  child: Icon(
                    Icons.arrow_back_ios_new,
                    size: 18,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}