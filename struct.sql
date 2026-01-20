/* 바둑 문제 데이터베이스 구조 설계 (기본적으로 postgreSQL 문법 사용) */

/* 바둑 문제 테이블 */
CREATE TABLE tsumego_problems (
    id SERIAL PRIMARY KEY,
    category VARCHAR(50),      -- 예: '현현기경', '기경중묘', '개인오답'
    title VARCHAR(200) NOT NULL,
    difficulty INT,            -- 1~30 (단/급)
    sgf_data TEXT NOT NULL,    -- 핵심 데이터
    is_solved BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT NOW()
);

/* 예시 데이터 삽입 */
INSERT INTO tsumego_problems (category, title, difficulty, sgf_data)
VALUES (
    '기초사활',
    '정석의 변화와 사활',
    10,
    '(;SZ[19];B[pc];W[pe]C[You have many choices - for example: R13];B[qg]C[Click on a letter to select a variation](;W[of]C[Old joseki];B[mc];W[qc];B[qb];W[qd];B[qj];W[ob];B[pb];W[oc];B[od];W[pd];B[oa];W[nd];B[nb];W[oe];B[jc];W[])(;W[qc];B[qb];W[qd];B[mc](;W[og];B[pg];W[oh];B[pi];W[ob];B[pb];W[oc];B[pd];W[od];B[qe];W[re];B[qf];W[rb];B[oe];W[ne];B[pf];W[md]TR[rb][qc][qd][re]C[Marked stones are not dead yet.])(;W[pg];B[ph];W[ob];B[pb];W[oc];B[od];W[pd];B[nc];W[nd]MA[og]C[White can play at X as well.];B[oe];W[nf];B[oa];W[of];B[nb];W[qh];B[qf];W[pi];B[oh];W[ri];B[rh];W[qi];B[pf];W[nh];B[re];W[oc];B[ob];W[ne];B[oc];W[rg];B[rf];W[sh];B[rc]C[Interesting joseki])))'
);