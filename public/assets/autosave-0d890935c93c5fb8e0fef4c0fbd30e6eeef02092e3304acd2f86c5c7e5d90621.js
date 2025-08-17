$(document).on('trix-change trix-blur keydown change', 'form[data-behavior~=autosave]', function() {
  autosave_form = $(this);
  autosave_form.trigger("autosave:start");
});

// Autosave InputContent to LocalStorage
$(document).on('autosave:start', 'form[data-behavior~=autosave]', debounce(function() {
  autosave_form = $(this);
  localStorage[getAutoSaveKey(autosave_form)] = getFormDataAsJSON(autosave_form);
  autosave_form.trigger("autosave:notice");
}, 100));

// Remove item from localStorage on form submit
$(document).on('click', 'form[data-behavior~=autosave] input[type="submit"]', function(e) {
  e.preventDefault();
  autosave_form = $(this).closest('form[data-behavior~=autosave]');
  localStorage.removeItem( getAutoSaveKey(autosave_form) );
  Rails.fire(autosave_form[0], "submit");
  return true
});

// Retreive Autosave
$(document).on('turbolinks:load', function() {
  autosave_form = $("form[data-behavior~=autosave]");

  if (autosave_form.length > 0) {

    autosave_content = localStorage.getItem(getAutoSaveKey(autosave_form));

    if (autosave_content !== null) {
      retrieveContentFromLocalStorage(autosave_form);
    };
  }
});

function retrieveContentFromLocalStorage(autosave_form) {
  data = JSON.parse(localStorage[getAutoSaveKey(autosave_form)])

  for (var prop in data) {
    input = autosave_form.find("[name='" + prop + "']")
    input.val(data[prop]);

    associated_trix_editor = autosave_form.find("trix-editor[input=" + input.attr('id') + "]")

    if (associated_trix_editor.length) {
      associated_trix_editor[0].editor.loadHTML(data[prop]);
    }
  }

  autosave_form.trigger("autosave:restored");
}

function getAutoSaveKey(form) {
  return "jt/autosave" + form.attr("action");
}

function getFormDataAsJSON(form) {
  var formArray = $(form).serializeArray();
  var data = {};

  for (var i in formArray) {
    data[formArray[i].name] = formArray[i].value;
  }

  delete data["utf8"]

  return JSON.stringify(data)
}

// Autosave Notice

$(document).on('autosave:notice', 'form[data-behavior~=autosave]', debounce(function() {
  autosave_form.addClass("autosaveable-show-notice");
  setTimeout(function(){
    autosave_form.removeClass("autosaveable-show-notice");
  }, 2000);
}, 1000));

// Debounce. Used in Autosave.
// https://remysharp.com/2010/07/21/throttling-function-calls

function debounce(fn, delay) {
  var timer = null;
  return function () {
    var context = this, args = arguments;
    clearTimeout(timer);
    timer = setTimeout(function () {
      fn.apply(context, args);
    }, delay);
  };
};
