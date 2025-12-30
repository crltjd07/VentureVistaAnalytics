--creating table for valid id
CREATE TABLE Valid_ID (
	validID_id INT PRIMARY KEY,
	id_type VARCHAR(150) NOT NULL,
	id_number VARCHAR(150) NOT NULL
);

--creating table for user profile background
CREATE TABLE User_Background (
	user_id INT PRIMARY KEY,
	validID_id INT NOT NULL,
	given_name VARCHAR(150) NOT NULL,
	middle_name VARCHAR(150) NOT NULL,
	last_name VARCHAR(150) NOT NULL,
	email VARCHAR(150) NOT NULL,
	country_of_birth VARCHAR(150) NOT NULL,
	date_of_birth DATE NOT NULL,
	residential_address VARCHAR(150) NOT NULL,
	FOREIGN KEY(validID_id) REFERENCES Valid_Id(validID_id)
);

--creating table for user registration
CREATE TABLE User_Registration (
	registration_id INT PRIMARY KEY,
	user_id INT NOT NULL,
	username VARCHAR(10) NOT NULL,
	user_password VARCHAR(50) NOT NULL,
	signup_timestamp TIMESTAMP NOT NULL,
    FOREIGN KEY(user_id) REFERENCES User_Background(user_id)
);

CREATE TABLE Questionnaire (
    questionnaire_id INT PRIMARY KEY,
    title VARCHAR(150) NOT NULL
);

CREATE TABLE Question (
    question_id INT PRIMARY KEY,
    questionnaire_id INT NOT NULL,
    question_text VARCHAR(150) NOT NULL,
    FOREIGN KEY(questionnaire_id) REFERENCES Questionnaire(questionnaire_id)
);

CREATE TABLE Answer (
    answer_id INT PRIMARY KEY,
    question_id INT NOT NULL,
    answer_text VARCHAR(150) NOT NULL,
    FOREIGN KEY(question_id) REFERENCES Questionnaire(questionnaire_id)
);

CREATE TABLE User_Response (
    response_id INT PRIMARY KEY,
    user_id INT NOT NULL,
    questionnaire_id INT NOT NULL,
    question_id INT NOT NULL,
    answer_id INT NOT NULL,
    FOREIGN KEY(user_id) REFERENCES User_Background(user_id),
    FOREIGN KEY(questionnaire_id) REFERENCES Questionnaire(questionnaire_id),
    FOREIGN KEY(question_id) REFERENCES Questionnaire(questionnaire_id),
    FOREIGN KEY(answer_id) REFERENCES Answer(answer_id)
);