# Primera parte: el mapa

**Pulsa en una localidad para ir a ella**, y luego en sus salidas para moverte por el juego. En naranja, los pasos que piden algo; de puntos, los que no tienen vuelta.

<style>
.mapa{overflow:auto;border:1px solid #333;background:#07070c;max-height:560px}
.mapa .plano{position:relative}
.mapa svg{position:absolute;left:0;top:0}
.mapa a{position:absolute;width:128px;font-size:11px;line-height:1.25;text-align:center;text-decoration:none;color:#cfcfe6;background:#07070c}
.mapa img{display:block;width:128px;height:60px;border:2px solid #444;margin:0;image-rendering:pixelated}
.mapa a:hover img,.mapa a.aqui img{border-color:#ffd75f}
.mapa a.aqui{color:#ffd75f}
.sitio{border-top:1px solid #333;padding:14px 0}
.sitio img{width:512px;max-width:100%;image-rendering:pixelated}
.sitio .trad{color:#9a9ab4;font-style:italic}
.sitio .salidas a{display:inline-block;border:1px solid #555;padding:4px 10px;margin:3px 6px 3px 0;text-decoration:none}
.uno .sitio{display:none}
.uno .sitio.ver{display:block}
</style>
<div class="mapa" id="mapa-a"><div class="plano" style="width:1000px;height:1164px">
<svg width="1000" height="1164"><line x1="750" y1="1088" x2="750" y2="972" stroke="#b8862f" stroke-width="3" stroke-dasharray="7 6"/><line x1="750" y1="972" x2="750" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="856" x2="918" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="750" y1="856" x2="582" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="918" y1="856" x2="918" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="582" y1="856" x2="414" y2="856" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="856" x2="414" y2="740" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="740" x2="414" y2="624" stroke="#b8862f" stroke-width="3"/><line x1="414" y1="624" x2="582" y2="508" stroke="#6a6aa8" stroke-width="3"/><line x1="414" y1="624" x2="246" y2="624" stroke="#b8862f" stroke-width="3"/><line x1="582" y1="508" x2="582" y2="392" stroke="#b8862f" stroke-width="3"/><line x1="582" y1="392" x2="414" y2="392" stroke="#b8862f" stroke-width="3"/><line x1="582" y1="392" x2="582" y2="276" stroke="#b8862f" stroke-width="3"/><line x1="414" y1="392" x2="246" y2="392" stroke="#b8862f" stroke-width="3"/><line x1="246" y1="392" x2="246" y2="276" stroke="#b8862f" stroke-width="3"/><line x1="246" y1="276" x2="246" y2="160" stroke="#b8862f" stroke-width="3"/><line x1="246" y1="160" x2="246" y2="44" stroke="#b8862f" stroke-width="3"/><line x1="246" y1="44" x2="414" y2="44" stroke="#b8862f" stroke-width="3"/><line x1="414" y1="44" x2="582" y2="44" stroke="#b8862f" stroke-width="3"/><line x1="414" y1="44" x2="246" y2="160" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="582" y1="44" x2="582" y2="160" stroke="#b8862f" stroke-width="3"/><line x1="582" y1="160" x2="582" y2="276" stroke="#b8862f" stroke-width="3"/><line x1="582" y1="160" x2="414" y2="44" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="582" y1="276" x2="414" y2="276" stroke="#b8862f" stroke-width="3"/><line x1="414" y1="276" x2="582" y2="392" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="276" x2="414" y2="392" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="276" x2="246" y2="392" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="276" x2="246" y2="276" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="276" x2="246" y2="160" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="276" x2="414" y2="160" stroke="#b8862f" stroke-width="3"/><line x1="414" y1="276" x2="582" y2="160" stroke="#6a6aa8" stroke-width="3" stroke-dasharray="7 6"/><line x1="414" y1="160" x2="78" y2="160" stroke="#b8862f" stroke-width="3"/></svg>
<a href="#a9" style="left:686px;top:1058px"><img src="../imagenes/loc_a_09.png" alt="La Yucatana">9. La Yucatana</a>
<a href="#a14" style="left:686px;top:942px"><img src="../imagenes/loc_a_14.png" alt="La playa">14. La playa</a>
<a href="#a15" style="left:686px;top:826px"><img src="../imagenes/loc_a_15.png" alt="Frente al templo">15. Frente al templo</a>
<a href="#a16" style="left:854px;top:826px"><img src="../imagenes/loc_a_16.png" alt="Sala derruida">16. Sala derruida</a>
<a href="#a17" style="left:854px;top:710px"><img src="../imagenes/loc_a_17.png" alt="El altar">17. El altar</a>
<a href="#a18" style="left:518px;top:826px"><img src="../imagenes/loc_a_18.png" alt="Las cañas">18. Las cañas</a>
<a href="#a19" style="left:350px;top:826px"><img src="../imagenes/loc_a_19.png" alt="Los cactus">19. Los cactus</a>
<a href="#a20" style="left:350px;top:710px"><img src="../imagenes/loc_a_20.png" alt="Los monos">20. Los monos</a>
<a href="#a21" style="left:350px;top:594px"><img src="../imagenes/loc_a_21.png" alt="El claro">21. El claro</a>
<a href="#a22" style="left:182px;top:594px"><img src="../imagenes/loc_a_22.png" alt="El foso">22. El foso</a>
<a href="#a23" style="left:518px;top:478px"><img src="../imagenes/loc_a_23.png" alt="El jaguar">23. El jaguar</a>
<a href="#a24" style="left:518px;top:362px"><img src="../imagenes/loc_a_24.png" alt="La plazoleta">24. La plazoleta</a>
<a href="#a25" style="left:350px;top:362px"><img src="../imagenes/loc_a_25.png" alt="Estancia">25. Estancia</a>
<a href="#a26" style="left:182px;top:362px"><img src="../imagenes/loc_a_26.png" alt="Estancia">26. Estancia</a>
<a href="#a27" style="left:182px;top:246px"><img src="../imagenes/loc_a_27.png" alt="Estancia">27. Estancia</a>
<a href="#a28" style="left:182px;top:130px"><img src="../imagenes/loc_a_28.png" alt="Estancia">28. Estancia</a>
<a href="#a29" style="left:182px;top:14px"><img src="../imagenes/loc_a_29.png" alt="Estancia">29. Estancia</a>
<a href="#a30" style="left:350px;top:14px"><img src="../imagenes/loc_a_30.png" alt="Estancia">30. Estancia</a>
<a href="#a31" style="left:518px;top:14px"><img src="../imagenes/loc_a_31.png" alt="Estancia">31. Estancia</a>
<a href="#a32" style="left:518px;top:130px"><img src="../imagenes/loc_a_32.png" alt="Estancia">32. Estancia</a>
<a href="#a33" style="left:518px;top:246px"><img src="../imagenes/loc_a_33.png" alt="Estancia">33. Estancia</a>
<a href="#a34" style="left:350px;top:246px"><img src="../imagenes/loc_a_34.png" alt="La estancia central">34. La estancia central</a>
<a href="#a35" style="left:350px;top:130px"><img src="../imagenes/loc_a_35.png" alt="La cornisa del cenote">35. La cornisa del cenote</a>
<a href="#a38" style="left:14px;top:130px"><img src="../imagenes/loc_a_38.png" alt="Dentro del cenote">38. Dentro del cenote</a>
</div></div>
<p><button id="todas-a" hidden data-una="Ver una sola pantalla" data-todas="Ver todas las pantallas">Ver todas las pantallas</button></p>
<div id="sitios-a">
<div class="sitio" id="a9"><p><strong>9. La Yucatana</strong></p>
<p><img src="../imagenes/loc_a_09.png" alt="La Yucatana"></p>
<p>Te encuentras a bordo de una barca que navega entre Cozumel y tierras yucatanas. El mar está algo picado.</p>
<p>Aquí hay: un cajón, una cuerda, un remo (cuando estalla la tormenta), una papaya (en el fondo de la barca).</p>
<p><em>Aquí empieza la primera parte.</em></p>
<p class="salidas"><a href="#a14">Bajar: La playa</a> <em>(cuando rescatas al indio y le das lo suyo)</em></p>
</div>
<div class="sitio" id="a14"><p><strong>14. La playa</strong></p>
<p><img src="../imagenes/loc_a_14.png" alt="La playa"></p>
<p>Sobre la roca que bordea la playa hay un pequeño templo.</p>
<p>Aquí hay: una red.</p>
<p class="salidas"><a href="#a15">Subir: Frente al templo</a></p>
</div>
<div class="sitio" id="a15"><p><strong>15. Frente al templo</strong></p>
<p><img src="../imagenes/loc_a_15.png" alt="Frente al templo"></p>
<p>¡Otra vez ante un templo Maya! Recuerdas tus pasadas aventuras en Cozumel.</p>
<p class="salidas"><a href="#a14">Bajar: La playa</a><br><a href="#a16">Entrar: Sala derruida</a><br><a href="#a16">Este: Sala derruida</a><br><a href="#a18">Oeste: Las cañas</a><br><a href="#a18">Sur: Las cañas</a><br><a href="#a18">Norte: Las cañas</a></p>
</div>
<div class="sitio" id="a16"><p><strong>16. Sala derruida</strong></p>
<p><img src="../imagenes/loc_a_16.png" alt="Sala derruida"></p>
<p>Estás en una sala con parte del techo derrumbado. Hay un bloque de piedra con un dibujo.</p>
<p class="salidas"><a href="#a15">Oeste: Frente al templo</a><br><a href="#a15">Salir: Frente al templo</a><br><a href="#a17">Norte: El altar</a></p>
</div>
<div class="sitio" id="a17"><p><strong>17. El altar</strong></p>
<p><img src="../imagenes/loc_a_17.png" alt="El altar"></p>
<p>En esta habitación para ritos hay varias vasijas y unos escombros junto a un altar.</p>
<p>Aquí hay: una cuenta del Imix, una hachuela (entre los escombros).</p>
<p class="salidas"><a href="#a16">Sur: Sala derruida</a></p>
</div>
<div class="sitio" id="a18"><p><strong>18. Las cañas</strong></p>
<p><img src="../imagenes/loc_a_18.png" alt="Las cañas"></p>
<p>En este terreno la vegetación es abundante. Hay árboles con frutos, cañas de bambú y juncos.</p>
<p>Aquí hay: una caña (cortándola), una fruta (en el suelo).</p>
<p class="salidas"><a href="#a15">Sur: Frente al templo</a><br><a href="#a19">Oeste: Los cactus</a></p>
</div>
<div class="sitio" id="a19"><p><strong>19. Los cactus</strong></p>
<p><img src="../imagenes/loc_a_19.png" alt="Los cactus"></p>
<p>Estás en un terreno semidesértico, donde sólo crecen algunos chaparrales y cactus.</p>
<p>Aquí hay: un palo, una púa de cactus (de los cactus).</p>
<p class="salidas"><a href="#a18">Este: Las cañas</a><br><a href="#a20">Norte: Los monos</a></p>
</div>
<div class="sitio" id="a20"><p><strong>20. Los monos</strong></p>
<p><img src="../imagenes/loc_a_20.png" alt="Los monos"></p>
<p>Otra zona de bosque variado. Hay cocoteros y árboles con lianas. Una banda de monos domina esta parte de la selva.</p>
<p>Aquí hay: una liana (cortándola), una piel de mono (despellejando al mono).</p>
<p class="salidas"><a href="#a19">Sur: Los cactus</a><br><a href="#a21">Norte: El claro</a> <em>(cuando se van los monos)</em></p>
</div>
<div class="sitio" id="a21"><p><strong>21. El claro</strong></p>
<p><img src="../imagenes/loc_a_21.png" alt="El claro"></p>
<p>Un claro rodeado por vegetación tropical entremezclada con árboles de madera de balsa.</p>
<p>Aquí hay: un tronco rugoso (talando; hasta cuatro troncos).</p>
<p class="salidas"><a href="#a20">Sur: Los monos</a><br><a href="#a23">Noreste: El jaguar</a><br><a href="#a22">Bajar: El foso</a> <em>(cavando, y con las manos vacías)</em></p>
</div>
<div class="sitio" id="a22"><p><strong>22. El foso</strong></p>
<p><img src="../imagenes/loc_a_22.png" alt="El foso"></p>
<p>Este foso estacado, es una trampa eficaz para felinos y antropoides despistados.</p>
<p>Aquí hay: una estaca (una está suelta).</p>
<p class="salidas"><a href="#a21">Subir: El claro</a> <em>(con las manos vacías)</em></p>
</div>
<div class="sitio" id="a23"><p><strong>23. El jaguar</strong></p>
<p><img src="../imagenes/loc_a_23.png" alt="El jaguar"></p>
<p>Estás en medio de la densa selva, rodeado de árboles de todo tipo. Unos los rugidos de un felino.</p>
<p class="salidas"><a href="#a21">Suroeste: El claro</a> <em>(si has matado al jaguar)</em><br><a href="#a24">Norte: La plazoleta</a> <em>(si has matado al jaguar)</em></p>
</div>
<div class="sitio" id="a24"><p><strong>24. La plazoleta</strong></p>
<p><img src="../imagenes/loc_a_24.png" alt="La plazoleta"></p>
<p>Estás en una plazoleta rodeada al Norte, Este y Oeste por muros de piedra en los que hay unos agujeros y algunos bloques que sobresalen. La selva queda al Sur.</p>
<p class="salidas"><a href="#a23">Sur: El jaguar</a><br><a href="#a25">Oeste: Estancia</a> <em>(si has abierto el muro)</em><br><a href="#a33">Norte: Estancia</a> <em>(con el collar en su bloque)</em><br><a href="#a33">Subir: Estancia</a> <em>(con el collar en su bloque)</em></p>
</div>
<div class="sitio" id="a25"><p><strong>25. Estancia</strong></p>
<p><img src="../imagenes/loc_a_25.png" alt="Estancia"></p>
<p>Los muros te rodean por tres lados, excepto por el Sur, donde la selva forma una barrera.</p>
<p>Aquí hay: una tableta del Chicchan, una tableta del Muluc (rebuscando en la selva, aquí o en otra estancia que dé a ella).</p>
<p><em>Aquí se deja la tableta del Lamat.</em></p>
<p class="salidas"><a href="#a24">Este: La plazoleta</a> <em>(si has abierto el muro)</em><br><a href="#a26">Oeste: Estancia</a> <em>(si has abierto el muro)</em></p>
</div>
<div class="sitio" id="a26"><p><strong>26. Estancia</strong></p>
<p><img src="../imagenes/loc_a_26.png" alt="Estancia"></p>
<p>Hay muros al Norte y Este. Al Sur queda la selva y al Oeste termina la pared de un precipicio de montaña.</p>
<p><em>Aquí se deja la tableta del Akbal.</em></p>
<p class="salidas"><a href="#a25">Este: Estancia</a> <em>(si has abierto el muro)</em><br><a href="#a27">Norte: Estancia</a> <em>(si has abierto el muro)</em></p>
</div>
<div class="sitio" id="a27"><p><strong>27. Estancia</strong></p>
<p><img src="../imagenes/loc_a_27.png" alt="Estancia"></p>
<p>La ladera de montaña cierra el lado Oeste. En los otros tres lados están los muros.</p>
<p>Aquí hay: una tableta del Cimi (debajo de una losa suelta).</p>
<p><em>Aquí se deja la tableta del Chicchan.</em></p>
<p class="salidas"><a href="#a26">Sur: Estancia</a> <em>(si has abierto el muro)</em><br><a href="#a28">Norte: Estancia</a> <em>(si has abierto el muro)</em></p>
</div>
<div class="sitio" id="a28"><p><strong>28. Estancia</strong></p>
<p><img src="../imagenes/loc_a_28.png" alt="Estancia"></p>
<p>De los tres muros el único que no tiene agujeros es el del Este. La ladera de montaña cubre el lado Oeste.</p>
<p>Aquí hay: una tableta del Manik.</p>
<p class="salidas"><a href="#a27">Sur: Estancia</a> <em>(si has abierto el muro)</em><br><a href="#a29">Norte: Estancia</a> <em>(si has abierto el muro)</em></p>
</div>
<div class="sitio" id="a29"><p><strong>29. Estancia</strong></p>
<p><img src="../imagenes/loc_a_29.png" alt="Estancia"></p>
<p>Al Norte reaparece de nuevo la espesa selva. Al Sur y Este, muros. La ladera de montaña cubre el Oeste.</p>
<p>Aquí hay: una tableta del Ik.</p>
<p><em>Aquí se deja la tableta del Kan.</em></p>
<p class="salidas"><a href="#a28">Sur: Estancia</a> <em>(si has abierto el muro)</em><br><a href="#a30">Este: Estancia</a> <em>(si has abierto el muro)</em></p>
</div>
<div class="sitio" id="a30"><p><strong>30. Estancia</strong></p>
<p><img src="../imagenes/loc_a_30.png" alt="Estancia"></p>
<p>Muros en tres de los lados y al Norte la espesa selva que cierra el cuadrado.</p>
<p>Aquí hay: una tableta del Akbal.</p>
<p><em>Aquí se deja la tableta del Cimi.</em></p>
<p class="salidas"><a href="#a29">Oeste: Estancia</a> <em>(si has abierto el muro)</em><br><a href="#a31">Este: Estancia</a> <em>(si has abierto el muro)</em><br><a href="#a28">Suroeste: Estancia</a></p>
</div>
<div class="sitio" id="a31"><p><strong>31. Estancia</strong></p>
<p><img src="../imagenes/loc_a_31.png" alt="Estancia"></p>
<p>Muros en dos de los lados, la espesa selva al Norte y una magnífica panorámica marítima al Este.</p>
<p><em>Aquí se deja la tableta del Manik.</em></p>
<p class="salidas"><a href="#a30">Oeste: Estancia</a> <em>(si has abierto el muro)</em><br><a href="#a32">Sur: Estancia</a> <em>(si has abierto el muro)</em></p>
</div>
<div class="sitio" id="a32"><p><strong>32. Estancia</strong></p>
<p><img src="../imagenes/loc_a_32.png" alt="Estancia"></p>
<p>Sólo la magnífica panorámica marina rompe la monotonía de los muros.</p>
<p>Aquí hay: una tableta del Kan.</p>
<p><em>Aquí se deja la tableta del Muluc.</em></p>
<p class="salidas"><a href="#a31">Norte: Estancia</a> <em>(si has abierto el muro)</em><br><a href="#a33">Sur: Estancia</a> <em>(si has abierto el muro)</em><br><a href="#a30">Noroeste: Estancia</a></p>
</div>
<div class="sitio" id="a33"><p><strong>33. Estancia</strong></p>
<p><img src="../imagenes/loc_a_33.png" alt="Estancia"></p>
<p>La caida al mar, al Este, cierra el cuadrado iniciado por los tres muros.</p>
<p>Aquí hay: una tableta del Lamat.</p>
<p><em>Aquí se deja la tableta del Ik.</em></p>
<p class="salidas"><a href="#a32">Norte: Estancia</a> <em>(si has abierto el muro)</em><br><a href="#a34">Oeste: La estancia central</a> <em>(si has abierto el muro)</em><br><a href="#a24">Sur: La plazoleta</a></p>
</div>
<div class="sitio" id="a34"><p><strong>34. La estancia central</strong></p>
<p><img src="../imagenes/loc_a_34.png" alt="La estancia central"></p>
<p>Cuatro muros con agujeros te rodean.</p>
<p>Aquí hay: una cuenta del Oc.</p>
<p><em>El único sitio desde el que se va a todas las demás.</em></p>
<p class="salidas"><a href="#a33">Este: Estancia</a> <em>(si has abierto el muro)</em><br><a href="#a24">Sureste: La plazoleta</a><br><a href="#a25">Sur: Estancia</a><br><a href="#a26">Suroeste: Estancia</a><br><a href="#a27">Oeste: Estancia</a><br><a href="#a28">Noroeste: Estancia</a><br><a href="#a35">Norte: La cornisa del cenote</a> <em>(con el collar en su bloque)</em><br><a href="#a32">Noreste: Estancia</a></p>
</div>
<div class="sitio" id="a35"><p><strong>35. La cornisa del cenote</strong></p>
<p><img src="../imagenes/loc_a_35.png" alt="La cornisa del cenote"></p>
<p>Es una estrecha cornisa alrededor de un Cenote con agua turbia. Rodeándolo todo hay cuatro muros con agujeros.</p>
<p class="salidas"><a href="#a34">Sur: La estancia central</a> <em>(con el collar en su bloque)</em><br><a href="#a38">Bajar: Dentro del cenote</a> <em>(por la liana, con las manos vacías)</em><br><a href="#a38">Entrar: Dentro del cenote</a> <em>(por la liana, con las manos vacías)</em><br><a href="#a38">Saltar: Dentro del cenote</a> <em>(por la liana, con las manos vacías)</em></p>
</div>
<div class="sitio" id="a38"><p><strong>38. Dentro del cenote</strong></p>
<p><img src="../imagenes/loc_a_38.png" alt="Dentro del cenote"></p>
<p>Las lisas paredes del Cenote te rodean. De lo alto cuelga una liana.</p>
<p><em>Aquí acaba la primera parte: subido a la balsa, y soltando la liana.</em></p>
<p class="salidas"><a href="#a35">Subir: La cornisa del cenote</a></p>
</div>
</div>
<script>
(function(){
var c=document.getElementById('sitios-a'),m=document.getElementById('mapa-a'),b=document.getElementById('todas-a');
function ver(id,mueve){
var s=document.getElementById(id);if(!s||s.parentNode!==c)return false;
c.querySelectorAll('.sitio').forEach(function(x){x.classList.toggle('ver',x===s)});
m.querySelectorAll('a').forEach(function(a){var k=a.getAttribute('href')==='#'+id;a.classList.toggle('aqui',k);
if(k){m.scrollTo({left:a.offsetLeft-m.clientWidth/2+64,top:a.offsetTop-m.clientHeight/2+40,behavior:'smooth'})}});
if(mueve)history.replaceState(null,'','#'+id);
return true}
c.classList.add('uno');b.hidden=false;
b.addEventListener('click',function(){c.classList.toggle('uno');b.textContent=c.classList.contains('uno')?b.dataset.todas:b.dataset.una});
document.addEventListener('click',function(e){var a=e.target.closest('a[href^="#a"]');if(a&&c.classList.contains('uno')&&ver(a.getAttribute('href').slice(1),true))e.preventDefault()});
if(!ver(location.hash.slice(1),false))ver('a9',false);
})();
</script>

Qué hace cada bloque de piedra está en [las Estancias](LAS-ESTANCIAS.html).

## La barca, sin el indio

Cuando estalla la tormenta, Cipactli cae al agua:

![la barca en la tormenta](../imagenes/tormenta.png)
