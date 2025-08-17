import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "chart", "labelToggle" ]

  initialize() {
    if (this.hasLabeLToggleTarget) {
      this.labelToggleTarget.textContent = "Hide all categories"
    }
  }

  toggleLabels(e) {
    e.preventDefault()
    const chart = $(this.chartTarget).highcharts()

    if (this.labelToggleTarget.getAttribute("data-show") == "all") {
      this.labelToggleTarget.setAttribute("data-show", "none")
      this.labelToggleTarget.textContent = "Show all categories"
      chart.series.forEach( (serie) => { serie.setVisible(false, false) } )
    } else {
      this.labelToggleTarget.setAttribute("data-show", "all")
      this.labelToggleTarget.textContent = "Hide all categories"
      chart.series.forEach( (serie) => { serie.setVisible(true, true) } )
    }

    chart.redraw();
  }
};
