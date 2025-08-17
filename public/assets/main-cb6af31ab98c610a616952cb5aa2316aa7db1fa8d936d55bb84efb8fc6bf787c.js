// turbolinks
$(document).on("turbolinks:before-cache", function() {
  $('.animation-active').removeClass('animation-active');
})

// Tooltips, popovers and icons
$(document).on("turbolinks:load js-items:reload", function() {
  $('[data-toggle="tooltip"]').tooltip({ html: true, sanitize: false });
  $('[data-toggle="popover"]').popover({ html: true, sanitize: false });
  var scroll = new SmoothScroll('[data-scroll]', {});
})

$(document).on("turbolinks:load js-items:reload", function() {
  $('[data-toggle="popover"][data-trigger="manual"]').popover({ html: true }).on('mouseenter', function () {
      var _this = this;
      $(this).popover('show');
      $('.popover').on('mouseleave', function () {
          $(_this).popover('hide');
      });
  }).on('mouseleave', function () {
      var _this = this;
      setTimeout(function () {
          if (!$('.popover:hover').length) {
              $(_this).popover('hide');
          }
      }, 20);
  });
})

document.addEventListener("turbolinks:before-cache", function () {
    $('[data-toggle="tooltip"]').tooltip('hide');
    $('[data-toggle="popover"]').popover('hide');
});

// Icons
$(document).on("turbolinks:load icons:reload js-items:reload shown.bs.popover", function() {
  feather.replace({ 'stroke-width': 1 });
});

// Cocoon
$(document).on('cocoon:after-insert', function(e, insertedItem) {
  elem = $(insertedItem).closest("form")[0];
  var event = new Event('cocoonInsert');
  elem.dispatchEvent(event);
});

// Other
$(document).on('turbolinks:load chosen:reload', function () {
  $('.chosen-container').remove();
  $('.js-chosen').chosen({
    allow_single_deselect: true,
    width: '100%'
  })
});

$(document).on("click", "[data-href-remote]", function() {
  const progressBar = new Turbolinks.ProgressBar()
  progressBar.setValue(0)
  progressBar.show()

  $.ajax({
    type: 'GET',
    url: $(this).data("href-remote"),
    success: function () {
      progressBar.setValue(1)
      progressBar.hide()
    }
  });
});

// Collapse

$(document).on('shown.bs.collapse', ".collapse", function () {
  input = $(this).find("[autofocus]").first();
  if (input.length > 0 && input.val().length === 0) {
    input.focus();
  }
})

// Modals

$(document).on('hidden.bs.modal', '.modal', function () {
  $(this).find('video').trigger('pause');
});

$(document).on('shown.bs.modal', '.modal', function (e) {
  autosubmit_form = $(this).find("[data-behavior~=modal-open-autosubmit-form] form")
  if (autosubmit_form.length) {
    Rails.fire(autosubmit_form[0], "submit");
    return true;
  }
});

// Input Binding

$(document).on('keyup', "[data-behavior~=input-binding]", function () {
  const target = $(this).data("target");
  const max = parseInt( $(this).data("max") )
  let originalText = $(this).val();
  let text = originalText.substring(0,max)
  if (originalText.length > max) {
    text = text + "..."
  } else {
  }

  $(target).text(text);
})

// Add Checked Class to Checkboxes

$(document).on("turbolinks:load", function() {
  $("label.checkbox input").trigger("change");
});

$(document).on("change", "label.checkbox input", function() {
  if ($(this)[0].checked) {
    $(this).closest(".input").addClass("checked");
  } else {
    $(this).closest(".input").removeClass("checked");
  }
})

// Sidebar

$(document).on("click", ".sidebar-toggler, .sidebar-overlay", function () {
  if ($(".sidebar").hasClass("active")) {
    $(".sidebar").removeClass("active");
    $("body").removeClass("sidebar-active");
  } else {
    $(".sidebar").addClass("active");
    $("body").addClass("sidebar-active");
  }
});
