# ContractorLicensesResponse


## Fields

| Field                                                    | Type                                                     | Required                                                 | Description                                              |
| -------------------------------------------------------- | -------------------------------------------------------- | -------------------------------------------------------- | -------------------------------------------------------- |
| `access`                                                 | *str*                                                    | :heavy_check_mark:                                       | N/A                                                      |
| `licenses`                                               | List[[models.LicenseRecord](../models/licenserecord.md)] | :heavy_check_mark:                                       | N/A                                                      |
| `total`                                                  | *int*                                                    | :heavy_check_mark:                                       | N/A                                                      |
| `locked_fields`                                          | List[*str*]                                              | :heavy_minus_sign:                                       | N/A                                                      |
| `upgrade_url`                                            | *OptionalNullable[str]*                                  | :heavy_minus_sign:                                       | N/A                                                      |
| `contractor_id`                                          | *str*                                                    | :heavy_check_mark:                                       | N/A                                                      |
| `contractor_name`                                        | *OptionalNullable[str]*                                  | :heavy_minus_sign:                                       | N/A                                                      |
| `note`                                                   | *OptionalNullable[str]*                                  | :heavy_minus_sign:                                       | N/A                                                      |