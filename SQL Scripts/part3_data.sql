INSERT INTO users (username, password_hash) VALUES
('oleksiy',   md5('password123')),
('maria_kv',  md5('qwerty')),
('denys99',   md5('cinema2025')),
('sofiia_m',  md5('password123')),
('ivan_film', md5('qwerty'));

INSERT INTO ratings (user_id, movie_id, score) VALUES
-- oleksiy (id=1)
(1, 1,  5),  
(1, 2,  5),   
(1, 4,  5),   
(1, 10, 5),   
(1, 16, 4),  

-- maria_kv (id=2)
(2, 1,  4),  
(2, 7,  5), 
(2, 15, 5),  
(2, 14, 4),   
(2, 12, 5),  

-- denys99 (id=3)
(3, 3,  5),   
(3, 11, 5),   
(3, 18, 4),   
(3, 19, 4),   
(3, 4,  5),   

-- sofiia_m (id=4)
(4, 15, 5),   
(4, 7,  4),   
(4, 14, 5),   
(4, 2,  4),   
(4, 16, 5),   

-- ivan_film (id=5)
(5, 10, 5),  
(5, 16, 5),   
(5, 17, 5),   
(5, 11, 4),   
(5, 13, 4);  


INSERT INTO reviews (user_id, movie_id, text) VALUES
(1, 1,  'Неймовірний фільм! Кристофер Нолан перевершив сам себе. Фінал просто зносить дах.'),
(1, 4,  'Найкращий супергеройський фільм усіх часів. Джокер Хіта Леджера — це легенда.'),
(2, 7,  'Дивилась сто разів і кожного разу плачу. Вічна класика кіно.'),
(2, 15, 'Форест Гамп — це не просто фільм, це філософія життя. Том Хенкс неперевершений.'),
(3, 3,  'Матриця змінила моє сприйняття реальності. Досі один з найкращих sci-fi фільмів.'),
(3, 11, 'Тарантіно — геній. Кожна сцена — це витвір мистецтва.'),
(4, 14, 'Дивилась ще дитиною і досі люблю. Сімба назавжди в серці!'),
(4, 2,  'Inception — це пазл, який хочеться складати знову і знову. Геніально!'),
(5, 10, 'Шоушенк — найкращий фільм у моєму житті. Дивитись обов''язково кожному.'),
(5, 16, 'Хрещений батько — це еталон кіно. Марлон Брандо безсмертний.');


INSERT INTO review_reactions (user_id, review_id, is_like) VALUES
-- Відгук 1 (oleksiy про Interstellar)
(2, 1, true),
(3, 1, true),
(4, 1, true),
(5, 1, false),

-- Відгук 2 (oleksiy про Dark Knight)
(2, 2, true),
(3, 2, true),
(4, 2, true),

-- Відгук 3 (maria_kv про Titanic)
(1, 3, true),
(3, 3, false),
(5, 3, true),

-- Відгук 4 (maria_kv про Forrest Gump)
(1, 4, true),
(3, 4, true),
(5, 4, true),

-- Відгук 5 (denys99 про Matrix)
(1, 5, true),
(2, 5, true),
(4, 5, false),

-- Відгук 6 (denys99 про Pulp Fiction)
(1, 6, true),
(2, 6, true),
(4, 6, true),
(5, 6, true),

-- Відгук 7 (sofiia_m про Lion King)
(1, 7, true),
(2, 7, true),
(3, 7, false),

-- Відгук 8 (sofiia_m про Inception)
(1, 8, true),
(3, 8, true),
(5, 8, true),

-- Відгук 9 (ivan_film про Shawshank)
(1, 9, true),
(2, 9, true),
(3, 9, true),
(4, 9, true),

-- Відгук 10 (ivan_film про Godfather)
(1, 10, true),
(2, 10, true),
(3, 10, true),
(4, 10, false);
