export function relatedListings(query:string,rows:any[]):string[]{
 const norm=(s:string)=>s.toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g,'');
 const q=norm(query); const stop=new Set('busco buscar quiero necesito una uno un unos unas el la los las de del para por con en que me mi mis y o menos mas soles sol economico economicos barata barato comprar alquilar alquiler venta servicio trueque'.split(' '));
 const words=q.match(/[a-z0-9]+/g)||[]; const terms=words.filter(w=>w.length>2&&!stop.has(w)&&!/^[0-9]+$/.test(w)).map(w=>w.replace(/s$/,''));
 const groups=[['laptop','portatil','notebook','computadora'],['audifono','auricular','headphone'],['libro','texto','manual'],['clase','tutoria','curso']];
 const budget=q.match(/(?:menos de|hasta|maximo|presupuesto de)\s*(?:s\/?\s*)?(\d+(?:[.,]\d+)?)/); const max=budget?Number(budget[1].replace(',','.'))*100:Infinity;
 const type=/\b(alquilar|alquiler)\b/.test(q)?'rental':/\b(comprar|venta)\b/.test(q)?'sale':/\b(trueque|intercambiar)\b/.test(q)?'barter':'';
 return rows.filter(r=>r.status==='active'&&(!type||r.type===type)&&Number(r.price)<=max).map(r=>{const title=norm(String(r.title||'')),desc=norm(String(r.description||''));let score=0;for(const t of terms){const variants=groups.find(g=>g.includes(t))||[t];if(variants.some(v=>title.includes(v)))score+=4;else if(variants.some(v=>desc.includes(v)))score+=1}return {id:r.id,score}}).filter(r=>r.score>0).sort((a,b)=>b.score-a.score).slice(0,30).map(r=>r.id);
}
