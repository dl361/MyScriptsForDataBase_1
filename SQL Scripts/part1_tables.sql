CREATE TABLE users (
    id            SERIAL PRIMARY KEY,
    username      VARCHAR(50)  NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at    TIMESTAMP    NOT NULL DEFAULT NOW()
);

COMMENT ON TABLE  users              IS 'Зареєстровані користувачі сайту';
COMMENT ON COLUMN users.id           IS 'Унікальний ідентифікатор користувача';
COMMENT ON COLUMN users.username     IS 'Логін користувача (унікальний)';
COMMENT ON COLUMN users.password_hash IS 'Хеш пароля користувача';
COMMENT ON COLUMN users.created_at   IS 'Дата та час реєстрації';


CREATE TABLE movies (
    id           SERIAL PRIMARY KEY,
    title        VARCHAR(255)   NOT NULL,
    description  TEXT,
    poster_url   VARCHAR(500),
    base_rating  NUMERIC(3, 1)  CHECK (base_rating >= 0 AND base_rating <= 10),
    created_at   TIMESTAMP      NOT NULL DEFAULT NOW()
);

COMMENT ON TABLE  movies             IS 'Каталог фільмів онлайн-кінотеатру';
COMMENT ON COLUMN movies.id          IS 'Унікальний ідентифікатор фільму';
COMMENT ON COLUMN movies.title       IS 'Назва фільму';
COMMENT ON COLUMN movies.description IS 'Опис фільму';
COMMENT ON COLUMN movies.poster_url  IS 'Посилання на постер фільму';
COMMENT ON COLUMN movies.base_rating IS 'Базовий рейтинг фільму (0.0 – 10.0)';
COMMENT ON COLUMN movies.created_at  IS 'Дата додавання фільму до каталогу';


CREATE TABLE ratings (
    id         SERIAL PRIMARY KEY,
    user_id    INT        NOT NULL REFERENCES users(id)  ON DELETE CASCADE,
    movie_id   INT        NOT NULL REFERENCES movies(id) ON DELETE CASCADE,
    score      SMALLINT   NOT NULL CHECK (score >= 1 AND score <= 5),
    created_at TIMESTAMP  NOT NULL DEFAULT NOW(),


    CONSTRAINT uq_rating UNIQUE (user_id, movie_id)
);

COMMENT ON TABLE  ratings            IS 'Оцінки фільмів від користувачів (1–5 зірочок)';
COMMENT ON COLUMN ratings.user_id    IS 'Посилання на користувача';
COMMENT ON COLUMN ratings.movie_id   IS 'Посилання на фільм';
COMMENT ON COLUMN ratings.score      IS 'Оцінка від 1 до 5';


CREATE TABLE reviews (
    id         SERIAL PRIMARY KEY,
    user_id    INT        NOT NULL REFERENCES users(id)  ON DELETE CASCADE,
    movie_id   INT        NOT NULL REFERENCES movies(id) ON DELETE CASCADE,
    text       TEXT       NOT NULL CHECK (LENGTH(text) > 0),
    created_at TIMESTAMP  NOT NULL DEFAULT NOW()
);

COMMENT ON TABLE  reviews            IS 'Відгуки користувачів до фільмів';
COMMENT ON COLUMN reviews.user_id    IS 'Посилання на автора відгуку';
COMMENT ON COLUMN reviews.movie_id   IS 'Посилання на фільм';
COMMENT ON COLUMN reviews.text       IS 'Текст відгуку';


CREATE TABLE review_reactions (
    id         SERIAL PRIMARY KEY,
    user_id    INT       NOT NULL REFERENCES users(id)    ON DELETE CASCADE,
    review_id  INT       NOT NULL REFERENCES reviews(id)  ON DELETE CASCADE,
    is_like    BOOLEAN   NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),


    CONSTRAINT uq_reaction UNIQUE (user_id, review_id)
);

COMMENT ON TABLE  review_reactions           IS 'Реакції користувачів на відгуки (лайк або дизлайк)';
COMMENT ON COLUMN review_reactions.user_id   IS 'Посилання на користувача';
COMMENT ON COLUMN review_reactions.review_id IS 'Посилання на відгук';
COMMENT ON COLUMN review_reactions.is_like   IS 'TRUE = лайк, FALSE = дизлайк';

CREATE INDEX idx_ratings_movie  ON ratings (movie_id);
CREATE INDEX idx_ratings_user   ON ratings (user_id);

CREATE INDEX idx_reviews_movie  ON reviews (movie_id);
CREATE INDEX idx_reviews_user   ON reviews (user_id);

CREATE INDEX idx_reactions_review ON review_reactions (review_id);
CREATE INDEX idx_reactions_user   ON review_reactions (user_id);
