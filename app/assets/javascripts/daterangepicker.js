$(document).on("turbolinks:load", function() {
  if ($('#daterangepicker').length) {

    let url = new URL(location.href);
    let start = url.searchParams.get("start_date") || ( $("#daterangepicker").data("session-default") && $("#daterangepicker").data("session-dates")[0] ) || moment().startOf('isoWeek');
    let end = url.searchParams.get("end_date") || ( $("#daterangepicker").data("session-default") && $("#daterangepicker").data("session-dates")[1] ) || moment().endOf('isoWeek');
    let label = url.searchParams.get("label");

    function changeURL(urlParams) {
      url.search = urlParams
      Turbolinks.visit(url);
    }

    dateRanges = {
      'Today': [moment(), moment()],
      'Yesterday': [moment().subtract(1, 'days'), moment().subtract(1, 'days')],
      'This week': [moment().startOf('isoWeek'), moment().endOf('isoWeek')],
      'Last week': [moment().subtract(1, 'week').startOf('isoWeek'), moment().subtract(1, 'week').endOf('isoWeek')],
      'This month': [moment().startOf('month'), moment().endOf('month')],
    }

    if ($("#daterangepicker").data("session-dates") && $("#daterangepicker").data("session-dates")[0] && $("#daterangepicker").data("session-dates")[1]) {
      dateRanges['This Session'] = $("#daterangepicker").data("session-dates")
    }

    if ($("#daterangepicker").data("year-dates") && $("#daterangepicker").data("year-dates")[0] && $("#daterangepicker").data("year-dates")[1]) {
      dateRanges['School Year to Date'] = $("#daterangepicker").data("year-dates")
    }

    if ($("#daterangepicker").data("cash-reset-dates") && $("#daterangepicker").data("cash-reset-dates")[0] && $("#daterangepicker").data("cash-reset-dates")[1]) {
      dateRanges['Since Last Reset'] = $("#daterangepicker").data("cash-reset-dates")
    }

    $('#daterangepicker').daterangepicker({
        opens: 'left',
        locale: { format: 'YYYY-MM-DD' },
        startDate: start,
        endDate: end,
        ranges: dateRanges
    }, function(start, end, label) {
        let formatted_start = start.format('YYYY-MM-DD');
        let formatted_end = end.format('YYYY-MM-DD');
        let params = new URLSearchParams(url.search);

        params.set("start_date", formatted_start)
        params.set("end_date", formatted_end)
        params.set("label", label)

        changeURL(params);
    });
  }
});
