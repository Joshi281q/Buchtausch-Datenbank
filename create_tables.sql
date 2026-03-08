CREATE TABLE author (
	author_id INT NOT NULL,
	name VARCHAR(200) NOT NULL,
	CONSTRAINT author_pkey PRIMARY KEY (author_id)
);

CREATE TABLE condition_category (
	condition_id INT NOT NULL,
	label VARCHAR(50) NOT NULL,
	CONSTRAINT condition_category_label_key UNIQUE (label),
	CONSTRAINT condition_category_pkey PRIMARY KEY (condition_id)
);

CREATE TABLE genre (
	genre_id INT NOT NULL,
	name VARCHAR(100) NOT NULL,
	CONSTRAINT genre_name_key UNIQUE (name),
	CONSTRAINT genre_pkey PRIMARY KEY (genre_id)
);

CREATE TABLE location (
	location_id INT NOT NULL,
	address_text VARCHAR(255) NOT NULL,
	lat DECIMAL(9, 6) NULL,
	lon DECIMAL(9, 6) NULL,
	postal_code VARCHAR(10) NULL,
	CONSTRAINT location_pkey PRIMARY KEY (location_id)
);

CREATE TABLE publisher (
	publisher_id INT NOT NULL,
	name VARCHAR(200) NOT NULL,
	CONSTRAINT publisher_pkey PRIMARY KEY (publisher_id)
);

CREATE TABLE role (
	role_id INT NOT NULL,
	role_name VARCHAR(50) NOT NULL,
	CONSTRAINT role_pkey PRIMARY KEY (role_id),
	CONSTRAINT role_role_name_key UNIQUE (role_name)
);

CREATE TABLE user_account (
	user_id INT NOT NULL,
	name VARCHAR(200) NOT NULL,
	email VARCHAR(200) NOT NULL,
	address_text VARCHAR(255) NOT NULL,
	status VARCHAR(20) NOT NULL,
	created_at TIMESTAMP NOT NULL,
	CONSTRAINT user_account_email_key UNIQUE (email),
	CONSTRAINT user_account_pkey PRIMARY KEY (user_id)
);

CREATE TABLE book (
	book_id INT NOT NULL,
	title VARCHAR(255) NOT NULL,
	isbn VARCHAR(50) NULL,
	publication_year INT NULL,
	language VARCHAR(50) NOT NULL,
	author_id INT NOT NULL,
	publisher_id INT NOT NULL,
	CONSTRAINT book_pkey PRIMARY KEY (book_id),
	CONSTRAINT fk_book_author FOREIGN KEY (author_id) REFERENCES author(author_id),
	CONSTRAINT fk_book_publisher FOREIGN KEY (publisher_id) REFERENCES publisher(publisher_id)
);

CREATE TABLE book_copy (
	copy_id INT NOT NULL,
	book_id INT NOT NULL,
	owner_user_id INT NOT NULL,
	condition_id INT NOT NULL,
	max_loan_days INT NOT NULL,
	description TEXT NULL,
	shipping_possible BOOLEAN NOT NULL,
	is_active BOOLEAN NOT NULL,
	CONSTRAINT book_copy_pkey PRIMARY KEY (copy_id),
	CONSTRAINT fk_copy_book FOREIGN KEY (book_id) REFERENCES book(book_id),
	CONSTRAINT fk_copy_condition FOREIGN KEY (condition_id) REFERENCES condition_category(condition_id),
	CONSTRAINT fk_copy_owner FOREIGN KEY (owner_user_id) REFERENCES user_account(user_id)
);

CREATE TABLE book_genre (
	book_id INT NOT NULL,
	genre_id INT NOT NULL,
	CONSTRAINT book_genre_pkey PRIMARY KEY (book_id, genre_id),
	CONSTRAINT fk_bg_book FOREIGN KEY (book_id) REFERENCES book(book_id),
	CONSTRAINT fk_bg_genre FOREIGN KEY (genre_id) REFERENCES genre(genre_id)
);

CREATE TABLE review (
	review_id INT NOT NULL,
	user_id INT NOT NULL,
	book_id INT NOT NULL,
	rating INT NOT NULL,
	comment TEXT NULL,
	created_at TIMESTAMP NOT NULL,
	visibility VARCHAR(20) NOT NULL,
	CONSTRAINT review_pkey PRIMARY KEY (review_id),
	CONSTRAINT fk_review_book FOREIGN KEY (book_id) REFERENCES book(book_id),
	CONSTRAINT fk_review_user FOREIGN KEY (user_id) REFERENCES user_account(user_id)
);

CREATE TABLE user_role (
	user_id INT NOT NULL,
	role_id INT NOT NULL,
	CONSTRAINT user_role_pkey PRIMARY KEY (user_id, role_id),
	CONSTRAINT fk_ur_role FOREIGN KEY (role_id) REFERENCES role(role_id),
	CONSTRAINT fk_ur_user FOREIGN KEY (user_id) REFERENCES user_account(user_id)
);

CREATE TABLE availability_slot (
	slot_id INT NOT NULL,
	copy_id INT NOT NULL,
	location_id INT NOT NULL,
	start_datetime TIMESTAMP NOT NULL,
	end_datetime TIMESTAMP NOT NULL,
	CONSTRAINT availability_slot_pkey PRIMARY KEY (slot_id),
	CONSTRAINT fk_slot_copy FOREIGN KEY (copy_id) REFERENCES book_copy(copy_id),
	CONSTRAINT fk_slot_location FOREIGN KEY (location_id) REFERENCES location(location_id)
);

CREATE TABLE loan (
	loan_id INT NOT NULL,
	borrower_user_id INT NOT NULL,
	copy_id INT NOT NULL,
	slot_id INT NULL,
	start_date DATE NOT NULL,
	due_date DATE NOT NULL,
	return_date DATE NULL,
	status VARCHAR(20) NOT NULL,
	CONSTRAINT loan_pkey PRIMARY KEY (loan_id),
	CONSTRAINT fk_loan_borrower FOREIGN KEY (borrower_user_id) REFERENCES user_account(user_id),
	CONSTRAINT fk_loan_copy FOREIGN KEY (copy_id) REFERENCES book_copy(copy_id),
	CONSTRAINT fk_loan_slot FOREIGN KEY (slot_id) REFERENCES availability_slot(slot_id)
);