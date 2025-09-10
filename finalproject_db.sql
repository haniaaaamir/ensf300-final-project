DROP DATABASE IF EXISTS ArtsMuseum;
CREATE DATABASE ArtsMuseum;
USE ArtsMuseum;

-- Artist Table
DROP TABLE IF EXISTS ARTIST;
CREATE TABLE ARTIST (
    artist_name VARCHAR(50) PRIMARY KEY NOT NULL, 
    DateBorn VARCHAR(20), 
    DateDied VARCHAR(20),
    Country_of_Origin VARCHAR(50),
    Epoch VARCHAR(50),
    Main_Style VARCHAR(50),
    Description TEXT
);

INSERT INTO ARTIST (artist_name, DateBorn, DateDied, Country_of_Origin, Epoch, Main_Style, Description)
VALUES
('Marcus Gheeraerts the Younger', '1561', '1636', 'Belgium', 'Renaissance', 'Realistic', 'A Flemish artist that worked at the Tudor Court.'),
('Pietro Torrigiano', '1472', '1528', 'Italy', 'Renaissance', 'Renaissance', 'Italian Renaissance sculptor who introduced Renaissance art to England.'),
('Hans Holbein the Younger', '1497', '1543', 'Germany', 'Renaissance', 'Realism', 'Considered one of the greatest portraitists of the 16th century.'),
('Pablo Picasso', '1881', '1973', 'Spain', 'Modern', 'Cubism', 'Co-founded the Cubist movement, invented the concept of constructed scultpute.'),
('José Pérez Ruano', '1750', '1810', 'Spain', 'Baroque', 'Realism', 'Ruano is known for his expertise in the genre of Trompe-l’Oeil.'),
('Adriaen van der Spelt', '1630', '1673', 'Netherlands', 'Baroque', 'Realism', 'Spelt was a Dutch Golden Age flower painter.'),
('Georges Braque', '1882', '1963', 'France', 'Modern', 'Cubism', 'A painter, collagist, and sculptor and known for his role in the development of Cubism.'),
('Juan Gris', '1887', '1927', 'Spain', 'Modern', 'Synthetic Cubism', 'Mainly known for creating art of the style Synthetic Cubism'),
('Michael Ostendorfer', '1490', '1559', 'Germany', 'Renaissance', 'Religious Art', 'A German painter, graphic artist and xylographer.'),
('Isidore Leroy', '1842', NULL, 'France', 'Romanticism', 'Decorative & Wallpaper Art', 'A French luxury wallpaper brand.'),
('Lunéville', '1728', NULL, 'France', 'Rococo', 'Decorative Art', 'An earthenware factory in France.'),
('Joseph Chinard', '1756', '1813', 'France', 'Neoclassical', 'Naturalism', 'A French sculptor who had a Neoclassical style with naturalism.'),
('Martinus Rørbye', '1803', '1848', 'Norway', 'Romanticism', 'Genre Works', 'A Danish painter and a central figure of the Golden Age of Danish, known for genre works and landscapes.'),
('Michelangelo', '1475', '1564', 'Italy', 'High Renaissance', 'Sculpture & Frescoes', 'An Italian sculptor, painter, architect and poet of the High Renaissance whose works had a huge influence on Western art.' ),
('Eugène Delacroix', '1798', '1863', 'France', 'Romanticism', 'Romanticism', 'A French Romantic painter whose use of colour influenced the development of Impressionist and Post-Impressionist painting.'),
('Jacob de Littemont', 'Unknown', 'Unknown', 'France', 'Gothic', 'Decorative Art', 'Though not too much is known about him, he was a French painter'),
('Robert Pruitt', '1975', NULL, 'United States', 'Contemporary', 'Figurative Drawings', 'A visual artist known for his figurative drawings.'),
('Vili (Kongo)', NULL, NULL, 'Central Africa', 'Pre-Colonial African Art', 'Cultural Sculpture', 'The Vili people are a Central African ethnic group and a subgroup of Bantu and Kongo peoples.'),
('Theaster Gates', '1973', NULL, 'United States', 'Contemporary', 'Conceptual Art', 'An American artist and a professor in the Visual Arts Department at the University of Chicago.'),
('Unknown', NULL, NULL, NULL, NULL, NULL, 'This art object was made by an unknown artist.');

-- Art Object Table
DROP TABLE IF EXISTS ART_OBJECT;
CREATE TABLE ART_OBJECT (
    Id_no VARCHAR(20) PRIMARY KEY NOT NULL,
    Title VARCHAR(100), 
    Artist_Name VARCHAR(100),
    Year VARCHAR(20),
    Art_Descr TEXT,
    Origin VARCHAR(50),
    Epoch VARCHAR(20),
    FOREIGN KEY(Artist_Name) REFERENCES ARTIST(artist_name)
);

INSERT INTO ART_OBJECT (Id_no, Title, Artist_Name, Year, Art_Descr, Origin, Epoch)
VALUES
('A01', 'Ellen Maurice (1578-1626)', 'Marcus Gheeraerts the Younger', '1597', 'Portrait of Ellen Maurice in formal attire, highlighting Tudor fashion.', 'England', 'Renaissance'),
('A02', 'Portrait Bust of John Fisher, Bishop of Rochester', 'Pietro Torrigiano', '1510-15', 'A marble bust of Bishop John Fisher.', 'England', 'Renaissance'),
('A03', 'Hermann von Wedigh III (died 1560)', 'Hans Holbein the Younger', '1532', 'A detailed portrait of the German merchant, Hermann von Wedigh.', 'Germany', 'Renaissance'),
('A04', 'Still life with Compote and Glass', 'Pablo Picasso', '1914-1915', 'A Cubist painting featuring fragemented shapes of a glass and compote.', 'France', 'Modern'),
('A05', 'Disorderly Table', 'José Pérez Ruano', '1775-1800', 'Trompe-l’Oeil painting of a chaotic table setting with scattered objects.', 'Spain', 'Baroque'),
('A06', 'Glass, Newspaper, and Die', 'Pablo Picasso', '1914', 'Abstract still life painting with Cubist geometric shapes.', 'France', 'Modern'),
('A07', 'Trompe l’Oeil Still Life with Flower Garland and Curtain', 'Adriaen van der Spelt', '1658', 'Illusionistic painting with a curtain pulled back to reveal a flower garland.', 'Netherlands', 'Baroque'),
('A08', 'Still Life with Chair Caning', 'Pablo Picasso', '1912', 'Collage of various objects, including chair caning, blending painting and mixed media.', 'France', 'Modern'),
('A09', 'The Scallop Shell: Notre Avenir est dans l’Air', 'Pablo Picasso', '1912', 'Mixed media artwork featuring Cubist shapes and text.', 'France', 'Modern'),
('A10', 'Violin and Palette', 'Georges Braque', '1909', 'Abstract painting featuring a violin fragmented into geometric forms.', 'France', 'Modern'),
('A11', 'Violin and Engraving', 'Juan Gris', '1913', 'A Cubist still life of a violin and engraving in fragmented planes.', 'Spain', 'Modern'),
('A12', 'Violin and Sheet Music: "Petit Oiseau"', 'Georges Braque', '1913', 'Still life combining musical elements with Cubist abstraction.', 'France', 'Modern'),
('A13', 'Blackwork Embroidery', 'Unknown', '1590', 'Detailed embroidery showcasing intricate black thread designs.', 'England', 'Renaissance'),
('A14', 'Jerkin', 'Unknown', '1580', 'A leather garment from the Tudor period, reflecting English fashion.', 'England', 'Renaissance'),
('A15', 'Astronomicum Caesareum', 'Michael Ostendorfer', '1540', 'A detailed astronomical text with hand-colored woodcuts.', 'Germany', 'Renaissance'),
('A16', 'The Absinthe Glass', 'Pablo Picasso', '1914', 'Abstract painting of a glass, rendered in fragmented Cubist forms.', 'France', 'Modern'),
('A17', 'Wallpaper: pattern 1469', 'Isidore Leroy', '1862-1863', 'Decorative wallpaper design with a floral motif.', 'France', 'Romanticism'),
('A18', 'Tray', 'Lunéville', '1760', 'Ornate ceramic tray with intricate Rococo designs.', 'France', 'Rococo'),
('A19', 'Le Silence', 'Joseph Chinard', '1798', 'Marble statue symbolizing silence with a finger to its lips.', 'France', 'Neoclassical'),
('A20', 'A large ship being caulked in Frederikshavn', 'Martinus Rørbye', '1847', 'A painting of a shipyard, emphasizing Danish life and landscapes.', 'Denmark', 'Romanticism'),
('A21', 'Plat à ombilic avec une ronde de poissons', 'Unknown', '1550-1600', 'Decorative dish with detailed enamel painting of a fish.', 'England', 'Renaissance'),
('A22', 'Esclave rebelle', 'Michelangelo', '1513-1515', 'A marble statue of a rebellious slave in a dynamic pose.', 'Italy', 'Renaissance'),
('A23', 'Liberty Leading the People', 'Eugène Delacroix', '1830', 'Iconic Romantic painting of liberty leading revolutionaries in France.', 'France', 'Romanticism'),
('A24', 'Dais de Charles VII : deux anges tenant une couronne', 'Jacob de Littemont', '1425-1450', 'A canopy featuring two angels holding a crown, symbolizing divine authority and royal power.', 'France', 'Gothic'),
('A25', 'Birth and Rebirth and Rebirth', 'Robert Pruitt', '2019', 'Figurative drawing exploring themes of identity and regeneration.', 'United States', 'Contemporary'),
('A26', 'Power figure', 'Vili (Kongo)', '1850', 'A cultural sculpture imbued with spiritual significance.', 'Central Africa', 'Realism'),
('A27', 'Signature Study', 'Theaster Gates', '2020', 'Conceptual art exploring themes of identity and labor.', 'United States', 'Contemporary');

-- Painting Table
DROP TABLE IF EXISTS PAINTING;
CREATE TABLE PAINTING (
    Painting_id VARCHAR(20) PRIMARY KEY NOT NULL,
    Paint_type VARCHAR(100),
    Drawn_on VARCHAR(100),
    Style VARCHAR(20),
    FOREIGN KEY(Painting_id) REFERENCES ART_OBJECT(Id_no)
);

INSERT INTO PAINTING (Painting_id, Paint_type, Drawn_on, Style)
VALUES
('A01', 'Oil', 'Oak', 'Renaissance'),
('A03', 'Oil and gold', 'Oak', 'Renaissance'),
('A04', 'Oil', 'Canvas', 'Modern'),
('A05', 'Ink and gouache', 'Laid paper', 'Baroque'),
('A07', 'Oil', 'Panel', 'Baroque'),
('A08', 'Oil and printed oilcloth', 'Canvas', 'Modern'),
('A09', 'Enamel and oil', 'Canvas', 'Modern'),
('A10', 'Oil', 'Canvas', 'Modern'),
('A11', 'Oil, sand and collage', 'Canvas', 'Modern'),
('A12', 'Oil and charcoal', 'Canvas', 'Modern'),
('A20', 'Oil', 'Cardboard', 'Romanticism'),
('A23', 'Oil', 'Canvas', 'Romanticism'),
('A25', 'Conte, charcoal, pastel, and coffee wash', 'Cotton paper', 'Contemporary');

-- Statue/Sculpture Table
DROP TABLE IF EXISTS STATUE_SCULPTURE;
CREATE TABLE STATUE_SCULPTURE (
    Sculp_stat_id VARCHAR(20) PRIMARY KEY NOT NULL,
    Material VARCHAR(100),
    Height VARCHAR(20),
    Weight VARCHAR(20),
    Style VARCHAR(20),
    FOREIGN KEY(Sculp_stat_id) REFERENCES ART_OBJECT(Id_no)
);

INSERT INTO STATUE_SCULPTURE (Sculp_stat_id, Material, Height, Weight, Style)
VALUES
('A02', 'Polychrome terracotta', '61.6 cm', '28.1 kg', 'Renaissance'),
('A06', 'Painted relief with tin, sand and iron wire', '20.6 cm', 'Unknown', 'Modern'),
('A16', 'Painted bronze and perforated tin absinthe spoon', '22.5 cm', 'Unknown', 'Modern'),
('A19', 'Marble', '86 cm', 'Unknown', 'Neoclassical'),
('A22', 'Marble', '215 cm', '916 kg', 'Renaissance'),
('A26', 'Wood, iron, nails, blades, fragments, and fiber cord', '103.5 cm', '18.1 kg', 'Realism');

-- Other Table
DROP TABLE IF EXISTS OTHER;
CREATE TABLE OTHER (
    Other_id VARCHAR(20) PRIMARY KEY NOT NULL, 
    Type VARCHAR(20),
    Style VARCHAR(20),
    FOREIGN KEY(Other_id) REFERENCES ART_OBJECT(Id_no)
);

INSERT INTO OTHER (Other_id, Type, Style)
VALUES
('A13', 'Textiles', 'Renaissance'),
('A14', 'Costumes', 'Renaissance'),
('A15', 'Books', 'Renaissance'),
('A17', 'Wallpaper', 'Romanticism'),
('A18', 'Ceramics', 'Rococo'),
('A21', 'Ceramics', 'Renaissance'),
('A24', 'Tapestry', 'Decorative Art'),
('A27', 'Stoneware', 'Contemporary');

-- Exhibition Table
DROP TABLE IF EXISTS EXHIBITION;
CREATE TABLE EXHIBITION (
    Ex_Name VARCHAR(100) PRIMARY KEY NOT NULL,
    Start_Date VARCHAR(20),
    End_Date VARCHAR(20)
);

INSERT INTO EXHIBITION (Ex_Name, Start_Date, End_Date)
VALUES
('The Tudors: Art and Majesty in Renaissance England', 'October 10, 2022', 'January 8, 2023'),
('Cubism and the Trompe l’Oeil Tradition', 'October 20, 2022', 'January 22, 2023'),
('Hear Me Now: The Black Potters of Old Edgefield, South Carolina', 'September 9, 2022', 'February 5, 2023');

DROP TABLE IF EXISTS EXHIBITION_ART;
CREATE TABLE EXHIBITION_ART (
    Ex_Name VARCHAR(100),
    Art_Id VARCHAR(20),
    PRIMARY KEY (Ex_Name, Art_Id),
    FOREIGN KEY (Ex_Name) REFERENCES EXHIBITION(Ex_Name),
    FOREIGN KEY (Art_Id) REFERENCES ART_OBJECT(Id_no)
);

INSERT INTO EXHIBITION_ART (Ex_Name, Art_Id)
VALUES
('The Tudors: Art and Majesty in Renaissance England', 'A01'),
('The Tudors: Art and Majesty in Renaissance England', 'A02'),
('The Tudors: Art and Majesty in Renaissance England', 'A03'),
('The Tudors: Art and Majesty in Renaissance England', 'A13'),
('The Tudors: Art and Majesty in Renaissance England', 'A14'),
('The Tudors: Art and Majesty in Renaissance England', 'A15'),
('Cubism and the Trompe l’Oeil Tradition', 'A04'),
('Cubism and the Trompe l’Oeil Tradition', 'A05'),
('Cubism and the Trompe l’Oeil Tradition', 'A06'),
('Cubism and the Trompe l’Oeil Tradition', 'A07'),
('Cubism and the Trompe l’Oeil Tradition', 'A08'),
('Cubism and the Trompe l’Oeil Tradition', 'A09'),
('Cubism and the Trompe l’Oeil Tradition', 'A10'),
('Cubism and the Trompe l’Oeil Tradition', 'A11'),
('Cubism and the Trompe l’Oeil Tradition', 'A12'),
('Cubism and the Trompe l’Oeil Tradition', 'A16'),
('Cubism and the Trompe l’Oeil Tradition', 'A17'),
('Cubism and the Trompe l’Oeil Tradition', 'A18'),
('Hear Me Now: The Black Potters of Old Edgefield, South Carolina', 'A25'),
('Hear Me Now: The Black Potters of Old Edgefield, South Carolina', 'A26'),
('Hear Me Now: The Black Potters of Old Edgefield, South Carolina', 'A27');

-- Permanent Collection Table
DROP TABLE IF EXISTS PERMANENT_COLLECTION;
CREATE TABLE PERMANENT_COLLECTION (
    Perm_col_id VARCHAR(20) PRIMARY KEY,
    Status VARCHAR(20),
    Cost VARCHAR(20),
    Date_acquired VARCHAR(20),
    FOREIGN KEY(Perm_col_id) REFERENCES ART_OBJECT(Id_no)
);

INSERT INTO PERMANENT_COLLECTION (Perm_col_id, Status, Cost, Date_acquired)
VALUES
('A01', 'On Display', '$250,000', '2022-10-10'),
('A02', 'Stored', '$180,000', '2022-10-10'),
('A03', 'Stored', '$220,000', '2008-11-07'),
('A04', 'On Display', '$150,000', '2015-03-05'),
('A05', 'Stored', '$130,000', '2019-07-10'),
('A06', 'Stored', '$210,000', '2022-11-01'),
('A07', 'On Display', '$175,000', '2005-06-15'),
('A08', 'Stored', '$140,000', '2010-04-20'),
('A09', 'On Display', '$120,000', '2008-12-01'),
('A10', 'Stored', '$190,000', '2015-03-05'),
('A11', 'On Display', '$155,000', '2019-07-10'),
('A12', 'On Display', '$240,000', '2022-11-01'),
('A13', 'On Display', '$200,000', '2005-06-15'),
('A14', 'Stored', '$220,000', '2010-04-20'),
('A15', 'On Display', '$210,000', '2008-12-01'),
('A16', 'Stored', '$250,000', '2015-03-05'),
('A17', 'On Display', '$180,000', '2019-07-10'),
('A18', 'Stored', '$230,000', '2022-11-01'),
('A25', 'Stored', '$190,000', '2005-06-15'),
('A26', 'On Display', '$170,000', '2010-04-20'),
('A27', 'Stored', '$160,000', '2008-12-01');

-- Collections Table
DROP TABLE IF EXISTS COLLECTIONS;
CREATE TABLE COLLECTIONS (
    Col_Name VARCHAR(50) PRIMARY KEY,
    Col_Description TEXT,
    Type VARCHAR(20),
    Address VARCHAR(50),
    Contact_person VARCHAR(50),
    Phone VARCHAR(20)
);

INSERT INTO COLLECTIONS (Col_Name, Col_Description, Type, Address, Contact_person, Phone)
VALUES
('Acquisitions Made in 2023', 'Collections of artworks essential to the history of art.', 'Historical Artwork', '123 Art St, New York, NY', 'John Doe', '555-123-4567'),
('Masterpieces of the Louvre', 'Artwork and decorative objects recovered by the Allied forces after the Second World War', 'Recovered Objects', '456 Museum Ave, Paris, France', 'Jane Smith', '555-987-6543');

-- Borrowed Table
DROP TABLE IF EXISTS BORROWED;
CREATE TABLE BORROWED (
    Borr_id VARCHAR(20) PRIMARY KEY,
    Collection_name VARCHAR(50),
    Date_borrowed VARCHAR(20),
    Date_returned VARCHAR(20),
    FOREIGN KEY (Borr_id) REFERENCES ART_OBJECT(Id_no),
    FOREIGN KEY (Collection_name) REFERENCES COLLECTIONS(Col_Name)
);

INSERT INTO BORROWED (Borr_id, Collection_name, Date_borrowed, Date_returned)
VALUES
('A19', 'Acquisitions Made in 2023', '2023-02-15', '2023-12-31'),
('A20', 'Acquisitions Made in 2023', '2023-01-10', '2023-12-31'),
('A21', 'Acquisitions Made in 2023', '2023-05-01', '2024-05-01'),
('A22', 'Masterpieces of the Louvre', '2023-06-01', '2024-06-01'),
('A23', 'Masterpieces of the Louvre', '2023-06-15', '2024-06-15'),
('A24', 'Masterpieces of the Louvre', '2023-07-01', '2024-07-01');

-- User Roles & Privileges
DROP ROLE IF EXISTS admin_role@localhost, data_entry_role@localhost, read_only_role@localhost;

CREATE ROLE admin_role@localhost, data_entry_role@localhost, read_only_role@localhost;

GRANT ALL PRIVILEGES ON ArtsMuseum.* TO admin_role@localhost;
GRANT SELECT, INSERT, UPDATE, DELETE ON ArtsMuseum.* TO data_entry_role@localhost;
GRANT SELECT ON ArtsMuseum.* TO read_only_role@localhost;

DROP USER IF EXISTS admin_user@localhost, data_user@localhost, guest_user@localhost;

CREATE USER admin_user@localhost IDENTIFIED BY 'adminpass';
GRANT admin_role@localhost TO admin_user@localhost;
SET DEFAULT ROLE admin_role@localhost TO admin_user@localhost;

CREATE USER data_user@localhost IDENTIFIED BY 'datapass';
GRANT data_entry_role@localhost TO data_user@localhost;
SET DEFAULT ROLE data_entry_role@localhost TO data_user@localhost;

CREATE USER guest_user@localhost IDENTIFIED BY 'guestpass';
GRANT read_only_role@localhost TO guest_user@localhost;
SET DEFAULT ROLE read_only_role@localhost TO guest_user@localhost;