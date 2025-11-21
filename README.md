# TimeLock Underflow Vulnerability (Solidity 0.6.10)

## Overview
This project demonstrates an integer underflow vulnerability in a TimeLock contract. The issue allows an attacker to bypass the enforced lock period and withdraw funds immediately by manipulating timestamp arithmetic.

## Vulnerability Explanation
- Solidity versions prior to 0.8.0 do not include built-in overflow/underflow protection.
- The contract increases the lock time using unchecked addition.
- By supplying a specially crafted value, the arithmetic operation wraps around and causes the lock time to underflow.
- The resulting lock time becomes smaller than the current block timestamp.
- This satisfies the withdrawal condition, enabling instant withdrawal of funds that should have remained locked.

## Impact
- Locking mechanism becomes ineffective.
- Attackers can withdraw funds without waiting for the intended delay.
- Funds stored in the contract become insecure, and time-based logic becomes unreliable.

## How the Exploit Works
- Attacker reads the current lock time.
- Attacker passes a manipulated integer that forces the lock time to underflow.
- Underflow results in a new lock time significantly smaller than `block.timestamp`.
- Withdrawal checks pass immediately.
- Attacker drains the contract balance without honoring the lock period.

## Mitigation Strategies
### 1. Use Solidity ^0.8.0 or Higher
- Built-in overflow/underflow checks automatically revert on invalid arithmetic.
- Eliminates this class of vulnerabilities without extra libraries.

### 2. Use SafeMath (for older Solidity versions)
- Wraps arithmetic operations with explicit overflow/underflow protection.
- Ensures addition, subtraction, and multiplication revert on unsafe values.

### 3. Validate User Input
- Restrict the maximum `_secondsToIncrease`.
- Reject values that could cause wrapping or exceed reasonable limits.

### 4. Use Checked Arithmetic
- Apply manual conditions such as:
  - Ensure `lockTime + _secondsToIncrease >= lockTime`.
  - Limit timestamp increments within a safe range.

### 5. Avoid User-Controlled Lock-Time Extensions
- If possible, prevent users from arbitrarily modifying their lock time.
- Only allow predefined increments or admin-controlled adjustments.

## Purpose
This repository demonstrates how arithmetic vulnerabilities in older Solidity versions can compromise time-based security logic, and provides guidance for preventing similar issues in smart contract systems.
