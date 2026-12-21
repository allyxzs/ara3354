CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3354-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3354 demo
grafico:
	./bin/ara3354 grafico assets/grafico.svg
serve:
	./bin/ara3354 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3354 demo
	./bin/ara3354 grafico /tmp/ara3354-grafico.svg
	diff assets/grafico.svg /tmp/ara3354-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3354-bin
clean:
	rm -f bin/ara3354-bin
