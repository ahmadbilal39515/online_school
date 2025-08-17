import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "parent", "child" ]

  initialize() {
    const collection = $(this.childTarget).html()
    $(this.childTarget).data("options", collection)
    this.update()
  }

  update() {
    const parentId = this.parentTarget.options[this.parentTarget.selectedIndex].value
    const optgroup = "optgroup[label='"+ parentId + "']"
    const collection = $(this.childTarget).data("options")
    const options = $(collection).filter(optgroup).html()

    $(this.childTarget).html(options)
  }
};
