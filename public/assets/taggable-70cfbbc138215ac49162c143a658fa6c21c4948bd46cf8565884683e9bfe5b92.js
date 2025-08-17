$(document).on("turbolinks:load", function() {
  $(".taggable").each(function() {
      if (!this.selectize) {
          let selectizeInstance = $(this).selectize({
              plugins: ["remove_button"],
              delimiter: ",",
              persist: false,
              create: function(input) {
                  let tagValue = input.trim();
                  if (tagValue.length > 0 && !tagAlreadyExists(tagValue)) {
                      return {
                          value: tagValue,
                          text: tagValue
                      };
                  }
              },
              load: function(query, callback) {
                  if (!query.length) return callback();
                  callback([{ text: query, value: query }]);
              }
          });

          let selectizeControl = selectizeInstance[0].selectize;

        
          selectizeControl.$control_input.off("keydown").on("keydown", function(event) {
              if (event.key === "Enter") {
                  event.preventDefault();
                  
                  const inputVal = selectizeControl.$control_input.val().trim();
                  if (inputVal !== "" && !tagAlreadyExists(inputVal)) {
                      selectizeControl.createItem(inputVal);
                      selectizeControl.$control_input.val("");
                  }
              }
          });

          function tagAlreadyExists(tagName) {
              return selectizeControl.items.includes(tagName);
          }
      }
  });
});

$(document).on('shown.bs.modal', function() {
  $('.taggable').each(function() {
      if (this.selectize) {
          this.selectize.destroy();
      }

      let selectizeInstance = $(this).selectize({
          plugins: ["remove_button"],
          delimiter: ",",
          persist: false,
          create: function(input) {
              let tagValue = input.trim();
              if (tagValue.length > 0 && !tagAlreadyExists(tagValue)) {
                  return {
                      value: tagValue,
                      text: tagValue
                  };
              }
          },
          load: function(query, callback) {
              if (!query.length) return callback();
              callback([{ text: query, value: query }]);
          }
      });

      let selectizeControl = selectizeInstance[0].selectize;

      selectizeControl.$control_input.off("keydown").on("keydown", function(event) {
          if (event.key === "Enter") {
              event.preventDefault();

              const inputVal = selectizeControl.$control_input.val().trim();
              if (inputVal !== "" && !tagAlreadyExists(inputVal)) {
                  selectizeControl.createItem(inputVal);
                  selectizeControl.$control_input.val("");
              }
          }
      });

      function tagAlreadyExists(tagName) {
          return selectizeControl.items.includes(tagName);
      }
  });
});
