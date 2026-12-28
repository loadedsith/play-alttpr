// Keep the playback controls clear of the jump.
const clip = document.querySelector('video');
const controls = document.querySelector('.controls');
const toggle = controls.querySelector('button');
const seek = controls.querySelector('input');
const speed = controls.querySelector('select');
clip.controls = false;
controls.hidden = false;
function showError() {
  controls.hidden = true;
  document.querySelector('#fallback').hidden = false;
}
clip.addEventListener('error', showError);
toggle.onclick = () => {
  if (clip.paused) clip.play().catch(showError);
  else clip.pause();
};
clip.onplay = () => toggle.textContent = 'Pause';
clip.onpause = () => toggle.textContent = 'Play';
clip.onloadedmetadata = () => {
  seek.max = clip.duration;
  seek.disabled = false;
};
clip.ontimeupdate = () => seek.value = clip.currentTime;
seek.oninput = () => clip.currentTime = Number(seek.value);
speed.onchange = () => clip.playbackRate = Number(speed.value);
