const MaxSize = 1024 * 1000000; // 1024MB

(function() {
  var createStorageKey, uploadAttachment;

  document.addEventListener("trix-attachment-add", function(event) {
    var attachment;
    attachment = event.attachment;

    if (attachment.file) {
      if (attachment.file.size < MaxSize) {
        return uploadAttachment(attachment, event.target);
      } else {
        $("body").append("<div class='alert alert-danger alert-dismissible alert-fx alert-position-fixed' role='alert'><button type='button' class='close' data-dismiss='alert' aria-label='Close'><span aria-hidden='true'>×</span></button>This file exceeds the 80MB size limit. Try using Dropbox or Youtube and pasting the link instead.</div>");
        attachment.remove();
      }
    }
  });

  uploadAttachment = function(attachment, trixElement) {
    var uploadStart = new CustomEvent("trixUploadStart", { detail: { trixElement: trixElement } });
    var uploadEnd = new CustomEvent("trixUploadEnd", { detail: { trixElement: trixElement } });
    var file, school_id, action, form, key, xhr;
    file = attachment.file;
    key = createStorageKey(file);
    school_id = window.location.pathname.split('/')[2];
    action = "/schools/" + school_id + "/attachments";
    form = new FormData;
    form.append("key", key);
    form.append("Content-Type", file.type);
    form.append("attachment[content]", file);
    xhr = new XMLHttpRequest;
    xhr.open("POST", action, true);
    xhr.setRequestHeader('X-CSRF-Token', $('meta[name="csrf-token"]').attr('content'));

    xhr.upload.onprogress = function(event) {
      document.dispatchEvent(uploadStart);
      var progress;
      progress = event.loaded / event.total * 100;
      return attachment.setUploadProgress(progress);
    };

    xhr.onload = function() {
      var href, url;
      url = href = JSON.parse(this.responseText);
      attachment.setAttributes({
        url: url,
        href: href
      });
      document.dispatchEvent(uploadEnd);
    };
    return xhr.send(form);
  };

  createStorageKey = function(file) {
    var date, day, time;
    date = new Date();
    day = date.toISOString().slice(0, 10);
    time = date.getTime();
    return "tmp/" + day + "/" + time + "-" + file.name;
  };

}).call(this);

$(document).on("trixUploadStart", function(event) {
  uploading_text = "Uploading...";

  // Get the trix element from the event detail
  var trixElement = event.detail ? event.detail.trixElement : null;

  if (trixElement) {
    // Navigate up the DOM: trix-element -> trix-wrapper -> form -> submit button
    var trixWrapper = $(trixElement).closest('.trix-wrapper');
    var form = trixWrapper.closest('form');
    var submit = form.find("input[type='submit'], button[type='submit']");

    if (submit.length > 0) {
      submit.addClass("disabled");
      var originalValue = submit.val();

      if (originalValue != uploading_text) {
        submit.data("original-text-value", originalValue);
        submit.val(uploading_text);
      }
    }
  }
})

$(document).on("trixUploadEnd", function(event) {
  // Get the trix element from the event detail
  var trixElement = event.detail ? event.detail.trixElement : null;

  if (trixElement) {
    // Navigate up the DOM: trix-element -> trix-wrapper -> form -> submit button
    var trixWrapper = $(trixElement).closest('.trix-wrapper');
    var form = trixWrapper.closest('form');
    var submit = form.find("input[type='submit'], button[type='submit']");

    if (submit.length > 0) {
      submit.removeClass("disabled");
      var originalValue = submit.data("original-text-value");
      if (originalValue) {
        submit.val(originalValue);
      }
    }
  }
})
