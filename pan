<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <title>Chúc mừng sinh nhật Em bé Pan 🎂🐼</title>
  <style>
    *{margin:0;padding:0;box-sizing:border-box}
    body{
      height:100vh;overflow:hidden;font-family:"Poppins",sans-serif;
      background:url("background.jpg") no-repeat center/cover fixed;
      position:relative;
    }
    /* lớp phủ làm nền tối mờ */
    body::after{
      content:"";
      position:fixed;inset:0;
      background:rgba(0,0,0,0.35);
      z-index:0;
    }
    canvas#fireworks{position:fixed;inset:0;z-index:0;pointer-events:none}
    .hero{position:relative;z-index:3;text-align:center;padding-top:6vh}
    .hero h1{color:#fff;text-shadow:0 0 25px rgba(0,0,0,.9);font-size:clamp(28px,6vw,60px);animation:pulse 2.5s infinite}
    .hero h2,.subtitle{color:#fff;text-shadow:0 0 14px rgba(0,0,0,.8)}
    .subtitle{margin-top:10px}
    @keyframes pulse{0%{transform:scale(1)}50%{transform:scale(1.05)}100%{transform:scale(1)}}

    .heart{position:fixed;width:18px;height:18px;background:#ff3b3b;transform:rotate(45deg);z-index:2;opacity:.85;border-radius:2px}
    .heart::before,.heart::after{content:"";position:absolute;width:18px;height:18px;background:#ff3b3b;border-radius:50%}
    .heart::before{top:-9px;left:0}.heart::after{top:0;left:-9px}

    /* Ảnh bay */
    .floating-photo{
      position:fixed;
      z-index:2;
      will-change:transform,opacity;
      transition:opacity 1s;
    }
    .floating-photo img{
      border-radius:20px;
      box-shadow:0 12px 30px rgba(0,0,0,.5);
      width:220px;
      max-width:28vw;
    }

    .blessing{position:fixed;bottom:16px;left:50%;transform:translateX(-50%);color:#fff;z-index:3;text-shadow:0 0 12px rgba(0,0,0,.7)}
    .controls{position:fixed;top:16px;right:16px;z-index:5;text-align:right}
    .btn{padding:10px 16px;border:0;border-radius:999px;background:rgba(255,255,255,.9);cursor:pointer;font-weight:600;box-shadow:0 6px 16px rgba(0,0,0,.2)}
    .btn:active{transform:translateY(1px)}
    .note{color:#fff;font-size:14px;text-shadow:0 0 6px rgba(0,0,0,.7);margin-top:6px}
  </style>
</head>
<body>
  <canvas id="fireworks"></canvas>
  <section class="hero">
    <h1>🎉 Chúc mừng sinh nhật Em bé Pan 🎉</h1>
    <h2>25/08 · Ngày đặc biệt của em bé 🐼❤️</h2>
    <p class="subtitle">Chúc em luôn vui, luôn xinh và luôn được yêu thương 💕</p>
  </section>
  <div class="blessing">Mãi bên nhau bạn nhé ✨</div>
  
  <!-- Điều khiển nhạc -->
  <div class="controls">
    <button id="toggleMusic" class="btn">🔊 Bật nhạc</button>
    <p id="musicNote" class="note">Em eo nhớ bật nhạc nhé!! 🎶</p>
  </div>

  <!-- Nhạc nền -->
  <audio id="bgm" autoplay loop preload="auto" muted>
    <source src="music.mp3" type="audio/mpeg">
  </audio>

  <script>
    // ❤️ Tim bay
    function spawnHeart(){
      const h=document.createElement("div");
      h.className="heart";
      const size=12+Math.random()*10;
      h.style.width=h.style.height=size+"px";
      h.style.left=Math.random()*innerWidth+"px";
      h.style.bottom="-30px";
      document.body.appendChild(h);
      const duration=6000+Math.random()*3000, start=performance.now();
      function anim(t){
        const p=Math.min(1,(t-start)/duration);
        h.style.transform=`translate(0,${-innerHeight*p-40}px) rotate(45deg)`;
        h.style.opacity=1-p;
        if(p<1) requestAnimationFrame(anim); else h.remove();
      }
      requestAnimationFrame(anim);
    }
    setInterval(spawnHeart,400);

    // 🎆 Pháo hoa
    const c=document.getElementById("fireworks"),ctx=c.getContext("2d");
    function resize(){c.width=innerWidth;c.height=innerHeight} resize();onresize=resize;
    class Firework{
      constructor(x,y){
        this.p=[];const n=80+Math.random()*40,cols=["#fff","#ffdf6b","#ff7b7b","#8df1ff","#90ff9f","#ff9de2"];
        for(let i=0;i<n;i++)this.p.push({x,y,a:Math.random()*6.28,s:2+Math.random()*5,life:80+Math.random()*30,r:1+Math.random()*2,col:cols[Math.floor(Math.random()*cols.length)]});
      }
      step(){
        this.p.forEach(pt=>{
          pt.x+=Math.cos(pt.a)*pt.s;pt.y+=Math.sin(pt.a)*pt.s+0.1;pt.s*=0.97;pt.life--;
          ctx.beginPath();ctx.arc(pt.x,pt.y,pt.r,0,6.28);
          ctx.fillStyle=pt.col;ctx.globalAlpha=Math.max(0,pt.life/100);ctx.fill();ctx.globalAlpha=1;
        });
        this.p=this.p.filter(p=>p.life>0);return this.p.length>0;
      }
    }
    const fireworks=[];
    function fwLoop(){
      ctx.clearRect(0,0,c.width,c.height);
      for(let i=fireworks.length-1;i>=0;i--)if(!fireworks[i].step())fireworks.splice(i,1);
      requestAnimationFrame(fwLoop);
    }
    fwLoop();setInterval(()=>fireworks.push(new Firework(Math.random()*c.width,Math.random()*c.height*0.5+80)),1200);

    // 📷 Ảnh bay
    const IMAGES=["anh1.jpg","anh2.jpg","anh3.jpg","anh4.jpg","anh5.jpg","anh6.jpg","anh7.jpg","anh8.jpg","anh9.jpg","anh10.jpg","anh11.jpg","anh12.jpg","anh13.jpg","anh14.jpg","anh15.jpg","anh16.jpg","anh17.jpg","anh18.jpg","anh19.jpg"];
    const photos=[];
    function spawnPhoto(){
      const src=IMAGES[Math.floor(Math.random()*IMAGES.length)];
      const wrap=document.createElement("div");wrap.className="floating-photo";
      const img=document.createElement("img");img.src=src;wrap.appendChild(img);

      const x=Math.random()*(innerWidth-240);
      const y=innerHeight+200;
      wrap.style.left=x+"px";wrap.style.top=y+"px";
      document.body.appendChild(wrap);

      photos.push({el:wrap,y,vy:0.4+Math.random()*0.3,born:performance.now(),life:40000});
    }
    function photoLoop(t){
      for(let i=photos.length-1;i>=0;i--){
        const p=photos[i];
        const elapsed=t-p.born;
        if(elapsed>p.life||p.y<-400){p.el.remove();photos.splice(i,1);continue;}
        p.y-=p.vy;
        const sway=Math.sin(t/1000+p.y/100)*20;
        p.el.style.top=p.y+"px";
        p.el.style.transform=`translateX(${sway}px)`;
        p.el.style.opacity=1-Math.min(1,elapsed/p.life);
      }
      requestAnimationFrame(photoLoop);
    }
    requestAnimationFrame(photoLoop);
    setInterval(spawnPhoto,7000);
    setTimeout(()=>{for(let i=0;i<3;i++)spawnPhoto();},1500);

    // 🎵 Nhạc
    const audio=document.getElementById("bgm");
    const btn=document.getElementById("toggleMusic");
    const note=document.getElementById("musicNote");

    // Khi load trang, thử phát nhạc (muted autoplay)
    window.addEventListener("load",()=>{
      audio.play().catch(()=>{});
    });

    // Khi ấn nút
    btn.addEventListener("click",()=>{
      if(audio.paused){
        audio.muted=false; // bật tiếng
        audio.play();
        btn.textContent="🔈 Tắt nhạc";
        note.style.display="none"; // ẩn ghi chú
      }else{
        audio.pause();
        btn.textContent="🔊 Bật nhạc";
        note.style.display="block"; // hiện nhắc lại
      }
    });
  </script>
</body>
</html>
