#### Reasoning for Supersession

If the document language is English or unspecified, it SHALL be tested that exactly one item in document notes exists
that has the title `Reasoning for Supersession`.
The `category` of this item SHALL be `description`.

The relevant value for `$.document.category` is:

```
  csaf_superseded
```

The relevant path for this test is:

```{.text sequence-of="jsonpath"}
  $.document.notes
```

*Example 1 (which fails the test):*

```
  "notes": [
    {
      "category": "details",
      "text": "This CSAF document contained example data and was superseded to create test data.",
      "title": "Reasoning for Supersession"
    }
  ],
```

> The note has the correct title. However, it uses the wrong category.
