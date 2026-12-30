#### Impact Statement

For each item in `$.vulnerabilities[*].product_status.known_not_affected` it SHALL be tested that
a corresponding impact statement exists in `$.vulnerabilities[*].flags` or `$.vulnerabilities[*].threats`.
For the latter one, the `category` value for such a statement SHALL be `impact`.

The relevant value for `$.document.category` is:

```
  csaf_vex
```

The relevant paths for this test are:

```{.text sequence-of="jsonpath"}
  $.vulnerabilities[*].flags
  $.vulnerabilities[*].threats
```

*Example 1 (which fails the test):*

```
  "product_tree": {
    "full_product_names": [
      {
        "product_id": "CSAFPID-9080700",
        "name": "Product A"
      },
      {
        "product_id": "CSAFPID-9080701",
        "name": "Product B"
      },
      {
        "product_id": "CSAFPID-9080702",
        "name": "Product C"
      }
    ],
    "product_groups": [
      {
        "group_id": "CSAFGID-0001",
        "product_ids": [
          "CSAFPID-9080700",
          "CSAFPID-9080701"
        ]
      }
    ]
  },
  "vulnerabilities": [
    {
      // ...
      "product_status": {
        "known_not_affected": [
          "CSAFPID-9080700",
          "CSAFPID-9080701",
          "CSAFPID-9080702"
        ]
      },
      "threats": [
        {
          "category": "impact",
          "details": "The vulnerable code is not present in these products.",
          "group_ids": [
            "CSAFGID-0001"
          ]
        }
      ]
    }
  ]
```

> There is no impact statement for `CSAFPID-9080702`.
>
> Note: The impact statement for `CSAFPID-9080700` and `CSAFPID-9080701` is given through `CSAFGID-0001`.
