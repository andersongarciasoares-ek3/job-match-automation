from pytest_bdd import scenarios, given,  when, then, then, parsers
from matching import evaluate_job


scenarios("features/job_matching.feature")

@given(
    parsers.parse("a job with {score:d} percent compatibility"),
    target_fixture= "job_score"
)
def given_job_score(score):
    return score

@when(
    "the marching engine evaluates the job",
    target_fixture="result"
)
def when_evaluate_job(job_score):
    return evaluate_job(job_score)

@then(parsers.parse('the result should be "{expected}"'))
def then_validate_result(result, expected):
    assert result == expected