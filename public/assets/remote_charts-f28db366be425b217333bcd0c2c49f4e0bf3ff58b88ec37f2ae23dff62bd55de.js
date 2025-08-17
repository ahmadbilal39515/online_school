$(document).on("turbolinks:load", function() {
  $("[data-remote-chart]").each(function(i, remoteChart) {
    let data = new FormData();
    chartId = $(remoteChart).attr("id");
    data.append("chart", chartId);

    Rails.ajax({
      url: $(remoteChart).data("href") + ".js",
      type: "post",
      data: data,
      success: function(data) { },
      error: function(data) { }
    });
  });
});
