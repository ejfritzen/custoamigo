@extends('layouts.app')

@section('content')
<div class="container-fluid px-3 px-md-4">
    <div class="card">
        <div class="card-header text-white d-flex align-items-center justify-content-between flex-wrap" style="background-color: var(--brand-primary); min-height: 56px; gap: 8px;">
            <h5 class="mb-0">{{ $title }}</h5>
            <div class="d-flex" style="gap: 8px;">
                <a href="{{ $yamlUrl }}" target="_blank"
                   class="btn btn-sm text-white"
                   style="background-color: rgba(0,0,0,0.2); white-space: nowrap;">
                    <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" fill="currentColor" viewBox="0 0 24 24" style="margin-right:4px;vertical-align:middle;">
                        <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8l-6-6zm-1 1.5L18.5 9H13V3.5zM6 20V4h5v7h7v9H6z"/>
                    </svg>
                    YAML
                </a>
                <a href="{{ route('api_docs.json', $group) }}" download
                   class="btn btn-sm text-white"
                   style="background-color: rgba(0,0,0,0.2); white-space: nowrap;">
                    <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" fill="currentColor" viewBox="0 0 24 24" style="margin-right:4px;vertical-align:middle;">
                        <path d="M19 9h-4V3H9v6H5l7 7 7-7zM5 18v2h14v-2H5z"/>
                    </svg>
                    JSON
                </a>
                <a href="{{ route('api_docs.index') }}"
                   class="btn btn-sm text-white"
                   style="background-color: rgba(0,0,0,0.2); white-space: nowrap;">
                    <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" fill="currentColor" viewBox="0 0 24 24" style="margin-right:4px;vertical-align:middle;">
                        <path d="M20 11H7.83l5.59-5.59L12 4l-8 8 8 8 1.41-1.41L7.83 13H20v-2z"/>
                    </svg>
                    Back
                </a>
            </div>
        </div>
        <div class="card-body p-0">
            <iframe id="docs-frame"
                    src="{{ $url }}"
                    style="width:100%; border:none; display:block;"
                    allowfullscreen>
            </iframe>
        </div>
    </div>
</div>

<script>
    function resizeFrame() {
        var frame = document.getElementById('docs-frame');
        var top   = frame.getBoundingClientRect().top;
        frame.style.height = (window.innerHeight - top - 24) + 'px';
    }
    resizeFrame();
    window.addEventListener('resize', resizeFrame);
</script>
@endsection
