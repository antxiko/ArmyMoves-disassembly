# Army Moves (Dinamic, MSX, cinta de dos caras) - desensamblado
#
# Cada cara es una parte del juego: un cargador en BASIC y cuatro BIN. La pantalla de carga y el traslado de los datos son iguales
# en las dos; los datos, el motor y el programa cambian. tools/modulos.py dice que trozo de la cinta es cada listado.
#
# Las cintas no se distribuyen: hacen falta en la raiz, armymoves_a.tsx y armymoves_b.tsx.

TSX_A = armymoves_a.tsx
TSX_B = armymoves_b.tsx
SHA_A = 0f3396f36aeb54220138c3467d02f09bf897b0dab5d71a22e2947667540a9029
SHA_B = ef1f7718eccef4a66ffe081f303f6f7c0979e2f82ca8c749c26e508f9a394794
SRC   = src
WORK  = work
W     = $(WORK)
SYMS  = $(W)/msx.sym
PY   ?= python3
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
MSX_BIOS ?= C:/Users/Antxiko/Documents/openMSX/share/systemroms/vg8020_basic-bios1.rom
SALIDA ?= $(W)/web
export MSX_BIOS WORK W

MODS = pantalla traslado datos_a datos_b motor_a motor_b programa_a programa_b
ORG_pantalla   = 0xB3B0
ORG_traslado   = 0x9024
ORG_datos_a    = 0x4150
ORG_datos_b    = 0x4150
ORG_motor_a    = 0xA988
ORG_motor_b    = 0xA988
ORG_programa_a = 0x82DC
ORG_programa_b = 0x82DC
TIT_pantalla   = ARMY MOVES - MSX (Dinamic) - la pantalla de carga (fichero screen, igual en las dos caras)
TIT_traslado   = ARMY MOVES - MSX (Dinamic) - lleva los datos a la RAM de la pagina 1 (fichero grppe, igual en las dos caras)
TIT_datos_a    = ARMY MOVES - MSX (Dinamic) - los datos de la primera parte, donde el juego los lee (fichero grppe, cara A)
TIT_datos_b    = ARMY MOVES - MSX (Dinamic) - los datos de la segunda parte, donde el juego los lee (fichero grppe, cara B)
TIT_motor_a    = ARMY MOVES - MSX (Dinamic) - el motor de la primera parte (fichero coppe, cara A)
TIT_motor_b    = ARMY MOVES - MSX (Dinamic) - el motor de la segunda parte (fichero cospe, cara B)
TIT_programa_a = ARMY MOVES - MSX (Dinamic) - el programa de la primera parte (fichero prppe, cara A)
TIT_programa_b = ARMY MOVES - MSX (Dinamic) - el programa de la segunda parte (fichero prspe, cara B)

.PHONY: all cinta trace listado verify sanity densidad test test_juego imagenes gif sonidos coteja

all: listado verify sanity

$(TSX_A) $(TSX_B):
	@echo " Falta $@, y este repositorio NO la distribuye. Es Army Moves (Dinamic, 1987) para MSX, una cara por fichero."
	@echo "     sha256 cara A: $(SHA_A)"
	@echo "     sha256 cara B: $(SHA_B)"
	@false

cinta: $(W)/.cinta
$(W)/.cinta: $(TSX_A) $(TSX_B) tools/tsx_parse.py tools/monta_cintas.py tools/modulos.py
	@echo "$(SHA_A)  $(TSX_A)" | shasum -a 256 -c -
	@echo "$(SHA_B)  $(TSX_B)" | shasum -a 256 -c -
	@$(PY) tools/tsx_parse.py $(TSX_A) $(W)/cinta_a --manifest >/dev/null
	@$(PY) tools/tsx_parse.py $(TSX_B) $(W)/cinta_b --manifest >/dev/null
	@$(PY) tools/monta_cintas.py prepara
	@touch $@

$(W)/%.trace.json: $(W)/.cinta $(SRC)/%.entries $(SRC)/%.nocode tools/z80trace.py
	$(PY) tools/z80trace.py $(W)/$*.raw $(ORG_$*) $(SRC)/$*.entries $(W)/$* $(SRC)/$*.nocode

trace: $(MODS:%=$(W)/%.trace.json)

# Las notas de cada listado: lo escrito a mano (src/*.mano) y las sentencias del BASIC (tools/basic.py).
$(W)/.notas: $(wildcard $(SRC)/*.mano) $(wildcard $(SRC)/variables_*.txt) $(MODS:%=$(W)/%.trace.json) tools/anota.py tools/basic.py
	$(PY) tools/anota.py
	@touch $@

$(SRC)/%.notes: $(W)/.notas ;

$(SRC)/%.asm: $(W)/%.trace.json $(SRC)/%.notes tools/mkasm.py
	$(PY) tools/mkasm.py $(W)/$*.raw $(ORG_$*) $(W)/$*.trace.json $(SRC)/$*.notes $(SYMS) $@ "$(TIT_$*)"

.PRECIOUS: $(W)/%.trace.json

listado: $(MODS:%=$(SRC)/%.asm)

# Los listados dan los ficheros, y con ellos se montan las dos cintas enteras.
verify: listado
	@mkdir -p $(W)/monta
	@for m in $(MODS); do sh tools/verify_build.sh $(SRC)/$$m.asm $(W)/$$m.raw - sin $(W)/monta || exit 1; done
	@echo "== las dos cintas, montadas con lo reensamblado =="
	@$(PY) tools/monta_cintas.py monta $(W)/monta

# Lo que el reensamblado NO puede cazar: que unos datos se esten leyendo como codigo, o que un byte no este explicado.
sanity: listado
	@for m in $(MODS); do echo "================ $$m"; \
	  $(PY) tools/check_trace.py $(W)/$$m.trace.json $(SRC)/$$m.nocode && \
	  JUEGO=$$m $(PY) tools/check_datos_como_codigo.py $(W) $(SRC) && \
	  $(PY) tools/check_entradas.py $(SRC)/$$m.entries $(SRC)/$$m.notes $(SRC)/$$m.nocode && \
	  $(PY) tools/check_notas.py $(SRC)/$$m.notes $(SRC)/$$m.asm && \
	  $(PY) tools/valida_c.py $(SRC)/$$m.asm $(SRC)/$$m.notes && \
	  $(PY) tools/presupuesto.py $(W) $(SRC) $$m || exit 1; done

densidad:
	@for m in $(MODS); do echo "== $$m"; $(PY) tools/densidad.py $(SRC)/$$m.asm; done

test:
	@$(PY) -m unittest tests.test_listado -v

# ---------------------------------------------------------------------------
# Lo que sale de leer y ejecutar la cinta. Necesitan PIL, numpy y lameenc (PYIMG), gcc y, menos las imagenes, la BIOS de un MSX1.
# ---------------------------------------------------------------------------
test_juego: listado
	$(PYIMG) -m unittest tests.test_juego -v

imagenes: cinta
	$(PYIMG) tools/imagenes.py $(SALIDA)/imagenes

gif: cinta
	$(PYIMG) tools/escenas.py $(SALIDA)/gif

sonidos: cinta
	$(PYIMG) tools/sonidos.py $(SALIDA)/audio

coteja: cinta
	$(PYIMG) tools/coteja.py

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
