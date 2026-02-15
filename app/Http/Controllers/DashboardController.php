<?php

namespace App\Http\Controllers;

use App\Models\penjualan_detail;
use App\Models\tabel_obat;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

class DashboardController extends Controller
{
    public function index()
    {
        $totalTerjual = penjualan_detail::sum('qty');

        // obat paling laris
        $obatTerlaris = penjualan_detail::select(
            'kd_obat',
            DB::raw('SUM(qty) as total')
        )
            ->groupBy('kd_obat')
            ->orderByDesc('total')
            ->take(5)
            ->get();

        $user = Auth::user();

        return view('dashboard.index', compact('user', 'totalTerjual', 'obatTerlaris'));
    }

    //role apoteker
    public function dashboardApoteker(Request $request)
    {
        if (Auth::user()->role != 'apoteker') {
            abort(403);
        }
        $cari = $request->input('q');
        if ($cari) {
            $obats = tabel_obat::where('nm_obat', 'like', "%" . $cari . "%")
                ->orWhere('kd_obat', 'like', "%" . $cari . "%")
                ->orWhere('jenis', 'like', "%" . $cari . "%")
                ->orderBy('nm_obat')->get();
        } else {
            $obats = tabel_obat::orderBy('nm_obat')->get();
        }
        return view('dashboard.apoteker', compact('obats'));
    }

    //role pelanggan
    public function dashboardPelanggan(Request $request)
    {
        $query = tabel_obat::query();

        if ($request->q) {
            $query->where('nm_obat', 'like', '%' . $request->q . '%');
        }

        $obats = $query->where("status", "aktif")
            ->where('stok', '>', 0)
            ->where('tgl_kadaluarsa', '>', date('Y-m-d'))
            ->orderBy('nm_obat')->get();

        return view('dashboard.pelanggan', compact('obats'));
    }
}
