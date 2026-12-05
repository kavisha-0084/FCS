#!/bin/bash
# Practical 10: Cloud Computing Service Models (IaaS, PaaS, SaaS)
# Commands executed inside Google Cloud Compute Engine Ubuntu VM (cloud-lab)

pwd
ls
mkdir -p cloudlab
cd cloudlab || exit
echo "Hello Cloud" > test.txt
cat test.txt
