#!/bin/bash
ps -A | grep caja | awk '{print $1}' | xargs kill -9 && caja &
