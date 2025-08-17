$(document).on("click",'.notification .absolute-link', function(e) {
  e.preventDefault();
  const location = $(this).attr("href");
  const url = $("#navbarNotificationsDropdown").data("url");
  console.log(url);
  let notification_id = $(this).closest(".notification").data("notification-id");

  $.ajax({
    type: 'PATCH',
    beforeSend: function(xhr) {xhr.setRequestHeader('X-CSRF-Token', $('meta[name="csrf-token"]').attr('content'))},
    url: url + "/" + notification_id,
    success: function () {
      Turbolinks.visit(location);
    }
  });
});

$(document).on("click",'.mark_all_notifications_as_read', function(e) {
  e.stopPropagation();
  const progressBar = new Turbolinks.ProgressBar()
  const url = $("#navbarNotificationsDropdown").data("url");
  progressBar.setValue(0)
  progressBar.show()

  $.ajax({
    type: 'PATCH',
    beforeSend: function(xhr) {xhr.setRequestHeader('X-CSRF-Token', $('meta[name="csrf-token"]').attr('content'))},
    url: url + "/0",
    dataType: 'json',
    data: { mark_all_as_read: true },
    success: function () {
      progressBar.setValue(1)
      progressBar.hide()
      $(".notifications-body .unclicked").removeClass("unclicked");
    }
  });
});
