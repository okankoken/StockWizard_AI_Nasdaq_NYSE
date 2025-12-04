#!/bin/bash
python -m venv .venv
if [ -f ".venv/bin/activate" ]; then
    source .venv/bin/activate
else
    source .venv/Scripts/activate
fi
pip install -r requirements.txt
if [ ! -f .env ]; then
    cp .env.example .env
fi
echo "Setup complete. Please edit .env file with your API keys."
echo "Then run: bash run.sh"
