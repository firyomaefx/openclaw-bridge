#!/bin/bash
sudo systemctl restart openclaw-gateway
sudo systemctl reload nginx
echo "Bridge restarted at $(date)"
