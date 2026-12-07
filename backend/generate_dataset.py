import random
from pathlib import Path

import pandas as pd

random.seed(42)

N_JOBS = 400
N_CANDIDATES = 800

ROLES = {
    "Data Scientist": {
        "core": ["Python", "Machine Learning", "Statistics", "Pandas", "Scikit-learn", "SQL", "Data Visualization", "NumPy"],
        "optional": ["Deep Learning", "TensorFlow", "NLP", "Feature Engineering", "A/B Testing"],
    },
    "Machine Learning Engineer": {
        "core": ["Python", "Machine Learning", "Deep Learning", "TensorFlow", "PyTorch", "Docker", "Model Deployment", "Git"],
        "optional": ["MLOps", "Kubernetes", "FastAPI", "Computer Vision", "NLP"],
    },
    "Data Analyst": {
        "core": ["SQL", "Excel", "Power BI", "Tableau", "Data Cleaning", "Statistics", "Python", "Reporting"],
        "optional": ["Pandas", "Google Analytics", "ETL", "Data Storytelling"],
    },
    "Backend Developer": {
        "core": ["Python", "FastAPI", "REST APIs", "SQL", "PostgreSQL", "Git", "Docker", "Authentication"],
        "optional": ["Django", "Redis", "Microservices", "Unit Testing", "Node.js"],
    },
    "Frontend Developer": {
        "core": ["JavaScript", "HTML", "CSS", "React", "TypeScript", "Responsive Design", "Git", "REST APIs"],
        "optional": ["Redux", "Tailwind CSS", "Next.js", "Webpack", "Jest"],
    },
    "Mobile Developer": {
        "core": ["Flutter", "Dart", "Mobile UI", "State Management", "REST APIs", "Git", "Firebase", "Android"],
        "optional": ["iOS", "Kotlin", "Swift", "Provider", "Bloc"],
    },
    "DevOps Engineer": {
        "core": ["Linux", "Docker", "Kubernetes", "CI/CD", "Git", "Bash", "Monitoring", "Terraform"],
        "optional": ["Ansible", "Jenkins", "Prometheus", "Grafana", "GitHub Actions"],
    },
    "Cloud Engineer": {
        "core": ["AWS", "Azure", "Cloud Architecture", "Networking", "Linux", "Terraform", "Serverless", "Security"],
        "optional": ["Google Cloud", "Kubernetes", "Cost Optimization", "Lambda", "CloudFormation"],
    },
    "IoT Engineer": {
        "core": ["Arduino", "ESP32", "MQTT", "Sensors", "Embedded C", "Raspberry Pi", "Python", "Networking"],
        "optional": ["LoRa", "Edge Computing", "PCB Design", "Node-RED", "Time Series Data"],
    },
    "UI/UX Designer": {
        "core": ["Figma", "User Research", "Wireframing", "Prototyping", "Usability Testing", "Design Systems", "Interaction Design", "HCI"],
        "optional": ["Adobe XD", "Accessibility", "Information Architecture", "Motion Design"],
    },
    "QA Engineer": {
        "core": ["Test Automation", "Selenium", "Test Cases", "Bug Tracking", "API Testing", "Postman", "Python", "Git"],
        "optional": ["Cypress", "Performance Testing", "JMeter", "CI/CD", "Pytest"],
    },
    "Cybersecurity Analyst": {
        "core": ["Network Security", "Penetration Testing", "SIEM", "Incident Response", "Linux", "Vulnerability Assessment", "Cryptography", "Firewalls"],
        "optional": ["Wireshark", "Metasploit", "OWASP", "Threat Intelligence", "Python"],
    },
}

LEVELS = {
    "Junior": (0, 2),
    "Mid": (2, 5),
    "Senior": (5, 10),
}

COMPANIES = [
    "TechNova", "DataWave", "CloudNest", "PixelForge", "Nile Systems",
    "SmartCore", "InnoBridge", "Delta Labs", "NextGen Solutions", "CodeCraft",
    "Orbit Digital", "BrightMind", "ByteHouse", "Horizon Tech", "SkyLink",
]

CITIES = ["Cairo", "Alexandria", "Giza", "Mansoura", "Damietta", "Remote"]

FIRST_NAMES = ["Ahmed", "Mohamed", "Omar", "Youssef", "Karim", "Mostafa", "Ali", "Hassan",
               "Sara", "Nour", "Mariam", "Salma", "Hana", "Radwa", "Yasmin", "Aya", "Rana", "Dina"]
LAST_NAMES = ["Hassan", "Ibrahim", "Mahmoud", "Said", "Fouad", "Nabil", "Adel", "Samir",
              "Khaled", "Farouk", "Mansour", "Soliman", "Gamal", "Ashraf", "Taha"]

JOB_TEMPLATE = (
    "We are looking for a {level} {role} to join {company} in {city}. "
    "You will work on real projects using {skills}. "
    "The ideal candidate has {years}+ years of experience and strong problem-solving skills."
)

CANDIDATE_TEMPLATE = (
    "{level} {role} with {years} years of experience. "
    "Skilled in {skills}. "
    "Passionate about building reliable products and continuous learning."
)


def pick_skills(role, ratio_low, ratio_high, n_optional, n_noise):
    core = ROLES[role]["core"]
    optional = ROLES[role]["optional"]
    n_core = max(3, round(len(core) * random.uniform(ratio_low, ratio_high)))
    skills = random.sample(core, min(n_core, len(core)))
    skills += random.sample(optional, min(n_optional, len(optional)))
    if n_noise:
        other_roles = [r for r in ROLES if r != role]
        pool = [s for r in other_roles for s in ROLES[r]["core"] if s not in skills]
        skills += random.sample(pool, n_noise)
    random.shuffle(skills)
    return skills


def build_jobs():
    rows = []
    for i in range(1, N_JOBS + 1):
        role = random.choice(list(ROLES))
        level = random.choice(list(LEVELS))
        low, high = LEVELS[level]
        years = random.randint(low, high)
        skills = pick_skills(role, 0.7, 1.0, random.randint(0, 2), 0)
        company = random.choice(COMPANIES)
        city = random.choice(CITIES)
        rows.append({
            "job_id": i,
            "title": f"{level} {role}",
            "role": role,
            "level": level,
            "company": company,
            "city": city,
            "min_years": years,
            "required_skills": "|".join(skills),
            "description": JOB_TEMPLATE.format(
                level=level, role=role, company=company, city=city,
                skills=", ".join(skills), years=years,
            ),
        })
    return pd.DataFrame(rows)


def build_candidates():
    rows = []
    for i in range(1, N_CANDIDATES + 1):
        role = random.choice(list(ROLES))
        level = random.choice(list(LEVELS))
        low, high = LEVELS[level]
        years = random.randint(low, high)
        skills = pick_skills(role, 0.5, 0.9, random.randint(0, 3), random.randint(0, 2))
        name = f"{random.choice(FIRST_NAMES)} {random.choice(LAST_NAMES)}"
        rows.append({
            "candidate_id": i,
            "name": name,
            "target_role": role,
            "level": level,
            "years_experience": years,
            "city": random.choice(CITIES),
            "skills": "|".join(skills),
            "summary": CANDIDATE_TEMPLATE.format(
                level=level, role=role, years=years, skills=", ".join(skills),
            ),
        })
    return pd.DataFrame(rows)


def main():
    out_dir = Path(__file__).resolve().parent.parent / "dataset"
    out_dir.mkdir(exist_ok=True)
    jobs = build_jobs()
    candidates = build_candidates()
    jobs.to_csv(out_dir / "jobs.csv", index=False)
    candidates.to_csv(out_dir / "candidates.csv", index=False)
    print(f"jobs.csv: {len(jobs)} rows")
    print(f"candidates.csv: {len(candidates)} rows")


if __name__ == "__main__":
    main()
