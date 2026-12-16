## Date and Time{#date-and-time-changes}

CSAF 2.1 states the rules for `date-time` values in a section of their own (section 2.3 of CSAF 2.1):
the separator `T` and the zone designator `Z` are upper case, an empty time zone is not allowed, and the ABNF of RFC 3339 applies.
Leap seconds are not allowed, as most libraries do not support them.
Test 6.1.37 "Date and Time" checks these rules.
