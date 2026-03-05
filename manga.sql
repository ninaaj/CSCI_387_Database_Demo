DROP TABLE IF EXISTS manga_genres, manga, genre;

CREATE TABLE manga (
    mangaID int  NOT NULL PRIMARY KEY,
    title varchar(40)  NOT NULL,
    author varchar(40)  NOT NULL,
    year int  NULL
);

CREATE TABLE genre (
    genreID int  NOT NULL PRIMARY KEY,
    genreDesc varchar(20)  NOT NULL
);

CREATE TABLE manga_genres (
    mangaID int  NOT NULL,
    genreID int  NOT NULL,
    PRIMARY KEY (mangaID,genreID),
    FOREIGN KEY (mangaID) REFERENCES manga(mangaID) ON DELETE CASCADE,
    FOREIGN KEY (genreID) REFERENCES genre(genreID) ON DELETE CASCADE
);

INSERT INTO manga (mangaID, title, author, year) VALUES (1, 'Monster', 'Naoki Urasawa', 1994);
INSERT INTO manga (mangaID, title, author, year) VALUES (2, 'Death Note', 'Tsugumi Ohba', 2003);
INSERT INTO manga (mangaID, title, author, year) VALUES (3, 'Naruto', 'Masashi Kishimoto', 1997);
INSERT INTO manga (mangaID, title, author, year) VALUES (4, 'Bleach', 'Tite Kubo', 2001);
INSERT INTO manga (mangaID, title, author, year) VALUES (5, 'Chainsaw Man', 'Tatsuki Fujimoto', 2018);
INSERT INTO manga (mangaID, title, author, year) VALUES (6, 'One-Punch Man', 'One', 2009);
INSERT INTO manga (mangaID, title, author, year) VALUES (7, 'My Hero Academia', 'Kohei Horikoshi', 2014);
INSERT INTO manga (mangaID, title, author, year) VALUES (8, 'Demon Slayer', 'Koyoharu Gotouge', 2016);
INSERT INTO manga (mangaID, title, author, year) VALUES (9, 'Attack on Titan', 'Hajime Isayama', 2009);
INSERT INTO manga (mangaID, title, author, year) VALUES (10, 'Ouran High School Host Club', 'Bisco Hatori', 2002);
INSERT INTO manga (mangaID, title, author, year) VALUES (11, 'One Piece', 'Eiichiro Oda', 1997);
INSERT INTO manga (mangaID, title, author, year) VALUES (12, 'Vampire Knight', 'Matsuri Hino', 2004);
INSERT INTO manga (mangaID, title, author, year) VALUES (13, 'Blue Exorcist', 'Kazue Kato', 2009);
INSERT INTO manga (mangaID, title, author, year) VALUES (14, 'Fairy Tail', 'Hiro Mashima', 2006);
INSERT INTO manga (mangaID, title, author, year) VALUES (15, 'Rosario + Vampire', 'Akihisa Ikeda', 2004);
INSERT INTO manga (mangaID, title, author, year) VALUES (16, 'Kaguya-sama: Love Is War', 'Aka Akasaka', 2015);
INSERT INTO manga (mangaID, title, author, year) VALUES (17, 'NANA', 'Ai Yazawa', 2000);
INSERT INTO manga (mangaID, title, author, year) VALUES (18, 'Erased', 'Kei Sanbe', 2012);
INSERT INTO manga (mangaID, title, author, year) VALUES (19, 'A Sign of Affection', 'Suu Morishita', 2019);
INSERT INTO manga (mangaID, title, author, year) VALUES (20, 'My Love Story with Yamada-kun at Lv999', 'Mashiro', 2019);
INSERT INTO manga (mangaID, title, author, year) VALUES (21, 'xxxHolic', 'CLAMP', 2003);
INSERT INTO manga (mangaID, title, author, year) VALUES (22, 'Deadman Wonderland', 'Jinsei Kataoka & Kazuma Kondou', 2007);
INSERT INTO manga (mangaID, title, author, year) VALUES (23, 'Sailor Moon', 'Naoko Takeuchi', 1991);
INSERT INTO manga (mangaID, title, author, year) VALUES (24, 'Fullmetal Alchemist', 'Hiromu Arakawa', 2001);
INSERT INTO manga (mangaID, title, author, year) VALUES (25, 'Your Lie in April', 'Naoshi Arakawa', 2011);
INSERT INTO manga (mangaID, title, author, year) VALUES (26, 'The Disastrous Life of Saiki K.', 'Shuichi Aso', 2012);
INSERT INTO manga (mangaID, title, author, year) VALUES (27, 'The Way of the Househusband', 'Kousuke Oono', 2018);
INSERT INTO manga (mangaID, title, author, year) VALUES (28, 'Dengeki Daisy', 'Kyousuke Motomi', 2007);
INSERT INTO manga (mangaID, title, author, year) VALUES (29, 'Kodomo no Omocha', 'Miho Obana', 1994);
INSERT INTO manga (mangaID, title, author, year) VALUES (30, 'Marmalade Boy', 'Wataru Yoshizumi', 1994);
INSERT INTO manga (mangaID, title, author, year) VALUES (31, 'Cardcaptor Sakura', 'CLAMP', 1996);
INSERT INTO manga (mangaID, title, author, year) VALUES (32, 'Tsubasa: Reservoir Chronicle', 'CLAMP', 2003);
INSERT INTO manga (mangaID, title, author, year) VALUES (33, 'Chobits', 'CLAMP', 2000);
INSERT INTO manga (mangaID, title, author, year) VALUES (34, 'Boys Over Flowers', 'Yoko Kamio', 1992);
INSERT INTO manga (mangaID, title, author, year) VALUES (35, 'Inuyasha', 'Rumiko Takahashi', 1996);
INSERT INTO manga (mangaID, title, author, year) VALUES (36, 'Shaman King', 'Hiroyuki Takei', 1998);
INSERT INTO manga (mangaID, title, author, year) VALUES (37, 'Tokyo Mew Mew', 'Mia Ikumi & Reiko Yoshida', 2000);
INSERT INTO manga (mangaID, title, author, year) VALUES (38, 'Soul Eater', 'Atsushi Ohkubo', 2004);
INSERT INTO manga (mangaID, title, author, year) VALUES (39, 'Jujutsu Kaisen', 'Gege Akutami', 2018);
INSERT INTO manga (mangaID, title, author, year) VALUES (40, 'Fruits Basket', 'Natsuki Takaya', 1998);

INSERT INTO genre (genreID, genreDesc) VALUES(1, 'Psychological');
INSERT INTO genre (genreID, genreDesc) VALUES(2, 'Mystery');
INSERT INTO genre (genreID, genreDesc) VALUES(3, 'Crime');
INSERT INTO genre (genreID, genreDesc) VALUES(4, 'Fantasy');
INSERT INTO genre (genreID, genreDesc) VALUES(5, 'Action');
INSERT INTO genre (genreID, genreDesc) VALUES(6, 'Supernatural');
INSERT INTO genre (genreID, genreDesc) VALUES(7, 'Comedy');
INSERT INTO genre (genreID, genreDesc) VALUES(8, 'Horror');
INSERT INTO genre (genreID, genreDesc) VALUES(9, 'Drama');
INSERT INTO genre (genreID, genreDesc) VALUES(10, 'Romance');
INSERT INTO genre (genreID, genreDesc) VALUES(11, 'Slice of Life');
INSERT INTO genre (genreID, genreDesc) VALUES(12, 'Thriller');
INSERT INTO genre (genreID, genreDesc) VALUES(13, 'Magical Girl');
INSERT INTO genre (genreID, genreDesc) VALUES(14, 'Science Fiction');

INSERT INTO manga_genres (mangaID, genreID) VALUES(1, 1);
INSERT INTO manga_genres (mangaID, genreID) VALUES(1, 2);
INSERT INTO manga_genres (mangaID, genreID) VALUES(1, 3);
INSERT INTO manga_genres (mangaID, genreID) VALUES(1, 12);
INSERT INTO manga_genres (mangaID, genreID) VALUES(2, 1);
INSERT INTO manga_genres (mangaID, genreID) VALUES(2, 2);
INSERT INTO manga_genres (mangaID, genreID) VALUES(2, 6);
INSERT INTO manga_genres (mangaID, genreID) VALUES(2, 12);
INSERT INTO manga_genres (mangaID, genreID) VALUES(3, 4);
INSERT INTO manga_genres (mangaID, genreID) VALUES(3, 5);
INSERT INTO manga_genres (mangaID, genreID) VALUES(4, 5);
INSERT INTO manga_genres (mangaID, genreID) VALUES(4, 6);
INSERT INTO manga_genres (mangaID, genreID) VALUES(5, 5);
INSERT INTO manga_genres (mangaID, genreID) VALUES(5, 7);
INSERT INTO manga_genres (mangaID, genreID) VALUES(5, 8);
INSERT INTO manga_genres (mangaID, genreID) VALUES(6, 5);
INSERT INTO manga_genres (mangaID, genreID) VALUES(6, 7);
INSERT INTO manga_genres (mangaID, genreID) VALUES(7, 4);
INSERT INTO manga_genres (mangaID, genreID) VALUES(7, 5);
INSERT INTO manga_genres (mangaID, genreID) VALUES(8, 4);
INSERT INTO manga_genres (mangaID, genreID) VALUES(8, 5);
INSERT INTO manga_genres (mangaID, genreID) VALUES(9, 4);
INSERT INTO manga_genres (mangaID, genreID) VALUES(9, 5);
INSERT INTO manga_genres (mangaID, genreID) VALUES(10, 7);
INSERT INTO manga_genres (mangaID, genreID) VALUES(10, 9);
INSERT INTO manga_genres (mangaID, genreID) VALUES(10, 10);
INSERT INTO manga_genres (mangaID, genreID) VALUES(11, 4);
INSERT INTO manga_genres (mangaID, genreID) VALUES(11, 5);
INSERT INTO manga_genres (mangaID, genreID) VALUES(12, 4);
INSERT INTO manga_genres (mangaID, genreID) VALUES(12, 6);
INSERT INTO manga_genres (mangaID, genreID) VALUES(12, 10);
INSERT INTO manga_genres (mangaID, genreID) VALUES(13, 4);
INSERT INTO manga_genres (mangaID, genreID) VALUES(13, 5);
INSERT INTO manga_genres (mangaID, genreID) VALUES(14, 4);
INSERT INTO manga_genres (mangaID, genreID) VALUES(14, 5);
INSERT INTO manga_genres (mangaID, genreID) VALUES(15, 6);
INSERT INTO manga_genres (mangaID, genreID) VALUES(15, 7);
INSERT INTO manga_genres (mangaID, genreID) VALUES(15, 10);
INSERT INTO manga_genres (mangaID, genreID) VALUES(16, 7);
INSERT INTO manga_genres (mangaID, genreID) VALUES(16, 10);
INSERT INTO manga_genres (mangaID, genreID) VALUES(16, 11);
INSERT INTO manga_genres (mangaID, genreID) VALUES(16, 12);
INSERT INTO manga_genres (mangaID, genreID) VALUES(17, 9);
INSERT INTO manga_genres (mangaID, genreID) VALUES(17, 10);
INSERT INTO manga_genres (mangaID, genreID) VALUES(18, 2);
INSERT INTO manga_genres (mangaID, genreID) VALUES(18, 6);
INSERT INTO manga_genres (mangaID, genreID) VALUES(19, 9);
INSERT INTO manga_genres (mangaID, genreID) VALUES(19, 10);
INSERT INTO manga_genres (mangaID, genreID) VALUES(20, 7);
INSERT INTO manga_genres (mangaID, genreID) VALUES(20, 10);
INSERT INTO manga_genres (mangaID, genreID) VALUES(21, 4);
INSERT INTO manga_genres (mangaID, genreID) VALUES(22, 5);
INSERT INTO manga_genres (mangaID, genreID) VALUES(22, 12);
INSERT INTO manga_genres (mangaID, genreID) VALUES(23, 13);
INSERT INTO manga_genres (mangaID, genreID) VALUES(24, 4);
INSERT INTO manga_genres (mangaID, genreID) VALUES(24, 5);
INSERT INTO manga_genres (mangaID, genreID) VALUES(25, 9);
INSERT INTO manga_genres (mangaID, genreID) VALUES(25, 10);
INSERT INTO manga_genres (mangaID, genreID) VALUES(26, 6);
INSERT INTO manga_genres (mangaID, genreID) VALUES(26, 7);
INSERT INTO manga_genres (mangaID, genreID) VALUES(27, 5);
INSERT INTO manga_genres (mangaID, genreID) VALUES(27, 7);
INSERT INTO manga_genres (mangaID, genreID) VALUES(27, 11);
INSERT INTO manga_genres (mangaID, genreID) VALUES(28, 10);
INSERT INTO manga_genres (mangaID, genreID) VALUES(29, 7);
INSERT INTO manga_genres (mangaID, genreID) VALUES(29, 10);
INSERT INTO manga_genres (mangaID, genreID) VALUES(30, 7);
INSERT INTO manga_genres (mangaID, genreID) VALUES(30, 10);
INSERT INTO manga_genres (mangaID, genreID) VALUES(31, 10);
INSERT INTO manga_genres (mangaID, genreID) VALUES(31, 13);
INSERT INTO manga_genres (mangaID, genreID) VALUES(32, 5);
INSERT INTO manga_genres (mangaID, genreID) VALUES(32, 10);
INSERT INTO manga_genres (mangaID, genreID) VALUES(33, 7);
INSERT INTO manga_genres (mangaID, genreID) VALUES(33, 10);
INSERT INTO manga_genres (mangaID, genreID) VALUES(33, 14);
INSERT INTO manga_genres (mangaID, genreID) VALUES(34, 7);
INSERT INTO manga_genres (mangaID, genreID) VALUES(34, 10);
INSERT INTO manga_genres (mangaID, genreID) VALUES(35, 4);
INSERT INTO manga_genres (mangaID, genreID) VALUES(35, 5);
INSERT INTO manga_genres (mangaID, genreID) VALUES(35, 10);
INSERT INTO manga_genres (mangaID, genreID) VALUES(36, 5);
INSERT INTO manga_genres (mangaID, genreID) VALUES(36, 6);
INSERT INTO manga_genres (mangaID, genreID) VALUES(37, 13);
INSERT INTO manga_genres (mangaID, genreID) VALUES(38, 4);
INSERT INTO manga_genres (mangaID, genreID) VALUES(38, 5);
INSERT INTO manga_genres (mangaID, genreID) VALUES(38, 7);
INSERT INTO manga_genres (mangaID, genreID) VALUES(39, 4);
INSERT INTO manga_genres (mangaID, genreID) VALUES(39, 5);
INSERT INTO manga_genres (mangaID, genreID) VALUES(39, 6);
INSERT INTO manga_genres (mangaID, genreID) VALUES(40, 6);
INSERT INTO manga_genres (mangaID, genreID) VALUES(40, 7);
INSERT INTO manga_genres (mangaID, genreID) VALUES(40, 10);
INSERT INTO manga_genres (mangaID, genreID) VALUES(40, 13);