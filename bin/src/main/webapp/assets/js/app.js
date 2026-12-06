document.addEventListener('DOMContentLoaded',()=>{
 const header=document.querySelector('.public-header');
 const menu=document.querySelector('.public-menu-toggle');
 const nav=document.querySelector('.public-nav');
 const onScroll=()=>{if(header)header.classList.toggle('scrolled',window.scrollY>12)};
 onScroll();window.addEventListener('scroll',onScroll,{passive:true});
 if(menu&&nav)menu.addEventListener('click',()=>{nav.classList.toggle('open');menu.setAttribute('aria-expanded',nav.classList.contains('open')?'true':'false')});
 if(nav)nav.querySelectorAll('a').forEach(a=>a.addEventListener('click',()=>nav.classList.remove('open')));
 const revealEls=document.querySelectorAll('.reveal');
 if('IntersectionObserver' in window){
  const io=new IntersectionObserver(entries=>entries.forEach(e=>{if(e.isIntersecting){e.target.classList.add('is-visible');io.unobserve(e.target)}}),{threshold:.12});
  revealEls.forEach(el=>io.observe(el));
 }else revealEls.forEach(el=>el.classList.add('is-visible'));
 const date=document.querySelector('input[name="date"]');
 if(date){const d=new Date();date.min=new Date(d.getTime()-d.getTimezoneOffset()*60000).toISOString().slice(0,10)}
});