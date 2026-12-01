-- db_init/02-users.sql
CREATE USER IF NOT EXISTS 'db_user'@'%' IDENTIFIED BY 'db_password';
GRANT SELECT ON e_commerce_db.* TO 'db_user'@'%';

CREATE USER IF NOT EXISTS 'agent_admin'@'%' IDENTIFIED BY 'admin_password';
GRANT SELECT, INSERT, UPDATE, DELETE ON e_commerce_db.klienci TO 'agent_admin'@'%';
GRANT SELECT, INSERT, UPDATE, DELETE ON e_commerce_db.produkty TO 'agent_admin'@'%';
GRANT SELECT, INSERT, UPDATE, DELETE ON e_commerce_db.zamowienia TO 'agent_admin'@'%';

FLUSH PRIVILEGES;