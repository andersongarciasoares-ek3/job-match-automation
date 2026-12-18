
MIN_SCORE = 0
MAX_SCORE = 100
MIN_COMPATIBILITY_SCORE = 70


def evaluate_job(score: int) -> str:
    if score < MIN_SCORE or score > MAX_SCORE:
        return "invalid"

    if score >= MIN_COMPATIBILITY_SCORE:
        return "approved"

    return "rejected"
