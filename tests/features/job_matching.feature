Feature: Job matching


    As a QA Enigineer
    I Want to evaluate job compatibility
    So that I can fing relevant opportunities

    Scenario Outline: Evaluate job compatibility
        Given a job with <score> percent compatibility
        When the marching engine evaluates the job
        Then the result should be "<result>"

        Examples:
            | score | result   |
            | 100   | approved |
            | 85    | approved |
            | 70    | approved |
            | 69    | rejected |
            | 0     | rejected |
