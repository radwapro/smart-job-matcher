from pathlib import Path

import numpy as np
import pandas as pd
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.metrics.pairwise import cosine_similarity

ROOT = Path(__file__).resolve().parent.parent.parent
DATASET_DIR = ROOT / "dataset"
MODEL_PATH = Path(__file__).resolve().parent / "vectorizer.joblib"

W_COSINE = 0.6
W_COVERAGE = 0.3
W_EXPERIENCE = 0.1


def load_data():
    jobs = pd.read_csv(DATASET_DIR / "jobs.csv")
    candidates = pd.read_csv(DATASET_DIR / "candidates.csv")
    return jobs, candidates


def fit_vectorizer(jobs, candidates):
    vectorizer = TfidfVectorizer(token_pattern=r"[^|]+", lowercase=False)
    vectorizer.fit(pd.concat([jobs["required_skills"], candidates["skills"]]))
    return vectorizer


def to_sets(skill_strings):
    return [set(s.split("|")) for s in skill_strings]


def score_matrix(vectorizer, jobs, candidate_skills, candidate_years):
    job_vectors = vectorizer.transform(jobs["required_skills"])
    candidate_vectors = vectorizer.transform(candidate_skills)
    cosine = cosine_similarity(candidate_vectors, job_vectors)

    job_sets = to_sets(jobs["required_skills"])
    candidate_sets = to_sets(candidate_skills)
    coverage = np.array(
        [[len(c & j) / len(j) for j in job_sets] for c in candidate_sets]
    )

    min_years = jobs["min_years"].to_numpy()
    years = np.asarray(candidate_years)[:, None]
    experience = np.where(years >= min_years, 1.0, years / np.maximum(min_years, 1))

    return W_COSINE * cosine + W_COVERAGE * coverage + W_EXPERIENCE * experience


def match_candidate(vectorizer, jobs, skills, years, k=5):
    skill_string = "|".join(skills)
    scores = score_matrix(vectorizer, jobs, [skill_string], [years])[0]
    top = np.argsort(-scores)[:k]
    job_sets = to_sets(jobs["required_skills"])
    candidate_set = set(skills)
    results = []
    for idx in top:
        required = job_sets[idx]
        results.append(
            {
                "job_id": int(jobs.iloc[idx]["job_id"]),
                "title": jobs.iloc[idx]["title"],
                "company": jobs.iloc[idx]["company"],
                "city": jobs.iloc[idx]["city"],
                "score": round(float(scores[idx]), 4),
                "matched_skills": sorted(required & candidate_set),
                "missing_skills": sorted(required - candidate_set),
            }
        )
    return results