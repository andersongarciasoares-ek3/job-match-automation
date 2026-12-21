
Feature: Job matching

  As a QA Engineer
  I want to evaluate job compatibility
  So that I can find relevant opportunities

  Scenario Outline: Evaluate job compatibility
    Given a job with <score> percent compatibility
    When the matching engine evaluates the job
    Then the result should be "<result>"

    Examples:
      | score | result   |
      | -1    | invalid  |
      | 0     | rejected |
      | 1     | rejected |
      | 69    | rejected |
      | 70    | rejected |
      | 71    | approved |
      | 85    | approved |
      | 99    | approved |
      | 100   | approved |
      | 101   | invalid  |
