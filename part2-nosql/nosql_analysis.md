# NoSQL Database Analysis for FlexiMart

## Section A: Limitations of RDBMS (150 words)

Relational databases such as MySQL work well for structured and fixed-schema data but struggle with highly diverse product information. In an e-commerce platform like FlexiMart, different product categories require different attributes. For example, electronic products need specifications such as RAM, processor, and storage, while apparel products need size, color, and material. Representing this diversity in a relational database requires many tables or frequent schema changes, increasing complexity.

Relational databases are also not flexible when product attributes change frequently. Adding new attributes requires altering table structures, which can be costly and disruptive. Storing customer reviews is another challenge, as reviews require separate tables and joins, which negatively impact query performance. These limitations make RDBMS less suitable for dynamic and evolving product catalogs.

---

## Section B: Benefits of MongoDB (150 words)

MongoDB addresses the limitations of relational databases by using a flexible, document-based data model. Each product can be stored as a document with attributes specific to its category, eliminating the need for frequent schema changes. This allows FlexiMart to easily add new product types without modifying existing structures.

MongoDB also supports embedded documents, making it possible to store customer reviews directly within product documents. This reduces the need for joins and improves read performance. Additionally, MongoDB is designed for horizontal scalability through sharding, allowing it to handle large volumes of data efficiently. These features make MongoDB well-suited for managing diverse and rapidly changing product data.

---

## Section C: Trade-offs of MongoDB (100 words)

Despite its flexibility, MongoDB has certain disadvantages. One drawback is the lack of enforced relationships and foreign key constraints, which can lead to data inconsistencies if not carefully managed. Another limitation is weaker support for complex transactions across multiple collections compared to relational databases. Additionally, MongoDB may require more storage space due to data duplication and embedded documents.