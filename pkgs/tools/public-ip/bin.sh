#!/bin/bash
curl --max-time 5 https://ifconfig.co || (echo "no luck determinining your IP Address" && exit 1)