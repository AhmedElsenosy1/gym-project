#!/bin/bash

# Get the directory where the script is located
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# Navigate to the Backend folder
cd "$SCRIPT_DIR/Backend"

# Start FastAPI backend
# Use PORT from Railway environment or default to 8000
uvicorn fast:app --host 0.0.0.0 --port ${PORT:-8000}
