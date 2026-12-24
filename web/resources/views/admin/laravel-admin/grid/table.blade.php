<div class="box grid-box">
    @if(isset($title))
    <div class="box-header with-border">
        <h3 class="box-title"> {{ $title }}</h3>
    </div>
    @endif

    @if ( $grid->showTools() || $grid->showExportBtn() || $grid->showCreateBtn() )
    <div class="box-header with-border">
        <div class="pull-right">
            {!! $grid->renderColumnSelector() !!}
            {!! $grid->renderExportButton() !!}
            {!! $grid->renderCreateButton() !!}
        </div>
        @if ( $grid->showTools() )
        <div class="pull-left">
            {!! $grid->renderHeaderTools() !!}
        </div>
        @endif
    </div>
    @endif

    {!! $grid->renderFilter() !!}

    {!! $grid->renderHeader() !!}

    <div class="shadow-scrollbar">
        <div></div>
    </div>
    <!-- /.box-header -->
    <div class="box-body table-responsive no-padding">
        <table class="table table-hover grid-table" id="{{ $grid->tableID }}">
            <thead>
                <tr>
                    @foreach($grid->visibleColumns() as $column)
                    <th {!! $column->formatHtmlAttributes() !!}>{!! $column->getLabel() !!}{!! $column->renderHeader() !!}</th>
                    @endforeach
                </tr>
            </thead>

            @if ($grid->hasQuickCreate())
                {!! $grid->renderQuickCreate() !!}
            @endif

            <tbody>

                @if($grid->rows()->isEmpty() && $grid->showDefineEmptyPage())
                    @include('admin::grid.empty-grid')
                @endif

                @foreach($grid->rows() as $row)
                <tr {!! $row->getRowAttributes() !!}>
                    @foreach($grid->visibleColumnNames() as $name)
                    <td {!! $row->getColumnAttributes($name) !!}>
                        {!! $row->column($name) !!}
                    </td>
                    @endforeach
                </tr>
                @endforeach
            </tbody>

            {!! $grid->renderTotalRow() !!}

        </table>

    </div>

    {!! $grid->renderFooter() !!}

    <div class="box-footer clearfix">
        {!! $grid->paginator() !!}
    </div>
    <!-- /.box-body -->
</div>

<style>
    .shadow-scrollbar {
        overflow-x: scroll;
        overflow-y: hidden;
        height: 20px;
    }
    .shadow-scrollbar div {
        height: 1px;
    }
</style>

<script>
    $(document).ready(function() {
        var table = $('.grid-table');
        var shadowScrollbar = $('.shadow-scrollbar');
        var tableContainer = table.parent();

        function checkOverflow() {
            if (tableContainer.get(0).scrollWidth > tableContainer.get(0).clientWidth) {
                shadowScrollbar.show();
            } else {
                shadowScrollbar.hide();
            }
        }

        checkOverflow();
        $(window).on('resize', checkOverflow);

        shadowScrollbar.find('div').width(table.width());

        shadowScrollbar.on('scroll', function() {
            tableContainer.scrollLeft(shadowScrollbar.scrollLeft());
        });

        tableContainer.on('scroll', function() {
            shadowScrollbar.scrollLeft(tableContainer.scrollLeft());
        });
    });
</script>
