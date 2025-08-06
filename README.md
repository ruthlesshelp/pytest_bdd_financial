# Pytest BDD Financial Calculator

For training Pytest behavior-driven development (BDD), this is a starter module (financial calculator) that starts with only feature specifications.

This financial calculator provides accurate loan calculation functionality with comprehensive business rule validation. This project demonstrates **Behavior-Driven Development (BDD)** principles using `pytest-bdd`, ensuring all business requirements are clearly documented and thoroughly tested.

## Problem Statement

Financial applications require precise calculations for loan payments and interest rates with robust validation of business rules. This calculator solves the need for:

- **Accurate monthly payment calculations** using standard loan payment formulas
- **Interest rate conversions** from annual percentage rates to monthly rates  
- **Business rule validation** ensuring all inputs meet financial industry standards
- **Edge case handling** for special scenarios like zero-interest loans
- **Comprehensive testing** with 100% code coverage to ensure reliability

## Features

1. **Monthly Interest Rate Calculation** - Convert APR to monthly rates  
2. **Monthly Payment Calculation** - Standard loan payment formula with validation  
3. **Input Validation** - Comprehensive checks for principal, APR, and loan terms  
4. **Zero Interest Loans** - Special handling for interest-free payment calculations  
5. **Error Handling** - Clear validation messages for invalid inputs  

## Installation

### Prerequisites

- Python 3.8 or higher
- pip (Python package manager)

### Using virtual environment venv

Python virtual environments enable you to set up a Python sandbox with its own set of packages separate from the system site-packages in which to work.

#### Create

```bash
$ python -m venv .venv
```

#### Activate

To activate on macOS and Linux.
```bash
$ source .venv/bin/activate
```

To activate on Windows.
```bash
$ .venv\Scripts\activate.bat
```

To activate on Windows with PowerShell.
```bash
$ .venv\Scripts\Activate.ps
```

#### Deactivate

When done, run:
```bash
$ deactivate
```

### Setup Instructions

Install dependencies:
   ```bash
   pip install pytest pytest-bdd pytest-cov
   ```

## Usage

### As a Library

```python
from src.financial_calculator import FinancialCalculator

calculator = FinancialCalculator()

# Calculate monthly interest rate from APR
monthly_rate = calculator.compute_monthly_interest_rate(6.5)  # 6.5% APR
print(f"Monthly rate: {monthly_rate:.6f}")  # Output: 0.005417

# Calculate monthly payment
payment = calculator.compute_monthly_payment(
    principal=25000,      # $25,000 loan
    rate_per_period=0.005417,  # Monthly interest rate
    term_in_periods=60    # 5 years
)
print(f"Monthly payment: ${payment:.2f}")  # Output: $478.66
```

### Business Rules

The calculator enforces these financial industry standards:

- **Principal Amount**: $1,000 - $999,999
- **Annual Percentage Rate (APR)**: 0.1% - 30.0%  
- **Loan Term**: 1 - 360 months (max 30 years)
- **Special Cases**: Zero interest rate is supported
- **Validation**: All invalid inputs raise `ValueError` with descriptive messages

## Development

### Project Structure

```
├── src/                          # Source code
│   ├── __init__.py
│   └── financial_calculator.py   # Main business logic
├── features/                     # BDD feature files (Gherkin scenarios)
│   ├── ComputeMonthlyInterestRate.feature
│   ├── ComputeMonthlyPayment.feature
│   ├── HandleInvalidAPR.feature
│   ├── HandleInvalidLoanTerm.feature
│   ├── HandleInvalidMonthlyRate.feature
│   ├── HandleInvalidPrincipalAmount.feature
│   ├── HandleZeroInterestRate.feature
│   └── MaximumLoanTerm.feature
├── tests/                        # Test implementation
│   ├── step_definitions/         # Reusable BDD step definitions
│   │   ├── __init__.py
│   │   └── common_steps.py       # Shared step implementations
│   ├── test_*_bdd.py            # BDD test files linking scenarios
│   └── __init__.py
├── .vscode/                      # VS Code configuration
│   └── tasks.json               # Build and test tasks
├── pyproject.toml               # Project configuration and dependencies
├── .gitignore                   # Git ignore patterns
└── analyze_coverage.py          # Coverage analysis tool
```

### Coding Style

This project follows **clean BDD architecture** principles:

- **Separation of Concerns**: Business logic in `src/`, tests in `tests/`, scenarios in `features/`
- **Single Responsibility**: Each feature file covers one business area
- **Reusable Components**: Common step definitions shared across scenarios
- **Clear Documentation**: Gherkin scenarios serve as living documentation
- **Comprehensive Testing**: Every business rule has corresponding BDD scenarios

**Python Style Guidelines:**
- Follow PEP 8 conventions
- Use descriptive variable and function names
- Include docstrings for all public methods
- Handle exceptions appropriately with clear error messages

## Tests

### Running Tests

**Run all BDD tests:**
```bash
pytest tests/ -v
```

**Run tests with coverage:**
```bash
pytest tests/ -v --cov=src --cov-report=html --cov-report=term-missing
```

## License

This project is licensed under the MIT License. See LICENSE file for details.

---

**Note**: This project exclusively uses BDD testing patterns. All business requirements are documented as Gherkin scenarios, in the `features` folder, and traditional unit tests are not used. This ensures that tests remain focused on business value and serve as living documentation for stakeholders.
