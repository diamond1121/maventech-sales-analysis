-- =====================================================
-- MAVENTECH SALES ANALYSIS
-- SQL BUSINESS QUESTIONS AND ANALYSIS
-- =====================================================

-- Question 1:
-- What is the total number of sales opportunities?
SELECT
    COUNT(*) AS Total_Opportunities
FROM Sales_Pipeline_check;
-- Question 2:
-- What percentage of completed sales opportunities
-- were successfully won?
SELECT
    COUNT(*) AS completed_deals,
SUM(CASE
        WHEN deal_stage = 'Won' THEN 1
        ELSE 0
    END) AS won_deals,
    ROUND(
        SUM(CASE
            WHEN deal_stage = 'Won' THEN 1
            ELSE 0
        END) / COUNT(*) * 100, 2
    ) AS overall_win_rate
    FROM sales_pipeline_check
   where deal_stage in ('won','lost');
-- Business Insight:
-- Only completed opportunities (Won and Lost) were
-- included in the win rate calculation.
-- Ongoing opportunities were excluded to ensure
-- an accurate assessment of completed deal performance.
--  Question 3:
-- Which sales agents generated the highest
-- total revenue from successfully won deals?
select sales_agent, sum(close_value) as total_revenue
from sales_pipeline_check where deal_stage='won'
group by sales_agent order by 
total_revenue desc;
-- Business Question 4:
-- Which products generated the highest total revenue from
-- successfully won deals?
select product, sum(close_value) as total_revenue from
 sales_pipeline_check where deal_stage = 'won'
 group by product order by total_revenue desc;
 -- Business Question 5:
 -- Which industry sector generates the highest revenue
 -- from successfully won deals?
 select accounts.sector,
sum(sales_pipeline_check.close_value) as total_won_revenue
 from sales_pipeline_check inner join accounts on sales_pipeline_check.account=accounts.account
 where deal_stage='won'
 group by accounts.sector order by total_won_revenue desc;
-- Business Question 6
-- Which sales regions generated the highest total
-- revenue from successfully won deals?
 SELECT
    sales_teams.regional_office,
    SUM(sales_pipeline_check.close_value) AS highest_revenue
FROM sales_pipeline_check
INNER JOIN sales_teams
ON sales_pipeline_check.sales_agent = sales_teams.sales_agent
WHERE sales_pipeline_check.deal_stage = 'Won'
GROUP BY sales_teams.regional_office
ORDER BY highest_revenue DESC;
-- Business Question 7:
-- Which sales agents have the highest number of 
-- successfully won deals?
select sales_agent, count(*) as deals_completed from
 sales_pipeline_check where deal_stage ='won' group by
 sales_agent order by deals_completed desc;
-- Business Question 8
-- Which sales agents have the highest win rate?
SELECT
    sales_agent,
    SUM(CASE
        WHEN deal_stage = 'Won' THEN 1
        ELSE 0
    END) AS won_deals,
    SUM(CASE
        WHEN deal_stage = 'lost' THEN 1
        ELSE 0
    END) AS lost_deals,
    SUM(CASE
        WHEN deal_stage in ('Won','lost') THEN 1
        ELSE 0
    END) AS completed_deals,
    ROUND(
        SUM(CASE
            WHEN deal_stage = 'Won' THEN 1
            ELSE 0
        END)*100 / nullif (SUM(CASE WHEN deal_stage IN ('Won', 'Lost')
                THEN 1 ELSE 0 END), 0), 2)
	AS win_rate
FROM sales_pipeline_check
GROUP BY sales_agent
ORDER BY win_rate DESC;
-- Question 9
-- Which sales agents have the highest number of lost deals?
SELECT sales_agent, COUNT(*) AS lost_deals
FROM sales_pipeline_check
WHERE deal_stage = 'lost'
GROUP BY sales_agent
ORDER BY lost_deals DESC;
-- Question 10
-- Which products have the highest number of successfully won deals?
select product, count(*) as won_deals from 
sales_pipeline_check where deal_stage='won' 
group by product order by won_deals desc;
-- Question 11
-- Which products have the highest average deal value among
-- successfully won deals?
select product, round(avg(close_value), 2) as average_won_value from 
sales_pipeline_check where deal_stage='won' 
group by product order by average_won_value desc;
-- Question 12
-- Which customer accounts generated the highest total revenue
-- from successfully won deals?
select account, sum(close_value) as total_won_revenue
from sales_pipeline_check 
where deal_stage='won' group by account
order by total_won_revenue desc;
-- Question 13
-- Which sales agents have the highest average revenue per 
-- successfully won deals?
select sales_agent, round(avg(close_value),2) as average_won_deal_value
 from sales_pipeline_check where deal_stage = 'won' group by 
 sales_agent order by average_won_deal_value desc;
-- Question 14
-- Which years were the customer accounts established, and how
-- does the number of accounts vary by establishment year?
select year_established, count(*) as total_accounts from 
accounts group by
 Year_established order by Year_established desc;
-- Question 15
-- Which customer sectors have the highest number of customer
-- accounts?
select sector, count(*) as number_of_accounts from accounts
group by sector order by number_of_accounts desc;
-- Question 16
-- Which customer accounts have the highest number of
-- successfully won deals?
select account, count(*) as total_won_deals
 from sales_pipeline_check where deal_stage='won'
 group by account order by total_won_deals desc;
-- Question 17
-- Which sales agents currently have the highest number of 
-- opportunities in the Prospecting stage?
select Sales_Agent, count(*) as prospecting_opportunities
from sales_pipeline_check where Deal_Stage='prospecting'
group by Sales_Agent order by prospecting_opportunities desc;
-- Question 18
-- How many opportunities are currently in each deal stage for
-- each sales agent?
SELECT sales_agent,
SUM(CASE WHEN deal_stage = 'Won' THEN 1 ELSE 0 END) AS Won,
SUM(CASE WHEN deal_stage = 'Lost' THEN 1 ELSE 0 END) AS Lost,
SUM(CASE WHEN deal_stage = 'Engaging' THEN 1 ELSE 0 END) AS Engaging,
SUM(CASE WHEN deal_stage = 'Prospecting' THEN 1 ELSE 0 END) AS Prospecting,
COUNT(*) AS Total_Deals
FROM sales_pipeline_check
GROUP BY sales_agent
ORDER BY Total_Deals DESC;
-- Question 19
-- Which sales regions have the highest number of successfully 
-- won deals?
SELECT
    sales_teams.regional_office,
    count(*) AS won_deals
FROM sales_pipeline_check
INNER JOIN sales_teams
ON sales_pipeline_check.sales_agent = sales_teams.sales_agent
WHERE sales_pipeline_check.deal_stage = 'Won'
GROUP BY sales_teams.regional_office
ORDER BY won_deals DESC;
-- Question 20 
-- Which sales agents have the highest number of opportunities 
-- that are still active (Engaging and Prospecting combined)?
SELECT sales_agent,
SUM(CASE WHEN deal_stage = 'Engaging' THEN 1 ELSE 0 END) AS Engaging,
SUM(CASE WHEN deal_stage = 'Prospecting' THEN 1 ELSE 0 END) AS Prospecting,
count(deal_stage) as Deal_in_progress
	FROM sales_pipeline_check
where deal_stage in('Engaging', 'Prospecting')
GROUP BY sales_agent
order by Deal_in_progress desc;
-- Business Question:
-- How many sales agents are actively prospecting for new opportunities, 
-- and how many have no prospecting opportunities?
	SELECT
    COUNT(*) AS total_agents,
    SUM(CASE WHEN prospecting_deals > 0 THEN 1 ELSE 0 END) AS agents_prospecting,
    SUM(CASE WHEN prospecting_deals = 0 THEN 1 ELSE 0 END) AS agents_not_prospecting
FROM (
    SELECT
        sales_agent,
        SUM(CASE WHEN deal_stage = 'Prospecting' THEN 1 ELSE 0 END) AS prospecting_deals
    FROM sales_pipeline_check
    GROUP BY sales_agent
) AS agent_summary;


