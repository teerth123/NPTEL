#!/usr/bin/env python3
"""
Simple Calculator Application
Author: Team Leader
Version: 1.0
"""

def add(a, b):
    """Add two numbers"""
    return a + b

def subtract(a, b):
    """Subtract two numbers"""
    return a - b

def multiply(a, b):
    """Multiply two numbers"""
    # Added by Coder1 (Bob)
    return a * b

def divide(a, b):
    """Divide two numbers"""
    # Added by Coder2 (Carol)
    if b == 0:
        return "Error: Division by zero"
    return a / b

def power(a, b):
    """Calculate power of a number"""
    # Added by Team Leader (Alice) in feature branch
    return a ** b

def modulo(a, b):
    """Calculate modulo of two numbers"""
    # Added by Team Leader (Alice) in feature branch
    if b == 0:
        return "Error: Division by zero"
    return a % b

def main():
    print("Simple Calculator v2.0 - Feature Branch")
    print("Addition: 5 + 3 =", add(5, 3))
    print("Subtraction: 10 - 4 =", subtract(10, 4))
    print("Multiplication: 6 * 7 =", multiply(6, 7))
    print("Division: 20 / 4 =", divide(20, 4))
    print("Power: 2 ^ 8 =", power(2, 8))
    print("Modulo: 17 % 5 =", modulo(17, 5))

if __name__ == "__main__":
    main()
