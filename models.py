from sqlalchemy import Column, Integer, String, Text
from database import Base

class TsumegoProblem(Base):
    __tablename__ = "tsumego_problems"

    id = Column(Integer, primary_key=True, index=True)
    category = Column(String)
    title = Column(String)
    difficulty = Column(Integer)
    sgf_data = Column(Text)