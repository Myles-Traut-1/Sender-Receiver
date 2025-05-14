# Include environment variables from .env file if it exists
-include .env

# Export all variables from .env to child processes
export

.PHONY: build test deploy clean

# Build the project
build:
	forge build

# Run tests
test:
	forge test

# Run tests with verbosity
test-v:
	forge test -vvv

# Clean build artifacts
clean:
	forge clean

# Install dependencies
install:
	forge install

# Update dependencies
update:
	forge update

# Run the GetConfig script
get-sepolia-exec-config:
	forge script script/GetConfig.s.sol:GetConfigScript \
		$(SEPOLIA_ENDPOINT_ADDR) \
		$(SEPOLIA_POR_SENDER_ADDR) \
		$(SEPOLIA_SEND_LIB_ADDRESS) \
		$(SEPOLIA_EID) \
		1 \
		--sig 'getConfig(address,address,address,uint32,uint32)' \
		--account Linum_Deployer \
		--sender $(SIGNER) \
		--rpc-url $(SEPOLIA_RPC_URL) \
		--broadcast -vv

get-sepolia-uln-config:
	forge script script/GetConfig.s.sol:GetConfigScript \
		$(SEPOLIA_ENDPOINT_ADDR) \
		$(SEPOLIA_POR_SENDER_ADDR) \
		$(SEPOLIA_SEND_LIB_ADDRESS) \
		$(SEPOLIA_EID) \
		2 \
		--sig 'getConfig(address,address,address,uint32,uint32)' \
		--account Linum_Deployer \
		--sender $(SIGNER) \
		--rpc-url $(SEPOLIA_RPC_URL) \
		--broadcast -vv

get-base-sepolia-exec-config:
	forge script script/GetConfig.s.sol:GetConfigScript \
		$(BASE_SEPOLIA_ENDPOINT_ADDR) \
		$(BASE_POR_SENDER_ADDR) \
		$(BASE_SEPOLIA_SEND_LIB_ADDRESS) \
		$(BASE_SEPOLIA_EID) \
		1 \
		--sig 'getConfig(address,address,address,uint32,uint32)' \
		--account Linum_Deployer \
		--sender $(SIGNER) \
		--rpc-url $(BASE_SEPOLIA_RPC_URL) \
		--broadcast -vv

get-base-sepolia-uln-config:
	forge script script/GetConfig.s.sol:GetConfigScript \
		$(BASE_SEPOLIA_ENDPOINT_ADDR) \
		$(BASE_POR_SENDER_ADDR) \
		$(BASE_SEPOLIA_SEND_LIB_ADDRESS) \
		$(BASE_SEPOLIA_EID) \
		2 \
		--sig 'getConfig(address,address,address,uint32,uint32)' \
		--account Linum_Deployer \
		--sender $(SIGNER) \
		--rpc-url $(BASE_SEPOLIA_RPC_URL) \
		--broadcast -vv

set-sepolia-peer:
	forge script script/SetPeer.s.sol:SetPeerSepolia \
		--account Linum_Deployer \
		--sender $(SIGNER) \
		--rpc-url $(SEPOLIA_RPC_URL) \
		--broadcast -vv

set-base-sepolia-peer:
	forge script script/SetPeer.s.sol:SetPeerBaseSepolia \
		--account Linum_Deployer \
		--sender $(SIGNER) \
		--rpc-url $(BASE_SEPOLIA_RPC_URL) \
		--broadcast -vv

send-data:
	forge script script/SendData.s.sol:SendData \
		--account Linum_Deployer \
		--sender $(SIGNER) \
		--rpc-url $(SEPOLIA_RPC_URL) \
		--broadcast -vv

# Format code
fmt:
	forge fmt

# Check code formatting
fmt-check:
	forge fmt --check

# Lint code
lint:
	forge fmt --check
	forge build

# Help command
help:
	@echo "Available commands:"
	@echo "  make build        - Build the project"
	@echo "  make test         - Run tests"
	@echo "  make test-v       - Run tests with verbosity"
	@echo "  make clean        - Clean build artifacts"
	@echo "  make install      - Install dependencies"
	@echo "  make update       - Update dependencies"
	@echo "  make get-config   - Run the GetConfig script"
	@echo "  make fmt          - Format code"
	@echo "  make fmt-check    - Check code formatting"
	@echo "  make lint         - Run formatting check and build"
	@echo "  make help         - Show this help message" 