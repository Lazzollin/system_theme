#!/bin/bash
# Queries: temp, usage, used_mem
nvidia-smi --query-gpu=temperature.gpu,utilization.gpu,memory.used --format=csv,noheader,nounits | awk -F', ' '{print " " $1"°C - " $2"% - " $3"MB"}'
