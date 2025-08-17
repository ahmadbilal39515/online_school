$(document).on("change", ".new_studio_enrollment #studio_enrollment_studio_id", function() {

  if ($(this).val().length) {
    $(this).closest("form").find(".studio_enrollment_dates").fadeIn();
  } else {
    $(this).closest("form").find(".studio_enrollment_dates").hide();
  }
});
