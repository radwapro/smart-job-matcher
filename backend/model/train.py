import joblib
import numpy as np

from matcher import MODEL_PATH, fit_vectorizer, load_data, match_candidate, score_matrix


def main():
    jobs, candidates = load_data()
    vectorizer = fit_vectorizer(jobs, candidates)

    scores = score_matrix(
        vectorizer, jobs, candidates["skills"], candidates["years_experience"]
    )
    top5 = np.argsort(-scores, axis=1)[:, :5]
    job_roles = jobs["role"].to_numpy()
    targets = candidates["target_role"].to_numpy()[:, None]
    hits = job_roles[top5] == targets

    print(f"Top-1 accuracy:  {hits[:, 0].mean():.3f}")
    print(f"Hit@5:           {hits.any(axis=1).mean():.3f}")
    print(f"Precision@5:     {hits.mean():.3f}")

    joblib.dump(vectorizer, MODEL_PATH)
    print(f"Saved: {MODEL_PATH}")

    sample = candidates.iloc[0]
    print()
    print(f"Candidate: {sample['name']} ({sample['target_role']}, {sample['years_experience']} yrs)")
    for r in match_candidate(
        vectorizer, jobs, sample["skills"].split("|"), int(sample["years_experience"]), k=3
    ):
        print(f"  {r['score']:.3f}  {r['title']} @ {r['company']}  missing: {r['missing_skills']}")


if __name__ == "__main__":
    main()