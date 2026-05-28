create database claims_analysis;
use claims_analysis;

create table policyholders(
policyholder_id int primary key,
age int,
gender varchar(10),
occupation varchar (50),
smoker_status varchar(10)
);

create table policies(
policy_id int primary key,
policyholder_id int,
policy_type varchar(50),
sum_assured int,
policy_term int,
start_year int,
foreign key(policyholder_id) references policyholders(policyholder_id));

insert into policyholders values
(1,35,'Male','Salaried','Non-smoker'),
(2,52,'Female','Self-Employed','Non-smoker'),
(3,45,"Male","Salaried","Smoker"),
(4,29,"Female","Salaried","Non-Smoker"),
(5, 61, 'Male', 'Retired', 'Smoker'),
(6, 38, 'Male', 'Self-Employed', 'Non-Smoker'),
(7, 55, 'Female', 'Retired', 'Non-Smoker'),
(8, 42, 'Male', 'Salaried', 'Smoker'),
(9, 31, 'Female', 'Salaried', 'Non-Smoker'),
(10, 48, 'Male', 'Self-Employed', 'Non-Smoker'),
(11, 57, 'Male', 'Retired', 'Smoker'),
(12, 33, 'Female', 'Salaried', 'Non-Smoker'),
(13, 44, 'Male', 'Salaried', 'Non-Smoker'),
(14, 50, 'Female', 'Self-Employed', 'Smoker'),
(15, 39, 'Male', 'Salaried', 'Non-Smoker'),
(16, 62, 'Male', 'Retired', 'Smoker'),
(17, 27, 'Female', 'Salaried', 'Non-Smoker'),
(18, 46, 'Male', 'Self-Employed', 'Non-Smoker'),
(19, 53, 'Female', 'Retired', 'Non-Smoker'),
(20, 41, 'Male', 'Salaried', 'Smoker'); 

create table claims(
claim_id int primary key,
policy_id int,
claim_year int,
claim_amount int,
claim_cause varchar(50),
foreign key(policy_id) references policies(policy_id));

insert into policies values
(101,1,"Term Assurance", 500000,20,2015),
(102,2,'Whole Life', 750000,30,2010),
(103, 3 , "Term_Assurance",1000000,25,2012),
(104, 4,  'Term Assurance', 300000, 15, 2018),
(105, 5,  'Whole Life',     500000, 20, 2008),
(106, 6,  "Term Assurance", 600000, 20, 2016),
(107, 7,  'Whole Life',     800000, 25, 2009),
(108, 8,  'Term Assurance', 1000000, 20, 2013),
(109, 9,  'Term Assurance', 400000, 15, 2019),
(110, 10, 'Whole Life',     700000, 30, 2011),
(111, 11, 'Term Assurance', 500000, 20, 2007),
(112, 12, "Term Assurance", 350000, 15, 2018),
(113, 13, 'Whole Life',     600000, 25, 2014),
(114, 14, 'Term Assurance', 900000, 20, 2012),
(115, 15, 'Term Assurance', 450000, 20, 2017),
(116, 16, 'Whole Life',     750000, 30, 2006),
(117, 17, 'Term Assurance', 300000, 15, 2020),
(118, 18, "Whole Life",     650000, 25, 2013),
(119, 19, 'Term Assurance', 500000, 20, 2010),
(120, 20, 'Term Assurance', 800000, 20, 2015);


insert into claims values
(1001,103,2018,1000000,'Critical Illness'),
(1002,105,2015,500000,"Death"),
(1003,108,2019,1000000,'Death'),
(1004,111,2016,500000,'Critical Illness'),
(1005,114,2017,900000,'Death'),
(1006,116,2018,100000,'Death'),
(1007,102,2020,750000,'Critical Illness'),
(1008,120,2021,100000,'Death'),
(1009,107,2019,800000,'Death'),
(1010,119,2022,500000,'Death');

-- 1.Claims frequency by gender
select p.gender,
count(distinct po.policyholder_id) as total_policyholders,
count(c.claim_id) as total_claims,
round(count(c.claim_id) *100/count(distinct po.policyholder_id) ,1) as claim_rate
from policyholders p
join policies po on p.policyholder_id= po.policyholder_id
left join claims c on po.policy_id = c.policy_id
group by p.gender;

select count(policyholder_id) from policies;
select count(distinct policy_id) from policies;


-- 2. Claims frequency by smoker status
select p.smoker_status,
count(distinct po.policyholder_id) as total_policyholders,
count(c.claim_id) as total_claims,
round(count(c.claim_id)*100/count(distinct po.policyholder_id),1) as claim_rate
from policyholders p
join policies po on p.policyholder_id = po.policyholder_id
left join claims c on po.policy_id = c.policy_id
group by p.smoker;

-- 3. Claims frequency by age band
select 
case 
when p.age < 35 then 'Under 35'
when p.age between 35 and 49 then '35 to 49'
else '50 and above'
end as age_band,
count(distinct po.policyholder_id) as total_policyholders,
count(c.claim_id) as total_claims,
round(count(c.claim_id) * 100/ count(distinct po.policyholder_id),1) as claim_rate
from policyholders p
join policies po on p.policyholder_id = po.policyholder_id
left join claims c on po.policy_id = c.policy_id
group by age_band;

-- 4. Claims frequency by policy type
select po.policy_type,
count(distinct po.policy_id) as total_policies,
count(c.claim_id) as total_claims,
round(avg(c.claim_amount),0) as avg_claim_amount
from policies po
left join claims c on po.policy_id = c.policy_id
group by po.policy_type;

-- 5. high risk segment - smokers aged 50+
select p.policyholder_id ,p.age, p.gender,p.smoker_status,
po.policy_type,po.sum_assured,c.claim_cause
from policyholders p
join policies po on p.policyholder_id = po.policyholder_id
left join claims c on po.policy_id = c.policy_id
where p.smoker_status = 'Smoker' and p.age>= 50;

 
