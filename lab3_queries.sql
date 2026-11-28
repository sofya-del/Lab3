-- если отправитель ни разу не отправлял корреспонденцию, поля корреспонденции пустые
SELECT s.*, c.*
FROM senders s
LEFT JOIN correspondence c ON c.sender_id = s.sender_id
ORDER BY s.sender_id;

-- если корреспонденция не имеет отправителя, поля отправителя пустые
SELECT s.*, c.*
FROM senders s
RIGHT JOIN correspondence c ON c.sender_id = s.sender_id
ORDER BY c.track_number;