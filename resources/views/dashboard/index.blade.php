@extends('main')

@section('content')
    <div class="row">

        <div class="col-12 mb-4">
            <h3 class="font-weight-bold">Dashboard</h3>
            <p class="text-muted">Sistem Informasi Penjualan Obat</p>
        </div>

        <!-- Data Obat -->
        <div class="col-md-3 mb-4">
            <div class="card text-white bg-primary">
                <div class="card-body">
                    <h5 class="card-title">Data Obat</h5>
                    <p class="card-text">Kelola data obat</p>
                    <a href="{{ route('obat.index') }}" class="btn btn-light btn-sm">
                        Lihat Data
                    </a>
                </div>
            </div>
        </div>

        <!-- Data Supplier -->
        <div class="col-md-3 mb-4">
            <div class="card text-white bg-success">
                <div class="card-body">
                    <h5 class="card-title">Data Supplier</h5>
                    <p class="card-text">Kelola data supplier</p>
                    <a href="{{ route('supplier.index') }}" class="btn btn-light btn-sm">
                        Lihat Data
                    </a>
                </div>
            </div>
        </div>

        <!-- Data Pelanggan -->
        <div class="col-md-3 mb-4">
            <div class="card text-white bg-warning">
                <div class="card-body">
                    <h5 class="card-title">Data Pelanggan</h5>
                    <p class="card-text">Kelola data pelanggan</p>
                    <a href="{{ route('pelanggan.index') }}" class="btn btn-light btn-sm">
                        Lihat Data
                    </a>
                </div>
            </div>
        </div>

        <!-- Data Apoteker -->
        <div class="col-md-3 mb-4">
            <div class="card text-white bg-info">
                <div class="card-body">
                    <h5 class="card-title">Data Apoteker</h5>
                    <p class="card-text">Kelola data apoteker</p>
                    <a href="{{ route('apoteker.index') }}" class="btn btn-light btn-sm">
                        Lihat Data
                    </a>
                </div>
            </div>
        </div>

        <!-- Pembelian -->
        <div class="col-md-3 mb-4">
            <div class="card text-white bg-secondary">
                <div class="card-body">
                    <h5 class="card-title">Pembelian</h5>
                    <p class="card-text">Data pembelian obat</p>
                    <a href="{{ route('pembelian.index') }}" class="btn btn-light btn-sm">
                        Lihat Data
                    </a>
                </div>
            </div>
        </div>

        <!-- Penjualan -->
        <div class="col-md-3 mb-4">
            <div class="card text-white bg-danger">
                <div class="card-body">
                    <h5 class="card-title">Penjualan</h5>
                    <p class="card-text">Data penjualan obat</p>
                    <a href="{{ route('penjualan.index') }}" class="btn btn-light btn-sm">
                        Lihat Data
                    </a>
                </div>
            </div>
        </div>
        <!-- Total Obat Terjual -->
        <div class="col-md-3 mb-4">
            <div class="card text-white bg-dark">
                <div class="card-body">
                    <h5 class="card-title">Obat Terjual</h5>
                    <h3>{{ $totalTerjual }}</h3>
                    <p class="card-text">Total obat terjual</p>
                </div>
            </div>
        </div>
        <!-- Obat Terlaris -->
        <!-- Total Obat Terjual -->
        <div class="col-12">
            <div class="card">
                <div class="card-body">

                    <h5 class="card-title">Obat Paling Banyak Terjual</h5>

                    <div class="table-responsive">
                        <table class="table table-bordered">
                            <thead>
                                <tr>
                                    <th>Nama Obat</th>
                                    <th>Jumlah Terjual</th>
                                </tr>
                            </thead>
                            <tbody>

                                @forelse($obatTerlaris as $item)
                                    <tr>
                                        <td>
                                            {{ \App\Models\tabel_obat::find($item->kd_obat)->nm_obat ?? '-' }}
                                        </td>
                                        <td>{{ $item->total }}</td>
                                    </tr>
                                @empty
                                    <tr>
                                        <td colspan="2" class="text-center text-muted">
                                            Belum ada penjualan
                                        </td>
                                    </tr>
                                @endforelse

                            </tbody>
                        </table>
                    </div>

                </div>
            </div>
        </div>


    </div>
@endsection
