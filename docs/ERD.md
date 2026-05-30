# Community Announcement System ERD

## Logical ERD

```mermaid
erDiagram
    USERS ||--o{ ANNOUNCEMENTS : creates
    CATEGORIES ||--o{ ANNOUNCEMENTS : classifies

    USERS {
        bigint id
        string name
        string email
        string password
        string role
    }

    CATEGORIES {
        bigint id
        string category_name
    }

    ANNOUNCEMENTS {
        bigint id
        string title
        text content
        string image
        bigint category_id
        bigint user_id
        timestamp created_at
    }
```

## Physical ERD

| Table | Column | Type | Key | Notes |
| --- | --- | --- | --- | --- |
| users | id | BIGINT UNSIGNED | PK | Auto increment |
| users | name | VARCHAR(255) | | User display name |
| users | email | VARCHAR(255) | UNIQUE | Login email |
| users | password | VARCHAR(255) | | Hashed password |
| users | role | VARCHAR(255) | | `admin` or `user` |
| categories | id | BIGINT UNSIGNED | PK | Auto increment |
| categories | category_name | VARCHAR(255) | UNIQUE | Announcement category |
| announcements | id | BIGINT UNSIGNED | PK | Auto increment |
| announcements | title | VARCHAR(255) | | Announcement title |
| announcements | content | TEXT | | Announcement body |
| announcements | image | VARCHAR(255) | NULL | Optional image path |
| announcements | category_id | BIGINT UNSIGNED | FK | References `categories.id` |
| announcements | user_id | BIGINT UNSIGNED | FK | References `users.id` |
| announcements | created_at | TIMESTAMP | | Creation time |

## Relationship Rules

- A user can create many announcements.
- A category can contain many announcements.
- An announcement belongs to one user.
- An announcement belongs to one category.
- Deleting a user or category cascades to its announcements.
