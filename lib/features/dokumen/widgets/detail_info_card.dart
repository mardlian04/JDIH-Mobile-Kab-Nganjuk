import 'package:flutter/material.dart';
import '../../../models/peraturan_model.dart';
import 'package:flutter_html/flutter_html.dart';

class DetailInfoCard extends StatelessWidget {
  final Peraturan data;

  const DetailInfoCard({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildTitleSection(),
        const SizedBox(height: 10),

        _buildSectionCard(
          title: "Informasi Hukum",
          children: [
            _info("Jenis Peraturan", data.jenis),
            _info("Tipe Dokumen", data.tipeDokumen ?? "-"),
            _info("T.E.U", 'Pemerintah ${data.tempatTerbit}'),
            _info("Nomor", data.nomor),
            _info("Tahun", data.tahunPengundangan),
            _info("Tanggal Penetapan", data.tanggalPenetapan),
            _info("Tempat Penetapan", data.tempatTerbit),
            _info("Tanggal Pengundangan", data.tanggalPengundangan),
            _info("Bahasa", data.bahasa),
            _info("Singkatan Jenis", data.singkatanJenis),
            _info("Status", _formatStatus(data.status)),
            _info("Subjek", data.jenis),
            _info("Bidang Hukum", data.bidangHukum ?? "-"),
            _info("Penandatangan", data.penandatangan ?? "-"),
            _info("Lokasi", data.lokasi),
            _info("Sumber", data.sumber),
            _info("Pemrakarsa", data.pemrakarsa),
            _info("Urusan Pemerintahan", data.urusanPemerintahan),
          ],
        ),

        const SizedBox(height: 10),

        _buildSectionCard(
          title: "Peraturan Terkait",
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: (data.peraturanTerkait.isEmpty ||
                  data.peraturanTerkait.join("").trim().isEmpty)
                  ? const Text("Data Belum Tersedia")
                  : Html(
                data: data.peraturanTerkait.join(""),
              ),
            ),
          ],
        ),
      ],
    );
  }

  String _formatStatus(dynamic status) {
    if (status == null) return "Tidak Berlaku";
    return status.toString().trim() == "1"
        ? "Berlaku"
        : "Tidak Berlaku";
  }

  Widget _buildTitleSection() {
    return _buildSectionCard(
      title: "Judul Peraturan",
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          child: Text(
            data.judul,
            textAlign: TextAlign.justify,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              height: 1.5,
            ),
          ),
        )
      ],
    );
  }

  Widget _buildSectionCard({
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 4,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding:
            const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: const BoxDecoration(
              color: Color(0xFF0D47A1),
              borderRadius:
              BorderRadius.vertical(top: Radius.circular(8)),
            ),
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 6),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius:
              BorderRadius.vertical(bottom: Radius.circular(8)),
            ),
            child: Column(children: children),
          ),
        ],
      ),
    );
  }

  Widget _info(String label, String value) {
    return Padding(
      padding:
      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 4,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 12.5,
                color: Colors.black54,
              ),
            ),
          ),
          const Text(
            ":",
            style: TextStyle(fontSize: 12.5),
          ),
          const SizedBox(width: 6),
          Expanded(
            flex: 6,
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}