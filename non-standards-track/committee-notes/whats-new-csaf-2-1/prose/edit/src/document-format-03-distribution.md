## Distribution and Sharing{#document-distribution-and-sharing}

`$.document.distribution` and its `tlp` object are required.
The TLP label follows TLP v2.0 [cite](#TLP-v2.0): `CLEAR` replaces `WHITE`, and `AMBER+STRICT` is new.
The schema gives the label the default `CLEAR`.
CSAF 2.0 test 6.2.10 "Missing TLP label" is therefore obsolete.

The new `$.document.distribution.sharing_group` names, by a UUID and an optional name, the group a document is intended to be shared with.
The Max UUID (with the name `Public`) and the Nil UUID are reserved for implementation-specific use:
the former for `TLP:CLEAR` documents, the latter for documents that shall not be shared, such as drafts.
Tests 6.1.38 to 6.1.41 and 6.2.28 to 6.2.30 check the use of sharing groups.
