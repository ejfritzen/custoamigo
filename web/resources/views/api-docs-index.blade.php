@extends('layouts.app')

@section('content')
<div class="container-fluid px-3 px-md-4">
    <div class="row justify-content-center">
        <div class="col-md-12">
            <div class="card">
                <div class="card-header text-white" style="background-color: var(--brand-primary);">
                    <div class="d-flex align-items-center justify-content-between">
                        <h4 class="mb-0">{{ config('app.name') }} - API Reference</h4>
                        <a href="{{ admin_url('/') }}" class="btn btn-sm text-white" style="border: 1px solid rgba(255,255,255,.4);">Voltar ao painel</a>
                    </div>
                </div>
                <div class="card-body" style="background-color: #f9fafc;">
                    <div class="row">
                        @foreach($groups as $group)
                        <div class="col-md-4 mb-4">
                            <div class="card h-100 shadow-sm">
                                <div class="card-body d-flex flex-column">
                                    <div class="d-flex align-items-center mb-3">
                                        <div style="width:40px;height:40px;border-radius:8px;background-color:var(--brand-primary);display:flex;align-items:center;justify-content:center;margin-right:12px;flex-shrink:0;">
                                            <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" fill="white" viewBox="0 0 24 24">
                                                <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8l-6-6zm-1 1.5L18.5 9H13V3.5zM6 20V4h5v7h7v9H6z"/>
                                            </svg>
                                        </div>
                                        <h5 class="card-title mb-0" style="color:var(--brand-primary);">{{ $group['title'] }}</h5>
                                    </div>
                                    <p class="card-text text-muted small flex-grow-1">
                                        {{ $group['description'] ?? strtoupper($group['key']) . ' API endpoint documentation.' }}
                                    </p>
                                    <a href="{{ route('api_docs.view', $group['key']) }}"
                                       class="btn btn-sm mt-2 text-white"
                                       style="background-color:var(--brand-primary); border-color:var(--brand-primary);">
                                        View Documentation
                                    </a>
                                </div>
                            </div>
                        </div>
                        @endforeach
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
@endsection
