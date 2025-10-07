#!/bin/bash

# Infrastructure Containers Management Script
# Provides unified management for all infrastructure containers

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
COMPOSE_FILE="${SCRIPT_DIR}/docker-compose.yml"
COMPOSE_PROD_FILE="${SCRIPT_DIR}/docker-compose.prod.yml"
COMPOSE_DEV_FILE="${SCRIPT_DIR}/docker-compose.dev.yml"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Default compose files based on environment
ENVIRONMENT="${ENVIRONMENT:-dev}"
COMPOSE_FILES=()

case $ENVIRONMENT in
    "prod"|"production")
        COMPOSE_FILES+=("-f" "$COMPOSE_PROD_FILE")
        ;;
    "dev"|"development")
        COMPOSE_FILES+=("-f" "$COMPOSE_FILE" "-f" "$COMPOSE_DEV_FILE")
        ;;
    *)
        COMPOSE_FILES+=("-f" "$COMPOSE_FILE")
        ;;
esac

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Function to run docker-compose with proper file selection
run_compose() {
    local command="$1"
    shift
    docker-compose "${COMPOSE_FILES[@]}" "$command" "$@"
}

# Function to check if docker-compose is available
check_prerequisites() {
    if ! command -v docker-compose &> /dev/null; then
        print_error "docker-compose is not installed or not in PATH"
        print_error "Please install docker-compose or Docker Desktop"
        exit 1
    fi
    
    if ! docker info &> /dev/null; then
        print_error "Docker daemon is not running"
        exit 1
    fi
}

# Function to show help
show_help() {
    cat << EOF
Infrastructure Containers Management Script

Usage: $0 [COMMAND] [OPTIONS]

Commands:
    up                   Start all containers
    down                 Stop all containers
    start <service>      Start specific service
    stop <service>       Stop specific service
    restart <service>    Restart specific service
    logs <service>       Show logs for service (follow by default)
    logs-f <service>     Show logs for service (follow)
    logs-once <service>  Show logs for service (once)
    ps                   Show status of all containers
    build                Build all containers
    build <service>      Build specific service
    pull                 Pull latest images
    shell <service>      Open shell in service container
    test                 Run tests for all containers
    test-quick           Run quick smoke tests
    config               Validate docker-compose configuration
    backup               Create backup of container data
    restore <backup>     Restore from backup
    cleanup              Remove unused containers, networks, images
    monitor              Show monitoring information
    health               Check health of all services
    stats                Show resource usage stats

Options:
    --env prod|dev       Set environment (default: dev)
    --help               Show this help message

Examples:
    $0 up                           # Start all containers in dev mode
    $0 up --env prod               # Start all containers in prod mode
    $0 logs monitoring             # Show monitoring container logs
    $0 shell dev-tools             # Open shell in dev-tools container
    $0 test                        # Run comprehensive tests

Environment variables:
    ENVIRONMENT=prod|dev          # Set environment
    COMPOSE_FILE                  # Custom compose file (advanced use)

EOF
}

# Function to build all services
build_services() {
    local service="${1:-}"
    
    print_status "Building infrastructure containers..."
    
    if [ -n "$service" ]; then
        print_status "Building service: $service"
        run_compose build "$service"
    else
        print_status "Building all services..."
        run_compose build
    fi
    
    print_success "Build completed successfully"
}

# Function to start services
start_services() {
    print_status "Starting infrastructure containers..."
    print_status "Environment: $ENVIRONMENT"
    
    run_compose up -d --remove-orphans
    
    print_success "All containers started successfully"
    
    # Wait a bit and show status
    sleep 5
    run_compose ps
}

# Function to stop services
stop_services() {
    print_status "Stopping infrastructure containers..."
    
    if [ $# -gt 0 ]; then
        run_compose stop "$@"
    else
        run_compose down
    fi
    
    print_success "Containers stopped successfully"
}

# Function to show logs
show_logs() {
    local service="${1:-}"
    local follow="${2:-true}"
    
    if [ -z "$service" ]; then
        print_error "Service name required"
        show_help
        exit 1
    fi
    
    print_status "Showing logs for: $service"
    
    if [ "$follow" = "true" ]; then
        run_compose logs -f "$service"
    else
        run_compose logs "$service"
    fi
}

# Function to open shell in container
open_shell() {
    local service="${1:-}"
    
    if [ -z "$service" ]; then
        print_error "Service name required"
        show_help
        exit 1
    fi
    
    print_status "Opening shell in: $service"
    run_compose exec "$service" bash
}

# Function to run tests
run_tests() {
    local quick="${1:-false}"
    
    print_status "Running infrastructure tests..."
    
    if [ "$quick" = "true" ]; then
        print_status "Running quick smoke tests..."
        
        # Test if key services are responding
        local services=("dev-tools" "monitoring" "automation" "ai-agents")
        for service in "${services[@]}"; do
            if run_compose ps | grep -q "$service.*Up"; then
                print_success "✓ $service is running"
                
                # Quick connectivity test for some services
                case $service in
                    "monitoring")
                        # Test if Grafana is responding
                        if run_compose exec monitoring curl -f http://localhost:3000/api/health >/dev/null 2>&1; then
                            print_success "✓ Grafana API responding"
                        else
                            print_warning "⚠ Grafana API not responding"
                        fi
                        ;;
                    "dev-tools")
                        # Test if code-server is responding
                        if run_compose exec dev-tools bash -c "which code-server" >/dev/null 2>&1; then
                            print_success "✓ code-server available"
                        else
                            print_warning "⚠ code-server not available"
                        fi
                        ;;
                esac
            else
                print_warning "⚠ $service is not running"
            fi
        done
        
        print_success "Quick tests completed"
    else
        print_status "Running comprehensive tests..."
        
        # Build test container and run tests
        if [ -d "tests" ]; then
            print_status "Running unit tests from /tests directory..."
            
            # For each service, run its specific tests
            for test_dir in tests/*; do
                if [ -d "$test_dir" ] && [ -n "$(ls -A $test_dir/*.py 2>/dev/null)" ]; then
                    service_name=$(basename "$test_dir")
                    print_status "Testing $service_name..."
                    
                    # Use dev-tools container to run tests if available
                    if run_compose ps | grep -q "dev-tools.*Up"; then
                        run_compose exec dev-tools bash -c "cd /home/developer && python3 -m pytest $test_dir -v"
                    else
                        # Run tests locally if container is not available
                        python3 -m pytest "$test_dir" -v
                    fi
                fi
            done
        fi
        
        print_success "Comprehensive tests completed"
    fi
}

# Function to check health
check_health() {
    print_status "Checking health of all services..."
    
    run_compose ps
    
    # Check for failed containers
    failed_containers=$(run_compose ps --filter "status=exited" --format "table {{.Name}}\t{{.Status}}" | tail -n +2)
    
    if [ -n "$failed_containers" ]; then
        print_error "Failed containers found:"
        echo "$failed_containers"
        return 1
    else
        print_success "All containers are running healthy"
    fi
}

# Function to show resource stats
show_stats() {
    print_status "Showing container resource usage..."
    
    if command -v docker &> /dev/null; then
        echo "Container Stats:"
        docker stats --no-stream
    else
        print_error "Docker CLI not available"
    fi
}

# Function for backup
create_backup() {
    print_status "Creating backup of container data..."
    
    local timestamp=$(date +%Y%m%d_%H%M%S)
    local backup_dir="backups/infrastructure_$timestamp"
    
    mkdir -p "$backup_dir"
    
    # Backup volumes
    if command -v docker &> /dev/null; then
        print_status "Backing up volumes..."
        docker run --rm \
            -v monitoring-data:/source_monitoring \
            -v prometheus-data:/source_prometheus \
            -v loki-data:/source_loki \
            -v workflows:/source_workflows \
            -v automations:/source_automations \
            -v projects:/source_projects \
            -v ai-workspace:/source_ai_workspace \
            -v models:/source_models \
            -v data:/source_data \
            -v dashboards:/source_dashboards \
            -v dashboard-data:/source_dashboard_data \
            -v llama-models:/source_llama_models \
            -v llama-data:/source_llama_data \
            -v "$PWD/$backup_dir:/backup" \
            alpine tar czf "/backup/volumes_backup.tar.gz" \
            -C /source_monitoring . && \
        -C /source_prometheus . && \
        -C /source_loki . && \
        -C /source_workflows . && \
        -C /source_automations . && \
        -C /source_projects . && \
        -C /source_ai_workspace . && \
        -C /source_models . && \
        -C /source_data . && \
        -C /source_dashboards . && \
        -C /source_dashboard_data . && \
        -C /source_llama_models . && \
        -C /source_llama_data .
        
        print_success "Backup created at: $backup_dir/volumes_backup.tar.gz"
    else
        print_error "Docker not available for backup"
    fi
}

# Function for cleanup
cleanup_unused() {
    print_status "Cleaning up unused Docker resources..."
    
    print_status "Stopping all containers..."
    run_compose down
    
    print_status "Removing unused containers, networks, and images..."
    docker system prune -a --volumes -f
    
    print_success "Cleanup completed"
}

# Parse command line arguments
case "${1:-}" in
    "up")
        check_prerequisites
        start_services
        ;;
    "down")
        check_prerequisites
        stop_services
        ;;
    "start")
        check_prerequisites
        if [ -n "$2" ]; then
            run_compose up -d "$2"
        else
            print_error "Service name required"
        fi
        ;;
    "stop")
        check_prerequisites
        if [ -n "$2" ]; then
            run_compose stop "$2"
        else
            run_compose down
        fi
        ;;
    "restart")
        check_prerequisites
        if [ -n "$2" ]; then
            run_compose restart "$2"
        else
            run_compose down
            run_compose up -d
        fi
        ;;
    "logs")
        check_prerequisites
        show_logs "$2" "true"
        ;;
    "logs-f")
        check_prerequisites
        show_logs "$2" "true"
        ;;
    "logs-once")
        check_prerequisites
        show_logs "$2" "false"
        ;;
    "ps")
        check_prerequisites
        run_compose ps
        ;;
    "build")
        check_prerequisites
        build_services "$2"
        ;;
    "pull")
        check_prerequisites
        run_compose pull
        ;;
    "shell")
        check_prerequisites
        open_shell "$2"
        ;;
    "test")
        check_prerequisites
        run_tests "false"
        ;;
    "test-quick")
        check_prerequisites
        run_tests "true"
        ;;
    "config")
        check_prerequisites
        run_compose config
        ;;
    "backup")
        check_prerequisites
        create_backup
        ;;
    "cleanup")
        check_prerequisites
        cleanup_unused
        ;;
    "health")
        check_prerequisites
        check_health
        ;;
    "stats")
        check_prerequisites
        show_stats
        ;;
    "monitor"|"status")
        check_prerequisites
        echo "=== Infrastructure Status ==="
        run_compose ps
        echo
        show_stats
        ;;
    "help"|"--help"|"-h")
        show_help
        ;;
    "--env")
        if [ -n "$2" ]; then
            export ENVIRONMENT="$2"
            # Rebuild compose files array with new environment
            case $ENVIRONMENT in
                "prod"|"production")
                    COMPOSE_FILES=("-f" "$COMPOSE_PROD_FILE")
                    ;;
                "dev"|"development")
                    COMPOSE_FILES=("-f" "$COMPOSE_FILE" "-f" "$COMPOSE_DEV_FILE")
                    ;;
                *)
                    COMPOSE_FILES=("-f" "$COMPOSE_FILE")
                    ;;
            esac
            shift 2
            exec "$0" "$@"
        else
            print_error "Environment required (prod|dev)"
            exit 1
        fi
        ;;
    "")
        show_help
        ;;
    *)
        print_error "Unknown command: $1"
        show_help
        exit 1
        ;;
esac