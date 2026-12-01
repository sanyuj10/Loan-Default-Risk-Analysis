CREATE TABLE loan_data (
    "LoanID" VARCHAR(20) PRIMARY KEY,
    "Age" INTEGER,
    "Income" INTEGER,
    "LoanAmount" INTEGER,
    "CreditScore" INTEGER,
    "MonthsEmployed" INTEGER,
    "NumCreditLines" INTEGER,
    "InterestRate" NUMERIC(10,2),
    "LoanTerm" INTEGER,
    "DTIRatio" NUMERIC(5,2),
    "Education" VARCHAR(50),
    "EmploymentType" VARCHAR(50),
    "MaritalStatus" VARCHAR(50),
    "HasMortgage" VARCHAR(10),
    "HasDependents" VARCHAR(10),
    "LoanPurpose" VARCHAR(50),
    "HasCoSigner" VARCHAR(10),
    "Default" INTEGER
);

SELECT COUNT(*)
FROM loan_data;

SELECT *
FROM loan_data
LIMIT 10;

SELECT COUNT(*) AS total_loans
FROM loan_data;

SELECT COUNT(*) AS defaulted_loans
FROM loan_data
WHERE "Default" = 1;

SELECT COUNT(*) AS non_defaulted_loans
FROM loan_data
WHERE "Default" = 0;

SELECT
    ROUND(
        COUNT(*) FILTER (WHERE "Default" = 1) * 100.0
        / COUNT(*), 2
    ) AS default_rate
FROM loan_data;

SELECT ROUND(AVG("LoanAmount"), 2) AS avg_loan_amount
FROM loan_data;

SELECT ROUND(AVG("CreditScore"), 2) AS avg_credit_score
FROM loan_data;

SELECT
    "Default",
    COUNT(*) AS total_loans
FROM loan_data
GROUP BY "Default";


SELECT
    "EmploymentType",
    COUNT(*) AS total_loans,
    SUM("Default") AS defaulted_loans,
    ROUND(AVG("Default") * 100, 2) AS default_rate
FROM loan_data
GROUP BY "EmploymentType"
ORDER BY default_rate DESC;

SELECT
    "LoanPurpose",
    COUNT(*) AS total_loans,
    SUM("Default") AS defaulted_loans,
    ROUND(AVG("Default") * 100, 2) AS default_rate
FROM loan_data
GROUP BY "LoanPurpose"
ORDER BY default_rate DESC;

SELECT
    "Education",
    COUNT(*) AS total_loans,
    ROUND(AVG("Default") * 100, 2) AS default_rate
FROM loan_data
GROUP BY "Education"
ORDER BY default_rate DESC;

SELECT
    "MaritalStatus",
    COUNT(*) AS total_loans,
    ROUND(AVG("Default") * 100, 2) AS default_rate
FROM loan_data
GROUP BY "MaritalStatus"
ORDER BY default_rate DESC;

SELECT
    CASE
        WHEN "CreditScore" < 500 THEN 'Low'
        WHEN "CreditScore" < 700 THEN 'Medium'
        ELSE 'High'
    END AS credit_score_group,
    COUNT(*) AS total_loans,
    ROUND(AVG("Default") * 100, 2) AS default_rate
FROM loan_data
GROUP BY credit_score_group
ORDER BY default_rate DESC;

SELECT
    CASE
        WHEN "Income" < 50000 THEN 'Low Income'
        WHEN "Income" < 100000 THEN 'Middle Income'
        ELSE 'High Income'
    END AS income_group,
    COUNT(*) AS total_loans,
    ROUND(AVG("Default") * 100, 2) AS default_rate
FROM loan_data
GROUP BY income_group
ORDER BY default_rate DESC;

SELECT
    "HasMortgage",
    COUNT(*) AS total_loans,
    ROUND(AVG("Default") * 100, 2) AS default_rate
FROM loan_data
GROUP BY "HasMortgage";


SELECT COUNT(*) AS total_loans
FROM loan_data;

SELECT COUNT(*) AS defaulted_loans
FROM loan_data
WHERE "Default" = 1;

SELECT
    ROUND(AVG("Default") * 100, 2) AS default_rate
FROM loan_data;

SELECT
    SUM("LoanAmount") AS total_loan_amount
FROM loan_data;

SELECT
    ROUND(AVG("LoanAmount"), 2) AS average_loan_amount
FROM loan_data;

SELECT
    ROUND(AVG("CreditScore"), 2) AS average_credit_score
FROM loan_data;

SELECT
    ROUND(AVG("InterestRate"), 2) AS average_interest_rate
FROM loan_data;

SELECT
    ROUND(AVG("DTIRatio"), 2) AS average_dti
FROM loan_data;

