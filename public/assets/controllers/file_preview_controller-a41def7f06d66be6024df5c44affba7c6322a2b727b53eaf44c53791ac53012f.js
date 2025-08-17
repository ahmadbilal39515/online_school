import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "fileInput", "preview", "placeholder", "bucket", "addButton" ]

  chooseFile() {
    this.fileInputTarget.click()
  }

  previewNewFile() {
    if (this.fileInputTarget.files && this.fileInputTarget.files[0]) {
      const preview = this.previewTarget;
      let reader = new FileReader();

      reader.onload = function(e) {
        preview.setAttribute('src', e.target.result);
      }

      reader.readAsDataURL(this.fileInputTarget.files[0])

      if (this.hasPlaceholderTarget) {
        this.placeholderTarget.classList.add("hidden")
      }

      if (this.hasBucketTarget) {
        this.bucketTarget.classList.remove("hidden")
      }

      if (this.hasAddButtonTarget) {
        this.addButtonTarget.classList.add("hidden")
      }

      const purgeFileInput = this.element.querySelector(`input[name='${ this.purgeFileFieldName }']`)
      if (purgeFileInput) { purgeFileInput.remove() }

      preview.classList.remove("hidden")
    }
  }

  setUpForPurge() {
    if (this.hasBucketTarget) {
      this.bucketTarget.classList.add("hidden")
    }

    if (this.hasAddButtonTarget) {
      this.addButtonTarget.classList.remove("hidden")
    }

    this.fileInputTarget.value = ""

    const purgeFileField = document.createElement('input')
    purgeFileField.setAttribute("type", "hidden")
    purgeFileField.setAttribute("value", true)
    purgeFileField.name = this.purgeFileFieldName
    this.element.appendChild(purgeFileField)
  }

  // private

  get purgeFileFieldName() {
    return this.data.get("purge-name")
  }
};
