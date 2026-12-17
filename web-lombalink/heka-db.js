/* ============================================================
   heka-db.js — sambungan Supabase untuk LombaLink & KantinKilat
   Tahap 1: daftar (waitlist) + login/akun sederhana.

   Tidak pakai bundler. Supabase JS dimuat dari CDN saat dibutuhkan.

   Cara pakai di HTML:
     <script src="heka-db.js"></script>
     <script>
       HekaDB.init({ url: '...', anonKey: '...', aplikasi: 'kantinkilat' });
     </script>
   ============================================================ */
(function (global) {
  'use strict';

  var cfg = {
    url: '',
    anonKey: '',
    aplikasi: 'kantinkilat',
    cdn: 'https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2/+esm'
  };
  var client = null;
  var loading = null;

  function siap() {
    if (client) return Promise.resolve(client);
    if (loading) return loading;
    if (!cfg.url || !cfg.anonKey) {
      return Promise.reject(new Error('supabase_belum_dikonfigurasi'));
    }
    loading = import(cfg.cdn).then(function (mod) {
      client = mod.createClient(cfg.url, cfg.anonKey, {
        auth: { persistSession: true, autoRefreshToken: true }
      });
      return client;
    }).catch(function (e) {
      loading = null;
      throw e;
    });
    return loading;
  }

  function init(opsi) {
    cfg.url = (opsi && opsi.url) || cfg.url;
    cfg.anonKey = (opsi && opsi.anonKey) || cfg.anonKey;
    cfg.aplikasi = (opsi && opsi.aplikasi) || cfg.aplikasi;
    return API;
  }

  /* ---------------- daftar (tanpa perlu login) ---------------- */
  function daftar(data) {
    var baris = {
      nama: (data.nama || '').trim(),
      email: (data.email || '').trim().toLowerCase(),
      kampus: (data.kampus || '').trim(),
      peran: (data.peran || '').trim(),
      paket: data.paket || 'gratis',
      sumber: data.sumber || cfg.aplikasi,
      catatan: data.catatan || ''
    };
    if (!baris.nama || !baris.email) {
      return Promise.reject(new Error('nama_email_wajib'));
    }
    return siap().then(function (sb) {
      return sb.from('pendaftar').insert(baris);
    }).then(function (res) {
      if (res.error) {
        // 23505 = email + paket sudah pernah daftar
        if (res.error.code === '23505') {
          var e = new Error('sudah_terdaftar');
          e.code = 'sudah_terdaftar';
          throw e;
        }
        throw new Error(res.error.message || 'gagal_simpan');
      }
      return null;
    });
  }

  /* ---------------- akun ---------------- */
  function daftarAkun(data) {
    var email = (data.email || '').trim().toLowerCase();
    var sandi = data.sandi || '';
    if (!email || sandi.length < 6) {
      return Promise.reject(new Error('email_atau_sandi_tidak_valid'));
    }
    return siap().then(function (sb) {
      return sb.auth.signUp({
        email: email,
        password: sandi,
        options: {
          data: {
            nama: (data.nama || '').trim(),
            peran: data.peran || 'mahasiswa',
            kampus: (data.kampus || '').trim(),
            whatsapp: (data.whatsapp || '').trim()
          }
        }
      });
    }).then(function (res) {
      if (res.error) throw new Error(res.error.message || 'gagal_daftar_akun');
      return res.data;
    });
  }

  function masuk(email, sandi) {
    return siap().then(function (sb) {
      return sb.auth.signInWithPassword({
        email: (email || '').trim().toLowerCase(),
        password: sandi || ''
      });
    }).then(function (res) {
      if (res.error) throw new Error(res.error.message || 'gagal_masuk');
      return res.data;
    });
  }

  function keluar() {
    return siap().then(function (sb) { return sb.auth.signOut(); });
  }

  function sesiSekarang() {
    return siap().then(function (sb) {
      return sb.auth.getSession();
    }).then(function (res) {
      return (res.data && res.data.session) || null;
    });
  }

  function profilSekarang() {
    return siap().then(function (sb) {
      return sb.auth.getUser().then(function (res) {
        var user = res.data && res.data.user;
        if (!user) return null;
        return sb.from('profil').select('*').eq('id', user.id).maybeSingle().then(function (p) {
          return {
            id: user.id,
            email: user.email,
            nama: (p.data && p.data.nama) || (user.user_metadata && user.user_metadata.nama) || '',
            peran: (p.data && p.data.peran) || 'mahasiswa',
            kampus: (p.data && p.data.kampus) || '',
            whatsapp: (p.data && p.data.whatsapp) || ''
          };
        });
      });
    });
  }

  /* pendaftaran milik user yang sedang login */
  function pendaftaranSaya() {
    return siap().then(function (sb) {
      return sb.from('pendaftar')
        .select('id, paket, status, created_at')
        .order('created_at', { ascending: false });
    }).then(function (res) {
      if (res.error) throw new Error(res.error.message);
      return res.data || [];
    });
  }

  /* ---------------- app view: lomba / menu / pesanan ---------------- */
  function daftarLomba() {
    return siap().then(function (sb) {
      return sb.from('lomba')
        .select('id, judul, penyelenggara, kategori, deadline, lokasi, deskripsi, link')
        .order('deadline', { ascending: true });
    }).then(function (res) {
      if (res.error) throw new Error(res.error.message || 'gagal_memuat_lomba');
      return res.data || [];
    });
  }

  function daftarMenu() {
    return siap().then(function (sb) {
      return sb.from('menu_kantin')
        .select('id, nama, kantin, kategori, harga, deskripsi, tersedia')
        .order('kategori', { ascending: true })
        .order('nama', { ascending: true });
    }).then(function (res) {
      if (res.error) throw new Error(res.error.message || 'gagal_memuat_menu');
      return res.data || [];
    });
  }

  function buatPesanan(data) {
    return siap().then(function (sb) {
      return sb.auth.getUser().then(function (res) {
        var user = res.data && res.data.user;
        if (!user) throw new Error('belum_masuk');
        return sb.from('pesanan').insert({
          user_id: user.id,
          nama: (data && data.nama) || '',
          email: (data && data.email) || '',
          items: (data && data.items) || [],
          total: (data && Number(data.total)) || 0,
          catatan: (data && data.catatan) || '',
          status: 'baru'
        });
      });
    }).then(function (res) {
      if (res && res.error) throw new Error(res.error.message || 'gagal_pesan');
      return null;
    });
  }

  function statistik() {
    return siap().then(function (sb) {
      return sb.rpc('statistik_pendaftar');
    }).then(function (res) {
      if (res.error) return 0;
      var row = Array.isArray(res.data) ? res.data[0] : res.data;
      return (row && Number(row.total)) || 0;
    }).catch(function () { return 0; });
  }

  var API = {
    init: init,
    siap: siap,
    daftar: daftar,
    daftarAkun: daftarAkun,
    masuk: masuk,
    keluar: keluar,
    sesiSekarang: sesiSekarang,
    profilSekarang: profilSekarang,
    pendaftaranSaya: pendaftaranSaya,
    daftarLomba: daftarLomba,
    daftarMenu: daftarMenu,
    buatPesanan: buatPesanan,
    statistik: statistik,
    get konfigurasi() { return { aplikasi: cfg.aplikasi, terisi: !!cfg.url }; }
  };

  global.HekaDB = API;
})(typeof window !== 'undefined' ? window : globalThis);
