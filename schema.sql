PRAGMA foreign_keys = ON;

CREATE TABLE workspace (
    id INTEGER PRIMARY KEY,
    budget_cop INTEGER NOT NULL CHECK (budget_cop BETWEEN 0 AND 100000000),
    selected_recipe INTEGER NOT NULL CHECK (selected_recipe BETWEEN 0 AND 2)
) STRICT;

CREATE TABLE pantry (
    workspace_id INTEGER NOT NULL REFERENCES workspace(id) ON DELETE CASCADE,
    ingredient TEXT NOT NULL CHECK (length(trim(ingredient)) > 0),
    PRIMARY KEY (workspace_id, ingredient)
) STRICT;

CREATE TABLE shopping_item (
    workspace_id INTEGER NOT NULL REFERENCES workspace(id) ON DELETE CASCADE,
    position INTEGER NOT NULL CHECK (position >= 0),
    ingredient TEXT NOT NULL CHECK (length(trim(ingredient)) > 0),
    estimated_cop INTEGER NOT NULL CHECK (estimated_cop BETWEEN 0 AND 100000000),
    PRIMARY KEY (workspace_id, position)
) STRICT;

CREATE TABLE expense (
    workspace_id INTEGER NOT NULL REFERENCES workspace(id) ON DELETE CASCADE,
    position INTEGER NOT NULL CHECK (position >= 0),
    description TEXT NOT NULL CHECK (length(trim(description)) > 0),
    actual_cop INTEGER NOT NULL CHECK (actual_cop BETWEEN 1 AND 100000000),
    PRIMARY KEY (workspace_id, position)
) STRICT;

CREATE VIEW workspace_balance AS
SELECT id AS workspace_id,
       budget_cop - COALESCE((SELECT SUM(actual_cop) FROM expense WHERE workspace_id = workspace.id), 0) AS available_cop,
       COALESCE((SELECT SUM(estimated_cop) FROM shopping_item WHERE workspace_id = workspace.id), 0) AS estimated_cop
FROM workspace;
