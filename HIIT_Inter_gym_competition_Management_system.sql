


CREATE TABLE team (;CREATE SCHEMA bigdata_gisma;

use bigdata_gisma;


CREATE TABLE gym (

gym_id INT PRIMARY KEY AUTO_INCREMENT ,

NAME VARCHAR(100) NOT NULL UNIQUE ,

City VARCHAR(100) NOT NULL ,

Address VARCHAR(255) ,

Email VARCHAR(100)

);

DESCRIBE gym;

use bigdata_gisma

CREATE TABLE coach (

  coach_id INT PRIMARY KEY AUTO_INCREMENT ,
  
  gym_id INT NOT NULL ,
  
  first_name VARCHAR(100) NOT NULL 
  
  last_name VARCHAR(100) NOT NULL ,
  
  Email VARCHAR (100) UNIQUE ,
  
  FOREIGN KEY (gym_id) 
  
       REFERENCES gym(gym_id)
       
);

DESCRIBE coach;

use bigdata_gisma

create TABLE athlete (

athlete_id INT PRIMARY KEY AUTO_INCREMENT ,
   
   gym_id INT NULL ,
   
   first_name VARCHAR(100) NOT NULL ,
   
   last_name VARCHAR(100) NOT NULL ,
   
   email VARCHAR(100) NOT NULL UNIQUE ,
   
   FOREIGN KEY (gym_id)
   
       REFERENCES GYM(gym_id)
       
);

DESCRIBE athlete;

SHOW TABLES;

use bigdata_gisma;

CREATE TABLE organizer (

  organizer_id INT PRIMARY KEY AUTO_INCREMENT ,
  
  first_name VARCHAR(100) ,
  
  last_name VARCHAR(100) ,
  
  email VARCHAR(100) NOT NULL UNIQUE ,
  
  phone VARCHAR (20) 

);

SHOW TABLES;

CREATE TABLE venue (

   venue_id INT PRIMARY KEY AUTO_INCREMENT ,
   
   venue_name VARCHAR(100) NOT NULL ,
   
   city VARCHAR(100) NOT NULL ,
   
   address VARCHAR(255) ,
   
   capacity INT NOT NULL 
   
   );
   
   SHOW TABLES;
   
   CREATE TABLE event (
   
     event_id INT PRIMARY KEY AUTO_INCREMENT,
     
     organizer_id INT NOT NULL,
     
     venue_id INT NOT NULL,
     
     event_name VARCHAR(150)  NOT NULL,
     
     event_date DATE NOT NULL,
     
     start_time TIME,
     
     end_time TIME,
     
     description TEXT,
     
     event_status VARCHAR(30) DEFAULT 'scheduled' ,
     
  FOREIGN KEY (organizer_id)
  
     REFERENCES organizer(organizer_id) ,
     
  FOREIGN KEY (venue_id)
  
     REFERENCES venue(venue_id) 
     
);     

SHOW TABLES;

DESCRIBE event;

CREATE TABLE team (

  team_id INT PRIMARY KEY AUTO_INCREMENT ,
  
  event_id INT NOT NULL ,
  
  team_name VARCHAR(100) NOT NULL ,
  
  team_stutus VARCHAR(30) DEFAULT 'forming' ,
  
  FOREIGN KEY (event_id)
  
  REFERENCES event(event_id)

);

CREATE TABLE registration (

  registration_id INT PRIMARY KEY AUTO_INCREMENT ,
  
  event_id INT NOT NULL ,
  
  athlete_id INT NOT NULL ,
  
  registration_date DATE NOT NULL ,
  
  registration_type VARCHAR(30) DEFAULT 'individual' ,
  
  registration_status VARCHAR(30) DEFAULT 'confirmed' ,
  
  FOREIGN KEY (event_id)
  
  REFERENCES event(event_id) ,
  
  FOREIGN KEY (athlete_id) 
  
  REFERENCES athlete(athlete_id)
  
 );
 
 DESCRIBE athlete;
 
 ALTER TABLE athlete
 ADD experience_level VARCHAR(30) NOT NULL DEFULT 'beginner' ;
 
 ALTER TABLE athlete 
 ADD fitness_category VARCHAR(30) DEFAULT 'general' ;
 
 ALTER TABLE athlete 
 ADD COLUMN experience_level VARCHAR(30);
 
 ALTER TABLE athlete
 MODIFY COLUMN experience_level VARCHAR(30) NOT NULL DEFAULT 'beginner';
 
 
 
 CREATE TABLE team_member (
 
    team_member_id INT PRIMARY KEY AUTO_INCREMENT,
    
    team_id INT NOT NULL,
    
    registration_id INT NOT NULL,
    
    date_assigned DATE NOT NULL,
    
    assignment_method VARCHAR(30) DEFAULT 'automatic',

    FOREIGN KEY (team_id)
    
    REFERENCES team(team_id),
    
    FOREIGN KEY (registration_id)
    
    REFERENCES registration(registration_id),

    UNIQUE (registration_id)
);
 
 CREATE TABLE workout (
 
    workout_id INT PRIMARY KEY AUTO_INCREMENT ,
 
    workout_name VARCHAR(100) NOT NULL ,
 
    workout_description TEXT ,
 
    difficulty_level VARCHAR(30) ,
 
    duration_minutes INT 
    
 );

CREATE TABLE competition_workout (

    competition_workout_id INT PRIMARY KEY AUTO_INCREMENT,  
    
    event_id INT NOT NULL,
    
    workout_id INT NOT NULL,
    
    workout_order INT NOT NULL,

    FOREIGN KEY (event_id)
    
    REFERENCES event(event_id),

    FOREIGN KEY (workout_id)
    
    REFERENCES workout(workout_id),

    UNIQUE (event_id, workout_order),
    
    UNIQUE (event_id, workout_id)
);

CREATE TABLE judge (

    judge_id INT PRIMARY KEY AUTO_INCREMENT,
    
    first_name VARCHAR(50) NOT NULL,
    
    last_name VARCHAR(50) NOT NULL,
    
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    
    specialization VARCHAR(100),
    
    availability_status VARCHAR(30) DEFAULT 'available'
    
);
 
 CREATE TABLE judge_assignment (
 
    assignment_id INT PRIMARY KEY AUTO_INCREMENT,
    
    judge_id INT NOT NULL,
    
    competition_workout_id INT NOT NULL,
    
    assignment_date DATE NOT NULL,
    
    assignment_status VARCHAR(30) DEFAULT 'assigned',

    FOREIGN KEY (judge_id)
    
    REFERENCES judge(judge_id),

    FOREIGN KEY (competition_workout_id)
    
    REFERENCES competition_workout(competition_workout_id),

    UNIQUE (judge_id, competition_workout_id)
);
 
 CREATE TABLE notification (
 
    notification_id INT PRIMARY KEY AUTO_INCREMENT,
    
    athlete_id INT NOT NULL,
    
    notification_type VARCHAR(50) NOT NULL,
    
    message TEXT NOT NULL,
    
    sent_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    notification_status VARCHAR(30) DEFAULT 'pending',

    FOREIGN KEY (athlete_id)
    
    REFERENCES athlete(athlete_id)
    
);

SHOW TABLES;

SELECT

    TABLE_NAME,
    
    COLUMN_NAME,
    
    CONSTRAINT_NAME,
    
    REFERENCED_TABLE_NAME,
    
    REFERENCED_COLUMN_NAME
    
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE

WHERE TABLE_SCHEMA = 'bigdata_gisma'

AND REFERENCED_TABLE_NAME IS NOT NULL

ORDER BY TABLE_NAME;

SELECT

    TABLE_NAME,
    
    COLUMN_NAME,
    
    COLUMN_TYPE,
    
    IS_NULLABLE,
    
    COLUMN_KEY,
    
    COLUMN_DEFAULT
    
FROM INFORMATION_SCHEMA.COLUMNS

WHERE TABLE_SCHEMA = 'bigdata_gisma'

AND TABLE_NAME IN (

    'gym',
    
    'athlete',
    
    'event',
    
    'registration',
    
    'team',
    
    'team_member'
    
)

ORDER BY TABLE_NAME, ORDINAL_POSITION;

DESCRIBE registration;

DESCRIBE team;

DESCRIBE team_member;

DESCRIBE gym;

DESCRIBE organizer;

DESCRIBE venue;

DESCRIBE athlete;

DESCRIBE coach;

SELECT

    TABLE_NAME,
    
    COLUMN_NAME,
    
    CONSTRAINT_NAME,
    
    REFERENCED_TABLE_NAME,
    
    REFERENCED_COLUMN_NAME
    
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE

WHERE TABLE_SCHEMA = DATABASE()

AND REFERENCED_TABLE_NAME IS NOT NULL

ORDER BY TABLE_NAME;

SHOW TABLES;

SELECT

    TABLE_NAME,
    
    COLUMN_NAME,
    
    CONSTRAINT_NAME,
    
    REFERENCED_TABLE_NAME,
    
    REFERENCED_COLUMN_NAME
    
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE

WHERE TABLE_SCHEMA = DATABASE()

AND REFERENCED_TABLE_NAME IS NOT NULL

ORDER BY TABLE_NAME;

DESCRIBE team;

DESCRIBE team_member;

DESCRIBE registration;



UPDATE gym

SET `NAME` = 'SpreeFit Collective',

    City = 'Nairobi',
    
    Address = 'Westlands, Nairobi'
    
WHERE gym_id = 1;

UPDATE gym

SET `NAME` = 'Eastside Strength Studio',

    City = 'Mombasa',
    
    Address = 'Nyali, Mombasa'
    
WHERE gym_id = 2;

UPDATE gym

SET `NAME` = 'Kisumu Performance Centre',

    City = 'Kisumu',
    
    Address = 'Milimani, Kisumu'
    
WHERE gym_id = 3;

UPDATE gym

SET
    NAME = 'SmartGyms',
    
    City = 'Nairobi',
    
    Address = 'Nairobi, Kenya',
    
    Email = 'info@smartgyms.co.ke'
    
WHERE gym_id = 1;

UPDATE gym

SET

    NAME = 'InShape Fitness',
    
    City = 'Mombasa',
    
    Address = 'Meru Road, Behind Posta, Mombasa',
    
    Email = 'info@inshape.co.ke'
    
WHERE gym_id = 2;

UPDATE gym

SET

    NAME = 'AFROFIT Kisumu',
    
    City = 'Kisumu',
    
    Address = 'United Mall, Jomo Kenyatta Highway, Kisumu',
    
    Email = 'contact@afrofitkisusmu.co.ke' ,
    
WHERE gym_id = 3;


UPDATE gym

SET Email = 'afrofitkisumu@gmail.com'

WHERE gym_id = 3;


USE bigdata_gisma;

SHOW CREATE TABLE athlete;

INSERT INTO gym (Name, City, Address, Email)

VALUES

('PowerHouse Fitness', 'Nakuru', 'Kenyatta Avenue, Nakuru, Kenya', 'powerhousefitness@gmail.com'),

('Elite Fitness Club', 'Eldoret', 'Uganda Road, Eldoret, Kenya', 'elitefitnessclub@gmail.com'),

('BodyWorks Gym', 'Nairobi', 'Westlands, Nairobi, Kenya', 'bodyworksgym@gmail.com'),

('FitNation Gym', 'Thika', 'Kenyatta Highway, Thika, Kenya', 'fitnationgym@gmail.com'),

('Titan Fitness Centre', 'Nyeri', 'Kimathi Way, Nyeri, Kenya', 'titanfitnesscentre@gmail.com');

SELECT * FROM gym;


SELECT

    COLUMN_NAME,
    
    COLUMN_TYPE,
    
    IS_NULLABLE,
    
    COLUMN_DEFAULT
    
FROM INFORMATION_SCHEMA.COLUMNS

WHERE TABLE_SCHEMA = 'bigdata_gisma'

AND TABLE_NAME = 'athlete'

ORDER BY ORDINAL_POSITION;

SELECT gym_id, Name, City

FROM gym

ORDER BY gym_id;

USE bigdata_gisma;

INSERT INTO athlete

(gym_id, first_name, last_name, email,

 experience_level, fitness_category)
 
VALUES

-- SMARTGYMS (GYM 1)

(1, 'Brian', 'Kamau', 'brian.kamau01@gmail.com', 'advanced', 'strength'),
(1, 'Faith', 'Wanjiku', 'faith.wanjiku02@gmail.com', 'intermediate', 'HIIT'),
(1, 'Kevin', 'Otieno', 'kevin.otieno03@gmail.com', 'beginner', 'endurance'),
(1, 'Sharon', 'Achieng', 'sharon.achieng04@gmail.com', 'advanced', 'cross-training'),
(1, 'Daniel', 'Mwangi', 'daniel.mwangi05@gmail.com', 'intermediate', 'strength'),

-- INSHAPE FITNESS (GYM 2)

(2, 'Mary', 'Njeri', 'mary.njeri06@gmail.com', 'beginner', 'HIIT'),
(2, 'Samuel', 'Kiptoo', 'samuel.kiptoo07@gmail.com', 'advanced', 'endurance'),
(2, 'Esther', 'Wambui', 'esther.wambui08@gmail.com', 'intermediate', 'strength'),
(2, 'Collins', 'Omondi', 'collins.omondi09@gmail.com', 'beginner', 'cross-training'),
(2, 'Ann', 'Chebet', 'ann.chebet10@gmail.com', 'advanced', 'HIIT'),

-- AFROFIT (GYM 3)

(3, 'Peter', 'Kibet', 'peter.kibet11@gmail.com', 'intermediate', 'endurance'),
(3, 'Grace', 'Muthoni', 'grace.muthoni12@gmail.com', 'beginner', 'strength'),
(3, 'David', 'Maina', 'david.maina13@gmail.com', 'advanced', 'HIIT'),
(3, 'Lucy', 'Atieno', 'lucy.atieno14@gmail.com', 'intermediate', 'cross-training'),
(3, 'Joseph', 'Mutua', 'joseph.mutua15@gmail.com', 'beginner', 'endurance'),

-- POWERHOUSE FITNESS (GYM 4)

(4, 'Victor', 'Barasa', 'victor.barasa16@gmail.com', 'advanced', 'strength'),
(4, 'Mercy', 'Nyambura', 'mercy.nyambura17@gmail.com', 'intermediate', 'HIIT'),
(4, 'Dennis', 'Kariuki', 'dennis.kariuki18@gmail.com', 'beginner', 'endurance'),
(4, 'Cynthia', 'Wairimu', 'cynthia.wairimu19@gmail.com', 'advanced', 'cross-training'),
(4, 'George', 'Odhiambo', 'george.odhiambo20@gmail.com', 'intermediate', 'strength'),

-- ELITE FITNESS CLUB (GYM 5)

(5, 'Alice', 'Jepkosgei', 'alice.jepkosgei21@gmail.com', 'beginner', 'HIIT'),
(5, 'Mark', 'Karanja', 'mark.karanja22@gmail.com', 'advanced', 'strength'),
(5, 'Diana', 'Akinyi', 'diana.akinyi23@gmail.com', 'intermediate', 'endurance'),
(5, 'Felix', 'Musyoka', 'felix.musyoka24@gmail.com', 'beginner', 'cross-training'),
(5, 'Janet', 'Wambua', 'janet.wambua25@gmail.com', 'advanced', 'HIIT'),

-- BODYWORKS GYM (GYM 6)

(6, 'Eric', 'Njoroge', 'eric.njoroge26@gmail.com', 'intermediate', 'strength'),
(6, 'Beatrice', 'Adhiambo', 'beatrice.adhiambo27@gmail.com', 'beginner', 'endurance'),
(6, 'Alex', 'Muli', 'alex.muli28@gmail.com', 'advanced', 'cross-training'),
(6, 'Christine', 'Wanjala', 'christine.wanjala29@gmail.com', 'intermediate', 'HIIT'),
(6, 'Martin', 'Kipchoge', 'martin.kipchoge30@gmail.com', 'beginner', 'strength'),

-- FITNATION GYM (GYM 7)

(7, 'Naomi', 'Cherono', 'naomi.cherono31@gmail.com', 'advanced', 'endurance'),
(7, 'Patrick', 'Kimani', 'patrick.kimani32@gmail.com', 'intermediate', 'strength'),
(7, 'Rose', 'Moraa', 'rose.moraa33@gmail.com', 'beginner', 'HIIT'),
(7, 'Anthony', 'Owino', 'anthony.owino34@gmail.com', 'advanced', 'cross-training'),
(7, 'Susan', 'Njoki', 'susan.njoki35@gmail.com', 'intermediate', 'endurance'),

-- TITAN FITNESS CENTRE (GYM 8)

(8, 'Michael', 'Kiplagat', 'michael.kiplagat36@gmail.com', 'beginner', 'strength'),
(8, 'Irene', 'Wangari', 'irene.wangari37@gmail.com', 'advanced', 'HIIT'),
(8, 'Robert', 'Macharia', 'robert.macharia38@gmail.com', 'intermediate', 'cross-training'),
(8, 'Gloria', 'Chepngeno', 'gloria.chepngeno39@gmail.com', 'beginner', 'endurance'),
(8, 'Stephen', 'Mwende', 'stephen.mwende40@gmail.com', 'advanced', 'strength');

DESCRIBE workout;

SELECT * FROM workout;

INSERT INTO workout
(workout_name, workout_description, difficulty_level, duration_minutes)

VALUES
('Burpees', 'Full body exercise combining a squat, push up and jump.', 'Advanced', 10),

('Box Jumps', 'Explosive jumps onto a raised platform to improve power.', 'Intermediate', 8),

('Kettlebell Swings', 'Hip driven movement using a kettlebell to build strength.', 'Intermediate', 10),

('Mountain Climbers', 'Core exercise involving alternating knee drives.', 'Beginner', 5),

('Jump Squats', 'Squats followed by an explosive vertical jump.', 'Intermediate', 8),

('Battle Ropes', 'High intensity rope exercise for endurance and strength.', 'Advanced', 10),

('Push Ups', 'Upper body exercise targeting chest, shoulders and arms.', 'Beginner', 5),

('Wall Balls', 'Squat and throw a medicine ball towards a target.', 'Intermediate', 8),

('High Knees', 'Fast running movement performed while lifting knees.', 'Beginner', 5),

('Thrusters', 'Combination of a front squat and overhead press.', 'Advanced', 10),

('Lunges', 'Alternating leg movements to develop lower body strength.', 'Beginner', 6),

('Plank Hold', 'Core stability exercise maintaining a straight body position.', 'Beginner', 5),

('Jump Rope', 'Cardiovascular exercise using a skipping rope.', 'Intermediate', 8),

('Sprints', 'Short bursts of maximum running speed.', 'Advanced', 10),

('Russian Twists', 'Rotational abdominal exercise targeting the core.', 'Intermediate', 6);

SELECT * FROM workout;

INSERT INTO competition_workout

(event_id, workout_id, workout_order)

VALUES
(1, 1, 1),
(1, 2, 2),
(1, 3, 3),
(1, 4, 4),
(1, 5, 5),
(1, 6, 6),
(1, 7, 7),
(1, 8, 8),
(1, 9, 9),
(1, 10, 10),
(1, 11, 11),
(1, 12, 12),
(1, 13, 13),
(1, 14, 14),
(1, 15, 15);

SELECT * FROM competition_workout;

DESCRIBE judge;
SELECT * FROM judge;
SHOW COLUMNS FROM judge;

SELECT COLUMN_NAME

FROM INFORMATION_SCHEMA.COLUMNS

WHERE TABLE_SCHEMA = DATABASE()

AND TABLE_NAME = 'judge';

INSERT INTO judge

(first_name, last_name, email, phone, specialization, availability_status)

VALUES
('Peter', 'Kariuki', 'peter.kariuki01@gmail.com', '+254722345601', 'HIIT Training', 'available'),

('Mercy', 'Wanjiru', 'mercy.wanjiru02@gmail.com', '+254733456702', 'Strength Training', 'available'),

('David', 'Omondi', 'david.omondi03@gmail.com', '+254711567803', 'Endurance Training', 'available'),

('Grace', 'Chebet', 'grace.chebet04@gmail.com', '+254722678904', 'Functional Fitness', 'available'),

('Brian', 'Mwangi', 'brian.mwangi05@gmail.com', '+254733789015', 'Weightlifting', 'available'),

('Faith', 'Achieng', 'faith.achieng06@gmail.com', '+254711890126', 'HIIT Training', 'available'),

('Joseph', 'Mutua', 'joseph.mutua07@gmail.com', '+254722901237', 'Cardio Fitness', 'available'),

('Lucy', 'Njeri', 'lucy.njeri08@gmail.com', '+254733012348', 'Strength Training', 'available'),

('Samuel', 'Kiptoo', 'samuel.kiptoo09@gmail.com', '+254711123459', 'Cross Training', 'available'),

('Ann', 'Wambui', 'ann.wambui10@gmail.com', '+254722234560', 'Functional Fitness', 'available');

SELECT * FROM judge;

DESCRIBE judge_assignment;

SELECT * FROM judge_assignment;

SELECT COLUMN_NAME

FROM INFORMATION_SCHEMA.COLUMNS

WHERE TABLE_SCHEMA = DATABASE()

AND TABLE_NAME = 'judge_assignment';

INSERT INTO judge_assignment

(judge_id, competition_workout_id, assignment_date, assignment_status)

VALUES
(1, 1, '2026-12-13', 'assigned'),
(2, 2, '2026-12-13', 'assigned'),
(3, 3, '2026-12-13', 'assigned'),
(4, 4, '2026-12-13', 'assigned'),
(5, 5, '2026-12-13', 'assigned'),
(6, 6, '2026-12-13', 'assigned'),
(7, 7, '2026-12-13', 'assigned'),
(8, 8, '2026-12-13', 'assigned'),
(9, 9, '2026-12-13', 'assigned'),
(10, 10, '2026-12-13', 'assigned'),
(1, 11, '2026-12-13', 'assigned'),
(2, 12, '2026-12-13', 'assigned'),
(3, 13, '2026-12-13', 'assigned'),
(4, 14, '2026-12-13', 'assigned'),
(5, 15, '2026-12-13', 'assigned');

SELECT * FROM judge_assignment;


INSERT INTO registration

(event_id, athlete_id, registration_date,

 registration_type, registration_status)

SELECT

    1,
    athlete_id,
    '2026-12-13',
    'individual',
    'confirmed'
    
FROM athlete;

SELECT

    COUNT(*) AS total_registrations
    
FROM registration;

INSERT INTO team

(event_id, team_name, team_status)

VALUES
(1, 'Nairobi Power Squad', 'ready'),
(1, 'Coastal Warriors', 'ready'),
(1, 'Kisumu Titans', 'ready'),
(1, 'Nakuru Strength Crew', 'ready'),
(1, 'Eldoret Champions', 'ready'),
(1, 'Nairobi Fitness Rebels', 'forming'),
(1, 'Thika Thunder', 'forming'),
(1, 'Nyeri Elite Squad', 'active');

ALTER TABLE team

CHANGE team_stutus team_status VARCHAR(30);

SHOW COLUMNS FROM team;

SELECT * FROM team;

SELECT COLUMN_NAME

FROM INFORMATION_SCHEMA.COLUMNS

WHERE TABLE_SCHEMA = DATABASE()

AND TABLE_NAME = 'team_member';

SELECT

    registration_id,
    
    athlete_id,
    
    event_id
    
FROM registration

ORDER BY registration_id;

INSERT INTO team_member

(team_id, registration_id, date_assigned)

VALUES
-- Team 1: Nairobi Power Squad
(1, 1, '2026-12-13'),
(1, 2, '2026-12-13'),
(1, 3, '2026-12-13'),
(1, 4, '2026-12-13'),
(1, 5, '2026-12-13'),

-- Team 2: Coastal Warriors
(2, 6, '2026-12-13'),
(2, 7, '2026-12-13'),
(2, 8, '2026-12-13'),
(2, 9, '2026-12-13'),
(2, 10, '2026-12-13'),

-- Team 3: Kisumu Titans
(3, 11, '2026-12-13'),
(3, 12, '2026-12-13'),
(3, 13, '2026-12-13'),
(3, 14, '2026-12-13'),
(3, 15, '2026-12-13'),

-- Team 4: Nakuru Strength Crew
(4, 16, '2026-12-13'),
(4, 17, '2026-12-13'),
(4, 18, '2026-12-13'),
(4, 19, '2026-12-13'),
(4, 20, '2026-12-13'),

-- Team 5: Eldoret Champions
(5, 21, '2026-12-13'),
(5, 22, '2026-12-13'),
(5, 23, '2026-12-13'),
(5, 24, '2026-12-13'),
(5, 25, '2026-12-13'),

-- Team 6: Nairobi Fitness Rebels
(6, 26, '2026-12-13'),
(6, 27, '2026-12-13'),
(6, 28, '2026-12-13'),
(6, 29, '2026-12-13'),
(6, 30, '2026-12-13'),

-- Team 7: Thika Thunder
(7, 31, '2026-12-13'),
(7, 32, '2026-12-13'),
(7, 33, '2026-12-13'),
(7, 34, '2026-12-13'),
(7, 35, '2026-12-13'),

-- Team 8: Nyeri Elite Squad
(8, 36, '2026-12-13'),
(8, 37, '2026-12-13'),
(8, 38, '2026-12-13'),
(8, 39, '2026-12-13'),
(8, 40, '2026-12-13');

SELECT * FROM team_member;

SELECT

    team.team_name,
    
    COUNT(team_member.team_member_id) AS total_members
    
FROM team

JOIN team_member

ON team.team_id = team_member.team_id

GROUP BY team.team_id, team.team_name

ORDER BY team.team_id;

UPDATE team

SET team_status = 'ready'

WHERE team_id IN (6, 7);

SELECT * FROM team;

DESCRIBE result;

SELECT COLUMN_NAME, COLUMN_TYPE

FROM INFORMATION_SCHEMA.COLUMNS

WHERE TABLE_SCHEMA = 'bigdata_gisma'

AND TABLE_NAME = 'result'

ORDER BY ORDINAL_POSITION;

INSERT INTO result
(
    competition_workout_id,
    
    team_id,
    
    judge_id,
    
    score,
    
    position,
    
    remarks,
    
    result_date
)
SELECT
    competition_workout_id,
    
    team_id,
    
    judge_id,
    
    score,
    
    position,

    CASE
        WHEN position = 1 THEN 'Excellent performance'
        
        WHEN position = 2 THEN 'Very strong performance'
        
        WHEN position = 3 THEN 'Good technique and teamwork'
        
        WHEN position <= 5 THEN 'Good overall performance'
        
        ELSE 'Needs improvement in speed and endurance'
    END,

    '2026-12-13'

FROM
(
    SELECT
        competition_workout_id,
        
        team_id,
        
        judge_id,
        
        score,

        ROW_NUMBER() OVER (
        
            PARTITION BY competition_workout_id
            
            ORDER BY score DESC
            
        ) AS position

    FROM
    (
        SELECT
        
            cw.competition_workout_id,
            
            t.team_id,

            MOD(cw.competition_workout_id + t.team_id - 2, 10) + 1
            
            AS judge_id,

            ROUND(
            
                70 + MOD(
                
                    t.team_id * 17 +
                    
                    cw.competition_workout_id * 11,
                    
                    2500
                    
                ) / 100,
                
                2
                
            ) AS score

        FROM competition_workout cw

        CROSS JOIN team t

        WHERE cw.event_id = 1

    ) AS competition_scores

) AS ranked_results;

SELECT * FROM result;

SELECT COUNT(*) AS total_results

FROM result;

SELECT

    competition_workout_id,
    
    team_id,
    
    score,
    
    position,
    
    judge_id
    
FROM result

ORDER BY competition_workout_id, position;

DESCRIBE notification;

INSERT INTO notification

(athlete_id, notification_type, message, notification_status)

SELECT

    athlete_id,
    
    'Competition Update',
    'Your HIIT Inter-Gym Competition registration is confirmed. Please prepare for the upcoming event at Smart Gyms. CANT WAIT TO SEE YOU THERE!',
    'sent'
    
FROM athlete;

SELECT * FROM notification;

SELECT COUNT(*) AS total_notifications

FROM notification;

SELECT * FROM notification

ORDER BY athlete_id, notification_id;

DELETE n1

FROM notification n1

JOIN notification n2

    ON n1.athlete_id = n2.athlete_id
    
    AND n1.notification_type = n2.notification_type
    
    AND n1.message = n2.message
    
    AND n1.notification_status = n2.notification_status
    
WHERE n1.notification_id > n2.notification_id;

SELECT COUNT(*) AS total_notifications

FROM notification;

SELECT

    'athlete_without_gym' AS check_name,
    
    COUNT(*) AS problem_records
    
FROM athlete a

LEFT JOIN gym g ON a.gym_id = g.gym_id

WHERE a.gym_id IS NOT NULL

AND g.gym_id IS NULL

UNION ALL

SELECT

    'registration_without_athlete',
    
    COUNT(*)
    
FROM registration r

LEFT JOIN athlete a ON r.athlete_id = a.athlete_id

WHERE a.athlete_id IS NULL

UNION ALL

SELECT

    'registration_without_event',
    
    COUNT(*)
    
FROM registration r

LEFT JOIN event e ON r.event_id = e.event_id

WHERE e.event_id IS NULL

UNION ALL

SELECT

    'team_without_event',
    
    COUNT(*)
    
FROM team t

LEFT JOIN event e ON t.event_id = e.event_id

WHERE e.event_id IS NULL;

SELECT * FROM notification;


SELECT * FROM athlete;

use bigdata_gisma;

SELECT gym_id, COUNT(*) AS total_athletes

FROM athlete

GROUP BY gym_id

ORDER BY gym_id;

SELECT COUNT(*) AS total_athletes

FROM athlete;

SHOW DATABASES;
USE bigdata_gisma;

SELECT

    event.event_name,
    
    venue.venue_name,
    
    venue.city
    
FROM event

JOIN venue

ON event.venue_id = venue.venue_id;

DESCRIBE venue;

SELECT * FROM gym;

INSERT INTO venue

(venue_name, city, address, capacity)

SELECT

    NAME,
    
    City,
    
    Address,
    
    500
    
FROM gym

WHERE gym_id = 1;

SELECT * FROM venue

WHERE venue_name = 'SmartGyms';

SELECT * FROM organizer;

INSERT INTO event
(organizer_id, venue_id, event_name, event_date,
 start_time, end_time, description, event_status)

VALUES
(1, 21, 'HIIT Inter-Gym Competition',
 '2026-12-20',
 '08:00:00',
 '17:00:00',
 'An inter-gym fitness competition bringing together athletes from eight Kenyan gyms to compete in different HIIT workouts.',
 'Scheduled');
 
 SELECT * FROM event;
 
 SELECT
    athlete.first_name,
    athlete.last_name,
    gym.NAME AS gym_name,
    gym.City
FROM athlete
JOIN gym
ON athlete.gym_id = gym.gym_id;

SELECT
    gym.NAME AS gym_name,
    COUNT(athlete.athlete_id) AS total_athletes
FROM gym
JOIN athlete
ON gym.gym_id = athlete.gym_id
GROUP BY gym.gym_id, gym.NAME
ORDER BY total_athletes DESC;

SELECT
    venue_name,
    city,
    capacity
FROM venue
ORDER BY capacity DESC;

SELECT
    venue_name,
    city,
    capacity
FROM venue
WHERE capacity > 3000
ORDER BY capacity DESC;

SELECT
    AVG(capacity) AS average_venue_capacity
FROM venue;

SELECT
    venue_name,
    city,
    MAX(capacity) AS highest_capacity
FROM venue
GROUP BY venue_name, city
ORDER BY highest_capacity DESC
LIMIT 1;














