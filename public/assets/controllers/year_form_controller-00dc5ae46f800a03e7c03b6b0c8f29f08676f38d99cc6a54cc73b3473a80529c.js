import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "session", "sessionName" ]

  initialize() {
    this.updateSessionNames()
  }

  updateSessionNames() {
    this.sessionNameTargets.forEach( (elem, index) => { elem.textContent = "Session " + (index + 1) } )
  }
};
