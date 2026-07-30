{{ config(materialized='table') }}


with silver_family as 
(
    select rfam_acc,
           rfam_id, 
           trusted_cutoff
    from {{ source('bronze', 'family') }}
)

select * from silver_family