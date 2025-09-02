#!/bin/bash

module load cuda12.0/toolkit/12.0.1
export PATH=${HOME}/software/freeenergylab/CudaSPONGE/dev/sponge_v1.4/SPONGE:$PATH

export CUDA_VISIBLE_DEVICES=0,1,2,3

SPONGE -mdin  min.txt -device 1 1>/dev/null 2>&1
SPONGE -mdin  nvt.txt -device 1 1>/dev/null 2>&1
SPONGE -mdin  npt.txt -device 1 1>/dev/null 2>&1
SPONGE -mdin prod.txt -device 1 1>/dev/null 2>&1
