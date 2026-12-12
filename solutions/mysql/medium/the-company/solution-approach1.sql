-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/the-company/problem?isFullScreen=true
-- Problem     New Companies
-- Difficulty  Medium
-- Subdomain   Advanced Select
-- Platform    HackerRank
-- Language    mysql
-- Status      Accepted
-- Submitted   2026-12-12, 05:45 p.m.
-- Technique   left-join-distinct-aggregation
-- Time        O(N log N)
-- Space       O(N)
-- Insight     The query aggregates distinct counts of hierarchical entities per company by performing left joins on the company code and grouping the results by company and founder.
-- Interview   Before: "How do I count unique employees across multiple levels without inflating the total?" After: "Use LEFT JOINs to preserve all companies and apply COUNT(DISTINCT ...) to handle duplicate records. This approach runs in O(N log N) time due to the final sorting requirement."
-- Pitfalls    (1) Using COUNT(*) instead of COUNT(DISTINCT ...) will return incorrect totals because the problem statement explicitly warns that tables may contain duplicate records.  (2) Sorting the company_code numerically instead of lexicographically violates the requirement to treat the code as a string.  (3) Using INNER JOIN instead of LEFT JOIN would incorrectly exclude companies that might have no employees or managers assigned.
-- ──────────────────────────────────────────────────

/*
Enter your query here.
*/
SELECT
    c.company_code,
    c.founder,
    COUNT(DISTINCT l.lead_manager_code),
    COUNT(DISTINCT s.senior_manager_code),
    COUNT(DISTINCT m.manager_code),
    COUNT(DISTINCT e.employee_code)
FROM Company c
LEFT JOIN Lead_Manager l
    ON c.company_code = l.company_code
LEFT JOIN Senior_Manager s
    ON c.company_code = s.company_code
LEFT JOIN Manager m
    ON c.company_code = m.company_code
LEFT JOIN Employee e
    ON c.company_code = e.company_code
GROUP BY c.company_code, c.founder
ORDER BY c.company_code;
