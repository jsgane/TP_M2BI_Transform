{{ config(materialized='table') }}


with src_family as 
(
    select rfam_acc,
           rfam_id, 
           trusted_cutoff
    from {{ source('bronze', 'family') }}
)

select * from src_family