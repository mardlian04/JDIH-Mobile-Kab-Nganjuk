import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:open_file/open_file.dart';
import '../../models/peraturan_model.dart';
import 'providers/detail_provider.dart';
import './widgets/download_progress_widget.dart';
import './widgets/stats_badge_widget.dart';
import './widgets/cover_image_widget.dart';
import './widgets/detail_info_card.dart';
import './widgets/detail_action_buttons.dart';
import './widgets/hero_section_widget.dart';
import './widgets/abstrak_button_widget.dart';

class DetailPage extends StatelessWidget {
  final Peraturan data;

  const DetailPage({super.key, required this.data});

  Future<void> _initLoad() async {
    await Future.delayed(const Duration(milliseconds: 800));
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _initLoad(),
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text(
                    "Memuat data...",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  )
                ],
              ),
            ),
          );
        }

        return ChangeNotifierProvider(
          create: (_) => DetailProvider(),
          child: Scaffold(
            backgroundColor: Colors.grey[50],
            body: Stack(
              children: [
                Consumer<DetailProvider>(
                  builder: (context, provider, _) {
                    return CustomScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      slivers: [
                        SliverToBoxAdapter(
                          child: HeroSectionWidget(
                            title: "Detail Dokumen Hukum",
                            subtitle: data.jenis,
                          ),
                        ),
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              children: [
                                DetailInfoCard(data: data),
                                const SizedBox(height: 20),
                                AbstrakButtonWidget(
                                  urlAbstrak: data.urlabstrak,
                                  fileName: data.id.toString(),
                                ),
                                const SizedBox(height: 20),
                                DetailActionButtons(
                                  loading: provider.loading,
                                  localPath: provider.localPath,
                                  onOpenPdf: () async {
                                    final path =
                                    await provider.openPdf(data);
                                    if (!context.mounted) return;
                                    if (path == null) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content:
                                          Text("Gagal membuka PDF"),
                                        ),
                                      );
                                      return;
                                    }
                                    Navigator.pushNamed(
                                      context,
                                      '/pdf-viewer',
                                      arguments: {
                                        "path": path,
                                        "title": data.judul,
                                      },
                                    );
                                  },
                                  onDownloadPdf: () async {
                                    final messenger =
                                    ScaffoldMessenger.of(context);

                                    final path =
                                    await provider.downloadPdf(data);

                                    if (!context.mounted) return;

                                    if (path == null) {
                                      messenger.showSnackBar(
                                        const SnackBar(
                                            content:
                                            Text("Gagal download")),
                                      );
                                      return;
                                    }

                                    messenger.showSnackBar(
                                      const SnackBar(
                                          content: Text(
                                              "PDF berhasil diunduh")),
                                    );

                                    final result =
                                    await OpenFile.open(path);

                                    if (result.type != ResultType.done) {
                                      messenger.showSnackBar(
                                        const SnackBar(
                                            content: Text(
                                                "Tidak bisa membuka file")),
                                      );
                                    }
                                  },
                                  onViewDownloadedPdf: () async {
                                    if (provider.localPath == null) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content:
                                          Text("Belum ada file"),
                                        ),
                                      );
                                      return;
                                    }
                                    final file =
                                    File(provider.localPath!);
                                    final exists =
                                    await file.exists();
                                    if (!context.mounted) return;
                                    if (!exists) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                              "File tidak ditemukan"),
                                        ),
                                      );
                                      return;
                                    }
                                    await OpenFile.open(
                                        provider.localPath!);
                                  },
                                ),
                                DownloadProgressWidget(
                                  loading: provider.loading,
                                  progress:
                                  provider.downloadProgress,
                                ),
                                const SizedBox(height: 30),
                                StatsBadgeWidget(
                                  view: data.jumlahView,
                                  download: data.jumlahDownload,
                                ),
                                const SizedBox(height: 30),
                                CoverImageWidget(
                                  url: data.urlSampul,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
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
                      onTap: () =>
                          Navigator.of(context).maybePop(),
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
          ),
        );
      },
    );
  }
}