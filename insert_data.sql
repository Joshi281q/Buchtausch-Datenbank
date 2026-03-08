--Stammdaten:
INSERT INTO public."role" (role_id,role_name) VALUES
	 (1,'USER'),
	 (2,'ADMIN'),
	 (3,'MODERATOR'),
	 (4,'SUPPORT'),
	 (5,'AUDITOR'),
	 (6,'GUEST'),
	 (7,'LIBRARIAN'),
	 (8,'STAFF'),
	 (9,'POWERUSER'),
	 (10,'BANNED_ROLE');

INSERT INTO public.author (author_id,"name") VALUES
	 (1,'Frank Herbert'),
	 (2,'J. K. Rowling'),
	 (3,'George Orwell'),
	 (4,'J. R. R. Tolkien'),
	 (5,'Douglas Adams'),
	 (6,'Agatha Christie'),
	 (7,'Stephen King'),
	 (8,'Haruki Murakami'),
	 (9,'Jane Austen'),
	 (10,'Dan Brown');

INSERT INTO public.publisher (publisher_id,"name") VALUES
	 (1,'Penguin Random House'),
	 (2,'HarperCollins'),
	 (3,'Bloomsbury'),
	 (4,'Suhrkamp'),
	 (5,'dtv'),
	 (6,'Rowohlt'),
	 (7,'O''Reilly'),
	 (8,'Klett-Cotta'),
	 (9,'Fischer'),
	 (10,'Heyne');

INSERT INTO public.genre (genre_id,"name") VALUES
	 (1,'Sci-Fi'),
	 (2,'Fantasy'),
	 (3,'Dystopie'),
	 (4,'Krimi'),
	 (5,'Horror'),
	 (6,'Romantik'),
	 (7,'Sachbuch'),
	 (8,'Thriller'),
	 (9,'Klassiker'),
	 (10,'Humor');

INSERT INTO public.condition_category (condition_id,"label") VALUES
	 (1,'neu'),
	 (2,'sehr gut'),
	 (3,'gut'),
	 (4,'gebraucht'),
	 (5,'stark gebraucht'),
	 (6,'markiert'),
	 (7,'mit Notizen'),
	 (8,'leichte Schäden'),
	 (9,'starke Schäden'),
	 (10,'antik');

INSERT INTO public."location" (location_id,address_text,lat,lon,postal_code) VALUES
	 (2,'Münster, Prinzipalmarkt',51.962500,7.625600,'48143'),
	 (3,'Münster, Gievenbeck',51.960000,7.580000,'48161'),
	 (4,'Münster, Hiltrup',51.915000,7.650000,'48165'),
	 (5,'Münster, Kinderhaus',51.995000,7.600000,'48159'),
	 (6,'Münster, Wolbeck',51.936000,7.742000,'48167'),
	 (7,'Münster, Hafen',51.948000,7.633000,'48155'),
	 (8,'Münster, Aasee',51.952000,7.614000,'48151'),
	 (9,'Münster, Coerde',52.005000,7.620000,'48157'),
	 (10,'Münster, Roxel',51.950000,7.520000,'48161'),
	 (1,'Münster, Bahnhof',51.956300,7.635100,'48143');

INSERT INTO public.user_account (user_id,"name",email,address_text,status,created_at) VALUES
	 (1,'Joshua Welslau','j.welslau@example.com','Münster','active','2026-02-13 13:54:27.353628'),
	 (2,'Lena Becker','l.becker@example.com','Münster','active','2026-02-13 13:54:27.353628'),
	 (3,'Tim Schneider','t.schneider@example.com','Münster','active','2026-02-13 13:54:27.353628'),
	 (4,'Mara Krüger','m.krueger@example.com','Münster','active','2026-02-13 13:54:27.353628'),
	 (5,'Noah Fischer','n.fischer@example.com','Münster','active','2026-02-13 13:54:27.353628'),
	 (6,'Sina Wolf','s.wolf@example.com','Münster','active','2026-02-13 13:54:27.353628'),
	 (7,'Jan Peters','j.peters@example.com','Münster','active','2026-02-13 13:54:27.353628'),
	 (8,'Clara Neumann','c.neumann@example.com','Münster','active','2026-02-13 13:54:27.353628'),
	 (9,'Oskar Braun','o.braun@example.com','Münster','blocked','2026-02-13 13:54:27.353628'),
	 (10,'Leonie Hartmann','l.hartmann@example.com','Münster','active','2026-02-13 13:54:27.353628');

--Bücher:
INSERT INTO public.book (book_id,title,isbn,publication_year,"language",author_id,publisher_id) VALUES
	 (1,'Dune','9780441172719',1965,'DE',1,1),
	 (2,'Harry Potter und der Stein der Weisen','9783551354013',1997,'DE',2,3),
	 (3,'1984','9780451524935',1949,'DE',3,1),
	 (4,'Der Herr der Ringe','9783608939811',1954,'DE',4,8),
	 (5,'Per Anhalter durch die Galaxis','9783453146976',1979,'DE',5,10),
	 (6,'Mord im Orient-Express','9783596900024',1934,'DE',6,5),
	 (7,'Es','9783453435773',1986,'DE',7,10),
	 (8,'Kafka am Strand','9783832160608',2002,'DE',8,4),
	 (9,'Stolz und Vorurteil','9783150000069',1813,'DE',9,9),
	 (10,'Sakrileg','9783404148661',2003,'DE',10,2);

--Exemplare:
INSERT INTO public.book_copy (copy_id,book_id,owner_user_id,condition_id,max_loan_days,description,shipping_possible,is_active) VALUES
	 (1,1,1,2,21,'Hardcover, sehr guter Zustand',true,true),
	 (2,2,2,3,14,'Taschenbuch, leichte Gebrauchsspuren',true,true),
	 (3,3,3,4,21,'Ein paar Eselsohren',false,true),
	 (4,4,4,3,28,'3 Bände, sauber',false,true),
	 (5,5,5,2,14,'Kultklassiker, top',true,true),
	 (6,6,6,4,14,'Gebraucht, aber okay',true,true),
	 (7,7,7,5,14,'Stark gebraucht, aber lesbar',false,true),
	 (8,8,8,3,21,'Guter Zustand',true,true),
	 (9,9,9,6,14,'Markierungen vorhanden',true,false),
	 (10,10,10,2,21,'Wie neu',true,true);

--Zuordnung:
INSERT INTO public.book_genre (book_id,genre_id) VALUES
	 (1,1),
	 (2,2),
	 (3,3),
	 (4,2),
	 (5,10),
	 (6,4),
	 (7,5),
	 (8,9),
	 (9,6),
	 (10,8);

INSERT INTO public.user_role (user_id,role_id) VALUES
	 (1,1),
	 (1,2),
	 (2,1),
	 (3,1),
	 (4,1),
	 (5,1),
	 (6,1),
	 (7,1),
	 (8,1),
	 (9,1);

INSERT INTO public.user_role (user_id,role_id) VALUES
	 (9,10),
	 (10,1);

--Verfügbarkeit:
INSERT INTO public.availability_slot (slot_id,copy_id,location_id,start_datetime,end_datetime) VALUES
	 (1,1,1,'2026-02-24 16:51:13.36948','2026-02-24 18:51:13.36948'),
	 (2,2,2,'2026-02-25 16:51:13.36948','2026-02-25 17:51:13.36948'),
	 (3,3,3,'2026-02-26 16:51:13.36948','2026-02-26 18:51:13.36948'),
	 (4,4,4,'2026-02-27 16:51:13.36948','2026-02-27 18:51:13.36948'),
	 (5,5,5,'2026-02-28 16:51:13.36948','2026-02-28 17:51:13.36948'),
	 (6,6,6,'2026-03-01 16:51:13.36948','2026-03-01 18:51:13.36948'),
	 (7,7,7,'2026-03-02 16:51:13.36948','2026-03-02 17:51:13.36948'),
	 (8,8,8,'2026-03-03 16:51:13.36948','2026-03-03 18:51:13.36948'),
	 (9,10,9,'2026-03-04 16:51:13.36948','2026-03-04 17:51:13.36948'),
	 (10,1,10,'2026-03-05 16:51:13.36948','2026-03-05 18:51:13.36948');

--Ausleihen:
INSERT INTO public.loan (loan_id,borrower_user_id,copy_id,slot_id,start_date,due_date,return_date,status) VALUES
	 (1,2,1,1,'2026-02-14','2026-02-21','2026-02-20','completed'),
	 (2,3,2,2,'2026-02-16','2026-03-02',NULL,'active'),
	 (3,4,3,3,'2026-02-04','2026-02-14','2026-02-15','completed'),
	 (4,5,4,4,'2026-02-22','2026-03-22',NULL,'active'),
	 (5,6,5,5,'2026-02-23','2026-03-09',NULL,'requested'),
	 (6,7,6,6,'2026-02-09','2026-02-23','2026-02-23','completed'),
	 (7,8,7,7,'2026-02-19','2026-03-05',NULL,'active'),
	 (8,10,8,8,'2026-02-12','2026-02-22','2026-02-22','completed'),
	 (9,1,10,9,'2026-02-21','2026-03-14',NULL,'active'),
	 (10,2,5,NULL,'2026-02-20','2026-03-06',NULL,'requested');

--Bewertung:
INSERT INTO public.review (review_id,user_id,book_id,rating,"comment",created_at,visibility) VALUES
	 (1,2,1,5,'Meisterwerk. Sand überall.','2026-02-04 09:25:28.512546','visible'),
	 (2,3,2,4,'Kindheitserinnerung pur.','2026-02-06 09:25:28.512546','visible'),
	 (3,4,3,5,'Düster, aber wichtig.','2026-02-08 09:25:28.512546','visible'),
	 (4,5,4,5,'Episch. Mehr geht nicht.','2026-02-10 09:25:28.512546','visible'),
	 (5,6,5,5,'Sehr lustig, sehr britisch.','2026-02-12 09:25:28.512546','visible'),
	 (6,7,6,4,'Klassiker, spannend.','2026-02-14 09:25:28.512546','visible'),
	 (7,8,7,3,'War mir zu heftig.','2026-02-15 09:25:28.512546','visible'),
	 (8,10,8,4,'Seltsam, aber gut.','2026-02-17 09:25:28.512546','visible'),
	 (9,1,9,5,'Zeitlos.','2026-02-19 09:25:28.512546','visible'),
	 (10,2,10,4,'Unterhaltsam.','2026-02-21 09:25:28.512546','hidden');


