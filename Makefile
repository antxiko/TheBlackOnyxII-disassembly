# The Black Onyx II (ASCII, 1986) - desensamblado
#
# Un MegaROM de 128 KB con el mapper ASCII16: dos programas de 32 KB que se turnan en el mismo sitio (el pueblo, en los bancos 0 y 1, y el
# laberinto, en el 2 y el 3), los dibujos de los bichos (4) y tres voces grabadas (5, 6 y 7).
# La ROM no se distribuye: hace falta en la raiz como blackonyx2.rom.

SRC  = src
WORK = work
W    = $(WORK)
ORG  = 0x4000
PROG = pueblo mazmorra
export TAM = 0x8000
export ESPEJO = 0
export W
PYTHONUTF8 = 1
export PYTHONUTF8

all: listado verify sanity

partes:
	@python3 tools/parte.py

comprueba:
	@echo "2588b9ade775b93f03fd4b17fd3f78ba70b556d6  blackonyx2.rom" | shasum -c -

trace: partes
	@for j in $(PROG); do python3 tools/z80trace.py $(W)/$$j.rom $(ORG) $(SRC)/$$j.entries $(W)/$$j $(SRC)/$$j.nocode || exit 1; done

listado: trace
	@for j in $(PROG); do python3 tools/mkasm.py $(W)/$$j.rom $(ORG) $(W)/$$j.trace.json $(SRC)/$$j.notes $(W)/msx.sym $(SRC)/$$j.asm "The Black Onyx II - $$j" || exit 1; done
	@python3 tools/bancos.py blackonyx2.rom $(SRC)/bancos.txt $(SRC)

# La prueba que decide si el desensamblado es fiable: los listados dan la ROM.
verify: partes
	@for j in $(PROG); do sh tools/verify_build.sh $(SRC)/$$j.asm $(W)/$$j.rom $(ORG) sin $(W) || exit 1; done
	@python3 tools/parte.py --junta

# Lo que el reensamblado NO puede cazar.
sanity: trace
	@for j in $(PROG); do JUEGO=$$j; export JUEGO; \
	  python3 tools/check_trace.py $(W)/$$j.trace.json $(SRC)/$$j.nocode && \
	  python3 tools/check_datos_como_codigo.py $(W) $(SRC) && \
	  python3 tools/check_entradas.py $(SRC)/$$j.entries $(SRC)/$$j.notes $(SRC)/$$j.nocode && \
	  python3 tools/check_notas.py $(SRC)/$$j.notes $(SRC)/$$j.asm && \
	  python3 tools/presupuesto.py $(W) $(SRC) || exit 1; done

densidad:
	@for j in $(PROG); do python3 tools/densidad.py $(SRC)/$$j.asm; done

test:
	@python3 -m unittest discover -s tests -v

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(W)/_site
	$(JEKYLL) build -s docs -d $(W)/_site
	python3 tools/check_enlaces.py $(W)/_site

.PHONY: all partes comprueba trace listado verify sanity densidad test web
