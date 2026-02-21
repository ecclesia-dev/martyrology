PREFIX = /usr/local

martyrology: martyrology.sh data index.tsv
	cat martyrology.sh > $@
	echo 'exit 0' >> $@
	echo '#EOF' >> $@
	tar czf - data index.tsv >> $@
	chmod +x $@

data: build-data.sh
	sh build-data.sh

test: martyrology.sh
	shellcheck -s sh martyrology.sh

clean:
	rm -f martyrology

install: martyrology
	mkdir -p $(DESTDIR)$(PREFIX)/bin
	cp -f martyrology $(DESTDIR)$(PREFIX)/bin
	chmod 755 $(DESTDIR)$(PREFIX)/bin/martyrology

uninstall:
	rm -f $(DESTDIR)$(PREFIX)/bin/martyrology

.PHONY: test clean install uninstall
