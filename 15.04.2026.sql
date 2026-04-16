# Question 1
CREATE TABLE workshop_roster(
	roster_id PRIMARY KEY,
	contact_email UNIQUE NOT NULL,
	display_name NOT NULL,
	wants_certificate BOOLEAN DEFAULT 0,
	start_date date NOT NULL,
	last_activity datetime NOT NULL,
	completion_score REAL CHECK (completion_score BETWEEN 0 AND 100),
	#completion_score REAL CHECK (0 < completion_score and completion_score < 100),
	group_label TEXT DEFAULT 'starter' NOT NULL

);

# Question 2
INSERT INTO workshop_roster(roster_id, contact_email, display_name, wants_certificate, start_date, last_activity, completion_score, group_label)
VALUES(1,	'mika@campus.com',	'Mika',	1,	'2026-04-01',	'2026-04-14 08:15:00',	94.5,	'advanced'),
(2,	'matan@campus.com',	'Matan',	1,	'2026-04-05',	'2026-04-12 18:20:00',	82.0,	'advanced');

INSERT INTO workshop_roster(roster_id, contact_email, display_name, wants_certificate, start_date, last_activity, completion_score)
VALUES(3,	'nora@campus.com',	'Nora',	0,	'2026-04-07',	'2026-04-09 10:00:00',	74.0 );

INSERT INTO workshop_roster(roster_id, contact_email, display_name, wants_certificate, start_date, last_activity, completion_score, group_label)
VALUES(4,	'liam@campus.com',	'Liam',	1,	'2026-04-10',	'2026-04-15 07:45:00',	88.0,	'regular');

INSERT INTO workshop_roster(roster_id, contact_email, display_name, wants_certificate, start_date, last_activity, completion_score)
VALUES(5,	'dana@campus.com',	'Dana',	0,	'2026-04-11',	'2026-04-11 21:05:00',	69.5);

# Question 3
    # Question 3.1
    SELECT * FROM workshop_roster;

    # Question 3.2
    SELECT display_name, contact_email, completion_score FROM workshop_roster;

    # Question 3.3
    SELECT * FROM workshop_roster
    WHERE wants_certificate = FALSE and last_activity < '2026-04-10';

    # Question 3.4
    SELECT * FROM workshop_roster
    WHERE display_name like 'M%' and contact_email like 'm%';

    # Question 3.4
    SELECT * FROM workshop_roster
    WHERE display_name glob 'M*' and contact_email glob 'm*';

    # Question 3.5
    SELECT * FROM workshop_roster
    WHERE completion_score < 85;

# Question 4
INSERT INTO workshop_roster(roster_id, contact_email, display_name, start_date, last_activity, completion_score)
VALUES(6, 'matan@campus.com', 'Matan sasson', '2026-03-27', '2026-04-12 18:20:01', 87);
#explanation - the constraint 'contact_email' is block it because is UNIQUE (no double)

# Question 5
INSERT INTO workshop_roster(roster_id, contact_email, display_name, start_date, last_activity, completion_score)
VALUES(6, 'matansasson@campus.com', 'Matan sasson', '2026-03-27', '2026-04-12 18:20:01', 120);
#explanation - the constraint 'completion_score' is block it because its not BETWEEN 0 AND 100 or\
 0 < completion_score and completion_score < 100
