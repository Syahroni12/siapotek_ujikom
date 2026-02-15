@extends('main')

@section('content')
    <div class="row">
        <div class="col-lg-12">

            <div class="card">
                <div class="card-body">

                    <h4 class="card-title">Data Penjualan</h4>

                    {{-- TAB --}}
                    <ul class="nav nav-tabs mb-3" id="tabPenjualan">
                        <li class="nav-item">
                            <button class="nav-link active" data-bs-toggle="tab" data-bs-target="#proses">
                                Proses
                            </button>
                        </li>

                        <li class="nav-item">
                            <button class="nav-link" data-bs-toggle="tab" data-bs-target="#selesai">
                                Selesai
                            </button>
                        </li>
                    </ul>

                    <a href="{{ route('penjualan.create') }}" class="btn btn-primary mb-3">
                        Tambah Penjualan
                    </a>

                    <div class="tab-content">

                        {{-- ================= TAB PROSES ================= --}}
                        <div class="tab-pane fade show active" id="proses">

                            <div class="table-responsive">
                                <table class="table table-bordered">
                                    <thead>
                                        <tr>
                                            <th>No Nota</th>
                                            <th>Tanggal</th>
                                            <th>Pelanggan</th>
                                            <th>Diskon</th>
                                            <th>Aksi</th>
                                        </tr>
                                    </thead>
                                    <tbody>

                                        @forelse($proses as $p)
                                            <tr>
                                                <td>{{ $p->nota }}</td>
                                                <td>{{ $p->tgl_nota }}</td>
                                                <td>{{ $p->pelanggan->nm_pelanggan ?? '-' }}</td>
                                                <td>{{ $p->diskon }}</td>
                                                <td>
                                                    <a href="{{ route('penjualan.show', $p->nota) }}"
                                                        class="btn btn-sm btn-info">
                                                        Detail
                                                    </a>

                                                    <a href="{{ route('penjualan.edit', $p->nota) }}"
                                                        class="btn btn-sm btn-warning">
                                                        Edit
                                                    </a>

                                                    <form action="{{ route('penjualan.destroy', $p->nota) }}" method="POST"
                                                        style="display:inline;">
                                                        @csrf
                                                        @method('DELETE')
                                                        <button class="btn btn-sm btn-danger"
                                                            onclick="return confirm('Hapus data?')">
                                                            Hapus
                                                        </button>
                                                    </form>
                                                </td>
                                            </tr>
                                        @empty
                                            <tr>
                                                <td colspan="5" class="text-center text-muted">
                                                    Tidak ada data proses
                                                </td>
                                            </tr>
                                        @endforelse

                                    </tbody>
                                </table>
                            </div>

                        </div>


                        {{-- ================= TAB SELESAI ================= --}}
                        <div class="tab-pane fade" id="selesai">

                            <div class="table-responsive">
                                <table class="table table-bordered">
                                    <thead>
                                        <tr>
                                            <th>No Nota</th>
                                            <th>Tanggal</th>
                                            <th>Pelanggan</th>
                                            <th>Diskon</th>
                                            <th>Aksi</th>
                                        </tr>
                                    </thead>
                                    <tbody>

                                        @forelse($selesai as $p)
                                            <tr>
                                                <td>{{ $p->nota }}</td>
                                                <td>{{ $p->tgl_nota }}</td>
                                                <td>{{ $p->pelanggan->nm_pelanggan ?? '-' }}</td>
                                                <td>{{ $p->diskon }}</td>
                                                <td>
                                                    <a href="{{ route('penjualan.show', $p->nota) }}"
                                                        class="btn btn-sm btn-info">
                                                        Detail
                                                    </a>

                                                    <a href="{{ route('penjualan.edit', $p->nota) }}"
                                                        class="btn btn-sm btn-warning">
                                                        Edit
                                                    </a>

                                                    <form action="{{ route('penjualan.destroy', $p->nota) }}"
                                                        method="POST" style="display:inline;">
                                                        @csrf
                                                        @method('DELETE')
                                                        <button class="btn btn-sm btn-danger"
                                                            onclick="return confirm('Hapus data?')">
                                                            Hapus
                                                        </button>
                                                    </form>
                                                </td>
                                            </tr>
                                        @empty
                                            <tr>
                                                <td colspan="5" class="text-center text-muted">
                                                    Tidak ada data selesai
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

        </div>
    </div>
@endsection
