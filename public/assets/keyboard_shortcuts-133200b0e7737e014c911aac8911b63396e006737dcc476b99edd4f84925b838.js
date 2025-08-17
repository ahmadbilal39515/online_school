document.addEventListener('keydown', function(event) {
  if (event.target == document.body && event.code == 'KeyL' && !event.ctrlKey && !event.altKey && !event.metaKey && !event.shiftKey) {
    const dateNext = document.getElementById("date-navigator-next-week");
    if (dateNext) {
      dateNext.classList.add("animation-active");
      setTimeout(function(){
        dateNext.click();
      }, 200)
    }

    const challengeNext = document.getElementById("challenge-navigation-button-next");
    if (challengeNext) {
      challengeNext.classList.add("animation-active");
      setTimeout(function(){
        challengeNext.click();
      }, 200)
    }
  }
});

document.addEventListener('keydown', function(event) {
  if (event.target == document.body && event.code == 'KeyJ' && !event.ctrlKey && !event.altKey && !event.metaKey && !event.shiftKey) {
    event.preventDefault();

    const datePrev = document.getElementById("date-navigator-prev-week");
    if (datePrev) {
      datePrev.classList.add("animation-active");
      setTimeout(function(){
        datePrev.click();
      }, 200)
    }

    const challengePrev = document.getElementById("challenge-navigation-button-prev");
    if (challengePrev) {
      challengePrev.classList.add("animation-active");
      setTimeout(function(){
        challengePrev.click();
      }, 200)
    }
  }
});

document.addEventListener('keydown', function(event) {
  if (event.target == document.body && event.code == 'KeyI' && !event.ctrlKey && !event.altKey && !event.metaKey && !event.shiftKey) {
    event.preventDefault();
    const peoplePrev = document.getElementById("people-navigator-prev");
    if (peoplePrev) {
      peoplePrev.classList.add("animation-active");
      setTimeout(function(){
        peoplePrev.click();
      }, 200)
    }
  }
});

document.addEventListener('keydown', function(event) {
  if (event.target == document.body && event.code == 'KeyK' && !event.ctrlKey && !event.altKey && !event.metaKey && !event.shiftKey) {
    event.preventDefault();
    const peopleNext = document.getElementById("people-navigator-next");
    if (peopleNext) {
      peopleNext.classList.add("animation-active");
      setTimeout(function(){
        peopleNext.click();
      }, 200)
    }
  }
});
