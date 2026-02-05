# sv-valid-pipeline

Single-stage SystemVerilog pipeline register implementing a standard
valid/ready handshake with proper backpressure handling.

## Description
This module sits between an input and output interface and stores data
when `in_valid` and `in_ready` are asserted. The stored data is presented
on the output with `out_valid` and is held until the downstream logic
asserts `out_ready`.

## Features
- Fully synthesizable SystemVerilog
- Correct backpressure handling
- No data loss or duplication
- Clean reset to empty state

## Files
- `pipeline_reg.sv` – RTL implementation

## AUTHOR
Shaik Haseena 
