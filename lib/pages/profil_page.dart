import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/hobi_cubit.dart';
import '../models/profile.dart';
import '../models/skill.dart';
import '../widgets/hobby_item.dart';
import '../widgets/info_card.dart';
import '../widgets/latar_kontur.dart';
import '../widgets/profile_header.dart';
import '../widgets/section_header.dart';
import '../widgets/skill_item.dart';
import '../widgets/tambah_hobi_dialog.dart';

class ProfilPage extends StatefulWidget {
  const ProfilPage({
    super.key,
    required this.profile,
    required this.onGantiTema,
  });

  final Profile profile;

  /// Dipanggil dengan `true` bila pengguna ingin mode gelap.
  final ValueChanged<bool> onGantiTema;

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  KategoriSkill? _filter;
  final _gulirHobi = ScrollController();

  @override
  void dispose() {
    _gulirHobi.dispose();
    super.dispose();
  }

  Profile get _p => widget.profile;

  List<InfoItem> get _dataDiri => [
    InfoItem(Icons.badge_outlined, 'NIM', _p.nim, bisaDisalin: true),
    InfoItem(Icons.school_outlined, 'Jurusan', _p.jurusan),
    if (_p.kampus.isNotEmpty)
      InfoItem(Icons.account_balance_outlined, 'Kampus', _p.kampus),
    if (_p.kelas.isNotEmpty) InfoItem(Icons.groups_outlined, 'Kelas', _p.kelas),
  ];

  List<InfoItem> get _kontak => [
    InfoItem(Icons.mail_outline_rounded, 'Email', _p.email, bisaDisalin: true),
    InfoItem(Icons.phone_outlined, 'Telepon', _p.telepon, bisaDisalin: true),
    if (_p.github.isNotEmpty)
      InfoItem(Icons.code_rounded, 'GitHub', _p.github, bisaDisalin: true),
  ];

  Future<void> _tambahHobi() async {
    final hobi = await tampilkanDialogTambahHobi(
      context,
      sudahAda: _p.punyaHobi,
    );
    if (hobi == null || !mounted) return;
    context.read<HobiCubit>().tambah(hobi);
    _pesan('$hobi ditambahkan');
    // Hobi baru ada di ujung daftar; gulirkan supaya langsung terlihat.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_gulirHobi.hasClients) {
        _gulirHobi.animateTo(
          _gulirHobi.position.maxScrollExtent,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _hapusHobi(String hobi) {
    final cubit = context.read<HobiCubit>();
    final posisi = cubit.hapus(hobi);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('$hobi dihapus'),
          action: SnackBarAction(
            label: 'Urungkan',
            onPressed: () => cubit.sisipkan(posisi, hobi),
          ),
        ),
      );
  }

  void _pesan(String teks) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(teks)));
  }

  // ---- Bagian-bagian halaman ----

  Widget _daftarInfo(String judul, List<InfoItem> item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(judul: judul),
        const SizedBox(height: 12),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: item.length,
          itemBuilder: (context, i) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: InfoCard(item: item[i]),
          ),
        ),
      ],
    );
  }

  Widget _bagianHobi(List<String> daftar) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          judul: 'Hobi',
          keterangan: 'Ketuk X untuk menghapus, atau tambah yang baru.',
          aksi: FilledButton.tonalIcon(
            onPressed: _tambahHobi,
            icon: const Icon(Icons.add_rounded),
            label: const Text('Tambah'),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 150,
          child: daftar.isEmpty
              ? Center(
                  child: Text(
                    'Belum ada hobi. Tambahkan yang pertama.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                )
              : ListView.builder(
                  controller: _gulirHobi,
                  scrollDirection: Axis.horizontal,
                  clipBehavior: Clip.none,
                  itemCount: daftar.length,
                  itemBuilder: (context, i) => Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: HobbyItem(
                      hobi: daftar[i],
                      onHapus: () => _hapusHobi(daftar[i]),
                    ),
                  ),
                ),
        ),
      ],
    );
  }

  Widget _bagianSkill() {
    final tampil = _p.skillMenurut(_filter);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          judul: 'Skill',
          keterangan:
              '${_p.skill.length} teknologi yang dipakai, dan masih bertambah.',
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ChoiceChip(
              label: const Text('Semua'),
              selected: _filter == null,
              onSelected: (_) => setState(() => _filter = null),
            ),
            for (final k in KategoriSkill.values)
              ChoiceChip(
                avatar: Icon(k.ikon, size: 18),
                label: Text('${k.label} (${_p.skillMenurut(k).length})'),
                selected: _filter == k,
                onSelected: (_) =>
                    setState(() => _filter = _filter == k ? null : k),
              ),
          ],
        ),
        const SizedBox(height: 14),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: GridView.builder(
            key: ValueKey(_filter),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 230,
              mainAxisExtent: 68,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            itemCount: tampil.length,
            itemBuilder: (context, i) => SkillItem(skill: tampil[i]),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // Rebuild halaman tiap daftar hobi berubah (ringkasan di header ikut diperbarui).
    final hobi = context.watch<HobiCubit>().state;
    final gelap = Theme.of(context).brightness == Brightness.dark;
    final header = ProfileHeader(
      profile: _p,
      gelap: gelap,
      onGantiTema: () => widget.onGantiTema(!gelap),
    );

    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: LatarKontur()),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, c) {
                final lebar = c.maxWidth;
                final duaKolom = lebar >= 900;
                final pad = lebar >= 600 ? 24.0 : 16.0;

                final isi = <Widget>[
                  _daftarInfo('Data diri', _dataDiri),
                  _daftarInfo('Kontak', _kontak),
                  _bagianHobi(hobi),
                  _bagianSkill(),
                ];
                final jarak = const SizedBox(height: 28);

                return SingleChildScrollView(
                  padding: EdgeInsets.all(pad),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: duaKolom ? 1120 : 680,
                      ),
                      child: duaKolom
                          ? Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(width: 360, child: header),
                                const SizedBox(width: 28),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      for (final w in isi) ...[
                                        w,
                                        if (w != isi.last) jarak,
                                      ],
                                    ],
                                  ),
                                ),
                              ],
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                header,
                                jarak,
                                for (final w in isi) ...[
                                  w,
                                  if (w != isi.last) jarak,
                                ],
                              ],
                            ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
