CREATE TABLE buttons_unparsed (line text);
CREATE TABLE button_types(
	button_type text PRIMARY KEY, 
	regexp text, 
	param_regexp text
);
CREATE TABLE buttons(
	button_type text REFERENCES button_types(button_type) , 
	params text[]
);

COPY buttons_unparsed FROM '/aoc/data/d05-test1.txt' WITH (FORMAT text);

INSERT INTO
		button_types (button_type, regexp, param_regexp) 
	VALUES
		('NO BUTTON', 'NONE', 'NONE'),
		('[A]', '\[[0-9]\]', '[0-9]'),
		('[*A]', '\[\*[0-9]\]', '[0-9]'),
		('[/A]', '\[/[0-9]\]', '[0-9]'),
		('[A->B]', '\[[0-9]->[0-9]\]', '([0-9])->([0-9])'),
		('[oct]', '\[oct\]', 'NONE'),
		('[bksp]', '\[bksp\]', 'NONE');

CREATE OR REPLACE FUNCTION f_A(text, text)
  RETURNS text
  LANGUAGE sql IMMUTABLE AS
'SELECT $1 || $2 ;';

CREATE OR REPLACE FUNCTION f_multA(text, text)
  RETURNS text
  LANGUAGE sql IMMUTABLE AS
'SELECT ($1::int * $2::int)::text ;';

CREATE OR REPLACE FUNCTION f_divA(text, text)
  RETURNS text
  LANGUAGE sql IMMUTABLE AS
'SELECT ($1::int / $2::int)::text ;';

CREATE OR REPLACE FUNCTION f_AtoB(text, text, text)
  RETURNS text
  LANGUAGE sql IMMUTABLE AS
'SELECT $3 ;';

CREATE OR REPLACE FUNCTION f_oct(text)
  RETURNS text
  LANGUAGE sql IMMUTABLE AS
'SELECT to_oct($1::integer) ;';

-- TODO
CREATE OR REPLACE FUNCTION f_bksp(text)
  RETURNS text
  LANGUAGE sql IMMUTABLE AS
'SELECT $1 ;';



CREATE OR REPLACE FUNCTION f_apply(i text, button_type text, params text[]) RETURNS text AS $$

BEGIN
		RETURN 
			CASE WHEN button_type='[A]' THEN f_A(i, params[1])
					 WHEN button_type='[*A]' THEN f_multA(i, params[1])
					 WHEN button_type='[/A]' THEN f_divA(i, params[1])
					 WHEN button_type='[A->B]' THEN f_AtoB(i, params[1], 
					 params[2])
					 WHEN button_type='[oct]' THEN f_oct(i)
					 WHEN button_type='[bksp]' THEN f_bksp(i)
					 ELSE '0'
			END;
END;
$$ LANGUAGE plpgsql;

WITH 
	buttons_text AS (
		SELECT regexp_split_to_table(line, ' ') AS button 
			FROM buttons_unparsed
	)
INSERT INTO buttons (
	SELECT btype.button_type, 
				 regexp_match(btxt.button, btype.param_regexp) AS params 
		FROM buttons_text btxt 
		JOIN button_types btype 
			ON regexp_like(btxt.button, btype.regexp));
INSERT INTO 
		buttons (button_type, params) 
	VALUES
		('NO BUTTON', null);