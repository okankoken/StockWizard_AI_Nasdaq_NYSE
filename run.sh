#!/bin/bash
set -e

# Install dependencies
pip install -r requirements.txt

# Run fetch scripts
echo "Fetching prices..."
python fetch/prices.py

echo "Computing returns..."
python fetch/compute.py

# Start Backend
echo "Starting AI Server..."
python backend/ai_server.py &
SERVER_PID=$!

# Start UI
echo "Starting Streamlit UI..."
streamlit run ui/app.py

# Cleanup
kill $SERVER_PID
