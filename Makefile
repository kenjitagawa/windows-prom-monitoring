.PHONY: up down restart logs reload clean

up: 
	@echo "Starting monitoring stack..."
	docker compose up -d


down:
	@echo "Stopping monitoring stack..."
	docker compose down

restart:
	@echo "Restarting monitoring stack..."
	docker compose restart

logs:
	@echo "Showing logs..."
	docker compose logs -f

reload:
	@echo "Reloading Prometheus configuration..."
	docker compose restart prometheus

clean:
	@echo "Cleaning up..."
	docker compose down -v
