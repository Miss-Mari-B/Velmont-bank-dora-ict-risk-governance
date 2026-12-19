-- View: public.vw_ict_risk_summary

-- DROP VIEW public.vw_ict_risk_summary;

CREATE OR REPLACE VIEW public.vw_ict_risk_summary
 AS
 SELECT provider_id,
    provider_name,
    provider_country,
    ict_service,
    substitutability,
    exit_plan_status,
        CASE
            WHEN substitutability::text = 'Difficult'::text AND exit_plan_status::text <> 'Documented'::text THEN 'High'::text
            WHEN substitutability::text = 'Difficult'::text OR exit_plan_status::text = 'Not Available'::text THEN 'Medium'::text
            ELSE 'Low'::text
        END AS risk_indicator
   FROM ict_providers;

ALTER TABLE public.vw_ict_risk_summary
    OWNER TO postgres;

