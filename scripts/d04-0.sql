CREATE TABLE barcodes (barcode text);
COPY barcodes FROM '/aoc/data/d04-test1.txt' WITH (FORMAT text);
