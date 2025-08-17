fileInputHTML = "<input type=\"file\" multiple>";

$(document).on("trix-initialize", function(event) {
  const { toolbarElement } = event.target
  const { editor } = event.target

  event.target.addEventListener("trix-change", function(e) {
    const editor = e.target.editor;
    let html = editor.getDocument().toString();
    const cleaned = html.replace(/(<a[^>]+>[^<]+)<br><\/a>/g, "$1</a><br>");
    if (html !== cleaned) {
      editor.loadHTML(cleaned);
    }
  });

  const blockTools = toolbarElement.querySelector("[data-trix-button-group=block-tools]")
  const fileTools = toolbarElement.querySelector("[data-trix-button-group=file-tools]")

  if ($(blockTools).find("[data-trix-action='x-horizontal-rule']").length == 0) {
    blockTools.insertAdjacentHTML("afterbegin", `
    <button type="button" class="trix-button" data-trix-action="x-horizontal-rule" title="Horizontal Rule" tabindex="-1">━</button>
    `)
  }

  if (toolbarElement.querySelector(".trix-dialog__embed-container") == null) {
    insertEmbedFunctionality(editor, toolbarElement)
  }
});

$(document).on("trix-action-invoke", function(e) {
  event = e.originalEvent

  if (event.actionName == "x-horizontal-rule") {
    const { editor } = event.target
    const attachment = new Trix.Attachment({ content: "<hr>", contentType: "application/vnd.trix.horizontal-rule.html" })
    editor.insertAttachment(attachment)
  }
});

function insertEmbedFunctionality(editor, toolbarElement) {
  const linkDialog = toolbarElement.querySelector(".trix-dialog--link")
  const linkInput = toolbarElement.querySelector("input.trix-input--dialog")
  const embedContainer =
  `<div class="trix-dialog__embed-container">
    <span> Would you like to embed media from this site? </span>
    <input type="button" class="trix-button trix-button--dialog" value="Embed" data-trix-dialog-submit--video>
  </div>`;

  linkDialog.insertAdjacentHTML("beforeend", embedContainer);

  linkInput.addEventListener('input', function() {
    let data = new FormData();
    data.append("link", linkInput.value);

    Rails.ajax({
      url: "/jt_embeds",
      type: "post",
      data: data,
      success: function(data) { toolbarElement.querySelector(".trix-dialog__embed-container").classList.add('active') },
      error: function(data) { toolbarElement.querySelector(".trix-dialog__embed-container").classList.remove('active') }
    })
  })

  toolbarElement.querySelector("[data-trix-dialog-submit--video]").addEventListener('click', function() {
    let data = new FormData();
    data.append("link", linkInput.value);

    Rails.ajax({
      url: "/jt_embeds",
      type: "post",
      data: data,
      success: function(data) { addEmbedPreview(editor, toolbarElement, linkInput.value, data) },
      error: function(data) { toolbarElement.querySelector(".trix-dialog__embed-container").classList.remove('active') }
    })
  });
}

function addEmbedPreview(editor, toolbarElement, embedLink, data) {
  const attachmentVideo = createTrixAttachmentFromEmbed(embedLink, data)
  toolbarElement.querySelector(".trix-dialog__embed-container").classList.remove('active')
  hideTrixToolbarDialog(toolbarElement)
  editor.insertAttachment(attachmentVideo)
  editor.selectionManager.unlock()
}

function hideTrixToolbarDialog(toolbarElement) {
  const dialog = toolbarElement.querySelector(".trix-dialog")
  const dialogInput = dialog.querySelector(".trix-input")
  dialog.querySelector(".trix-dialog__embed-container").classList.remove('active')
  dialog.removeAttribute("data-trix-active")
  dialog.classList.remove("trix-active")
  dialogInput.setAttribute("disabled", "disabled")
  dialogInput.removeAttribute("data-trix-validate")
  dialogInput.classList.remove("trix-validate")
}

function createTrixAttachmentFromEmbed(embedLink, data) {
  if (data["html"]) {
    return new Trix.Attachment({
      contentType: "embed/" + (data["provider_name"] || "no_provider").toLowerCase(),
      href: embedLink,
      url: data["thumbnail_url"],
      content: data["html"]
    })
  } else if (data["url"] && data["type"] == "photo") {
    return new Trix.Attachment({
      contentType: "embed/" + (data["provider_name"] || "no_provider").toLowerCase(),
      href: embedLink,
      url: data["url"],
      content: '<img src="' + data["url"] + '" width="480" height="270">'
    })
  }
};
