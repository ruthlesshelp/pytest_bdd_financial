Feature: Maximum Loan Term
  As a financial calculator
  I want to define the maximum loan term
  So that users know the upper limit for repayment duration

  Scenario: Maximum loan term should be 360 months
    When the maximum loan term is retrieved
    Then the result should be 360
