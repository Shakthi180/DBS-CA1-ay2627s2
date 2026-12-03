-- Create a new table to store product reviews --
CREATE TABLE public.review (

    -- Unique ID automatically generated for each review --
    id SERIAL PRIMARY KEY,
    -- Identifies the member who wrote the review --
    member_id INTEGER NOT NULL,
    -- Identifies the product being reviewed --
    product_id INTEGER NOT NULL,
    -- Stores the numerical rating and written feedback --
    rating INTEGER NOT NULL,
    review_text TEXT NOT NULL,

    -- Records when the review was created --
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    -- Stores the last updated time of the review --
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    -- Ensures the member exists in the member table --
    CONSTRAINT fk_review_member
        FOREIGN KEY (member_id) REFERENCES public.member(id),

    -- Ensures the product exists in the product table --
    CONSTRAINT fk_review_product
        FOREIGN KEY (product_id) REFERENCES public.product(id),

    -- Only allows ratings between 1 and 5 --
    CONSTRAINT chk_review_rating
        CHECK (rating BETWEEN 1 AND 5),

    -- Prevents empty reviews or reviews containing only spaces --
    CONSTRAINT chk_review_text
        CHECK (TRIM(review_text) <> '')
);