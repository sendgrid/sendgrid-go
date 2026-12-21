.PHONY: test install test-integ test-docker

install:
	go get -t -v ./...

test:
	./go.coverage.sh
	bash -c 'diff -u <(echo -n) <(gofmt -d -s .)'

test-integ: test

version ?= 1.22
COMPOSE := $(shell docker compose version >/dev/null 2>&1 && echo "docker compose" || echo "docker-compose")
test-docker:
	version=$(version) $(COMPOSE) -f mock-server/docker-compose.yml up --build --force-recreate \
		--abort-on-container-exit --exit-code-from helper-runner --remove-orphans; \
	status=$$?; version=$(version) $(COMPOSE) -f mock-server/docker-compose.yml down --remove-orphans; exit $$status
