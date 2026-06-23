-- Mudança de master --
CHANGE MASTER TO
	MASTER_HOST='no-luanda',
	MASTER_USER='root',
	MASTER_PASSWORD='kwanza2024',
	MASTER_LOG_FILE='mysql-bin.000001', -- valor anotado no passo anterior
	MASTER_LOG_POS=157; -- valor anotado no passo anterior
    
START SLAVE;

SHOW SLAVE STATUS;

