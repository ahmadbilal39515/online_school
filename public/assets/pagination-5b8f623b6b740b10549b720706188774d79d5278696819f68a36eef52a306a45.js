$(document).on('turbolinks:load', function() {
  $(".navbar .notifications-body").on("scroll", function() {
    if($(this).scrollTop() + $(this).innerHeight() >= $(this)[0].scrollHeight) {
      elem = $('.navbar .pagination').prev(".notifications-body");

      if (elem) {
        loadNotifications()
      }
    }
  })
});

$(document).on('turbolinks:load', function() {
  notificationsPage = $('.js-notifications-page');
  if (notificationsPage.length) {
    loadNotifications();

    $(window).scroll(function() {
      if (notificationsPage.offset().top + notificationsPage.height() >= $(window).height() - 80) {
        loadNotifications()
      }
    });
  }
});

$(document).on("click",'#navbarNotificationsDropdown[aria-expanded="false"]', function() {
  loadNotifications()
});


function loadNotifications() {
  nextPage = $('.navbar .pagination .next_page').attr('href');
  $('.navbar .pagination').replaceWith('<div class="pagination loader"> <div class="spinner"> <div class="bounce1"></div> <div class="bounce2"></div> <div class="bounce3"></div> </div>');
  if (nextPage) {
    $('.js-notifications-page .notifications-body').append('<div class="loader"> <div class="spinner"> <div class="bounce1"></div> <div class="bounce2"></div> <div class="bounce3"></div> </div>');
    return $.get(nextPage);
  } else if ( $(".navbar .notifications-body").find(".notification").length == 0 ) {
    return fetchNotificationsForFirstTime();
  }
}

function fetchNotificationsForFirstTime() {
  const url = $("#navbarNotificationsDropdown").data("url");
  return $.get(url);
};
