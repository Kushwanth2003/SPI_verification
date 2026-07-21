# SPI Verification

A SystemVerilog/UVM-based verification environment for validating the functionality of a Serial Peripheral Interface (SPI) protocol implementation.

## Overview

This project provides a reusable verification environment to verify an SPI Master/Slave design. The testbench is developed using SystemVerilog and follows UVM methodology (if applicable) to ensure modularity, scalability, and comprehensive functional coverage.

## Features

- SPI protocol verification
- Configurable Master and Slave
- Support for different SPI modes (Mode 0, 1, 2, and 3)
- Randomized and directed test cases
- Functional coverage
- Scoreboard for data checking
- Protocol assertions
- Reusable verification components

## Verification Components

- SPI Interface
- Transaction Class
- Sequence & Sequencer
- Driver
- Monitor
- Agent
- Scoreboard
- Environment
- Test Cases
- Functional Coverage
- Assertions

## Test Scenarios

- Reset verification
- Single-byte read
- Single-byte write
- Multiple-byte transfer
- Random data transfer
- Different SPI modes
- Clock polarity and phase verification
- Invalid transaction handling

## Simulation

### Using QuestaSim

## Expected Results

- Successful completion of all test cases
- No protocol assertion failures
- Scoreboard pass
- Functional coverage close to or equal to 100%

## Requirements

- SystemVerilog
- UVM 
- QuestaSim / Synopsys VCS 

## Learning Objectives

This project demonstrates:

- SPI protocol verification
- UVM verification methodology
- Constrained random verification
- Functional coverage
- Assertion-based verification
- Reusable verification environment development
