from fastapi import FastAPI, Depends, HTTPException
from sqlalchemy.orm import Session
from fastapi.middleware.cors import CORSMiddleware
import models
from database import engine, get_db

# DB 테이블 생성 (이미 수동으로 만드셨지만, 코드 레벨에서도 보장)
models.Base.metadata.create_all(bind=engine)

app = FastAPI()

# 리액트(5173포트)에서 오는 요청을 허용하기 위한 CORS 설정
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"], # 보안상 나중에는 리액트 주소만 넣는게 좋습니다.
    allow_methods=["*"],
    allow_headers=["*"],
)

@app.get("/api/problems/{problem_id}")
def read_problem(problem_id: int, db: Session = Depends(get_db)):
    problem = db.query(models.TsumegoProblem).filter(models.TsumegoProblem.id == problem_id).first()
    if problem is None:
        raise HTTPException(status_code=404, detail="문제없음!")
    return {
        "id": problem.id,
        "title": problem.title,
        "sgf": problem.sgf_data,
        "category": problem.category
    }