CREATE OR REPLACE FUNCTION generate_password(length INTEGER) 
RETURNS TEXT AS $$
DECLARE
    chars TEXT := 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#$%^&*';
    password TEXT := '';
    i INTEGER;
BEGIN
    FOR i IN 1..length LOOP
        password := password || substr(chars, 1 + floor(random() * length(chars))::INTEGER, 1);
    END LOOP;
    RETURN password;
END;
$$ LANGUAGE plpgsql;

-- Пример использования
SELECT generate_password(16) AS strong_password;
