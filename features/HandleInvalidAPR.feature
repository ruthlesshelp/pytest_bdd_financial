Feature: Handle Invalid APR
  As a financial analyst
  I want to raise a error for invalid APR values
  So that users are informed of incorrect input

  Scenario Outline: Invalid APR should raise ValueError
    Given an annual percentage rate of <annualPercentageRate>
    When the monthly rate is calculated
    Then a ValueError should be raised

    Examples:
      | annualPercentageRate |
      | 0                    |
      | -1                   |
      | 20.0                 |
      | 21.1                 |
