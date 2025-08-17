$(document).on("change", ".pill-input:not(.pill-input-skip-style) select", function() {
  input = $(this)
  colorizePillInput(input)
})

$(document).on("turbolinks:load inputPills:reload", function() {
  inputs = $(".pill-input:not(.pill-input-skip-style) select");
  colorizePillInput(inputs)
})

function colorizePillInput(inputs) {
  $.each(inputs, function() {
    $(this).removeClass (function (index, css) {
       return (css.match (/(^|\s)pill-input-style--\S+/g) || []).join(' ');
    });

    style = "pill-input-style--" + $(this).find(":selected").text().split(' ').join('-').toLowerCase();
    $(this).addClass(style)
  });
}

document.addEventListener('turbolinks:load', function () {
  const attendeePluralInput = document.getElementById('attendee_plural_input');
  const roleCheckboxes = document.querySelectorAll('#role_checkboxes label');

  if (attendeePluralInput) {
    attendeePluralInput.addEventListener('input', function () {
      const newLabel = attendeePluralInput.value.trim() || "Eagles";

      roleCheckboxes.forEach((label) => {
        const checkbox = label.querySelector('input[type="checkbox"]');
        if (checkbox && checkbox.value !== "owners" && checkbox.value !== "guides" && checkbox.value !== "parents") {
          label.textContent = newLabel;
          label.prepend(checkbox);
          checkbox.value = newLabel.toLowerCase();
        }
      });
    });
  }
});
