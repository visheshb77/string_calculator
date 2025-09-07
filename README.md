# string_calculator

A new Flutter project.

# String Calculator TDD Kata

A Dart implementation of the String Calculator TDD Kata, following Test-Driven Development principles with comprehensive test coverage.

## 📋 Assessment Overview

This project demonstrates my approach to Test-Driven Development (TDD) by implementing a String Calculator that handles various input formats and edge cases according to the Incubyte TDD Kata requirements.

## 🎯 Requirements Implemented

### ✅ Core Functionality
- [x] Empty string returns 0
- [x] Single number returns the number itself
- [x] Two comma-separated numbers return their sum
- [x] Handles any amount of numbers

### ✅ Advanced Features
- [x] Supports new lines as delimiters (`\n`)
- [x] Custom delimiter support via `//[delimiter]\n` syntax
- [x] Multiple custom delimiters support
- [x] Negative number validation with descriptive error messages
- [x] Handles delimiters of varying lengths

## 🧪 Test Coverage

The implementation includes comprehensive test cases covering:

- **Basic operations**: Empty string, single number, multiple numbers
- **Delimiter handling**: Commas, newlines, custom delimiters
- **Edge cases**: Multiple delimiters, empty entries, large numbers
- **Error handling**: Negative number exceptions, invalid formats
- **Complex scenarios**: Mixed delimiters, special characters

## 🛠️ Technology Stack

- **Language**: Dart 3.0+
- **Testing Framework**: Dart `test` package
- **Development Approach**: Test-Driven Development (TDD)
- **Version Control**: Git with frequent commits

## 📁 Project Structure
string_calculator/
├── lib/
│ └── string_calculator.dart # Main implementation
├── test/
│ └── string_calculator_test.dart # Comprehensive test suite
├── pubspec.yaml # Dart package configuration
└── README.md # This documentation

## 🚀 Getting Started

### Prerequisites
- Dart SDK 3.0 or higher
- Git

### Installation
1. Clone the repository:
```bash
git clone <repository-url>
cd string_calculator

