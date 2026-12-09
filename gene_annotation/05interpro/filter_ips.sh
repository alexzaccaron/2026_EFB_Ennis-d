#! /bin/bash


IPS_OUT=$1


awk -v FS="\t" '{if($9<0.01) print $0}' $IPS_OUT
