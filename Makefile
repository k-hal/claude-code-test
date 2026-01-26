.PHONY: help run test test-coverage lint fmt build clean

# Variables
APP_NAME := claude-code-test
BIN_DIR := bin
MAIN_FILE := main.go
COVERAGE_FILE := coverage.out

help: ## Display this help message
	@echo "Available commands:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-20s\033[0m %s\n", $$1, $$2}'

run: ## Run the application
	@echo "Starting application..."
	go run $(MAIN_FILE)

test: ## Run tests
	@echo "Running tests..."
	go test -v ./...

test-coverage: ## Run tests with coverage report
	@echo "Running tests with coverage..."
	go test -v -race -coverprofile=$(COVERAGE_FILE) ./...
	@echo "Generating coverage report..."
	go tool cover -html=$(COVERAGE_FILE)

lint: ## Run linter
	@echo "Running linter..."
	golangci-lint run

fmt: ## Format code
	@echo "Formatting code..."
	gofmt -s -w .
	goimports -w .

build: ## Build the application
	@echo "Building application..."
	@mkdir -p $(BIN_DIR)
	go build -o $(BIN_DIR)/$(APP_NAME) $(MAIN_FILE)
	@echo "Binary created at $(BIN_DIR)/$(APP_NAME)"

clean: ## Clean build artifacts
	@echo "Cleaning..."
	rm -rf $(BIN_DIR)
	rm -f $(COVERAGE_FILE)
	go clean

install-tools: ## Install development tools
	@echo "Installing development tools..."
	go install github.com/golangci/golangci-lint/cmd/golangci-lint@latest
	go install golang.org/x/tools/cmd/goimports@latest
	go install github.com/cosmtrek/air@latest

deps: ## Download dependencies
	@echo "Downloading dependencies..."
	go mod download
	go mod tidy

watch: ## Run with hot reload (requires air)
	@echo "Starting with hot reload..."
	air
