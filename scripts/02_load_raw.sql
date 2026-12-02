TRUNCATE raw.vacancies;

COPY raw.vacancies FROM '/data/vacancies/vacancies_2006.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY raw.vacancies FROM '/data/vacancies/vacancies_2007.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY raw.vacancies FROM '/data/vacancies/vacancies_2008.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY raw.vacancies FROM '/data/vacancies/vacancies_2009.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY raw.vacancies FROM '/data/vacancies/vacancies_2010.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY raw.vacancies FROM '/data/vacancies/vacancies_2011.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY raw.vacancies FROM '/data/vacancies/vacancies_2012.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY raw.vacancies FROM '/data/vacancies/vacancies_2013.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY raw.vacancies FROM '/data/vacancies/vacancies_2014.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY raw.vacancies FROM '/data/vacancies/vacancies_2015.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY raw.vacancies FROM '/data/vacancies/vacancies_2016.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY raw.vacancies FROM '/data/vacancies/vacancies_2017.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY raw.vacancies FROM '/data/vacancies/vacancies_2018.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY raw.vacancies FROM '/data/vacancies/vacancies_2019.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
COPY raw.vacancies FROM '/data/vacancies/vacancies_2020.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');