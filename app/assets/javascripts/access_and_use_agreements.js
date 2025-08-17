document.addEventListener('turbolinks:load', function() {
  const signatureInput = document.getElementById('signature-input');
  const signatureDisplay = document.getElementById('signature-display');
  const signedCheckbox = document.getElementById('signed-checkbox');
  const submitButton = document.getElementById('submit-button');
  const agreeTerms = document.getElementById('agree-terms');

  if (signatureInput && signatureDisplay) {
    signatureInput.addEventListener('input', function() {
      signatureDisplay.textContent = signatureInput.value.trim();
    });
  }

  if (signedCheckbox && submitButton && agreeTerms) {
    const updateUI = () => {
      if (signedCheckbox.checked) {
        submitButton.removeAttribute('disabled');
        agreeTerms.innerHTML = '☑ I agree to the terms';
      } else {
        submitButton.setAttribute('disabled', 'disabled');
        agreeTerms.innerHTML = '☐ I agree to the terms';
      }
    };

    updateUI();

    signedCheckbox.addEventListener('change', updateUI);
  }
});
