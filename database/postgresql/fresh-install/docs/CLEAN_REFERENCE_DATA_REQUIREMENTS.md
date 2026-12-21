# Clean Reference-Data Requirements

This document describes required clean system/reference rows. It does not provide values or seed implementations.

## Global system data

- One controlled platform-administrator bootstrap record
- Active product master row selected by an approved product configuration
- Valid positive/zero limits for product master usage fields
- Active product-permission rows
- Active form-master rows
- Active operation rows
- Active role-master rows
- Active role-permission mappings

## Location and company data

- Approved country rows
- Approved state/district/city rows
- Approved active company-type row
- Approved company registration defaults

## Payroll and leave master data

- Approved active payhead master rows
- Approved active leave master rows
- Approved HR salary fields and leave types
- Approved salary, rounding, statutory and professional-tax defaults

## Fixed-ID decisions

Existing source reports identify, but do not authorize, the following fixed-ID areas:

- `companyTypeid = 5`
- creator ID `createBy = 4`
- ERP company ID `28`
- payhead and leave ID lists used by registration/company creation
- Other source-specific IDs requiring application-owner review

No fixed ID is to be treated as a required clean seed value until its meaning, foreign-key semantics and feature dependency are approved.

## Excluded data

Do not include:

- Existing companies or customer records
- Employees or administrators
- Payroll, salary or attendance transactions
- Leave applications and balances
- Job applications or preboarding records
- Password hashes or tokens
- Uploaded-file or personal-information references

