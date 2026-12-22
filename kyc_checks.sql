-- KYC exception flags as of 30 June 2026
SELECT
  customer_id,
  risk_level,
  CASE WHEN id_expiry_date < '2026-06-30' THEN 1 ELSE 0 END AS expired_id,
  CASE WHEN address_verified = 0 THEN 1 ELSE 0 END AS address_unverified,
  CASE
    WHEN (risk_level = 'High' OR pep_flag = 1)
      AND source_of_funds_status <> 'Complete' THEN 1 ELSE 0
  END AS source_of_funds_missing,
  CASE WHEN entity_type = 'Company' AND beneficial_owner_complete = 0 THEN 1 ELSE 0 END AS beneficial_owner_missing
FROM customer_due_diligence;

-- Exception counts by risk level
SELECT
  risk_level,
  COUNT(*) AS customers,
  SUM(CASE WHEN id_expiry_date < '2026-06-30' THEN 1 ELSE 0 END) AS expired_ids,
  SUM(CASE WHEN address_verified = 0 THEN 1 ELSE 0 END) AS unverified_addresses
FROM customer_due_diligence
GROUP BY risk_level
ORDER BY CASE risk_level WHEN 'High' THEN 1 WHEN 'Medium' THEN 2 ELSE 3 END;
