import 'profile.dart';
import 'skill.dart';

/// Data profil yang ditampilkan aplikasi. Ubah di sini untuk mengganti isi halaman.
Profile buatProfilSaya() => Profile(
  nama: 'Hasan Muhamad Sholeh',
  nim: '24552011092',
  jurusan: 'Teknik Informatika',
  kampus: 'Universitas Teknologi Bandung',
  kelas: 'TIF K24 A',
  email: 'hasan@gmail.com',
  telepon: '0812-3456-7890',
  github: 'github.com/HasanMu',
  status: StatusMahasiswa.aktif,
  hobi: ['Nonton YouTube', 'Dengar musik', 'Baca komik', 'Main game'],
  skill: const [
    Skill('PHP', KategoriSkill.backend),
    Skill('Laravel', KategoriSkill.backend),
    Skill('ExpressJS', KategoriSkill.backend),
    Skill('Fastify', KategoriSkill.backend),
    Skill('JavaScript', KategoriSkill.frontend),
    Skill('ReactJS', KategoriSkill.frontend),
    Skill('jQuery', KategoriSkill.frontend),
    Skill('CSS', KategoriSkill.frontend),
    Skill('Tailwind CSS', KategoriSkill.frontend),
    Skill('React Native', KategoriSkill.mobile),
    Skill('PostgreSQL', KategoriSkill.database),
    Skill('MySQL', KategoriSkill.database),
  ],
);
