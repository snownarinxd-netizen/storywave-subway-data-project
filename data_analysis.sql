-- ============================================
-- data_analysis.sql
-- Subway Local Menu Data Analysis
-- 목적: 지역별 로컬 메뉴 후보 데이터 분석
-- 작성자: 설화
-- ============================================


-- 1. 테이블 목록 확인
SHOW TABLES;


-- 2. 분석 대상 테이블 구조 확인
-- 실제 테이블명으로 변경해서 실행
DESC menu_candidates;


-- 3. 전체 데이터 샘플 확인
SELECT *
FROM menu_candidates
LIMIT 10;


-- 4. 지역별 메뉴 후보 개수 확인
SELECT
    region,
    COUNT(*) AS candidate_count
FROM menu_candidates
GROUP BY region
ORDER BY candidate_count DESC;


-- 5. 적합도 점수 상위 메뉴 후보 확인
SELECT
    region,
    ingredient_name,
    menu_candidate,
    suitability_score
FROM menu_candidates
ORDER BY suitability_score DESC
LIMIT 20;


-- 6. 20~30대 선호도 상위 후보 확인
SELECT
    region,
    ingredient_name,
    menu_candidate,
    preference_2030_score
FROM menu_candidates
ORDER BY preference_2030_score DESC
LIMIT 20;


-- 7. 지역스토리성이 높은 후보 확인
SELECT
    region,
    ingredient_name,
    menu_candidate,
    local_story_score
FROM menu_candidates
ORDER BY local_story_score DESC
LIMIT 20;
 

-- 8. 평가 항목별 지역 평균 점수 확인
SELECT
    region,
    AVG(sandwich_fit_score) AS avg_sandwich_fit,
    AVG(preference_2030_score) AS avg_preference_2030,
    AVG(local_story_score) AS avg_local_story,
    AVG(supply_stability_score) AS avg_supply_stability,
    AVG(price_stability_score) AS avg_price_stability,
    AVG(differentiation_score) AS avg_differentiation
FROM menu_candidates
GROUP BY region
ORDER BY avg_sandwich_fit DESC;


-- 9. 최종 추천 메뉴 후보
SELECT
    region,
    ingredient_name,
    menu_candidate,
    suitability_score,
    preference_2030_score,
    local_story_score,
    supply_stability_score,
    price_stability_score,
    differentiation_score
FROM menu_candidates
WHERE suitability_score >= 80
  AND preference_2030_score >= 70
  AND supply_stability_score >= 60
ORDER BY suitability_score DESC;