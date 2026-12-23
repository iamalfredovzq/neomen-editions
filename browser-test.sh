#!/bin/bash
set -eu
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
cp NEOMEN-Cover-Lab.html "$dir/cover.html"
cp N-Stars-Casting-Room.html "$dir/cast.html"
cat >> "$dir/cover.html" <<'HTML'
<script>
(async()=>{
const el=id=>document.getElementById(id);
for(const h of [1080,1350,1920]){
 el('format').value=h;
 for(const i of [0,1,2]){
  draw(i);
  const c=el('cover');
  if(c.height!==h||c.width!==1080||c.getContext('2d').getImageData(20,20,1,1).data[3]!==255)throw Error('Canvas');
 }
}
const p=new Image();p.src=el('cover').toDataURL();await p.decode();switchImage(p);el('tone').selectedIndex=2;draw();
if(!el('cover').toDataURL().startsWith('data:image/png'))throw Error('PNG');
document.body.setAttribute('data-verified','passed');
})();
</script>
HTML
cat >> "$dir/cast.html" <<'HTML'
<script>
(()=>{
const el=id=>document.getElementById(id);
if(!el('msg').textContent.startsWith('17 ')||document.querySelectorAll('.card').length!==3||!el('copy').textContent.includes('81,000'))throw Error('Demo');
el('budget').value=1;el('budget').dispatchEvent(new Event('input',{bubbles:true}));
if(!el('copyBtn').disabled||el('copy').textContent||!el('msg').textContent.includes('Faltan'))throw Error('Budget');
document.body.setAttribute('data-verified','passed');
})();
</script>
HTML
for page in cast cover; do
 google-chrome --headless --disable-gpu --virtual-time-budget=8000 --dump-dom "file://$dir/$page.html" > "$dir/$page.out"
 grep -q '<body data-verified="passed"' "$dir/$page.out"
 echo "$page passed"
done
