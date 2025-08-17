import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    this.startPolling()
  }

  disconnect() {
    this.stopPolling()
  }

  startPolling() {
    this.pollingTimer = setInterval(() => {
      this.fetch()
    }, 2000)
  }

  stopPolling() {
    if (this.pollingTimer) {
      clearInterval(this.pollingTimer)
    }
  }

  fetch() {
    fetch(this.data.get("url"), {
      method: "PUT",
      headers: { 'Content-Type': 'application/json' }
    })
    .then(response => response.json())
    .then(data => {
      if (parseInt(data["studios"]) > parseInt(this.data.get("size"))) {
        this.showNext(data["last_studio_id"])
      }
    })
  }

  showNext(last_studio_id) {
    this.element.querySelector(".loader").remove()
    this.element.insertAdjacentHTML("afterbegin", `
      <a href="studios/${last_studio_id}/directories/studio" class="button big">Go to my new studio</a>
    `)
    stopPolling()
  }
};
