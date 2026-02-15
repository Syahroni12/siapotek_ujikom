<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Keranjang;
use App\Models\penjualan;
use App\Models\penjualan_detail;
use App\Models\tabel_obat;
use App\Models\tabel_pelanggan;
use Illuminate\Support\Facades\DB;
use RealRashid\SweetAlert\Facades\Alert;

use function Laravel\Prompts\table;

class KeranjangController extends Controller
{
    // ==============================
    // TAMPIL KERANJANG
    // ==============================

    public function updateQtyAjax(Request $request)
    {
        $item = Keranjang::find($request->id);

        if (!$item) {
            return response()->json(['error' => 'Item tidak ditemukan']);
        }

        $stok = $item->obat->stok;

        if ($request->qty > $stok) {
            return response()->json([
                'error' => 'Stok tidak mencukupi'
            ]);
        }

        if ($request->qty < 1) {
            $request->qty = 1;
        }

        $item->update(['qty' => $request->qty]);

        return response()->json([
            'success' => true,
            'subtotal' => $item->qty * $item->obat->harga_jual
        ]);
    }

    public function index()
    {
        $id_pelanggan = tabel_pelanggan::where('id_user', auth()->user()->id)->first();
        $keranjang = Keranjang::with('obat')
            ->where('kd_pelanggan', $id_pelanggan->kd_pelanggan)
            ->get();

        return view('pelanggan.checkout', compact('keranjang'));
    }

    // ==============================
    // TAMBAH KE KERANJANG
    // ==============================
    public function tambah($kd_obat)
    {
        dump(auth()->user()->pelanggan->kd_pelanggan);
        $id_pelanggan = tabel_pelanggan::where('id_user', auth()->user()->id)->first();
        // dump(auth()->user()->pelanggan->kd_pelanggan);
        $obat = tabel_obat::where('kd_obat', $kd_obat)->first();

        if (!$obat) {
            Alert::error('Obat tidak ditemukan');
            return redirect()->back();
        }

        // cek apakah sudah ada di keranjang
        $keranjang = Keranjang::where('kd_pelanggan', $id_pelanggan->kd_pelanggan)
            ->where('kd_obat', $kd_obat)
            ->first();

        if ($keranjang) {

            // VALIDASI STOK
            if ($keranjang->qty + 1 > $obat->stok) {
                Alert::error('Stok tidak mencukupi', 'Stok ' . $obat->nm_obat . ' hanya tersisa ' . $obat->stok);
                return redirect()->back();
            }

            $keranjang->increment('qty');
        } else {

            // VALIDASI STOK
            if ($obat->stok < 1) {
                Alert::error('Stok habis', 'Stok ' . $obat->nm_obat . ' habis');
                return redirect()->back();
            }

            Keranjang::create([
                'kd_pelanggan' => $id_pelanggan->kd_pelanggan,
                'kd_obat'      => $kd_obat,
                'qty'          => 1
            ]);
        }

        Alert::success('Berhasil ditambahkan ke keranjang');
        return redirect()->back();
    }

    public function updateQty(Request $request)
    {
        foreach ($request->qty as $id => $qty) {

            $item = Keranjang::find($id);
            $stok = $item->obat->stok;

            if ($qty > $stok) {
                return back()->with(
                    'error',
                    'Qty melebihi stok untuk ' . $item->obat->nm_obat
                );
            }

            $item->update(['qty' => $qty]);
        }

        return back()->with('success', 'Jumlah berhasil diperbarui');
    }


    public function checkout(Request $request)
    {
        if (!$request->items) {
            Alert::error('Pilih obat terlebih dahulu');
            return back()->with('error', 'Pilih obat terlebih dahulu');
        }

        $pelanggan = auth()->user()->pelanggan->kd_pelanggan;

        try {

            DB::beginTransaction();

            // ✅ GENERATE NOTA OTOMATIS
            $last = penjualan::orderBy('nota', 'desc')->first();

            if (!$last) {
                $nota = 'NJ001';
            } else {
                $no   = (int) substr($last->nota, 2);
                $nota = 'NJ' . str_pad($no + 1, 3, '0', STR_PAD_LEFT);
            }

            $total = 0;

            $items = Keranjang::whereIn('id', $request->items)->get();

            foreach ($items as $item) {

                $obat = tabel_obat::where('kd_obat', $item->kd_obat)
                    ->lockForUpdate()
                    ->first();

                if ($item->qty > $obat->stok) {
                    return back()->with(
                        'error',
                        'Stok ' . $obat->nm_obat . ' tidak cukup'
                    );
                }

                $total += $obat->harga_jual * $item->qty;
            }

            // simpan header
            penjualan::create([
                'nota'         => $nota,
                'tgl_nota'     => now(),
                'kd_pelanggan' => $pelanggan,
                'diskon'       => 0,
                'status'       => 'proses',
                'total_harga'  => $total,
                'total_pembayaran' => $total
            ]);

            // simpan detail + kurangi stok
            foreach ($items as $item) {

                $obat = tabel_obat::where('kd_obat', $item->kd_obat)
                    ->lockForUpdate()
                    ->first();

                penjualan_detail::create([
                    'nota'     => $nota,
                    'kd_obat'  => $item->kd_obat,
                    // 'harga'    => $obat->harga_jual,
                    'qty'      => $item->qty,

                    'subtotal' => $obat->harga_jual * $item->qty
                ]);

                $obat->decrement('stok', $item->qty);
            }

            // hapus yang sudah di checkout
            Keranjang::whereIn('id', $request->items)->delete();

            DB::commit();

            return redirect()->route('keranjang.index')
                ->with('success', 'Checkout berhasil');
        } catch (\Throwable $e) {

            DB::rollBack();
            Alert::error('Error', 'Terjadi kesalahan: ' . $e->getMessage());
            return back()->with('error', 'Terjadi kesalahan');
        }
    }
}
