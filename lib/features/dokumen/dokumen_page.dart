import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import './providers/dokumen_provider.dart';
import 'controllers/peraturan_controller.dart';
import '../../widgets/app_bar_widget.dart';
import './widgets/hero_section_widget.dart';
import './widgets/jenis_list_widget.dart';
import './widgets/error_state_widget.dart';

class DokumenPage extends StatefulWidget {
  const DokumenPage({super.key});

  @override
  State<DokumenPage> createState() => _DokumenPageState();
}

class _DokumenPageState extends State<DokumenPage> {
  final ScrollController _scrollController = ScrollController();
  bool _isScrolled = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.offset > 80 && !_isScrolled) {
      setState(() => _isScrolled = true);
    } else if (_scrollController.offset <= 80 && _isScrolled) {
      setState(() => _isScrolled = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) =>
      DokumenProvider(
        PeraturanController(
          onStateChanged: () {},
        ),
      )..loadJenis(),
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBarWidget(isScrolled: _isScrolled),
        body: Consumer<DokumenProvider>(
          builder: (context, provider, _) {
            if (provider.isLoading) {
              return const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 12),
                    Text(
                      "Sedang Memuat data...",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              );
            }

            if (provider.errorMessage != null) {
              return ErrorStateWidget(
                message: provider.errorMessage!,
                onRetry: provider.loadJenis,
              );
            }

            if (provider.jenisList.isEmpty) {
              return const Center(
                child: Text("Tidak ada jenis dokumen"),
              );
            }

            return RefreshIndicator(
              onRefresh: provider.loadJenis,
              child: CustomScrollView(
                controller: _scrollController,
                slivers: [
                  const SliverToBoxAdapter(
                    child: HeroSectionWidget(
                      title: "Dokumen Hukum",
                      subtitle:
                      "Pilih Kategori Dokumen Hukum",
                    ),
                  ),

                  JenisListWidget(
                    jenisList: provider.jenisList,
                  ),

                  const SliverToBoxAdapter(
                    child: SizedBox(height: 20),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}