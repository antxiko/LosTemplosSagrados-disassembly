#!/usr/bin/env python3
"""Los datos del mapa de cada parte: los textos y las salidas salen de la cinta (tools/aventura.py); los nombres cortos, la traduccion, el sitio en el plano
y lo que hay que hacer para pasar, de aqui. Uso: mapa.py a|b"""
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import aventura as A  # noqa: E402
import modulos  # noqa: E402

POR = {"N": ("norte", "north"), "S": ("sur", "south"), "E": ("este", "east"), "O": ("oeste", "west"), "NE": ("noreste", "north-east"), "NO": ("noroeste", "north-west"),
       "SE": ("sureste", "south-east"), "SO": ("suroeste", "south-west"), "ARRIB": ("subir", "up"), "ABAJO": ("bajar", "down"), "ENTRA": ("entrar", "in"), "SALGO": ("salir", "out"), "SAL": ("salir", "out"),
       "AR": ("subir", "up"), "AB": ("bajar", "down"), "SALTA": ("saltar", "jump")}
# localidad: (x, y, nombre, name, traduccion)
A_ = {
    9: (3, 9, "La Yucatana", "La Yucatana", "You are on board a boat sailing between Cozumel and the shores of Yucatan. The sea is a bit choppy."),
    14: (3, 8, "La playa", "The beach", "On the rock by the beach there is a small temple."),
    15: (3, 7, "Frente al templo", "Facing the temple", "A Mayan temple in front of you again! You remember your past adventures in Cozumel."),
    16: (4, 7, "Sala derruida", "The ruined hall", "You are in a hall with part of its roof fallen in. There is a stone block with a drawing."),
    17: (4, 6, "El altar", "The altar", "In this room for rituals there are several vessels and some rubble next to an altar."),
    18: (2, 7, "Las cañas", "The canes", "The vegetation is plentiful in this place. There are trees with fruit, bamboo canes and reeds."),
    19: (1, 7, "Los cactus", "The cacti", "You are in a semi-desert place where only a few thickets and cacti grow."),
    20: (1, 6, "Los monos", "The monkeys", "Another area of mixed forest. There are coconut palms and trees with lianas. A band of monkeys rules this part of the jungle."),
    21: (1, 5, "El claro", "The clearing", "A clearing surrounded by tropical vegetation mixed with balsa wood trees."),
    22: (0, 5, "El foso", "The pit", "This pit full of stakes is an effective trap for absent-minded cats and apes."),
    23: (2, 4, "El jaguar", "The jaguar", "You are in the middle of the dense jungle, surrounded by all kinds of trees. You hear the roars of a big cat."),
    24: (2, 3, "La plazoleta", "The small square", "You are in a small square surrounded to the North, East and West by stone walls with some holes and a few blocks that stick out. The jungle lies to the South."),
    25: (1, 3, "Estancia", "Chamber", "The walls surround you on three sides, except the South, where the jungle forms a barrier."),
    26: (0, 3, "Estancia", "Chamber", "There are walls to the North and East. To the South lies the jungle, and to the West ends the wall of a mountain precipice."),
    27: (0, 2, "Estancia", "Chamber", "The mountainside closes the West side. On the other three sides there are walls."),
    28: (0, 1, "Estancia", "Chamber", "Of the three walls, the only one without holes is the East one. The mountainside covers the West side."),
    29: (0, 0, "Estancia", "Chamber", "The thick jungle appears again to the North. To the South and East, walls. The mountainside covers the West."),
    30: (1, 0, "Estancia", "Chamber", "Walls on three sides, and to the North the thick jungle that closes the square."),
    31: (2, 0, "Estancia", "Chamber", "Walls on two sides, the thick jungle to the North and a magnificent view of the sea to the East."),
    32: (2, 1, "Estancia", "Chamber", "Only the magnificent view of the sea breaks the monotony of the walls."),
    33: (2, 2, "Estancia", "Chamber", "The drop to the sea, to the East, closes the square begun by the three walls."),
    34: (1, 2, "La estancia central", "The central chamber", "Four walls with holes surround you."),
    35: (1, 1, "La cornisa del cenote", "The ledge of the cenote", "It is a narrow ledge around a cenote with murky water. Around it all there are four walls with holes."),
    38: (-1, 1, "Dentro del cenote", "In the cenote", "The smooth walls of the cenote surround you. A liana hangs from above."),
}
B_ = {
    10: (8, 3, "La laguna de Macanxoc", "Macanxoc lagoon", "The water is cold and rippled by the breeze. Sparse vegetation surrounds it."),
    11: (7, 3, "La orilla", "The shore", "You are surrounded by reeds and canes of all kinds."),
    12: (6, 3, "El pantano", "The swamp", "You are in the marshy area around the Macanxoc lagoon. Only reeds and canes withstand the merciless sun."),
    13: (5, 3, "Ruinas este", "East ruins", "This part of Cobá is very run down. Enormous blocks mark what were once walls. To the North there is a wooden shack."),
    14: (5, 4, "El montículo", "The mound", "The little hill is not a natural feature. It seems to have been piled up by the early inhabitants. Sparse vegetation covers its sides. There is a cloud of bees in this area."),
    15: (5, 2, "Casa de los excavadores", "The diggers' house", "This shack has been abandoned for several years. The sky can be seen through the broken roof. Near a wall there is a work table."),
    9: (6, 2, "El tejado", "The roof", "You have climbed onto the roof of the shack."),
    16: (5, 5, "Sobre el montículo", "On the mound", "From here you can see part of the Cobá complex. To the Northwest are the Pyramid and the Little Palace. Closer is the Central Square and, to the East and West, the small lagoons. Something shines on top of the Stele."),
    17: (6, 5, "El pasadizo", "The passage", "You are in a passage that slopes down, obviously man-made. A rockfall blocks the way."),
    18: (7, 5, "La cámara", "The chamber", "You are in a tiny niche, you can hardly move."),
    19: (4, 3, "La estela", "The stele", "In this area there are blocks everywhere, but what catches the eye is an imposing Mayan stele."),
    20: (4, 2, "Plaza este", "East square", "This esplanade was used as a market, but now only the stones of the ground are left. To the North are the remains of a little palace."),
    21: (4, 1, "Salón cubierto", "The covered hall", "This room of the little palace is the only one that still has its roof. In the half-light you see a door on each side and, in front, a wall of enormous blocks."),
    22: (4, 0, "Sala de ritos", "The hall of rites", "In this place, with dark corners and a low roof, there is a magical and terrible atmosphere."),
    25: (3, 1, "Las estancias", "The rooms", "The niches and platforms in this room suggest that it was a place of rest."),
    35: (5, 1, "La piscina", "The pool", "In front of a pool of dirty water. On the other side of the pool there is a ladder leaning against the wall."),
    38: (6, 1, "Al otro lado", "The other side", "You are on the East side of the Pool."),
    24: (3, 2, "Plaza oeste", "West square", "The central esplanade reaches the great pyramid. To the South there is a very high wall, and to the North the Little Palace."),
    26: (2, 1, "El descansillo", "The landing", "You reach a terrace half way up the pyramid. Several molluscs and other sea creatures are carved on the wall."),
    27: (2, 0, "Arriba de la pirámide", "Top of the pyramid", "On top of the ruins of Cobá. The Sacakal lagoon stretches to the South and, to the East beyond the ruins, the Macanxoc one. The rest is jungle."),
    30: (1, 0, "La tumba violada", "The robbed tomb", "Of what was once a royal resting place, only an empty central niche remains."),
    32: (1, 1, "El nicho", "The niche", "You are in a small burial space. A ray of light comes in through a crack in the wall."),
    23: (3, 3, "Explanada de sacrificios", "The sacrifice esplanade", "It is an enclosure closed on three of its sides. The floor is bare rock, and in the centre a circle stands out."),
    28: (2, 3, "Ruinas oeste", "West ruins", "Some stones, invaded by the jungle, mark the old walls. To the North is the pyramid, to the South the lagoon and to the East the only entrance to an esplanade."),
    29: (2, 4, "Orilla de Sacakal", "Sacakal shore", "The banks of this small lagoon, surrounded by strong totora reeds, are less muddy. On the shore there is a boat run aground."),
    36: (3, 5, "La laguna de Sacakal", "Sacakal lagoon", "In this lake of mild waters there is a strong current."),
    39: (4, 6, "Los canales", "The canals", "It is flanked by high rock walls full of thickets."),
    33: (1, 3, "El Sabke Real", "The Royal Sabke", "On the Royal Sabke, a stone road that goes West."),
    34: (0, 3, "La Ceiba", "The ceiba tree", "The Sabke now crosses a peaceful wooded area. Under a ceiba tree a woman is waiting."),
    37: (-1, 3, "Hacia Chichén Itzá", "Towards Chichén Itzá", "From the Sabke, at the end of a valley, you can see mythical Chichén Itzá, the final goal of your adventures. But that will be another story."),
}
# lo que el programa escribe detras del texto de la tabla (tests/test_juego.py lo coteja con el juego)
MAS_TEXTO = {"a": {9: "El mar está algo picado", 20: ". Una banda de monos domina esta parte de la selva.", 23: ". Unos los rugidos de un felino."},
             "b": {14: ". Hay una nube de abejas en esta zona", 16: ". Algo brilla sobre la Estela.", 17: ". Un derrumbe bloquea el paso.", 32: ". Un rayito de luz entra por una rendija en la pared.",
                   29: ". En la orilla hay una barca encallada.", 34: ". Bajo una Ceiba, espera una mujer.", 35: ". Al otro lado de la piscina hay una escalera apoyada en la pared."}}
MURO = ("si has abierto el muro", "if you have opened the wall")
COLLAR = ("con el collar en su bloque", "with the necklace on its block")
_PASOS = ((24, 25), (25, 26), (26, 27), (27, 28), (28, 29), (29, 30), (30, 31), (31, 32), (32, 33), (33, 34))
SI = {"a": {**{p: MURO for a, b in _PASOS for p in ((a, b), (b, a))}, (24, 33): COLLAR, (34, 35): COLLAR, (35, 34): COLLAR,
            (9, 14): ("cuando rescatas al indio y le das lo suyo", "once you have rescued the Indian and given him what is his"), (20, 21): ("cuando se van los monos", "once the monkeys have gone"),
            (21, 22): ("cavando, y con las manos vacías", "by digging, and with empty hands"), (22, 21): ("con las manos vacías", "with empty hands"),
            (23, 24): ("si has matado al jaguar", "if you have killed the jaguar"), (23, 21): ("si has matado al jaguar", "if you have killed the jaguar"), (35, 38): ("por la liana, con las manos vacías", "down the liana, with empty hands")},
      "b": {(14, 16): ("con humo, para las abejas", "with smoke, because of the bees"), (15, 9): ("subido a la mesa", "standing on the table"), (16, 17): ("cavando con la pala", "by digging with the shovel"),
            (17, 18): ("apartando las piedras", "by moving the stones"), (21, 22): ("con el ídolo de basalto en el orificio", "with the basalt idol in the hole"), (32, 23): ("moviendo la losa", "by moving the slab"),
            (28, 33): ("después del sacrificio", "after the sacrifice"), (34, 37): ("si le das a la mujer el ídolo de barro", "if you give the woman the clay idol")}}
# las que no estan en la tabla de conexiones: las hacen las ordenes GOTO de los procesos
MAS = {"a": [],
       "b": [(10, "empujar la balsa a la orilla", "push the raft ashore", 11, "SALTAR, COGER BALSA y EMPUJAR BALSA, antes de que se deshaga", "SALTAR, COGER BALSA and EMPUJAR BALSA, before it falls apart"),
             (35, "cruzar la piscina", "cross the pool", 38, "con la escalera de puente", "with the ladder as a bridge"), (38, "cruzar la piscina", "cross the pool", 35, "con la escalera de puente", "with the ladder as a bridge"),
             (26, "saltar", "jump", 30, "tocando la caracola se abre el abismo", "blow the conch and the abyss opens"), (29, "subir a la barca", "board the boat", 36, "", ""),
             (36, "la corriente", "the current", 39, "", ""), (39, "la corriente", "the current", 10, "", ""), (16, "bajar", "down", 14, "", "")]}
OBJ_EN = {"a": ["a drawer", "a cane", "an oar", "a skin", "a rope", "a papaya", "a worm", "a piece of paper", "a net", "an Ik bead", "an Akbal bead", "a Kan bead", "a Chicchan bead", "a Cimi bead", "a Manik bead", "a Lamat bead", "a Muluc bead",
                "an Oc bead", "an Imix bead", "a string of beads", "a necklace", "a hatchet", "an axe", "a fruit", "a cactus spine", "a fruit with a cactus spine through it", "a stick", "a liana", "a stake", "a rattle", "a dead jaguar", "a skinned jaguar",
                "a dead monkey", "a skinned monkey", "a jaguar skin", "a monkey skin", "a rough log", "a smooth log", "a straight log", "a thick log", "an Ik tablet", "an Akbal tablet", "a Kan tablet", "a Chicchan tablet", "a Cimi tablet",
                "a Manik tablet", "a Lamat tablet", "a Muluc tablet", "a raft"],
          "b": ["a raft", "a boat", "a bunch of burning canes", "a bunch of canes", "a table", "a clay idol", "a basalt idol", "a bottle", "a drawer", "a hole in the roof", "a dipper", "a ceremonial knife", "a shovel handle", "a conch",
                "a shovel blade", "a piece of rope", "a bottle end", "a sheep on a rope", "a sheep", "a plumb line", "a golden idol", "a heap of dry roots", "a bunch of burning roots", "a shovel", "a ladder"]}
# lo que no esta desde el principio: sitio, objeto y como sale
ESCONDIDO = {"a": {9: [(2, "cuando estalla la tormenta", "when the storm breaks"), (5, "en el fondo de la barca", "at the bottom of the boat")], 17: [(21, "entre los escombros", "among the rubble")], 18: [(1, "cortándola", "by cutting it"), (23, "en el suelo", "on the ground")],
                   19: [(24, "de los cactus", "from the cacti")], 20: [(27, "cortándola", "by cutting it"), (35, "despellejando al mono", "by skinning the monkey")], 21: [(36, "talando; hasta cuatro troncos", "by felling; up to four logs")],
                   22: [(28, "una está suelta", "one of them is loose")], 27: [(44, "debajo de una losa suelta", "under a loose slab")], 25: [(47, "rebuscando en la selva, aquí o en otra estancia que dé a ella", "by searching the jungle, here or in another chamber next to it")]},
             "b": {12: [(3, "se cogen", "you can take them")], 15: [(19, "dentro del cajón de la mesa", "in the drawer of the table")], 9: [], 17: [(21, "en las paredes", "on the walls")], 39: [(14, "entre la maleza", "in the thicket")],
                   35: [(24, "con la plomada", "with the plumb line")], 19: [(20, "encima de la estela, con la escalera", "on top of the stele, with the ladder")]}}
CAIDA = ("Al este está el acantilado: un paso y se acabó.", "To the east is the cliff: one step and it is all over.")
def _pon(n, es, en):
    return ("Aquí se deja la tableta del %s." % es, "This is where the %s tablet goes." % en)
NOTA = {"a": {9: ("Aquí empieza la primera parte.", "The first part starts here."), 25: _pon(25, "Lamat", "Lamat"), 26: _pon(26, "Akbal", "Akbal"), 27: _pon(27, "Chicchan", "Chicchan"), 29: _pon(29, "Kan", "Kan"),
              30: _pon(30, "Cimi", "Cimi"), 31: _pon(31, "Manik", "Manik"), 32: _pon(32, "Muluc", "Muluc"), 33: _pon(33, "Ik", "Ik"), 34: ("El único sitio desde el que se va a todas las demás.", "The only place from which you can go to all the others."),
              38: ("Aquí acaba la primera parte: subido a la balsa, y soltando la liana.", "The first part ends here: on the raft, by untying the liana.")},
        "b": {10: ("Aquí empieza la segunda parte, encima de la balsa.", "The second part starts here, on the raft."), 12: ("A los cinco turnos te traga el cieno.", "After five turns the mud swallows you."),
              25: ("No metas la mano en los nichos: hay escorpiones.", "Do not put your hand in the niches: there are scorpions."), 35: ("En el agua hay un caimán.", "There is a caiman in the water."),
              34: ("Sin el ídolo de basalto encima, la selva se cierra.", "Without the basalt idol on you, the jungle closes in."), 37: ("Aquí acaba el juego.", "The game ends here.")}}


def baja(t):
    return t[0].lower() + t[1:].rstrip(".")


def texto(cara, tab, n):
    m = MAS_TEXTO[cara].get(n, "")
    t = " ".join((re.sub(r"\{1[0-9]\}", " ", tab[n]).strip() + ("" if m[:1] == "." else " ") + m).split())
    return t if t[-1:] in ".!?" else t + "."


def sitios(cara):
    d = A.Daad(A.memoria([(modulos.crudo("aventura_" + cara), 0x100)]), {})
    tab, con, ob, r = d.tabla("t_localidades", d.n_loc), d.conexiones(), d.objetos(), []
    for n, (x, y, es, en, tr) in (A_ if cara == "a" else B_).items():
        s = {"n": n, "nombre_es": es, "nombre_en": en, "texto_es": texto(cara, tab, n), "texto_en": tr, "x": x, "y": y, "salidas": []}
        for v, a, _c in con[n]:
            if a == n or cara == "a" and a == 37:               # al mismo sitio, o por el acantilado
                continue
            si = SI[cara].get((n, a), ("", ""))
            s["salidas"].append({"por_es": POR[v][0], "por_en": POR[v][1], "a": a, "si_es": si[0], "si_en": si[1]})
        for de, pes, pen, a, ses, sen in MAS[cara]:
            if de == n:
                s["salidas"].append({"por_es": pes, "por_en": pen, "a": a, "si_es": ses, "si_en": sen})
        o = [(baja(q["nombre"]), OBJ_EN[cara][q["n"]]) for q in ob if q["donde"] == n]
        for k, e1, e2 in ESCONDIDO[cara].get(n, []):
            o.append(("%s (%s)" % (baja(ob[k]["nombre"]), e1), "%s (%s)" % (OBJ_EN[cara][k], e2)))
        s["objetos_es"], s["objetos_en"] = [q[0] for q in o], [q[1] for q in o]
        s["nota_es"], s["nota_en"] = NOTA[cara].get(n, CAIDA if cara == "a" and n in (31, 32, 33) else ("", ""))
        r.append(s)
    return sorted(r, key=lambda s: s["n"])


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    print(json.dumps(sitios(sys.argv[1]), indent=1, ensure_ascii=False))
