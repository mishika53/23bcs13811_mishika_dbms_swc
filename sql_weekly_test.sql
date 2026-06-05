CREATE TABLE transactions 
( 
  transaction_id INT PRIMARY KEY, 
merchant_id INT, 
credit_card_id INT, 
amount INT, 
transaction_timestamp TIMESTAMP 
); 

INSERT INTO transactions 
VALUES 
(1, 101, 1, 100, '2022-09-25 12:00:00'), 
(2, 101, 1, 100, '2022-09-25 12:08:00'), 
(3, 101, 1, 100, '2022-09-25 12:28:00'), 
(4, 102, 2, 300, '2022-09-25 12:00:00'), 
(6, 102, 2, 400, '2022-09-25 14:00:00'); 


select count(*) as payment_count
from transactions t1
join transactions t2
on 
t1.merchant_id=t2.merchant_id
and 
t1.credit_card_id=t2.credit_card_id
and 
t1.amount=t2.amount
where
t2.transaction_timestamp>t1.transaction_timestamp
and t2.transaction_timestamp<=t1.transaction_timestamp+interval '10 minute';


CREATE TABLE user_actions 
( 
  user_id INT, 
event_id INT, 
event_type VARCHAR(20), 
event_date TIMESTAMP
); 


INSERT INTO user_actions 
VALUES 
(445, 7765, 'sign-in', '2022-06-05 12:00:00'), 
(742, 6458, 'sign-in', '2022-06-10 12:00:00'), 
(648, 3124, 'like',    '2022-06-18 12:00:00'), 
(445, 3634, 'like',    '2022-07-05 12:00:00'), 
(742, 1374, 'comment', '2022-07-15 12:00:00'), 
(999, 5555, 'sign-in', '2022-07-20 12:00:00'); 

select 


CREATE TABLE Submissions ( 
sub_id INT, 
parent_id INT 
); 
INSERT INTO Submissions (sub_id, parent_id) VALUES  
(1, NULL), 
(2, NULL), 
(1, NULL), 
(12, NULL), 
(3, 1), 
(5, 2), 
(3, 1), 
(4, 1), 
(9, 1), 
(10, 2), 
(6, 7);

select  post_id,
(
  select count(distinct s1.sub_id) 
  from Submissions s1 where s1.parent_id=post_id
) as number_of_comments
from
(
  select distinct sub_id as post_id
  from Submissions 
  where parent_id is null 
) 
order by post_id


