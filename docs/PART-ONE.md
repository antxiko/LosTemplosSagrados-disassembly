# Part one: the map

**Click on a place to go there**, then on its ways out to move around the game. In orange, the steps that ask for something; dotted, the ones with no way back. The original text comes first, then the translation.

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
<a href="#a9" style="left:686px;top:1058px"><img src="imagenes/loc_a_09.png" alt="La Yucatana">9. La Yucatana</a>
<a href="#a14" style="left:686px;top:942px"><img src="imagenes/loc_a_14.png" alt="The beach">14. The beach</a>
<a href="#a15" style="left:686px;top:826px"><img src="imagenes/loc_a_15.png" alt="Facing the temple">15. Facing the temple</a>
<a href="#a16" style="left:854px;top:826px"><img src="imagenes/loc_a_16.png" alt="The ruined hall">16. The ruined hall</a>
<a href="#a17" style="left:854px;top:710px"><img src="imagenes/loc_a_17.png" alt="The altar">17. The altar</a>
<a href="#a18" style="left:518px;top:826px"><img src="imagenes/loc_a_18.png" alt="The canes">18. The canes</a>
<a href="#a19" style="left:350px;top:826px"><img src="imagenes/loc_a_19.png" alt="The cacti">19. The cacti</a>
<a href="#a20" style="left:350px;top:710px"><img src="imagenes/loc_a_20.png" alt="The monkeys">20. The monkeys</a>
<a href="#a21" style="left:350px;top:594px"><img src="imagenes/loc_a_21.png" alt="The clearing">21. The clearing</a>
<a href="#a22" style="left:182px;top:594px"><img src="imagenes/loc_a_22.png" alt="The pit">22. The pit</a>
<a href="#a23" style="left:518px;top:478px"><img src="imagenes/loc_a_23.png" alt="The jaguar">23. The jaguar</a>
<a href="#a24" style="left:518px;top:362px"><img src="imagenes/loc_a_24.png" alt="The small square">24. The small square</a>
<a href="#a25" style="left:350px;top:362px"><img src="imagenes/loc_a_25.png" alt="Chamber">25. Chamber</a>
<a href="#a26" style="left:182px;top:362px"><img src="imagenes/loc_a_26.png" alt="Chamber">26. Chamber</a>
<a href="#a27" style="left:182px;top:246px"><img src="imagenes/loc_a_27.png" alt="Chamber">27. Chamber</a>
<a href="#a28" style="left:182px;top:130px"><img src="imagenes/loc_a_28.png" alt="Chamber">28. Chamber</a>
<a href="#a29" style="left:182px;top:14px"><img src="imagenes/loc_a_29.png" alt="Chamber">29. Chamber</a>
<a href="#a30" style="left:350px;top:14px"><img src="imagenes/loc_a_30.png" alt="Chamber">30. Chamber</a>
<a href="#a31" style="left:518px;top:14px"><img src="imagenes/loc_a_31.png" alt="Chamber">31. Chamber</a>
<a href="#a32" style="left:518px;top:130px"><img src="imagenes/loc_a_32.png" alt="Chamber">32. Chamber</a>
<a href="#a33" style="left:518px;top:246px"><img src="imagenes/loc_a_33.png" alt="Chamber">33. Chamber</a>
<a href="#a34" style="left:350px;top:246px"><img src="imagenes/loc_a_34.png" alt="The central chamber">34. The central chamber</a>
<a href="#a35" style="left:350px;top:130px"><img src="imagenes/loc_a_35.png" alt="The ledge of the cenote">35. The ledge of the cenote</a>
<a href="#a38" style="left:14px;top:130px"><img src="imagenes/loc_a_38.png" alt="In the cenote">38. In the cenote</a>
</div></div>
<p><button id="todas-a" hidden data-una="See a single screen" data-todas="See all the screens">See all the screens</button></p>
<div id="sitios-a">
<div class="sitio" id="a9"><p><strong>9. La Yucatana</strong></p>
<p><img src="imagenes/loc_a_09.png" alt="La Yucatana"></p>
<p>Te encuentras a bordo de una barca que navega entre Cozumel y tierras yucatanas. El mar está algo picado.</p>
<p class="trad">You are on board a boat sailing between Cozumel and the shores of Yucatan. The sea is a bit choppy.</p>
<p>Here you find: a drawer, a rope, an oar (when the storm breaks), a papaya (at the bottom of the boat).</p>
<p><em>The first part starts here.</em></p>
<p class="salidas"><a href="#a14">Down: The beach</a> <em>(once you have rescued the Indian and given him what is his)</em></p>
</div>
<div class="sitio" id="a14"><p><strong>14. The beach</strong></p>
<p><img src="imagenes/loc_a_14.png" alt="The beach"></p>
<p>Sobre la roca que bordea la playa hay un pequeño templo.</p>
<p class="trad">On the rock by the beach there is a small temple.</p>
<p>Here you find: a net.</p>
<p class="salidas"><a href="#a15">Up: Facing the temple</a></p>
</div>
<div class="sitio" id="a15"><p><strong>15. Facing the temple</strong></p>
<p><img src="imagenes/loc_a_15.png" alt="Facing the temple"></p>
<p>¡Otra vez ante un templo Maya! Recuerdas tus pasadas aventuras en Cozumel.</p>
<p class="trad">A Mayan temple in front of you again! You remember your past adventures in Cozumel.</p>
<p class="salidas"><a href="#a14">Down: The beach</a><br><a href="#a16">In: The ruined hall</a><br><a href="#a16">East: The ruined hall</a><br><a href="#a18">West: The canes</a><br><a href="#a18">South: The canes</a><br><a href="#a18">North: The canes</a></p>
</div>
<div class="sitio" id="a16"><p><strong>16. The ruined hall</strong></p>
<p><img src="imagenes/loc_a_16.png" alt="The ruined hall"></p>
<p>Estás en una sala con parte del techo derrumbado. Hay un bloque de piedra con un dibujo.</p>
<p class="trad">You are in a hall with part of its roof fallen in. There is a stone block with a drawing.</p>
<p class="salidas"><a href="#a15">West: Facing the temple</a><br><a href="#a15">Out: Facing the temple</a><br><a href="#a17">North: The altar</a></p>
</div>
<div class="sitio" id="a17"><p><strong>17. The altar</strong></p>
<p><img src="imagenes/loc_a_17.png" alt="The altar"></p>
<p>En esta habitación para ritos hay varias vasijas y unos escombros junto a un altar.</p>
<p class="trad">In this room for rituals there are several vessels and some rubble next to an altar.</p>
<p>Here you find: an Imix bead, a hatchet (among the rubble).</p>
<p class="salidas"><a href="#a16">South: The ruined hall</a></p>
</div>
<div class="sitio" id="a18"><p><strong>18. The canes</strong></p>
<p><img src="imagenes/loc_a_18.png" alt="The canes"></p>
<p>En este terreno la vegetación es abundante. Hay árboles con frutos, cañas de bambú y juncos.</p>
<p class="trad">The vegetation is plentiful in this place. There are trees with fruit, bamboo canes and reeds.</p>
<p>Here you find: a cane (by cutting it), a fruit (on the ground).</p>
<p class="salidas"><a href="#a15">South: Facing the temple</a><br><a href="#a19">West: The cacti</a></p>
</div>
<div class="sitio" id="a19"><p><strong>19. The cacti</strong></p>
<p><img src="imagenes/loc_a_19.png" alt="The cacti"></p>
<p>Estás en un terreno semidesértico, donde sólo crecen algunos chaparrales y cactus.</p>
<p class="trad">You are in a semi-desert place where only a few thickets and cacti grow.</p>
<p>Here you find: a stick, a cactus spine (from the cacti).</p>
<p class="salidas"><a href="#a18">East: The canes</a><br><a href="#a20">North: The monkeys</a></p>
</div>
<div class="sitio" id="a20"><p><strong>20. The monkeys</strong></p>
<p><img src="imagenes/loc_a_20.png" alt="The monkeys"></p>
<p>Otra zona de bosque variado. Hay cocoteros y árboles con lianas. Una banda de monos domina esta parte de la selva.</p>
<p class="trad">Another area of mixed forest. There are coconut palms and trees with lianas. A band of monkeys rules this part of the jungle.</p>
<p>Here you find: a liana (by cutting it), a monkey skin (by skinning the monkey).</p>
<p class="salidas"><a href="#a19">South: The cacti</a><br><a href="#a21">North: The clearing</a> <em>(once the monkeys have gone)</em></p>
</div>
<div class="sitio" id="a21"><p><strong>21. The clearing</strong></p>
<p><img src="imagenes/loc_a_21.png" alt="The clearing"></p>
<p>Un claro rodeado por vegetación tropical entremezclada con árboles de madera de balsa.</p>
<p class="trad">A clearing surrounded by tropical vegetation mixed with balsa wood trees.</p>
<p>Here you find: a rough log (by felling; up to four logs).</p>
<p class="salidas"><a href="#a20">South: The monkeys</a><br><a href="#a23">North-east: The jaguar</a><br><a href="#a22">Down: The pit</a> <em>(by digging, and with empty hands)</em></p>
</div>
<div class="sitio" id="a22"><p><strong>22. The pit</strong></p>
<p><img src="imagenes/loc_a_22.png" alt="The pit"></p>
<p>Este foso estacado, es una trampa eficaz para felinos y antropoides despistados.</p>
<p class="trad">This pit full of stakes is an effective trap for absent-minded cats and apes.</p>
<p>Here you find: a stake (one of them is loose).</p>
<p class="salidas"><a href="#a21">Up: The clearing</a> <em>(with empty hands)</em></p>
</div>
<div class="sitio" id="a23"><p><strong>23. The jaguar</strong></p>
<p><img src="imagenes/loc_a_23.png" alt="The jaguar"></p>
<p>Estás en medio de la densa selva, rodeado de árboles de todo tipo. Unos los rugidos de un felino.</p>
<p class="trad">You are in the middle of the dense jungle, surrounded by all kinds of trees. You hear the roars of a big cat.</p>
<p class="salidas"><a href="#a21">South-west: The clearing</a> <em>(if you have killed the jaguar)</em><br><a href="#a24">North: The small square</a> <em>(if you have killed the jaguar)</em></p>
</div>
<div class="sitio" id="a24"><p><strong>24. The small square</strong></p>
<p><img src="imagenes/loc_a_24.png" alt="The small square"></p>
<p>Estás en una plazoleta rodeada al Norte, Este y Oeste por muros de piedra en los que hay unos agujeros y algunos bloques que sobresalen. La selva queda al Sur.</p>
<p class="trad">You are in a small square surrounded to the North, East and West by stone walls with some holes and a few blocks that stick out. The jungle lies to the South.</p>
<p class="salidas"><a href="#a23">South: The jaguar</a><br><a href="#a25">West: Chamber</a> <em>(if you have opened the wall)</em><br><a href="#a33">North: Chamber</a> <em>(with the necklace on its block)</em><br><a href="#a33">Up: Chamber</a> <em>(with the necklace on its block)</em></p>
</div>
<div class="sitio" id="a25"><p><strong>25. Chamber</strong></p>
<p><img src="imagenes/loc_a_25.png" alt="Chamber"></p>
<p>Los muros te rodean por tres lados, excepto por el Sur, donde la selva forma una barrera.</p>
<p class="trad">The walls surround you on three sides, except the South, where the jungle forms a barrier.</p>
<p>Here you find: a Chicchan tablet, a Muluc tablet (by searching the jungle, here or in another chamber next to it).</p>
<p><em>This is where the Lamat tablet goes.</em></p>
<p class="salidas"><a href="#a24">East: The small square</a> <em>(if you have opened the wall)</em><br><a href="#a26">West: Chamber</a> <em>(if you have opened the wall)</em></p>
</div>
<div class="sitio" id="a26"><p><strong>26. Chamber</strong></p>
<p><img src="imagenes/loc_a_26.png" alt="Chamber"></p>
<p>Hay muros al Norte y Este. Al Sur queda la selva y al Oeste termina la pared de un precipicio de montaña.</p>
<p class="trad">There are walls to the North and East. To the South lies the jungle, and to the West ends the wall of a mountain precipice.</p>
<p><em>This is where the Akbal tablet goes.</em></p>
<p class="salidas"><a href="#a25">East: Chamber</a> <em>(if you have opened the wall)</em><br><a href="#a27">North: Chamber</a> <em>(if you have opened the wall)</em></p>
</div>
<div class="sitio" id="a27"><p><strong>27. Chamber</strong></p>
<p><img src="imagenes/loc_a_27.png" alt="Chamber"></p>
<p>La ladera de montaña cierra el lado Oeste. En los otros tres lados están los muros.</p>
<p class="trad">The mountainside closes the West side. On the other three sides there are walls.</p>
<p>Here you find: a Cimi tablet (under a loose slab).</p>
<p><em>This is where the Chicchan tablet goes.</em></p>
<p class="salidas"><a href="#a26">South: Chamber</a> <em>(if you have opened the wall)</em><br><a href="#a28">North: Chamber</a> <em>(if you have opened the wall)</em></p>
</div>
<div class="sitio" id="a28"><p><strong>28. Chamber</strong></p>
<p><img src="imagenes/loc_a_28.png" alt="Chamber"></p>
<p>De los tres muros el único que no tiene agujeros es el del Este. La ladera de montaña cubre el lado Oeste.</p>
<p class="trad">Of the three walls, the only one without holes is the East one. The mountainside covers the West side.</p>
<p>Here you find: a Manik tablet.</p>
<p class="salidas"><a href="#a27">South: Chamber</a> <em>(if you have opened the wall)</em><br><a href="#a29">North: Chamber</a> <em>(if you have opened the wall)</em></p>
</div>
<div class="sitio" id="a29"><p><strong>29. Chamber</strong></p>
<p><img src="imagenes/loc_a_29.png" alt="Chamber"></p>
<p>Al Norte reaparece de nuevo la espesa selva. Al Sur y Este, muros. La ladera de montaña cubre el Oeste.</p>
<p class="trad">The thick jungle appears again to the North. To the South and East, walls. The mountainside covers the West.</p>
<p>Here you find: an Ik tablet.</p>
<p><em>This is where the Kan tablet goes.</em></p>
<p class="salidas"><a href="#a28">South: Chamber</a> <em>(if you have opened the wall)</em><br><a href="#a30">East: Chamber</a> <em>(if you have opened the wall)</em></p>
</div>
<div class="sitio" id="a30"><p><strong>30. Chamber</strong></p>
<p><img src="imagenes/loc_a_30.png" alt="Chamber"></p>
<p>Muros en tres de los lados y al Norte la espesa selva que cierra el cuadrado.</p>
<p class="trad">Walls on three sides, and to the North the thick jungle that closes the square.</p>
<p>Here you find: an Akbal tablet.</p>
<p><em>This is where the Cimi tablet goes.</em></p>
<p class="salidas"><a href="#a29">West: Chamber</a> <em>(if you have opened the wall)</em><br><a href="#a31">East: Chamber</a> <em>(if you have opened the wall)</em><br><a href="#a28">South-west: Chamber</a></p>
</div>
<div class="sitio" id="a31"><p><strong>31. Chamber</strong></p>
<p><img src="imagenes/loc_a_31.png" alt="Chamber"></p>
<p>Muros en dos de los lados, la espesa selva al Norte y una magnífica panorámica marítima al Este.</p>
<p class="trad">Walls on two sides, the thick jungle to the North and a magnificent view of the sea to the East.</p>
<p><em>This is where the Manik tablet goes.</em></p>
<p class="salidas"><a href="#a30">West: Chamber</a> <em>(if you have opened the wall)</em><br><a href="#a32">South: Chamber</a> <em>(if you have opened the wall)</em></p>
</div>
<div class="sitio" id="a32"><p><strong>32. Chamber</strong></p>
<p><img src="imagenes/loc_a_32.png" alt="Chamber"></p>
<p>Sólo la magnífica panorámica marina rompe la monotonía de los muros.</p>
<p class="trad">Only the magnificent view of the sea breaks the monotony of the walls.</p>
<p>Here you find: a Kan tablet.</p>
<p><em>This is where the Muluc tablet goes.</em></p>
<p class="salidas"><a href="#a31">North: Chamber</a> <em>(if you have opened the wall)</em><br><a href="#a33">South: Chamber</a> <em>(if you have opened the wall)</em><br><a href="#a30">North-west: Chamber</a></p>
</div>
<div class="sitio" id="a33"><p><strong>33. Chamber</strong></p>
<p><img src="imagenes/loc_a_33.png" alt="Chamber"></p>
<p>La caida al mar, al Este, cierra el cuadrado iniciado por los tres muros.</p>
<p class="trad">The drop to the sea, to the East, closes the square begun by the three walls.</p>
<p>Here you find: a Lamat tablet.</p>
<p><em>This is where the Ik tablet goes.</em></p>
<p class="salidas"><a href="#a32">North: Chamber</a> <em>(if you have opened the wall)</em><br><a href="#a34">West: The central chamber</a> <em>(if you have opened the wall)</em><br><a href="#a24">South: The small square</a></p>
</div>
<div class="sitio" id="a34"><p><strong>34. The central chamber</strong></p>
<p><img src="imagenes/loc_a_34.png" alt="The central chamber"></p>
<p>Cuatro muros con agujeros te rodean.</p>
<p class="trad">Four walls with holes surround you.</p>
<p>Here you find: an Oc bead.</p>
<p><em>The only place from which you can go to all the others.</em></p>
<p class="salidas"><a href="#a33">East: Chamber</a> <em>(if you have opened the wall)</em><br><a href="#a24">South-east: The small square</a><br><a href="#a25">South: Chamber</a><br><a href="#a26">South-west: Chamber</a><br><a href="#a27">West: Chamber</a><br><a href="#a28">North-west: Chamber</a><br><a href="#a35">North: The ledge of the cenote</a> <em>(with the necklace on its block)</em><br><a href="#a32">North-east: Chamber</a></p>
</div>
<div class="sitio" id="a35"><p><strong>35. The ledge of the cenote</strong></p>
<p><img src="imagenes/loc_a_35.png" alt="The ledge of the cenote"></p>
<p>Es una estrecha cornisa alrededor de un Cenote con agua turbia. Rodeándolo todo hay cuatro muros con agujeros.</p>
<p class="trad">It is a narrow ledge around a cenote with murky water. Around it all there are four walls with holes.</p>
<p class="salidas"><a href="#a34">South: The central chamber</a> <em>(with the necklace on its block)</em><br><a href="#a38">Down: In the cenote</a> <em>(down the liana, with empty hands)</em><br><a href="#a38">In: In the cenote</a> <em>(down the liana, with empty hands)</em><br><a href="#a38">Jump: In the cenote</a> <em>(down the liana, with empty hands)</em></p>
</div>
<div class="sitio" id="a38"><p><strong>38. In the cenote</strong></p>
<p><img src="imagenes/loc_a_38.png" alt="In the cenote"></p>
<p>Las lisas paredes del Cenote te rodean. De lo alto cuelga una liana.</p>
<p class="trad">The smooth walls of the cenote surround you. A liana hangs from above.</p>
<p><em>The first part ends here: on the raft, by untying the liana.</em></p>
<p class="salidas"><a href="#a35">Up: The ledge of the cenote</a></p>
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

What each stone block does is in [the Chambers](THE-CHAMBERS.html).

## The boat, without the Indian

When the storm breaks, Cipactli falls into the water:

![the boat in the storm](imagenes/tormenta.png)
