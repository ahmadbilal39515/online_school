$(document).on("turbolinks:load", function() {
  $(".datepicker.initialized").removeClass("initialized");
  $(".weekpicker.initialized").removeClass("initialized");
  $("#weekpicker-with-go.initialized").removeClass("initialized");
})

$(document).on("turbolinks:load cocoon:after-insert shown.bs.modal datepickers:reload", function() {
  initializeDatepickers();
  initializeWeekPickers();
  initializeWeekPickerWithGo();
})

function initializeDatepickers() {
  $("body .datepicker:not(.initialized)").each(function(index, el) {
    var field = $(el)[0];
    var picker = new Pikaday({
      field: field,
      firstDay: 1,
      format: 'MMM D, YYYY',
      keyboardInput: false
    });
    $(el).addClass("initialized");
  })
}

function initializeWeekPickers() {
  $("body .weekpicker:not(.initialized)").each(function(index, el) {
    var field = $(el)[0];
    var picker = new Pikaday({
      field: field,
      firstDay: 1,
      format: 'MMM D, YYYY',
      pickWholeWeek: true,
      keyboardInput: false,
      onSelect: function(date){
        monday = findPrevMonday(date);
        formatted_date = moment(monday).format('MMM D, YYYY');
        field.value = formatted_date;
      }
    });
    $(el).addClass("initialized");
  })
}

function initializeWeekPickerWithGo() {
  var field = $("body #weekpicker-with-go:not(.initialized)")[0];

  if (field) {
    var picker = new Pikaday({
      field: field,
      firstDay: 1,
      pickWholeWeek: true,
      format: 'YYYY-MM-DD',
      keyboardInput: false,
      defaultDate: moment(getDateFromParams()).toDate() || moment().toDate(),
      setDefaultDate: true,
      onSelect: function(date){
        monday = findPrevMonday(date);
        formatted_date = moment(monday).format('YYYY-MM-DD');
        pickADayGoToUrl(formatted_date);
      }
    });
    field.classList.add("initialized");
  }
}

function getDateFromParams() {
  return getParameterByName("date");
}

function findPrevMonday(date) {
  return moment(date).startOf('isoWeek');
}

function pickADayGoToUrl(date) {
  let url = new URL(location.href);
  let new_url = url.origin + url.pathname + "?date=" + date;
  Turbolinks.visit(new_url);
}

function getParameterByName(name) {
  url = window.location.href;
  name = name.replace(/[\[\]]/g, "\\$&");
  var regex = new RegExp("[?&]" + name + "(=([^&#]*)|&|#|$)"),
      results = regex.exec(url);
  if (!results) return null;
  if (!results[2]) return '';
  return decodeURIComponent(results[2].replace(/\+/g, " "));
};
