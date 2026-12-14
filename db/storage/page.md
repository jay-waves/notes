
1. Page Directory (Page ID, Page Pointer, Free space) 0,1,...,M
2. Data Pages 
    - Slotted Page 0
        - Page Header
        - Slot Directory (Record Offset, Length) 0,1,...,N
        - Records (variable length)
            - Null bitmap. used to mark `NULL`

`Record ID = (Page ID, Slot ID)`

```
+----------------------------------+
|           PAGE HEADER            |
|----------------------------------|
| Page ID                          |
| Number of Slots                  |
| Free Space Start                 |
| Free Space End                   |
+----------------------------------+
|         SLOT DIRECTORY           |
|----------------------------------|
| Slot 0  | Offset | Length        |
| Slot 1  | Offset | Length        |
| Slot 2  | Offset | Length        |
+----------------------------------+
|                                  |
|                                  |
|           FREE SPACE             |
|                                  |
|                                  |
+----------------------------------+
|                                  |
|           RECORD C               |
+----------------------------------+
|           RECORD B               |
+----------------------------------+
|           RECORD A               |
+----------------------------------+
```
