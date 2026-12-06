/* MEDNEX LUXE — chuyển động điện ảnh: hero zoom/chuyển cảnh, parallax, hiện dần khi cuộn */
(function(){
 'use strict';
 var reduce=window.matchMedia&&matchMedia('(prefers-reduced-motion: reduce)').matches;
 function ready(fn){document.readyState!=='loading'?fn():document.addEventListener('DOMContentLoaded',fn)}

 ready(function(){
  /* đánh dấu mục menu hiện tại */
  var path=location.pathname.replace(/\/+$/,'')||'/';
  document.querySelectorAll('.public-nav>a, .nav-parent').forEach(function(a){
   var p=a.pathname.replace(/\/+$/,'')||'/'; if(p===path)a.classList.add('is-current');
  });
  var tgl=document.querySelector('.public-menu-toggle');
  if(tgl)tgl.addEventListener('click',function(){document.body.style.overflow=document.querySelector('.public-nav').classList.contains('open')?'hidden':''});

  /* nút "Đặt lịch" nổi ẩn khi đang ở trang đặt lịch / cuối trang */
  var fb=document.querySelector('.floating-book');
  if(fb){var upd=function(){var nearEnd=innerHeight+scrollY>document.documentElement.scrollHeight-420;fb.classList.toggle('is-hidden',scrollY<400||nearEnd||/\/booking/.test(location.pathname))};upd();addEventListener('scroll',upd,{passive:true})}

  /* ảnh hiện dần dạng màn che */
  var imgs=document.querySelectorAll('.reveal-img');
  if('IntersectionObserver' in window){
   var io=new IntersectionObserver(function(es){es.forEach(function(e){if(e.isIntersecting){e.target.classList.add('is-visible');io.unobserve(e.target)}})},{threshold:.15});
   imgs.forEach(function(el){io.observe(el)});
  }else imgs.forEach(function(el){el.classList.add('is-visible')});

  /* parallax nhẹ theo cuộn */
  var px=[].slice.call(document.querySelectorAll('[data-speed]'));
  if(px.length&&!reduce){
   var ticking=false;
   var run=function(){
    ticking=false;
    px.forEach(function(el){
     var host=el.parentElement,r=host.getBoundingClientRect();
     if(r.bottom<-200||r.top>innerHeight+200)return;
     var c=(r.top+r.height/2)-innerHeight/2;
     el.style.transform='translate3d(0,'+(-c*parseFloat(el.dataset.speed)).toFixed(1)+'px,0)';
    });
   };
   addEventListener('scroll',function(){if(!ticking){ticking=true;requestAnimationFrame(run)}},{passive:true});
   addEventListener('resize',run);run();
  }

  /* ===== HERO ===== */
  var hero=document.getElementById('hero');if(!hero)return;
  var scenes=[].slice.call(hero.querySelectorAll('.scene')),
      copies=[].slice.call(hero.querySelectorAll('.hero-copy')),
      tabs=[].slice.call(hero.querySelectorAll('.hero-tab')),
      now=document.getElementById('heroNow'),bar=document.getElementById('heroBar'),
      pauseBtn=document.getElementById('heroPause'),
      DUR=7500,idx=0,elapsed=0,paused=reduce,visible=true,last=0,leaveT;

  function show(n){
   n=(n+scenes.length)%scenes.length;
   var prev=idx;idx=n;elapsed=0;
   scenes.forEach(function(s,k){
    if(k===idx){s.classList.remove('is-leaving');s.classList.remove('is-active');void s.offsetWidth;s.classList.add('is-active')}
    else if(k===prev&&prev!==idx){s.classList.remove('is-active');s.classList.add('is-leaving')}
    else{s.classList.remove('is-active');s.classList.remove('is-leaving')}
   });
   clearTimeout(leaveT);leaveT=setTimeout(function(){scenes.forEach(function(s){s.classList.remove('is-leaving')})},1900);
   copies.forEach(function(c,k){var on=k===idx;c.classList.toggle('is-active',on);c.setAttribute('aria-hidden',on?'false':'true');c.querySelectorAll('a').forEach(function(a){a.tabIndex=on?0:-1})});
   tabs.forEach(function(t,k){t.classList.toggle('is-active',k===idx);t.setAttribute('aria-selected',k===idx?'true':'false');t.querySelector('.fill').style.transform='scaleX(0)'});
   if(now)now.textContent=('0'+(idx+1)).slice(-2);
  }
  function loop(t){
   if(!last)last=t;var dt=Math.min(t-last,80);last=t;
   if(!paused&&visible&&!document.hidden){
    elapsed+=dt;var p=Math.min(elapsed/DUR,1);
    var f=tabs[idx]&&tabs[idx].querySelector('.fill');if(f)f.style.transform='scaleX('+p+')';
    if(bar)bar.style.transform='scaleX('+p+')';
    if(p>=1)show(idx+1);
   }
   requestAnimationFrame(loop);
  }
  tabs.forEach(function(t,k){t.addEventListener('click',function(){show(k)})});
  var pv=document.getElementById('heroPrev'),nx=document.getElementById('heroNext');
  if(pv)pv.addEventListener('click',function(){show(idx-1)});
  if(nx)nx.addEventListener('click',function(){show(idx+1)});
  if(pauseBtn){
   if(reduce){pauseBtn.textContent='Phát';pauseBtn.setAttribute('aria-pressed','true')}
   pauseBtn.addEventListener('click',function(){paused=!paused;pauseBtn.textContent=paused?'Phát':'Tạm dừng';pauseBtn.setAttribute('aria-pressed',String(paused))});
  }
  /* vuốt trên điện thoại */
  var sx=null;hero.addEventListener('touchstart',function(e){sx=e.touches[0].clientX},{passive:true});
  hero.addEventListener('touchend',function(e){if(sx===null)return;var dx=e.changedTouches[0].clientX-sx;if(Math.abs(dx)>50)show(idx+(dx<0?1:-1));sx=null},{passive:true});
  if('IntersectionObserver' in window)new IntersectionObserver(function(es){visible=es[0].isIntersecting},{threshold:.2}).observe(hero);
  show(0);requestAnimationFrame(loop);
 });
})();
