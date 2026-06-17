build:
	docker-compose build

run:
	docker-compose up

clean:
	docker-compose down
	rm -rf _build

.PHONY: build run clean