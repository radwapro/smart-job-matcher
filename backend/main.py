from contextlib import asynccontextmanager
from typing import List

import joblib
from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel, Field

from model.matcher import MODEL_PATH, fit_vectorizer, load_data, match_candidate

state = {}


@asynccontextmanager
async def lifespan(app: FastAPI):
    jobs, candidates = load_data()
    if MODEL_PATH.exists():
        vectorizer = joblib.load(MODEL_PATH)
    else:
        vectorizer = fit_vectorizer(jobs, candidates)
    state["jobs"] = jobs
    state["vectorizer"] = vectorizer
    yield
    state.clear()


app = FastAPI(title="Smart Job Matcher", lifespan=lifespan)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["*"],
    allow_headers=["*"],
)


class MatchRequest(BaseModel):
    skills: List[str] = Field(..., min_length=1)
    years_experience: int = Field(0, ge=0, le=50)
    top_k: int = Field(5, ge=1, le=20)


@app.get("/")
def root():
    return {"message": "Smart Job Matcher API is running"}


@app.get("/skills")
def skills():
    return {"skills": sorted(state["vectorizer"].get_feature_names_out().tolist())}


@app.get("/jobs")
def jobs(limit: int = 20):
    df = state["jobs"].head(limit)
    return df.to_dict(orient="records")


@app.post("/match")
def match(req: MatchRequest):
    known = set(state["vectorizer"].get_feature_names_out())
    cleaned = [s.strip() for s in req.skills if s.strip()]
    valid = [s for s in cleaned if s in known]
    if not valid:
        raise HTTPException(status_code=400, detail="No known skills provided")
    results = match_candidate(
        state["vectorizer"], state["jobs"], valid, req.years_experience, k=req.top_k
    )
    return {
        "used_skills": valid,
        "ignored_skills": [s for s in cleaned if s not in known],
        "matches": results,
    }