// Vercel serverless function — bikin Snap token Midtrans (KantinKilat)
// TIDAK memakai Next.js. Server Key tidak pernah dikirim ke browser.
//
// Environment variable di Vercel > Settings > Environment Variables:
//   MIDTRANS_SERVER_KEY    = server key Midtrans (wajib)
//   MIDTRANS_IS_PRODUCTION = true untuk produksi; default = sandbox

module.exports = async function handler(req, res) {
  res.setHeader('Access-Control-Allow-Origin', '*');
  if (req.method !== 'POST') {
    res.setHeader('Allow', 'POST');
    return res.status(405).json({ error: 'method_not_allowed' });
  }

  var serverKey = process.env.MIDTRANS_SERVER_KEY;
  if (!serverKey) {
    return res.status(500).json({ error: 'MIDTRANS_SERVER_KEY belum diisi di Vercel' });
  }

  var body = req.body || {};
  var paket = body.paket || 'prioritas';
  var daftarHarga = {
    prioritas: { harga: 10000, nama: 'KantinKilat Kartu Langganan' },
    dukung: { harga: 5000, nama: 'Dukung KantinKilat' }
  };
  var item = daftarHarga[paket];
  if (!item) return res.status(400).json({ error: 'paket_tidak_dikenal' });

  var orderId = 'KK-' + Date.now() + '-' + Math.random().toString(36).slice(2, 7);
  var payload = {
    transaction_details: {
      order_id: orderId,
      gross_amount: item.harga
    },
    item_details: [{
      id: paket,
      name: item.nama,
      price: item.harga,
      quantity: 1
    }],
    customer_details: {
      first_name: String(body.nama || 'Mahasiswa').slice(0, 50),
      email: String(body.email || '').slice(0, 100)
    }
  };

  var base = process.env.MIDTRANS_IS_PRODUCTION === 'true'
    ? 'https://api.midtrans.com'
    : 'https://api.sandbox.midtrans.com';

  try {
    var r = await fetch(base + '/v1/transactions', {
      method: 'POST',
      headers: {
        Authorization: 'Basic ' + Buffer.from(serverKey + ':').toString('base64'),
        'Content-Type': 'application/json',
        Accept: 'application/json'
      },
      body: JSON.stringify(payload)
    });
    var data = await r.json();
    if (!r.ok || !data.token) {
      return res.status(r.status || 502).json({
        error: 'midtrans_gagal',
        detail: data.error_messages || data
      });
    }
    return res.status(200).json({ token: data.token, order_id: orderId });
  } catch (e) {
    return res.status(502).json({
      error: 'network_gagal',
      detail: String((e && e.message) || e)
    });
  }
};
