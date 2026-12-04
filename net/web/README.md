

```mermaid
flowchart TB
    Client[Client] --> DNS[DNS]
    DNS --> CDN[CDN]
    CDN --> LB[Load Balancer]
    LB --> Web[Web Server]

    Web --> AsyncWrite[Write API Async]
    Web --> WriteAPI[Write API]
    Web --> ReadAPI[Read API]

    AsyncWrite --> Queue[Queue]
    Queue --> Worker[Worker Service]

    ReadAPI --> Cache[Memory Cache]

    WriteAPI --> SQLWrite[(SQL Write Master-Slave)]
    Worker --> SQLWrite
    SQLWrite --> SQLRead[(SQL Read Replicas)]

    WriteAPI -.-> NoSQL[(NoSQL)]
    ReadAPI -.-> NoSQL

    WriteAPI -.-> ObjectStore[(Object Store)]
    ReadAPI -.-> ObjectStore

    subgraph Replication["Replication"]
        direction LR
        CustomerAM[(Customers A-M SQL)]
        CustomerNZ[(Customers N-Z SQL)]
    end

    subgraph SQLDatabases["SQL Databases"]
        direction LR
        Customers[(Customers SQL)]
        Products[(Products SQL)]
    end

    SQLRead -.-> CustomerAM
    SQLRead -.-> CustomerNZ

    SQLWrite -.-> Customers
    SQLWrite -.-> Products
```
