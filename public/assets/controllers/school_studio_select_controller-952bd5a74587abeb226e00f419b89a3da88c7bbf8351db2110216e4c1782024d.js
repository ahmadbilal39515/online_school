import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["school", "studio"]

  connect() {
    this.studioTarget.disabled = true
  }

  update() {
    const selectedSchoolId = this.schoolTarget.value
    const optgroupSelector = `optgroup[label='${selectedSchoolId}']`
    const allOptions = this.studioTarget.dataset.options
    const parsed = new DOMParser().parseFromString(allOptions, "text/html")
    const matchingGroup = parsed.querySelector(optgroupSelector)

    if (matchingGroup) {
      this.studioTarget.innerHTML = matchingGroup.innerHTML
      this.studioTarget.disabled = false
    } else {
      this.studioTarget.innerHTML = "<option value=''>Select a studio</option>"
      this.studioTarget.disabled = true
    }
  }
};
