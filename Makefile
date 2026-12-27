CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4823-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4823 demo
grafico:
	./bin/ara4823 grafico assets/grafico.svg
serve:
	./bin/ara4823 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4823 demo
	./bin/ara4823 grafico /tmp/ara4823-grafico.svg
	diff assets/grafico.svg /tmp/ara4823-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4823-bin
clean:
	rm -f bin/ara4823-bin
