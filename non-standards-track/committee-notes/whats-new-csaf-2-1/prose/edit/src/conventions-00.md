# Additional Conventions{#convention-changes}

CSAF 2.1 adds conventions to section 5:

- **Usage of Markdown**: the fields in which GitHub-flavored Markdown may be used are listed explicitly.
- **Branch recursion**: a path through `branches` has at most 30 levels; test 6.1.34 checks the depth.
- **Hardware and software**: a product consisting of hardware and software is described as two products,
  combined through a product path; test 6.2.31 checks this.
