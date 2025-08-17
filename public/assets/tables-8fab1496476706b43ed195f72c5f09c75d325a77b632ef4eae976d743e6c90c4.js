$(document).on('click', 'table [data-href]', function(e) {
  link = $(this).data("href");
  Turbolinks.visit(link);
});

$(document).on("turbolinks:load", function() {
  if ($(".tablesortable").length) {
    $(".tablesortable").tablesorter({
      widgets: ["filter"],
      theme: "jt",
      widgetOptions : {
        filter_external : '.search',
        filter_defaultFilter: { 1 : '~{query}' },
        filter_columnFilters: true,
        filter_placeholder: { search : 'Search...' },
        filter_reset: '.reset'
      },
      textExtraction : {
        '.custom-date-filter' : function(node, table, cellIndex) { return $(node).find(".date.hidden").text(); },
        '.custom-sorter' : function(node, table, cellIndex) { return $(node).find(".sorter.hidden").text(); }
      }
    });
  }
});
