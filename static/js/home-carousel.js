document.querySelectorAll("[data-home-carousel]").forEach((carousel) => {
  const track = carousel.querySelector(".academic-carousel-track");
  const controls = carousel.querySelector(".academic-carousel-controls");
  const dots = [...controls.querySelectorAll("[data-carousel-dot]")];
  const motion = window.matchMedia("(prefers-reduced-motion: reduce)");
  let index = 0;

  function updateDots() {
    dots.forEach((dot, i) => dot.setAttribute("aria-current", String(i === index)));
  }

  function goTo(target) {
    track.scrollTo({
      left: target * track.clientWidth,
      behavior: motion.matches || Math.abs(target - index) > 1 ? "instant" : "smooth",
    });
  }

  track.addEventListener("scroll", () => {
    index = Math.round(track.scrollLeft / track.clientWidth);
    updateDots();
  }, { passive: true });
  dots.forEach((dot, i) => dot.addEventListener("click", () => goTo(i)));
  updateDots();
  controls.hidden = false;
});
