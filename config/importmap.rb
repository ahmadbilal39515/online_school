# Pin npm packages by running ./bin/importmap

pin "application", preload: true
pin "@hotwired/stimulus", to: "stimulus.min.js"
pin "@hotwired/stimulus-loading", to: "stimulus-loading.js"
pin "selectize", to: "https://cdn.jsdelivr.net/npm/selectize@0.12.6/dist/js/standalone/selectize.min.js", preload: true
pin "selectize-css", to: "https://cdn.jsdelivr.net/npm/selectize@0.12.6/dist/css/selectize.min.css"
pin_all_from "app/javascript/controllers", under: "controllers"
