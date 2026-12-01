# Race two exclusion reviews

```mermaid
sequenceDiagram
    actor R1 as First reviewer
    actor R2 as Second reviewer
    participant W as SQLite writer
    R1->>W: Accept exclusion at analysis revision 7
    R2->>W: Retain the value at analysis revision 7
    W->>W: Commit first review revision 8 and receipt
    W-->>R1: Accepted immutable decision
    W-->>R2: VERSION_CONFLICT and revision 8
    Note over W: An unchanged command retry returns the original receipt
```

Once the first exclusion commits, the second reviewer must inspect the changed population before proposing a new decision. Restart reads the selected analysis and command receipt together.

The diagram shows one controlled commit order. The implementation acceptance plan must check both orders and process interruption on either side of commit.
