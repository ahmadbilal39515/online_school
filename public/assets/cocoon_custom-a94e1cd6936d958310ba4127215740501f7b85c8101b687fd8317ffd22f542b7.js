$(document).on("turbolinks:load", function() {
  $("a.add_requirements").
    data("association-insertion-method", 'append').
    data("association-insertion-node", function(link){
      return link.closest('.requirements').find('tbody')
    });
});
