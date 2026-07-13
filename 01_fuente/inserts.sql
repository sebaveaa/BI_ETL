--
-- PostgreSQL database dump
--

\restrict 1sLVQIveNUqxiDMBfiwfOdaYxfbv5ixe9YUquV8egt4SJhep6DcoS0ZKl0uL5uc

-- Dumped from database version 18.1
-- Dumped by pg_dump version 18.1

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: seguro_g30124802; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA seguro_g30124802;


ALTER SCHEMA seguro_g30124802 OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: ciudad; Type: TABLE; Schema: seguro_g30124802; Owner: postgres
--

CREATE TABLE seguro_g30124802.ciudad (
    cod_ciudad character varying(10) NOT NULL,
    nb_ciudad character varying(60) NOT NULL,
    cod_pais character varying(10) NOT NULL
);


ALTER TABLE seguro_g30124802.ciudad OWNER TO postgres;

--
-- Name: cliente; Type: TABLE; Schema: seguro_g30124802; Owner: postgres
--

CREATE TABLE seguro_g30124802.cliente (
    cod_cliente character varying(10) NOT NULL,
    nb_cliente character varying(100) NOT NULL,
    ci_rif character varying(20) NOT NULL,
    telefono character varying(20),
    direccion character varying(200),
    sexo character(1) NOT NULL,
    email character varying(120),
    cod_sucursal character varying(10) NOT NULL,
    CONSTRAINT cliente_sexo_check CHECK ((sexo = ANY (ARRAY['M'::bpchar, 'F'::bpchar])))
);


ALTER TABLE seguro_g30124802.cliente OWNER TO postgres;

--
-- Name: contrato; Type: TABLE; Schema: seguro_g30124802; Owner: postgres
--

CREATE TABLE seguro_g30124802.contrato (
    nro_contrato character varying(15) NOT NULL,
    descrip_contrato character varying(200)
);


ALTER TABLE seguro_g30124802.contrato OWNER TO postgres;

--
-- Name: evaluacion_servicio; Type: TABLE; Schema: seguro_g30124802; Owner: postgres
--

CREATE TABLE seguro_g30124802.evaluacion_servicio (
    cod_evaluacion_servicio integer NOT NULL,
    nb_descripcion character varying(20) NOT NULL
);


ALTER TABLE seguro_g30124802.evaluacion_servicio OWNER TO postgres;

--
-- Name: pais; Type: TABLE; Schema: seguro_g30124802; Owner: postgres
--

CREATE TABLE seguro_g30124802.pais (
    cod_pais character varying(10) NOT NULL,
    nb_pais character varying(60) NOT NULL
);


ALTER TABLE seguro_g30124802.pais OWNER TO postgres;

--
-- Name: producto; Type: TABLE; Schema: seguro_g30124802; Owner: postgres
--

CREATE TABLE seguro_g30124802.producto (
    cod_producto character varying(10) NOT NULL,
    nb_producto character varying(80) NOT NULL,
    descripcion character varying(200),
    cod_tipo_producto character varying(10) NOT NULL,
    calificacion integer
);


ALTER TABLE seguro_g30124802.producto OWNER TO postgres;

--
-- Name: recomienda; Type: TABLE; Schema: seguro_g30124802; Owner: postgres
--

CREATE TABLE seguro_g30124802.recomienda (
    cod_cliente character varying(10) NOT NULL,
    cod_producto character varying(10) NOT NULL,
    cod_evaluacion_servicio integer NOT NULL,
    recomienda_amigo character(2) NOT NULL,
    fecha_evaluacion date NOT NULL,
    CONSTRAINT recomienda_recomienda_amigo_check CHECK ((recomienda_amigo = ANY (ARRAY['SI'::bpchar, 'NO'::bpchar])))
);


ALTER TABLE seguro_g30124802.recomienda OWNER TO postgres;

--
-- Name: registro_contrato; Type: TABLE; Schema: seguro_g30124802; Owner: postgres
--

CREATE TABLE seguro_g30124802.registro_contrato (
    nro_contrato character varying(15) NOT NULL,
    cod_producto character varying(10) NOT NULL,
    cod_cliente character varying(10) NOT NULL,
    fecha_inicio date NOT NULL,
    fecha_fin date NOT NULL,
    monto numeric(14,2) NOT NULL,
    estado_contrato character varying(15) NOT NULL,
    CONSTRAINT registro_contrato_estado_contrato_check CHECK (((estado_contrato)::text = ANY ((ARRAY['Activo'::character varying, 'Vencido'::character varying, 'Suspendido'::character varying])::text[])))
);


ALTER TABLE seguro_g30124802.registro_contrato OWNER TO postgres;

--
-- Name: registro_siniestro; Type: TABLE; Schema: seguro_g30124802; Owner: postgres
--

CREATE TABLE seguro_g30124802.registro_siniestro (
    id_registro_siniestro integer NOT NULL,
    nro_siniestro character varying(15) NOT NULL,
    nro_contrato character varying(15) NOT NULL,
    fecha_siniestro date NOT NULL,
    fecha_respuesta date,
    id_rechazo character(2) NOT NULL,
    monto_reconocido numeric(14,2) DEFAULT 0,
    monto_solicitado numeric(14,2) NOT NULL,
    CONSTRAINT registro_siniestro_id_rechazo_check CHECK ((id_rechazo = ANY (ARRAY['SI'::bpchar, 'NO'::bpchar])))
);


ALTER TABLE seguro_g30124802.registro_siniestro OWNER TO postgres;

--
-- Name: registro_siniestro_id_registro_siniestro_seq; Type: SEQUENCE; Schema: seguro_g30124802; Owner: postgres
--

CREATE SEQUENCE seguro_g30124802.registro_siniestro_id_registro_siniestro_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE seguro_g30124802.registro_siniestro_id_registro_siniestro_seq OWNER TO postgres;

--
-- Name: registro_siniestro_id_registro_siniestro_seq; Type: SEQUENCE OWNED BY; Schema: seguro_g30124802; Owner: postgres
--

ALTER SEQUENCE seguro_g30124802.registro_siniestro_id_registro_siniestro_seq OWNED BY seguro_g30124802.registro_siniestro.id_registro_siniestro;


--
-- Name: siniestro; Type: TABLE; Schema: seguro_g30124802; Owner: postgres
--

CREATE TABLE seguro_g30124802.siniestro (
    nro_siniestro character varying(15) NOT NULL,
    descripcion_siniestro character varying(120) NOT NULL
);


ALTER TABLE seguro_g30124802.siniestro OWNER TO postgres;

--
-- Name: sucursal; Type: TABLE; Schema: seguro_g30124802; Owner: postgres
--

CREATE TABLE seguro_g30124802.sucursal (
    cod_sucursal character varying(10) NOT NULL,
    nb_sucursal character varying(80) NOT NULL,
    cod_ciudad character varying(10) NOT NULL
);


ALTER TABLE seguro_g30124802.sucursal OWNER TO postgres;

--
-- Name: tipo_producto; Type: TABLE; Schema: seguro_g30124802; Owner: postgres
--

CREATE TABLE seguro_g30124802.tipo_producto (
    cod_tipo_producto character varying(10) NOT NULL,
    nb_tipo_producto character varying(60) NOT NULL
);


ALTER TABLE seguro_g30124802.tipo_producto OWNER TO postgres;

--
-- Name: registro_siniestro id_registro_siniestro; Type: DEFAULT; Schema: seguro_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_g30124802.registro_siniestro ALTER COLUMN id_registro_siniestro SET DEFAULT nextval('seguro_g30124802.registro_siniestro_id_registro_siniestro_seq'::regclass);


--
-- Data for Name: ciudad; Type: TABLE DATA; Schema: seguro_g30124802; Owner: postgres
--

INSERT INTO seguro_g30124802.ciudad VALUES ('CAR', 'Caracas', 'VE');
INSERT INTO seguro_g30124802.ciudad VALUES ('MAR', 'Maracaibo', 'VE');
INSERT INTO seguro_g30124802.ciudad VALUES ('VAL', 'Valencia', 'VE');
INSERT INTO seguro_g30124802.ciudad VALUES ('BQT', 'Barquisimeto', 'VE');
INSERT INTO seguro_g30124802.ciudad VALUES ('GUA', 'Ciudad Guayana', 'VE');
INSERT INTO seguro_g30124802.ciudad VALUES ('MCY', 'Maracay', 'VE');
INSERT INTO seguro_g30124802.ciudad VALUES ('MER', 'Merida', 'VE');
INSERT INTO seguro_g30124802.ciudad VALUES ('BOG', 'Bogota', 'CO');


--
-- Data for Name: cliente; Type: TABLE DATA; Schema: seguro_g30124802; Owner: postgres
--

INSERT INTO seguro_g30124802.cliente VALUES ('C001', 'Curro Tello-Albero', '79315886', '+34 927796266', 'Acceso Genoveva Peláez 90, Huelva, 37278', 'M', 'bernardinoreig@example.com', 'S02');
INSERT INTO seguro_g30124802.cliente VALUES ('C002', 'José Antonio Llamas Linares', '78005426', '+34 924346644', 'Callejón Horacio Casares 76 Piso 8 , Santa Cruz de Tenerife, 24313', 'M', 'alejandra32@example.org', 'S06');
INSERT INTO seguro_g30124802.cliente VALUES ('C003', 'Noemí de Torrents', '21764511', '+34 800464381', 'Cuesta Andrés Felipe Velasco 121 Piso 9 , Sevilla, 21516', 'F', 'hbarcena@example.net', 'S03');
INSERT INTO seguro_g30124802.cliente VALUES ('C004', 'Rafael de Alegria', '23742536', '+34944 103 201', 'Avenida Modesta Haro 1, Guadalajara, 24893', 'M', 'cbayo@example.com', 'S03');
INSERT INTO seguro_g30124802.cliente VALUES ('C005', 'Nélida de Camino', '66518646', '+34849 95 90 92', 'Paseo Jenny Díaz 138, Lugo, 23032', 'F', 'martiatilio@example.net', 'S03');
INSERT INTO seguro_g30124802.cliente VALUES ('C006', 'Lino Bermejo Moles', '63978206', '+34 985 428 672', 'Cañada Blanca Domínguez 5 Apt. 62 , Ceuta, 41184', 'M', 'sebastiandaniel@example.org', 'S07');
INSERT INTO seguro_g30124802.cliente VALUES ('C007', 'Nilda Soler Figuerola', '55188293', '+34 824 26 49 72', 'Calle Goyo Batlle 2, Alicante, 06166', 'F', 'ffonseca@example.com', 'S02');
INSERT INTO seguro_g30124802.cliente VALUES ('C008', 'Rosalva Acuña Valbuena', '48983307', '+34873794021', 'C. de Amaro Salmerón 37 Piso 8 , Ciudad, 16274', 'F', 'conradogras@example.com', 'S05');
INSERT INTO seguro_g30124802.cliente VALUES ('C009', 'Zaira Mariana Piquer Herrera', '40136705', '+34 887 59 84 68', 'Calle de Ciro Simó 965, Ciudad, 37322', 'F', 'malena89@example.net', 'S04');
INSERT INTO seguro_g30124802.cliente VALUES ('C010', 'Paola Sáez Valle', '58112224', '+34806286209', 'Glorieta Nazaret Pera 88 Apt. 69 , La Coruña, 42151', 'F', 'leopoldo00@example.net', 'S07');
INSERT INTO seguro_g30124802.cliente VALUES ('C011', 'Noemí Nereida Coloma Rueda', '73956043', '+34 971 64 25 19', 'Vial Juan Carlos Arrieta 62, Badajoz, 20674', 'F', 'cebrian71@example.org', 'S05');
INSERT INTO seguro_g30124802.cliente VALUES ('C012', 'Belén Guerrero Maldonado', '87472574', '+34841909374', 'Paseo de Marisol Carro 3 Piso 9 , Huelva, 06169', 'F', 'domingopalmer@example.com', 'S08');
INSERT INTO seguro_g30124802.cliente VALUES ('C013', 'Palmira de Cruz', '93941945', '+34820 80 69 80', 'C. Armando Boada 824, Ourense, 49551', 'F', 'eusebiamalo@example.org', 'S04');
INSERT INTO seguro_g30124802.cliente VALUES ('C014', 'Dulce Cáceres Higueras', '84418127', '+34924971454', 'Glorieta de Belén Vigil 73, Alicante, 23971', 'F', 'ealberto@example.net', 'S04');
INSERT INTO seguro_g30124802.cliente VALUES ('C015', 'Carmelo Monreal Elías', '36751923', '+34844 323 260', 'Pasaje Elisabet Arco 50 Apt. 18 , Melilla, 40300', 'M', 'casanovatiburcio@example.org', 'S05');
INSERT INTO seguro_g30124802.cliente VALUES ('C016', 'Silvia Sáenz Calleja', '69575647', '+34885275845', 'Ronda de Jose Francisco Juárez 86, Cáceres, 20653', 'F', 'evergara@example.org', 'S07');
INSERT INTO seguro_g30124802.cliente VALUES ('C017', 'Angélica Ayala Gonzalo', '45196438', '+34823 13 93 65', 'Avenida de Ignacia Campillo 72 Puerta 0 , Almería, 32549', 'F', 'pelayomaxi@example.org', 'S08');
INSERT INTO seguro_g30124802.cliente VALUES ('C018', 'Irma Carnero Rodrigo', '69389988', '+34 946990300', 'Urbanización de Gilberto Quirós 82, Badajoz, 02706', 'F', 'juanito86@example.org', 'S06');
INSERT INTO seguro_g30124802.cliente VALUES ('C019', 'Tecla Simó Chico', '87937756', '+34 882 99 99 22', 'Acceso Ana Cámara 22, Zamora, 09955', 'F', 'hortensia62@example.org', 'S04');
INSERT INTO seguro_g30124802.cliente VALUES ('C020', 'Pastor del Godoy', '55747968', '+34846 514 493', 'Vial Álvaro Naranjo 4 Apt. 44 , Las Palmas, 18255', 'M', 'teresaespinosa@example.org', 'S04');
INSERT INTO seguro_g30124802.cliente VALUES ('C021', 'Flavia Sanjuan Alberola', '50890341', '+34886 256 376', 'Urbanización Cándido Ferrero 49 Apt. 23 , La Rioja, 03928', 'F', 'juanitorosell@example.org', 'S02');
INSERT INTO seguro_g30124802.cliente VALUES ('C022', 'Ester Roman Diéguez', '88000072', '+34821 90 63 13', 'Alameda de Jordana Tovar 42, Las Palmas, 51962', 'F', 'parejaalma@example.com', 'S02');
INSERT INTO seguro_g30124802.cliente VALUES ('C023', 'Jorge del Soler', '40577906', '+34943076431', 'Avenida de Águeda Ballester 25 Apt. 42 , Burgos, 49823', 'M', 'dbautista@example.org', 'S05');
INSERT INTO seguro_g30124802.cliente VALUES ('C024', 'Luna Acosta', '90190615', '+34 871043163', 'Avenida Hernán Crespi 47 Piso 0 , Córdoba, 41124', 'F', 'porfirio69@example.com', 'S05');
INSERT INTO seguro_g30124802.cliente VALUES ('C025', 'Leoncio Vergara Garcés', '24629941', '+34 865 17 63 84', 'Camino de Araceli Novoa 71, Salamanca, 44744', 'M', 'ogimenez@example.com', 'S02');
INSERT INTO seguro_g30124802.cliente VALUES ('C026', 'Chema Noriega Barco', '11301128', '+34980 497 164', 'Cuesta de Martirio Bernad 53, Valencia, 20900', 'M', 'lupitavalentin@example.org', 'S05');
INSERT INTO seguro_g30124802.cliente VALUES ('C027', 'Fidel Pellicer-Costa', '50149805', '+34 815 29 52 13', 'Cuesta Fortunata Hernando 5 Apt. 18 , Girona, 23428', 'M', 'marcaller@example.net', 'S08');
INSERT INTO seguro_g30124802.cliente VALUES ('C028', 'Nando del Flor', '98655846', '+34988 54 16 96', 'Cañada Feliciano Rodrigo 86, Guadalajara, 22118', 'M', 'jcazorla@example.org', 'S03');
INSERT INTO seguro_g30124802.cliente VALUES ('C029', 'Urbano del Alsina', '94808960', '+34827 79 38 40', 'Ronda de Matilde Morillo 11, Valladolid, 42331', 'M', 'camila33@example.net', 'S01');
INSERT INTO seguro_g30124802.cliente VALUES ('C030', 'Pepita de Lledó', '11061143', '+34 966 61 31 77', 'Avenida de Sebastian Ocaña 42, Guipúzcoa, 30959', 'F', 'mateopineiro@example.net', 'S07');
INSERT INTO seguro_g30124802.cliente VALUES ('C031', 'Morena Real Cerro', '10425353', '+34 878493882', 'Rambla de Maximiliano Garmendia 857 Piso 3 , Pontevedra, 24294', 'F', 'joelaviles@example.net', 'S08');
INSERT INTO seguro_g30124802.cliente VALUES ('C032', 'Narciso Olmedo Peñas', '73857972', '+34915 55 57 02', 'Calle Jeremías Prats 28 Piso 0 , Castellón, 03086', 'M', 'bonillajose-antonio@example.com', 'S02');
INSERT INTO seguro_g30124802.cliente VALUES ('C033', 'Rosa María Haro Río', '48958186', '+34807 25 31 35', 'Paseo Edgardo Moya 25, Málaga, 06864', 'F', 'gibertamerica@example.net', 'S04');
INSERT INTO seguro_g30124802.cliente VALUES ('C034', 'Nacio Lumbreras Pagès', '35183117', '+34 880730029', 'Vial de Rico Blasco 757, Ciudad, 46444', 'M', 'rosa-maria42@example.org', 'S02');
INSERT INTO seguro_g30124802.cliente VALUES ('C035', 'Bernarda Granados Baró', '80873930', '+34 872 286 504', 'Vial de Cesar Pou 632 Puerta 4 , Sevilla, 08517', 'F', 'atrujillo@example.org', 'S02');
INSERT INTO seguro_g30124802.cliente VALUES ('C036', 'Cosme Vilar Garriga', '96746614', '+34980338155', 'Pasadizo de Hipólito Avilés 679 Piso 0 , Girona, 04917', 'M', 'jorge88@example.com', 'S04');
INSERT INTO seguro_g30124802.cliente VALUES ('C037', 'Faustino Gelabert Peralta', '15624198', '+34 824 143 099', 'Acceso Marcial Cabo 34 Piso 7 , Guadalajara, 27857', 'M', 'alegrialucila@example.com', 'S01');
INSERT INTO seguro_g30124802.cliente VALUES ('C038', 'Plácido Frutos Cuéllar', '12144802', '+34 739 49 96 63', 'Paseo Cruz Pelayo 88, La Rioja, 14691', 'M', 'maria-jose72@example.org', 'S01');
INSERT INTO seguro_g30124802.cliente VALUES ('C039', 'Aurelio Rico Pinilla', '10495466', '+34880482967', 'Avenida de Horacio Crespo 3, Córdoba, 46724', 'M', 'rosalia51@example.net', 'S03');
INSERT INTO seguro_g30124802.cliente VALUES ('C040', 'Ruperto del Campillo', '31761953', '+34879192539', 'Via de Josefina Galán 68 Puerta 9 , Guadalajara, 38748', 'M', 'hermenegildoroig@example.org', 'S04');
INSERT INTO seguro_g30124802.cliente VALUES ('C041', 'Rómulo Xavier Anaya Cerezo', '59994126', '+34876 401 364', 'Camino de Luciana Sebastián 87, Burgos, 05617', 'M', 'oriana34@example.org', 'S01');
INSERT INTO seguro_g30124802.cliente VALUES ('C042', 'Feliciana Áurea Isern Santamaria', '66941658', '+34 975 634 323', 'Ronda Angelino Pedraza 95, Burgos, 24510', 'F', 'lobojose-luis@example.net', 'S06');
INSERT INTO seguro_g30124802.cliente VALUES ('C043', 'Amanda Berenguer Fernandez', '47977336', '+34 856 870 179', 'Pasaje de Toño Sebastián 49 Puerta 1 , Barcelona, 09961', 'F', 'llorentelorenzo@example.net', 'S08');
INSERT INTO seguro_g30124802.cliente VALUES ('C044', 'Clemente Ocaña Huertas', '25418754', '+34 831 918 923', 'Rambla Graciela Tovar 418 Puerta 3 , Huelva, 22357', 'M', 'almarubio@example.net', 'S08');
INSERT INTO seguro_g30124802.cliente VALUES ('C045', 'Nerea Carmona-Piquer', '31804815', '+34927 93 06 17', 'Pasaje Asdrubal Fonseca 48 Puerta 4 , Vizcaya, 16383', 'F', 'dmorera@example.net', 'S08');
INSERT INTO seguro_g30124802.cliente VALUES ('C046', 'Ciro Ayuso Gomila', '28316095', '+34 902 789 442', 'Alameda de Natanael Herrero 21, Huelva, 43473', 'M', 'tudelaguiomar@example.com', 'S02');
INSERT INTO seguro_g30124802.cliente VALUES ('C047', 'Lupita Tamayo Villar', '94714255', '+34822 76 50 56', 'Pasaje Laura Calderon 44 Apt. 61 , Segovia, 44889', 'F', 'desideriovalcarcel@example.net', 'S03');
INSERT INTO seguro_g30124802.cliente VALUES ('C048', 'Emperatriz Tamara Sales Alemany', '23256323', '+34 882 25 92 01', 'Pasadizo Chuy Escrivá 5, Guipúzcoa, 49419', 'F', 'hermenegildoborrego@example.com', 'S01');
INSERT INTO seguro_g30124802.cliente VALUES ('C049', 'Eugenio Fabra Abellán', '93903820', '+34981 962 107', 'Ronda de Celestina Mur 717 Apt. 32 , Málaga, 50477', 'M', 'roldan82@example.com', 'S05');
INSERT INTO seguro_g30124802.cliente VALUES ('C050', 'Manolo Casanovas Roma', '74746975', '+34 987930985', 'Vial Ibán Murillo 89 Puerta 9 , Burgos, 29816', 'M', 'mariana75@example.com', 'S02');
INSERT INTO seguro_g30124802.cliente VALUES ('C051', 'Desiderio Piña Valentín', '87517194', '+34 820 601 162', 'Cañada Carlos Pedrosa 864, Toledo, 06742', 'M', 'sebastian06@example.com', 'S04');
INSERT INTO seguro_g30124802.cliente VALUES ('C052', 'Venceslás Berrocal Vallejo', '84605359', '+34 844 04 97 76', 'Avenida Bernabé Sáez 577, Granada, 19027', 'M', 'haydeevelazquez@example.com', 'S01');
INSERT INTO seguro_g30124802.cliente VALUES ('C053', 'María Dolores Ferrera Bernad', '48326639', '+34 879044832', 'Plaza Federico Bou 38 Piso 4 , Lugo, 30543', 'F', 'bescobar@example.net', 'S06');
INSERT INTO seguro_g30124802.cliente VALUES ('C054', 'Toni Almagro Cortina', '22966094', '+34 985 067 234', 'Alameda Dionisio Reyes 4 Puerta 2 , Ávila, 15783', 'M', 'blas65@example.com', 'S05');
INSERT INTO seguro_g30124802.cliente VALUES ('C055', 'Guillermo Díez Solé', '87753979', '+34806072289', 'Rambla Serafina Reina 67, Burgos, 26020', 'M', 'geraldotome@example.net', 'S01');
INSERT INTO seguro_g30124802.cliente VALUES ('C056', 'Francisco Álvaro Cañellas Puga', '99935736', '+34887256789', 'Via Lupita Mulet 2, León, 50215', 'M', 'hernandezgerardo@example.org', 'S06');
INSERT INTO seguro_g30124802.cliente VALUES ('C057', 'Flora Mulet Estrada', '58812815', '+34 844150075', 'Calle de Valeria Alvarez 6, Huelva, 26694', 'F', 'beltrannatividad@example.com', 'S05');
INSERT INTO seguro_g30124802.cliente VALUES ('C058', 'José Luis Jose Antonio Falcó Zaragoza', '42397959', '+34972162563', 'Glorieta Modesto Camino 55 Apt. 19 , Ourense, 18232', 'M', 'arroyosilvio@example.net', 'S07');
INSERT INTO seguro_g30124802.cliente VALUES ('C059', 'Yaiza Jover', '32922461', '+34 923 758 737', 'Vial Susanita Toledo 40 Puerta 6 , Guadalajara, 04226', 'F', 'scanellas@example.com', 'S03');
INSERT INTO seguro_g30124802.cliente VALUES ('C060', 'Isabela Sandoval Macias', '91162298', '+34948743902', 'Calle de Estrella Nuñez 8 Apt. 02 , Alicante, 34847', 'F', 'reyes36@example.net', 'S06');
INSERT INTO seguro_g30124802.cliente VALUES ('C061', 'Cleto Piña-Catalá', '74423064', '+34 986383097', 'Calle de Hernando Laguna 19, Albacete, 31605', 'M', 'marquezeladio@example.org', 'S05');
INSERT INTO seguro_g30124802.cliente VALUES ('C062', 'Herminio Arnal Vélez', '90380477', '+34699746879', 'Paseo de Eusebio Herrera 98 Puerta 2 , Segovia, 48449', 'M', 'tere13@example.net', 'S01');
INSERT INTO seguro_g30124802.cliente VALUES ('C063', 'Elvira Múñiz Nevado', '57886675', '+34 823487932', 'Acceso José Ángel Tovar 5 Puerta 2 , Guipúzcoa, 02114', 'F', 'calixta66@example.org', 'S03');
INSERT INTO seguro_g30124802.cliente VALUES ('C064', 'Esther Rodríguez Otero', '91214643', '+34 806204970', 'Pasaje de Amor Moliner 341, Barcelona, 25659', 'F', 'vicente36@example.org', 'S03');
INSERT INTO seguro_g30124802.cliente VALUES ('C065', 'Anna Ballester Martí', '91028743', '+34821 24 58 52', 'Glorieta de José Ángel Palomo 2, Asturias, 15447', 'F', 'yroldan@example.org', 'S04');
INSERT INTO seguro_g30124802.cliente VALUES ('C066', 'Gerónimo Salvà-Palomares', '20295376', '+34902 52 25 25', 'Glorieta de Calixto Pintor 453 Puerta 6 , Badajoz, 18065', 'M', 'edelmira76@example.net', 'S08');
INSERT INTO seguro_g30124802.cliente VALUES ('C067', 'Pastor Batalla-Acedo', '34412018', '+34928 167 152', 'Rambla Gala Rojas 82 Apt. 36 , Lleida, 26521', 'M', 'marisol50@example.org', 'S03');
INSERT INTO seguro_g30124802.cliente VALUES ('C068', 'Mamen Santamaría Novoa', '86726904', '+34871056467', 'Cuesta Vera Rodriguez 45 Apt. 71 , Málaga, 10561', 'F', 'csotelo@example.net', 'S08');
INSERT INTO seguro_g30124802.cliente VALUES ('C069', 'Vinicio Roldán Feliu', '42023627', '+34 947 234 686', 'Callejón de Araceli Perelló 89 Puerta 9 , Albacete, 20738', 'M', 'dolores89@example.net', 'S06');
INSERT INTO seguro_g30124802.cliente VALUES ('C070', 'Marcial Diez Ballester', '29438943', '+34 703778089', 'Acceso Ibán Escrivá 52, Ceuta, 13036', 'M', 'marcoslorenzo@example.com', 'S03');
INSERT INTO seguro_g30124802.cliente VALUES ('C071', 'Gala Exposito', '78812478', '+34 923 394 237', 'Cañada de Jose Antonio Morera 34, Palencia, 30681', 'F', 'antonmariana@example.com', 'S05');
INSERT INTO seguro_g30124802.cliente VALUES ('C072', 'Carmen Solano Mur', '38694036', '+34 821 361 811', 'Plaza de Jimena Bermúdez 8 Apt. 05 , Córdoba, 43603', 'F', 'reigdaniel@example.org', 'S03');
INSERT INTO seguro_g30124802.cliente VALUES ('C073', 'Fátima Alemán Saura', '88097178', '+34723 83 78 47', 'Ronda Goyo Mateu 9, Barcelona, 34666', 'F', 'climacomarin@example.org', 'S04');
INSERT INTO seguro_g30124802.cliente VALUES ('C074', 'Noé Gisbert Quirós', '46312641', '+34807 12 41 11', 'Cañada Arcelia Tormo 46 Puerta 5 , Santa Cruz de Tenerife, 02058', 'M', 'andresbarbero@example.org', 'S01');
INSERT INTO seguro_g30124802.cliente VALUES ('C075', 'Luis Roca-Bárcena', '35912336', '+34 872 880 820', 'Plaza Isabel Villar 88, Pontevedra, 03518', 'M', 'albert66@example.net', 'S02');
INSERT INTO seguro_g30124802.cliente VALUES ('C076', 'Lucho Carbonell Aparicio', '44229237', '+34985 57 63 13', 'C. de Hector Torrecilla 76, Lleida, 50563', 'M', 'dominguezalexandra@example.com', 'S02');
INSERT INTO seguro_g30124802.cliente VALUES ('C077', 'Jesús del Priego', '65006253', '+34 988 113 185', 'Alameda de Evaristo Morán 85, Córdoba, 24977', 'M', 'qanton@example.net', 'S01');
INSERT INTO seguro_g30124802.cliente VALUES ('C078', 'Eduardo Sotelo Arias', '62237063', '+34 800328187', 'Pasaje Nieves Estevez 47, Cantabria, 36363', 'M', 'psandoval@example.org', 'S07');
INSERT INTO seguro_g30124802.cliente VALUES ('C079', 'Rogelio de Rosales', '61951557', '+34824 25 02 00', 'Glorieta de Andrés Parejo 85 Apt. 13 , Burgos, 14871', 'M', 'wprado@example.org', 'S02');
INSERT INTO seguro_g30124802.cliente VALUES ('C080', 'Lourdes de Abella', '98164384', '+34 949 128 411', 'Camino Remedios Porras 129, Burgos, 22944', 'F', 'brunildamascaro@example.com', 'S04');
INSERT INTO seguro_g30124802.cliente VALUES ('C081', 'Quique Mercader Hernando', '10408755', '+34 876 304 168', 'Via de Alberto Grande 480 Apt. 53 , Valladolid, 25493', 'M', 'ragustin@example.net', 'S08');
INSERT INTO seguro_g30124802.cliente VALUES ('C082', 'María Cristina Ruperta Higueras Corral', '50733856', '+34901649549', 'Rambla Loreto Espada 12 Piso 0 , Melilla, 49102', 'F', 'eva-mariaferrandiz@example.com', 'S04');
INSERT INTO seguro_g30124802.cliente VALUES ('C083', 'Eva Mesa Vergara', '80299053', '+34 803 41 28 41', 'Rambla Teo Cañizares 69, Álava, 44977', 'F', 'aureaaguilera@example.org', 'S05');
INSERT INTO seguro_g30124802.cliente VALUES ('C084', 'Jacobo Buendía Galan', '14425523', '+34849 95 43 62', 'Glorieta Fanny Giralt 21, Guipúzcoa, 45961', 'M', 'cristiansarabia@example.net', 'S03');
INSERT INTO seguro_g30124802.cliente VALUES ('C085', 'Adalberto de Peralta', '26855302', '+34 714 425 163', 'Cañada Edelmira Girona 809 Piso 0 , Navarra, 46585', 'M', 'ymelendez@example.com', 'S07');
INSERT INTO seguro_g30124802.cliente VALUES ('C086', 'Isaura Marquez Castro', '11920949', '+34988490570', 'Pasaje de Íñigo Marco 38, Málaga, 15058', 'F', 'porterorosalinda@example.org', 'S05');
INSERT INTO seguro_g30124802.cliente VALUES ('C087', 'Sarita Martinez Canet', '92477030', '+34921 554 645', 'Paseo de Josué Gonzalez 6 Piso 3 , Valladolid, 46902', 'F', 'colompalmira@example.com', 'S01');
INSERT INTO seguro_g30124802.cliente VALUES ('C088', 'Eli Roda Lucas', '30915231', '+34925172703', 'Callejón Valeria Berenguer 3, La Coruña, 23877', 'F', 'miriamamoros@example.net', 'S07');
INSERT INTO seguro_g30124802.cliente VALUES ('C089', 'Ileana Hernandez Valentín', '42972727', '+34 986 89 09 80', 'Pasadizo de Silvio Boada 38 Apt. 18 , Alicante, 10617', 'F', 'campilloprimitiva@example.com', 'S03');
INSERT INTO seguro_g30124802.cliente VALUES ('C090', 'Cloe Cecilia Tolosa Rico', '11601326', '+34980 69 78 50', 'Alameda Guiomar Murillo 63 Apt. 38 , Guipúzcoa, 17645', 'F', 'calixto76@example.org', 'S06');
INSERT INTO seguro_g30124802.cliente VALUES ('C091', 'Ruben Guerrero Toledo', '58961263', '+34946151698', 'Via de Olimpia Ródenas 141 Apt. 34 , Toledo, 43430', 'M', 'arranzagustina@example.org', 'S04');
INSERT INTO seguro_g30124802.cliente VALUES ('C092', 'Leoncio Balaguer Alonso', '86606854', '+34 971 33 14 67', 'C. de Lorenzo Lerma 794, Madrid, 17876', 'M', 'lunariquelme@example.org', 'S02');
INSERT INTO seguro_g30124802.cliente VALUES ('C093', 'Fidel Gámez Sierra', '41924262', '+34 976 13 15 70', 'Cañada de Jenny Amigó 350 Piso 4 , Valencia, 47894', 'M', 'corneliopulido@example.com', 'S07');
INSERT INTO seguro_g30124802.cliente VALUES ('C094', 'Lupita Leonor Fonseca Solé', '18178201', '+34 744993508', 'Via Ignacio Chico 58 Puerta 5 , Girona, 37424', 'F', 'candelasfigueroa@example.net', 'S04');
INSERT INTO seguro_g30124802.cliente VALUES ('C095', 'Matías Losada', '17175613', '+34928 279 729', 'Via Rosalva Alegria 65 Puerta 7 , Huelva, 14960', 'M', 'jeronimo80@example.net', 'S05');
INSERT INTO seguro_g30124802.cliente VALUES ('C096', 'Maite Doménech Beltrán', '95821923', '+34982 278 467', 'Calle Teresa Rosselló 76, Jaén, 41723', 'F', 'marcelino30@example.net', 'S05');
INSERT INTO seguro_g30124802.cliente VALUES ('C097', 'Águeda Antón Jaén', '59218957', '+34842 609 259', 'Glorieta Consuelo Boada 71, Badajoz, 19816', 'F', 'nicolas85@example.com', 'S05');
INSERT INTO seguro_g30124802.cliente VALUES ('C098', 'Nacio Castell Mateo', '66557317', '+34 985313856', 'Avenida de Rosa Peñalver 20, Almería, 03036', 'M', 'otiliapalomares@example.net', 'S08');
INSERT INTO seguro_g30124802.cliente VALUES ('C099', 'Augusto Martínez Rosell', '10609402', '+34 953026589', 'C. de Efraín Quiroga 73 Apt. 19 , Sevilla, 18984', 'M', 'ovidiolloret@example.net', 'S02');
INSERT INTO seguro_g30124802.cliente VALUES ('C100', 'Ligia Aznar-Barrera', '69925839', '+34980 218 090', 'Cañada Calixta Bernal 60 Puerta 3 , Álava, 31426', 'F', 'ceferinosola@example.com', 'S07');
INSERT INTO seguro_g30124802.cliente VALUES ('C101', 'Estela Roda', '43314371', '+34 843782200', 'Avenida de Julia Iborra 930, Castellón, 16131', 'F', 'sanmartineduardo@example.net', 'S08');
INSERT INTO seguro_g30124802.cliente VALUES ('C102', 'Ruy Castejón Alarcón', '30073238', '+34885988691', 'Ronda de Áurea Company 97, Santa Cruz de Tenerife, 32112', 'M', 'fabregatclimaco@example.net', 'S05');
INSERT INTO seguro_g30124802.cliente VALUES ('C103', 'Aristides Benavente', '65012355', '+34827260102', 'Alameda de Gerardo Garcés 367, Córdoba, 51983', 'M', 'vianaenrique@example.com', 'S08');
INSERT INTO seguro_g30124802.cliente VALUES ('C104', 'Ligia Arranz Isern', '70045714', '+34695 00 77 31', 'C. Aroa Barón 888, Cantabria, 13670', 'F', 'ezequiel22@example.org', 'S01');
INSERT INTO seguro_g30124802.cliente VALUES ('C105', 'Ariel Dalmau Comas', '81746297', '+34852 44 05 64', 'Vial de Yaiza Cal 16, Pontevedra, 12973', 'M', 'evaristoespana@example.com', 'S07');
INSERT INTO seguro_g30124802.cliente VALUES ('C106', 'Gregorio Escalona Heras', '39792887', '+34741 857 553', 'Paseo de Reina Alvarado 3, Málaga, 03161', 'M', 'barrenamarisa@example.org', 'S01');
INSERT INTO seguro_g30124802.cliente VALUES ('C107', 'Vito Barberá Carpio', '53736793', '+34 836410096', 'Pasadizo de María Pilar Mate 114 Piso 5 , Ourense, 49435', 'M', 'azucenarovira@example.net', 'S06');
INSERT INTO seguro_g30124802.cliente VALUES ('C108', 'Candelario Giralt Cobo', '29598049', '+34 984 323 850', 'Cuesta Gabino Vilaplana 631 Piso 6 , Badajoz, 42310', 'M', 'adeliagarzon@example.com', 'S04');
INSERT INTO seguro_g30124802.cliente VALUES ('C109', 'Amada Berenguer Riquelme', '35848788', '+34 881 80 73 48', 'Urbanización de Pacífica Bernad 1, Girona, 34180', 'F', 'daniel06@example.com', 'S04');
INSERT INTO seguro_g30124802.cliente VALUES ('C110', 'Marina Martín Moles', '89189038', '+34976 026 941', 'Ronda de Cloe Pacheco 638 Piso 4 , Lugo, 09521', 'F', 'ccano@example.com', 'S04');
INSERT INTO seguro_g30124802.cliente VALUES ('C111', 'Lidia Núñez Almeida', '20798121', '+34 820029964', 'Camino Rodrigo Bueno 190, La Coruña, 12914', 'F', 'moraledamatilde@example.com', 'S04');
INSERT INTO seguro_g30124802.cliente VALUES ('C112', 'Aurora del Rebollo', '47936417', '+34902 42 91 73', 'Pasaje Raimundo Molina 39, Castellón, 17731', 'F', 'sanzatilio@example.net', 'S05');
INSERT INTO seguro_g30124802.cliente VALUES ('C113', 'Ariel Olivera Lucas', '46133065', '+34 981 719 848', 'Callejón José Mari Frutos 72, Toledo, 36470', 'F', 'barcovenceslas@example.net', 'S01');
INSERT INTO seguro_g30124802.cliente VALUES ('C114', 'Eladio Goicoechea-Pozuelo', '38683746', '+34 928 177 321', 'C. Miguel Ángel Ibáñez 17 Apt. 31 , Badajoz, 51758', 'M', 'rosendonogueira@example.net', 'S03');
INSERT INTO seguro_g30124802.cliente VALUES ('C115', 'Silvia Ferrero Castellanos', '14819337', '+34826 30 23 61', 'Plaza de Cipriano Lobo 6 Apt. 30 , La Rioja, 47429', 'F', 'acostaoctavio@example.com', 'S08');
INSERT INTO seguro_g30124802.cliente VALUES ('C116', 'Viviana Sofía Ramón Cordero', '76639885', '+34 708646884', 'Via Hugo Ocaña 557 Puerta 2 , Vizcaya, 31277', 'F', 'horacio89@example.com', 'S07');
INSERT INTO seguro_g30124802.cliente VALUES ('C117', 'Abigaíl Roldan Alemany', '86410928', '+34985226175', 'Via de Vasco Molins 16 Piso 1 , Murcia, 07986', 'F', 'jennyvergara@example.org', 'S03');
INSERT INTO seguro_g30124802.cliente VALUES ('C118', 'Candelaria Caro', '99878996', '+34950891888', 'Cañada Encarna Valverde 94 Puerta 1 , Madrid, 44542', 'F', 'perla74@example.net', 'S02');
INSERT INTO seguro_g30124802.cliente VALUES ('C119', 'Imelda Velasco Llorente', '27385381', '+34 922 90 01 92', 'Cuesta Fortunata Miró 21 Piso 4 , Salamanca, 09731', 'F', 'mros@example.net', 'S01');
INSERT INTO seguro_g30124802.cliente VALUES ('C120', 'Álvaro Pareja Ayuso', '64228239', '+34 987 353 875', 'Ronda de Noemí Alcaraz 34, Murcia, 06773', 'M', 'dpelayo@example.net', 'S03');


--
-- Data for Name: contrato; Type: TABLE DATA; Schema: seguro_g30124802; Owner: postgres
--

INSERT INTO seguro_g30124802.contrato VALUES ('CT00001', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00002', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00003', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00004', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00005', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00006', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00007', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00008', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00009', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00010', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00011', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00012', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00013', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00014', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00015', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00016', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00017', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00018', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00019', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00020', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00021', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00022', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00023', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00024', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00025', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00026', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00027', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00028', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00029', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00030', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00031', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00032', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00033', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00034', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00035', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00036', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00037', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00038', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00039', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00040', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00041', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00042', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00043', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00044', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00045', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00046', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00047', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00048', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00049', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00050', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00051', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00052', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00053', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00054', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00055', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00056', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00057', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00058', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00059', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00060', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00061', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00062', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00063', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00064', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00065', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00066', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00067', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00068', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00069', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00070', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00071', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00072', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00073', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00074', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00075', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00076', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00077', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00078', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00079', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00080', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00081', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00082', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00083', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00084', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00085', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00086', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00087', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00088', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00089', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00090', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00091', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00092', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00093', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00094', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00095', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00096', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00097', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00098', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00099', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00100', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00101', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00102', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00103', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00104', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00105', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00106', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00107', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00108', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00109', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00110', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00111', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00112', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00113', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00114', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00115', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00116', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00117', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00118', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00119', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00120', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00121', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00122', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00123', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00124', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00125', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00126', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00127', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00128', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00129', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00130', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00131', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00132', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00133', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00134', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00135', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00136', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00137', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00138', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00139', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00140', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00141', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00142', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00143', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00144', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00145', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00146', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00147', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00148', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00149', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00150', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00151', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00152', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00153', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00154', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00155', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00156', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00157', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00158', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00159', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00160', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00161', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00162', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00163', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00164', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00165', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00166', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00167', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00168', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00169', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00170', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00171', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00172', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00173', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00174', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00175', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00176', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00177', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00178', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00179', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00180', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00181', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00182', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00183', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00184', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00185', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00186', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00187', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00188', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00189', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00190', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00191', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00192', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00193', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00194', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00195', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00196', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00197', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00198', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00199', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00200', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00201', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00202', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00203', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00204', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00205', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00206', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00207', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00208', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00209', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00210', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00211', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00212', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00213', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00214', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00215', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00216', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00217', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00218', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00219', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00220', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00221', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00222', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00223', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00224', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00225', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00226', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00227', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00228', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00229', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00230', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00231', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00232', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00233', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00234', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00235', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00236', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00237', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00238', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00239', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00240', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00241', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00242', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00243', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00244', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00245', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00246', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00247', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00248', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00249', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00250', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00251', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00252', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00253', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00254', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00255', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00256', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00257', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00258', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00259', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00260', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00261', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00262', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00263', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00264', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00265', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00266', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00267', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00268', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00269', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00270', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00271', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00272', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00273', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00274', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00275', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00276', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00277', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00278', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00279', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00280', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00281', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00282', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00283', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00284', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00285', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00286', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00287', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00288', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00289', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00290', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00291', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00292', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00293', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00294', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00295', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00296', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00297', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00298', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00299', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00300', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00301', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00302', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00303', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00304', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00305', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00306', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00307', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00308', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00309', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00310', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00311', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00312', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00313', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00314', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00315', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00316', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00317', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00318', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00319', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00320', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00321', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00322', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00323', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00324', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00325', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00326', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00327', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00328', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00329', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00330', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00331', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00332', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00333', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00334', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00335', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00336', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00337', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00338', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00339', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00340', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00341', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00342', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00343', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00344', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00345', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00346', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00347', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00348', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00349', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00350', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00351', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00352', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00353', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00354', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00355', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00356', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00357', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00358', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00359', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00360', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00361', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00362', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00363', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00364', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00365', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00366', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00367', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00368', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00369', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00370', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00371', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00372', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00373', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00374', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00375', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00376', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00377', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00378', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00379', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00380', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00381', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00382', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00383', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00384', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00385', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00386', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00387', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00388', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00389', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00390', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00391', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00392', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00393', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00394', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00395', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00396', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00397', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00398', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00399', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00400', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00401', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00402', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00403', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00404', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00405', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00406', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00407', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00408', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00409', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00410', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00411', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00412', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00413', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00414', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00415', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00416', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00417', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00418', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00419', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00420', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00421', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00422', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00423', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00424', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00425', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00426', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00427', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00428', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00429', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00430', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00431', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00432', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00433', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00434', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00435', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00436', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00437', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00438', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00439', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00440', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00441', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00442', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00443', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00444', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00445', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00446', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00447', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00448', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00449', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00450', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00451', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00452', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00453', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00454', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00455', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00456', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00457', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00458', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00459', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00460', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00461', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00462', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00463', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00464', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00465', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00466', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00467', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00468', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00469', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00470', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00471', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00472', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00473', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00474', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00475', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00476', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00477', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00478', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00479', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00480', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00481', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00482', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00483', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00484', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00485', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00486', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00487', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00488', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00489', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00490', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00491', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00492', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00493', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00494', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00495', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00496', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00497', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00498', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00499', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00500', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00501', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00502', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00503', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00504', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00505', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00506', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00507', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00508', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00509', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00510', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00511', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00512', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00513', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00514', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00515', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00516', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00517', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00518', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00519', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00520', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00521', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00522', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00523', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00524', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00525', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00526', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00527', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00528', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00529', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00530', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00531', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00532', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00533', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00534', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00535', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00536', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00537', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00538', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00539', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00540', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00541', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00542', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00543', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00544', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00545', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00546', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00547', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00548', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00549', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00550', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00551', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00552', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00553', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00554', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00555', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00556', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00557', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00558', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00559', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00560', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00561', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00562', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00563', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00564', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00565', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00566', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00567', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00568', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00569', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00570', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00571', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00572', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00573', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00574', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00575', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00576', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00577', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00578', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00579', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00580', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00581', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00582', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00583', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00584', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00585', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00586', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00587', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00588', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00589', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00590', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00591', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00592', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00593', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00594', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00595', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00596', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00597', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00598', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00599', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00600', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00601', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00602', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00603', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00604', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00605', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00606', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00607', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00608', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00609', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00610', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00611', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00612', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00613', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00614', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00615', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00616', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00617', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00618', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00619', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00620', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00621', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00622', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00623', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00624', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00625', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00626', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00627', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00628', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00629', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00630', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00631', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00632', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00633', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00634', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00635', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00636', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00637', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00638', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00639', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00640', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00641', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00642', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00643', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00644', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00645', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00646', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00647', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00648', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00649', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00650', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00651', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00652', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00653', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00654', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00655', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00656', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00657', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00658', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00659', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00660', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00661', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00662', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00663', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00664', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00665', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00666', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00667', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00668', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00669', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00670', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00671', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00672', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00673', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00674', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00675', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00676', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00677', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00678', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00679', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00680', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00681', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00682', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00683', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00684', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00685', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00686', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00687', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00688', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00689', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00690', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00691', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00692', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00693', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00694', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00695', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00696', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00697', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00698', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00699', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00700', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00701', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00702', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00703', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00704', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00705', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00706', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00707', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00708', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00709', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00710', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00711', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00712', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00713', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00714', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00715', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00716', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00717', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00718', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00719', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00720', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00721', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00722', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00723', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00724', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00725', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00726', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00727', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00728', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00729', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00730', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00731', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00732', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00733', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00734', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00735', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00736', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00737', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00738', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00739', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00740', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00741', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00742', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00743', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00744', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00745', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00746', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00747', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00748', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00749', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00750', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00751', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00752', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00753', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00754', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00755', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00756', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00757', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00758', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00759', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00760', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00761', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00762', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00763', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00764', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00765', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00766', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00767', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00768', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00769', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00770', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00771', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00772', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00773', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00774', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00775', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00776', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00777', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00778', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00779', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00780', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00781', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00782', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00783', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00784', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00785', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00786', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00787', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00788', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00789', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00790', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00791', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00792', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00793', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00794', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00795', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00796', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00797', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00798', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00799', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00800', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00801', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00802', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00803', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00804', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00805', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00806', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00807', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00808', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00809', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00810', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00811', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00812', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00813', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00814', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00815', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00816', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00817', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00818', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00819', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00820', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00821', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00822', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00823', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00824', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00825', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00826', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00827', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00828', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00829', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00830', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00831', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00832', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00833', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00834', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00835', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00836', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00837', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00838', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00839', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00840', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00841', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00842', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00843', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00844', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00845', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00846', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00847', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00848', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00849', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00850', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00851', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00852', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00853', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00854', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00855', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00856', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00857', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00858', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00859', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00860', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00861', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00862', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00863', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00864', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00865', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00866', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00867', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00868', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00869', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00870', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00871', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00872', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00873', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00874', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00875', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00876', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00877', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00878', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00879', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00880', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00881', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00882', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00883', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00884', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00885', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00886', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00887', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00888', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00889', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00890', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00891', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00892', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00893', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00894', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00895', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00896', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00897', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00898', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00899', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00900', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00901', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00902', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00903', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00904', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00905', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00906', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00907', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00908', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00909', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00910', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00911', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00912', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00913', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00914', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00915', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00916', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00917', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00918', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00919', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00920', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00921', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00922', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00923', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00924', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00925', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00926', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00927', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00928', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00929', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00930', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00931', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00932', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00933', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00934', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00935', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00936', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00937', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00938', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00939', 'Contrato de responsabilidad civil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00940', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00941', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00942', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00943', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00944', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00945', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00946', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00947', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00948', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00949', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00950', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00951', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00952', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00953', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00954', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00955', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00956', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00957', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00958', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00959', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00960', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00961', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00962', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00963', 'Contrato de salud');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00964', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00965', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00966', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00967', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00968', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00969', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00970', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00971', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00972', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00973', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00974', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00975', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00976', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00977', 'Contrato de accidentes personales');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00978', 'Contrato de transporte de carga');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00979', 'Contrato de hogar');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00980', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00981', 'Contrato de vida');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00982', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00983', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00984', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00985', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00986', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00987', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00988', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00989', 'Contrato de automovil');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00990', 'Contrato de credito y caucion');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00991', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00992', 'Contrato de asistencia educativa');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00993', 'Contrato de viaje');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00994', 'Contrato de robo');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00995', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00996', 'Contrato de incendios');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00997', 'Contrato de mascotas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00998', 'Contrato de fianzas');
INSERT INTO seguro_g30124802.contrato VALUES ('CT00999', 'Contrato de equipos electronicos');
INSERT INTO seguro_g30124802.contrato VALUES ('CT01000', 'Contrato de incendios');


--
-- Data for Name: evaluacion_servicio; Type: TABLE DATA; Schema: seguro_g30124802; Owner: postgres
--

INSERT INTO seguro_g30124802.evaluacion_servicio VALUES (1, 'Malo');
INSERT INTO seguro_g30124802.evaluacion_servicio VALUES (2, 'Regular');
INSERT INTO seguro_g30124802.evaluacion_servicio VALUES (3, 'Bueno');
INSERT INTO seguro_g30124802.evaluacion_servicio VALUES (4, 'Muy Bueno');
INSERT INTO seguro_g30124802.evaluacion_servicio VALUES (5, 'Excelente');


--
-- Data for Name: pais; Type: TABLE DATA; Schema: seguro_g30124802; Owner: postgres
--

INSERT INTO seguro_g30124802.pais VALUES ('VE', 'Venezuela');
INSERT INTO seguro_g30124802.pais VALUES ('CO', 'Colombia');


--
-- Data for Name: producto; Type: TABLE DATA; Schema: seguro_g30124802; Owner: postgres
--

INSERT INTO seguro_g30124802.producto VALUES ('P01', 'Automovil', 'Poliza de seguro de automovil', 'TP02', 5);
INSERT INTO seguro_g30124802.producto VALUES ('P02', 'Salud', 'Poliza de seguro de salud', 'TP01', 3);
INSERT INTO seguro_g30124802.producto VALUES ('P03', 'Vida', 'Poliza de seguro de vida', 'TP01', 4);
INSERT INTO seguro_g30124802.producto VALUES ('P04', 'Hogar', 'Poliza de seguro de hogar', 'TP03', 3);
INSERT INTO seguro_g30124802.producto VALUES ('P05', 'Incendios', 'Poliza de seguro de incendios', 'TP03', 5);
INSERT INTO seguro_g30124802.producto VALUES ('P06', 'Credito y Caucion', 'Poliza de seguro de credito y caucion', 'TP03', 5);
INSERT INTO seguro_g30124802.producto VALUES ('P07', 'Robo', 'Poliza de seguro de robo', 'TP02', 5);
INSERT INTO seguro_g30124802.producto VALUES ('P08', 'Accidentes Personales', 'Poliza de seguro de accidentes personales', 'TP01', 4);
INSERT INTO seguro_g30124802.producto VALUES ('P09', 'Viaje', 'Poliza de seguro de viaje', 'TP01', 4);
INSERT INTO seguro_g30124802.producto VALUES ('P10', 'Responsabilidad Civil', 'Poliza de seguro de responsabilidad civil', 'TP02', 5);
INSERT INTO seguro_g30124802.producto VALUES ('P11', 'Equipos Electronicos', 'Poliza de seguro de equipos electronicos', 'TP03', 5);
INSERT INTO seguro_g30124802.producto VALUES ('P12', 'Transporte de Carga', 'Poliza de seguro de transporte de carga', 'TP02', 4);
INSERT INTO seguro_g30124802.producto VALUES ('P13', 'Fianzas', 'Poliza de seguro de fianzas', 'TP04', 3);
INSERT INTO seguro_g30124802.producto VALUES ('P14', 'Mascotas', 'Poliza de seguro de mascotas', 'TP01', 4);
INSERT INTO seguro_g30124802.producto VALUES ('P15', 'Asistencia Educativa', 'Poliza de seguro de asistencia educativa', 'TP04', 4);


--
-- Data for Name: recomienda; Type: TABLE DATA; Schema: seguro_g30124802; Owner: postgres
--

INSERT INTO seguro_g30124802.recomienda VALUES ('C034', 'P01', 1, 'NO', '2023-04-24');
INSERT INTO seguro_g30124802.recomienda VALUES ('C106', 'P04', 4, 'SI', '2024-08-30');
INSERT INTO seguro_g30124802.recomienda VALUES ('C076', 'P01', 1, 'NO', '2026-04-19');
INSERT INTO seguro_g30124802.recomienda VALUES ('C010', 'P11', 3, 'SI', '2025-01-30');
INSERT INTO seguro_g30124802.recomienda VALUES ('C045', 'P02', 4, 'SI', '2023-10-24');
INSERT INTO seguro_g30124802.recomienda VALUES ('C093', 'P03', 4, 'SI', '2026-05-30');
INSERT INTO seguro_g30124802.recomienda VALUES ('C073', 'P03', 5, 'SI', '2024-09-20');
INSERT INTO seguro_g30124802.recomienda VALUES ('C021', 'P13', 4, 'SI', '2024-05-18');
INSERT INTO seguro_g30124802.recomienda VALUES ('C066', 'P14', 4, 'SI', '2025-11-09');
INSERT INTO seguro_g30124802.recomienda VALUES ('C093', 'P10', 2, 'NO', '2025-08-06');
INSERT INTO seguro_g30124802.recomienda VALUES ('C100', 'P05', 2, 'NO', '2023-11-25');
INSERT INTO seguro_g30124802.recomienda VALUES ('C032', 'P03', 3, 'SI', '2025-03-08');
INSERT INTO seguro_g30124802.recomienda VALUES ('C082', 'P08', 3, 'SI', '2023-03-08');
INSERT INTO seguro_g30124802.recomienda VALUES ('C109', 'P14', 2, 'NO', '2025-05-02');
INSERT INTO seguro_g30124802.recomienda VALUES ('C107', 'P10', 2, 'NO', '2025-08-28');
INSERT INTO seguro_g30124802.recomienda VALUES ('C096', 'P08', 5, 'SI', '2025-06-20');
INSERT INTO seguro_g30124802.recomienda VALUES ('C054', 'P04', 2, 'NO', '2024-06-22');
INSERT INTO seguro_g30124802.recomienda VALUES ('C120', 'P09', 2, 'NO', '2025-11-10');
INSERT INTO seguro_g30124802.recomienda VALUES ('C007', 'P04', 3, 'SI', '2024-06-24');
INSERT INTO seguro_g30124802.recomienda VALUES ('C108', 'P03', 2, 'NO', '2025-03-29');
INSERT INTO seguro_g30124802.recomienda VALUES ('C062', 'P02', 3, 'SI', '2025-02-12');
INSERT INTO seguro_g30124802.recomienda VALUES ('C015', 'P12', 5, 'SI', '2026-02-17');
INSERT INTO seguro_g30124802.recomienda VALUES ('C103', 'P13', 3, 'SI', '2023-01-29');
INSERT INTO seguro_g30124802.recomienda VALUES ('C107', 'P01', 4, 'SI', '2023-11-26');
INSERT INTO seguro_g30124802.recomienda VALUES ('C019', 'P10', 2, 'NO', '2024-06-17');
INSERT INTO seguro_g30124802.recomienda VALUES ('C099', 'P10', 2, 'NO', '2026-03-12');
INSERT INTO seguro_g30124802.recomienda VALUES ('C087', 'P03', 4, 'SI', '2025-01-05');
INSERT INTO seguro_g30124802.recomienda VALUES ('C091', 'P05', 3, 'SI', '2024-04-17');
INSERT INTO seguro_g30124802.recomienda VALUES ('C047', 'P10', 5, 'SI', '2025-09-14');
INSERT INTO seguro_g30124802.recomienda VALUES ('C059', 'P13', 5, 'SI', '2024-11-28');
INSERT INTO seguro_g30124802.recomienda VALUES ('C085', 'P08', 4, 'SI', '2023-02-10');
INSERT INTO seguro_g30124802.recomienda VALUES ('C022', 'P10', 4, 'SI', '2024-11-10');
INSERT INTO seguro_g30124802.recomienda VALUES ('C108', 'P12', 5, 'SI', '2025-11-02');
INSERT INTO seguro_g30124802.recomienda VALUES ('C029', 'P11', 4, 'SI', '2024-10-30');
INSERT INTO seguro_g30124802.recomienda VALUES ('C029', 'P03', 3, 'SI', '2024-03-30');
INSERT INTO seguro_g30124802.recomienda VALUES ('C055', 'P13', 4, 'SI', '2023-01-27');
INSERT INTO seguro_g30124802.recomienda VALUES ('C062', 'P08', 5, 'SI', '2025-09-25');
INSERT INTO seguro_g30124802.recomienda VALUES ('C103', 'P07', 3, 'SI', '2023-02-28');
INSERT INTO seguro_g30124802.recomienda VALUES ('C102', 'P12', 4, 'SI', '2024-04-13');
INSERT INTO seguro_g30124802.recomienda VALUES ('C001', 'P05', 2, 'NO', '2025-06-06');
INSERT INTO seguro_g30124802.recomienda VALUES ('C007', 'P11', 5, 'SI', '2025-08-03');
INSERT INTO seguro_g30124802.recomienda VALUES ('C069', 'P01', 5, 'SI', '2024-03-20');
INSERT INTO seguro_g30124802.recomienda VALUES ('C027', 'P02', 4, 'SI', '2025-04-06');
INSERT INTO seguro_g30124802.recomienda VALUES ('C120', 'P05', 5, 'SI', '2024-01-15');
INSERT INTO seguro_g30124802.recomienda VALUES ('C021', 'P06', 2, 'NO', '2025-09-15');
INSERT INTO seguro_g30124802.recomienda VALUES ('C006', 'P10', 5, 'SI', '2024-09-30');
INSERT INTO seguro_g30124802.recomienda VALUES ('C007', 'P09', 4, 'SI', '2023-06-04');
INSERT INTO seguro_g30124802.recomienda VALUES ('C024', 'P06', 5, 'SI', '2023-06-21');
INSERT INTO seguro_g30124802.recomienda VALUES ('C011', 'P06', 4, 'SI', '2023-09-15');
INSERT INTO seguro_g30124802.recomienda VALUES ('C013', 'P15', 4, 'SI', '2025-06-09');
INSERT INTO seguro_g30124802.recomienda VALUES ('C065', 'P06', 4, 'SI', '2023-02-23');
INSERT INTO seguro_g30124802.recomienda VALUES ('C009', 'P14', 4, 'SI', '2024-05-16');
INSERT INTO seguro_g30124802.recomienda VALUES ('C031', 'P01', 5, 'SI', '2024-10-15');
INSERT INTO seguro_g30124802.recomienda VALUES ('C010', 'P09', 3, 'SI', '2024-09-30');
INSERT INTO seguro_g30124802.recomienda VALUES ('C085', 'P12', 2, 'NO', '2025-07-03');
INSERT INTO seguro_g30124802.recomienda VALUES ('C070', 'P13', 4, 'SI', '2024-12-16');
INSERT INTO seguro_g30124802.recomienda VALUES ('C018', 'P05', 2, 'NO', '2024-07-12');
INSERT INTO seguro_g30124802.recomienda VALUES ('C059', 'P04', 3, 'SI', '2024-10-16');
INSERT INTO seguro_g30124802.recomienda VALUES ('C019', 'P15', 4, 'SI', '2023-11-10');
INSERT INTO seguro_g30124802.recomienda VALUES ('C106', 'P10', 5, 'SI', '2024-05-18');
INSERT INTO seguro_g30124802.recomienda VALUES ('C090', 'P03', 4, 'SI', '2025-07-08');
INSERT INTO seguro_g30124802.recomienda VALUES ('C015', 'P01', 5, 'SI', '2025-10-10');
INSERT INTO seguro_g30124802.recomienda VALUES ('C091', 'P07', 4, 'SI', '2025-06-05');
INSERT INTO seguro_g30124802.recomienda VALUES ('C043', 'P02', 3, 'SI', '2025-05-04');
INSERT INTO seguro_g30124802.recomienda VALUES ('C085', 'P11', 3, 'SI', '2026-02-14');
INSERT INTO seguro_g30124802.recomienda VALUES ('C034', 'P10', 2, 'NO', '2024-05-20');
INSERT INTO seguro_g30124802.recomienda VALUES ('C006', 'P06', 1, 'NO', '2023-06-10');
INSERT INTO seguro_g30124802.recomienda VALUES ('C044', 'P08', 5, 'SI', '2025-10-22');
INSERT INTO seguro_g30124802.recomienda VALUES ('C064', 'P01', 4, 'SI', '2023-10-14');
INSERT INTO seguro_g30124802.recomienda VALUES ('C030', 'P15', 4, 'SI', '2025-03-27');
INSERT INTO seguro_g30124802.recomienda VALUES ('C087', 'P14', 2, 'NO', '2023-06-28');
INSERT INTO seguro_g30124802.recomienda VALUES ('C017', 'P13', 4, 'SI', '2024-05-14');
INSERT INTO seguro_g30124802.recomienda VALUES ('C022', 'P11', 4, 'SI', '2024-10-16');
INSERT INTO seguro_g30124802.recomienda VALUES ('C013', 'P04', 5, 'SI', '2024-12-08');
INSERT INTO seguro_g30124802.recomienda VALUES ('C046', 'P02', 4, 'SI', '2025-03-02');
INSERT INTO seguro_g30124802.recomienda VALUES ('C090', 'P04', 5, 'SI', '2023-05-12');
INSERT INTO seguro_g30124802.recomienda VALUES ('C113', 'P14', 4, 'SI', '2025-03-16');
INSERT INTO seguro_g30124802.recomienda VALUES ('C011', 'P09', 4, 'SI', '2025-03-31');
INSERT INTO seguro_g30124802.recomienda VALUES ('C086', 'P15', 5, 'SI', '2023-08-26');
INSERT INTO seguro_g30124802.recomienda VALUES ('C053', 'P13', 3, 'SI', '2024-02-07');
INSERT INTO seguro_g30124802.recomienda VALUES ('C075', 'P08', 5, 'SI', '2024-06-22');
INSERT INTO seguro_g30124802.recomienda VALUES ('C092', 'P03', 4, 'SI', '2024-08-19');
INSERT INTO seguro_g30124802.recomienda VALUES ('C109', 'P10', 3, 'SI', '2025-02-10');
INSERT INTO seguro_g30124802.recomienda VALUES ('C089', 'P09', 3, 'SI', '2023-07-14');
INSERT INTO seguro_g30124802.recomienda VALUES ('C049', 'P07', 5, 'SI', '2024-05-16');
INSERT INTO seguro_g30124802.recomienda VALUES ('C061', 'P06', 5, 'SI', '2025-03-22');
INSERT INTO seguro_g30124802.recomienda VALUES ('C060', 'P11', 4, 'SI', '2023-09-25');
INSERT INTO seguro_g30124802.recomienda VALUES ('C120', 'P11', 2, 'NO', '2024-06-02');
INSERT INTO seguro_g30124802.recomienda VALUES ('C027', 'P03', 4, 'SI', '2023-07-24');
INSERT INTO seguro_g30124802.recomienda VALUES ('C023', 'P12', 2, 'NO', '2024-10-07');
INSERT INTO seguro_g30124802.recomienda VALUES ('C040', 'P14', 1, 'NO', '2024-11-23');
INSERT INTO seguro_g30124802.recomienda VALUES ('C021', 'P14', 5, 'SI', '2024-05-14');
INSERT INTO seguro_g30124802.recomienda VALUES ('C048', 'P04', 4, 'SI', '2025-04-16');
INSERT INTO seguro_g30124802.recomienda VALUES ('C045', 'P09', 3, 'SI', '2025-01-22');
INSERT INTO seguro_g30124802.recomienda VALUES ('C004', 'P10', 3, 'SI', '2023-10-11');
INSERT INTO seguro_g30124802.recomienda VALUES ('C109', 'P12', 4, 'SI', '2024-03-31');
INSERT INTO seguro_g30124802.recomienda VALUES ('C029', 'P07', 3, 'SI', '2024-07-31');
INSERT INTO seguro_g30124802.recomienda VALUES ('C105', 'P04', 3, 'SI', '2024-06-11');
INSERT INTO seguro_g30124802.recomienda VALUES ('C055', 'P10', 4, 'SI', '2026-04-14');
INSERT INTO seguro_g30124802.recomienda VALUES ('C025', 'P05', 1, 'NO', '2024-05-13');
INSERT INTO seguro_g30124802.recomienda VALUES ('C052', 'P13', 3, 'SI', '2023-03-11');
INSERT INTO seguro_g30124802.recomienda VALUES ('C088', 'P04', 4, 'SI', '2024-12-23');
INSERT INTO seguro_g30124802.recomienda VALUES ('C119', 'P05', 3, 'SI', '2024-06-01');
INSERT INTO seguro_g30124802.recomienda VALUES ('C007', 'P02', 4, 'SI', '2024-02-11');
INSERT INTO seguro_g30124802.recomienda VALUES ('C023', 'P07', 4, 'SI', '2026-01-21');
INSERT INTO seguro_g30124802.recomienda VALUES ('C031', 'P09', 2, 'NO', '2023-09-17');
INSERT INTO seguro_g30124802.recomienda VALUES ('C007', 'P05', 5, 'SI', '2024-08-02');
INSERT INTO seguro_g30124802.recomienda VALUES ('C077', 'P02', 3, 'SI', '2025-11-18');
INSERT INTO seguro_g30124802.recomienda VALUES ('C032', 'P12', 3, 'SI', '2023-11-14');
INSERT INTO seguro_g30124802.recomienda VALUES ('C107', 'P06', 2, 'NO', '2024-11-03');
INSERT INTO seguro_g30124802.recomienda VALUES ('C056', 'P09', 4, 'SI', '2025-08-15');
INSERT INTO seguro_g30124802.recomienda VALUES ('C049', 'P03', 4, 'SI', '2025-01-15');
INSERT INTO seguro_g30124802.recomienda VALUES ('C024', 'P11', 4, 'SI', '2025-07-14');
INSERT INTO seguro_g30124802.recomienda VALUES ('C071', 'P04', 5, 'SI', '2026-03-12');
INSERT INTO seguro_g30124802.recomienda VALUES ('C031', 'P07', 3, 'SI', '2023-12-28');
INSERT INTO seguro_g30124802.recomienda VALUES ('C044', 'P06', 4, 'SI', '2024-05-29');
INSERT INTO seguro_g30124802.recomienda VALUES ('C083', 'P10', 3, 'SI', '2023-02-28');
INSERT INTO seguro_g30124802.recomienda VALUES ('C046', 'P11', 5, 'SI', '2025-05-26');
INSERT INTO seguro_g30124802.recomienda VALUES ('C057', 'P14', 3, 'SI', '2023-06-26');
INSERT INTO seguro_g30124802.recomienda VALUES ('C119', 'P15', 3, 'SI', '2024-03-28');
INSERT INTO seguro_g30124802.recomienda VALUES ('C099', 'P02', 4, 'SI', '2025-03-12');
INSERT INTO seguro_g30124802.recomienda VALUES ('C016', 'P11', 4, 'SI', '2025-10-19');
INSERT INTO seguro_g30124802.recomienda VALUES ('C096', 'P02', 5, 'SI', '2024-06-07');
INSERT INTO seguro_g30124802.recomienda VALUES ('C075', 'P03', 4, 'SI', '2023-05-15');
INSERT INTO seguro_g30124802.recomienda VALUES ('C067', 'P02', 5, 'SI', '2024-01-07');
INSERT INTO seguro_g30124802.recomienda VALUES ('C026', 'P02', 4, 'SI', '2025-01-07');
INSERT INTO seguro_g30124802.recomienda VALUES ('C025', 'P10', 5, 'SI', '2023-01-11');
INSERT INTO seguro_g30124802.recomienda VALUES ('C078', 'P07', 4, 'SI', '2023-10-12');
INSERT INTO seguro_g30124802.recomienda VALUES ('C004', 'P08', 5, 'SI', '2025-01-21');
INSERT INTO seguro_g30124802.recomienda VALUES ('C087', 'P02', 3, 'SI', '2025-10-06');
INSERT INTO seguro_g30124802.recomienda VALUES ('C087', 'P04', 3, 'SI', '2024-02-09');
INSERT INTO seguro_g30124802.recomienda VALUES ('C055', 'P08', 5, 'SI', '2026-01-14');
INSERT INTO seguro_g30124802.recomienda VALUES ('C059', 'P03', 4, 'SI', '2025-06-30');
INSERT INTO seguro_g30124802.recomienda VALUES ('C009', 'P07', 5, 'SI', '2023-02-22');
INSERT INTO seguro_g30124802.recomienda VALUES ('C091', 'P06', 2, 'NO', '2025-12-02');
INSERT INTO seguro_g30124802.recomienda VALUES ('C053', 'P01', 1, 'NO', '2025-04-21');
INSERT INTO seguro_g30124802.recomienda VALUES ('C065', 'P09', 3, 'SI', '2023-10-21');
INSERT INTO seguro_g30124802.recomienda VALUES ('C060', 'P08', 4, 'SI', '2025-03-12');
INSERT INTO seguro_g30124802.recomienda VALUES ('C024', 'P02', 4, 'SI', '2023-05-15');
INSERT INTO seguro_g30124802.recomienda VALUES ('C061', 'P15', 5, 'SI', '2025-10-02');
INSERT INTO seguro_g30124802.recomienda VALUES ('C072', 'P04', 4, 'SI', '2023-10-09');
INSERT INTO seguro_g30124802.recomienda VALUES ('C082', 'P11', 2, 'NO', '2026-05-10');
INSERT INTO seguro_g30124802.recomienda VALUES ('C003', 'P03', 4, 'SI', '2023-07-20');
INSERT INTO seguro_g30124802.recomienda VALUES ('C052', 'P15', 3, 'SI', '2025-10-07');
INSERT INTO seguro_g30124802.recomienda VALUES ('C051', 'P03', 5, 'SI', '2023-07-03');
INSERT INTO seguro_g30124802.recomienda VALUES ('C072', 'P03', 5, 'SI', '2024-11-30');
INSERT INTO seguro_g30124802.recomienda VALUES ('C087', 'P13', 4, 'SI', '2025-01-04');
INSERT INTO seguro_g30124802.recomienda VALUES ('C075', 'P15', 4, 'SI', '2023-02-17');
INSERT INTO seguro_g30124802.recomienda VALUES ('C017', 'P03', 3, 'SI', '2025-12-27');
INSERT INTO seguro_g30124802.recomienda VALUES ('C076', 'P13', 3, 'SI', '2023-11-21');
INSERT INTO seguro_g30124802.recomienda VALUES ('C099', 'P06', 5, 'SI', '2025-08-29');
INSERT INTO seguro_g30124802.recomienda VALUES ('C044', 'P15', 4, 'SI', '2023-10-05');
INSERT INTO seguro_g30124802.recomienda VALUES ('C086', 'P05', 1, 'NO', '2023-12-22');
INSERT INTO seguro_g30124802.recomienda VALUES ('C092', 'P06', 3, 'SI', '2023-07-15');
INSERT INTO seguro_g30124802.recomienda VALUES ('C007', 'P14', 5, 'SI', '2024-04-27');
INSERT INTO seguro_g30124802.recomienda VALUES ('C047', 'P11', 5, 'SI', '2023-10-31');
INSERT INTO seguro_g30124802.recomienda VALUES ('C007', 'P08', 4, 'SI', '2024-10-22');
INSERT INTO seguro_g30124802.recomienda VALUES ('C087', 'P05', 5, 'SI', '2024-12-23');
INSERT INTO seguro_g30124802.recomienda VALUES ('C043', 'P07', 1, 'NO', '2023-07-17');
INSERT INTO seguro_g30124802.recomienda VALUES ('C005', 'P02', 5, 'SI', '2026-04-28');
INSERT INTO seguro_g30124802.recomienda VALUES ('C116', 'P15', 4, 'SI', '2024-06-23');
INSERT INTO seguro_g30124802.recomienda VALUES ('C063', 'P06', 2, 'NO', '2025-12-28');
INSERT INTO seguro_g30124802.recomienda VALUES ('C035', 'P02', 4, 'SI', '2023-11-02');
INSERT INTO seguro_g30124802.recomienda VALUES ('C093', 'P07', 3, 'SI', '2023-09-13');
INSERT INTO seguro_g30124802.recomienda VALUES ('C074', 'P01', 4, 'SI', '2023-12-11');
INSERT INTO seguro_g30124802.recomienda VALUES ('C006', 'P14', 4, 'SI', '2024-01-26');
INSERT INTO seguro_g30124802.recomienda VALUES ('C110', 'P08', 3, 'SI', '2024-02-16');
INSERT INTO seguro_g30124802.recomienda VALUES ('C106', 'P08', 5, 'SI', '2025-06-09');
INSERT INTO seguro_g30124802.recomienda VALUES ('C079', 'P01', 5, 'SI', '2024-03-04');
INSERT INTO seguro_g30124802.recomienda VALUES ('C040', 'P01', 4, 'SI', '2025-08-31');
INSERT INTO seguro_g30124802.recomienda VALUES ('C001', 'P10', 5, 'SI', '2026-05-16');
INSERT INTO seguro_g30124802.recomienda VALUES ('C019', 'P04', 3, 'SI', '2025-04-21');
INSERT INTO seguro_g30124802.recomienda VALUES ('C115', 'P11', 4, 'SI', '2023-05-25');
INSERT INTO seguro_g30124802.recomienda VALUES ('C043', 'P12', 4, 'SI', '2024-11-30');
INSERT INTO seguro_g30124802.recomienda VALUES ('C002', 'P06', 4, 'SI', '2025-09-19');
INSERT INTO seguro_g30124802.recomienda VALUES ('C047', 'P09', 1, 'NO', '2025-04-14');
INSERT INTO seguro_g30124802.recomienda VALUES ('C041', 'P15', 3, 'SI', '2025-05-25');
INSERT INTO seguro_g30124802.recomienda VALUES ('C104', 'P01', 1, 'NO', '2023-12-03');
INSERT INTO seguro_g30124802.recomienda VALUES ('C103', 'P05', 4, 'SI', '2023-09-01');
INSERT INTO seguro_g30124802.recomienda VALUES ('C104', 'P05', 3, 'SI', '2025-06-30');
INSERT INTO seguro_g30124802.recomienda VALUES ('C028', 'P02', 5, 'SI', '2023-04-29');
INSERT INTO seguro_g30124802.recomienda VALUES ('C039', 'P15', 3, 'SI', '2026-06-01');
INSERT INTO seguro_g30124802.recomienda VALUES ('C032', 'P14', 5, 'SI', '2025-04-17');
INSERT INTO seguro_g30124802.recomienda VALUES ('C079', 'P06', 1, 'NO', '2023-05-10');
INSERT INTO seguro_g30124802.recomienda VALUES ('C013', 'P05', 4, 'SI', '2024-11-04');
INSERT INTO seguro_g30124802.recomienda VALUES ('C091', 'P01', 4, 'SI', '2024-01-28');
INSERT INTO seguro_g30124802.recomienda VALUES ('C109', 'P02', 2, 'NO', '2026-04-21');
INSERT INTO seguro_g30124802.recomienda VALUES ('C112', 'P15', 4, 'SI', '2024-04-17');
INSERT INTO seguro_g30124802.recomienda VALUES ('C033', 'P13', 1, 'NO', '2024-10-18');
INSERT INTO seguro_g30124802.recomienda VALUES ('C056', 'P12', 3, 'SI', '2026-05-06');
INSERT INTO seguro_g30124802.recomienda VALUES ('C051', 'P01', 4, 'SI', '2024-09-18');
INSERT INTO seguro_g30124802.recomienda VALUES ('C100', 'P08', 5, 'SI', '2025-10-28');
INSERT INTO seguro_g30124802.recomienda VALUES ('C069', 'P02', 3, 'SI', '2024-04-17');
INSERT INTO seguro_g30124802.recomienda VALUES ('C055', 'P07', 4, 'SI', '2026-06-19');
INSERT INTO seguro_g30124802.recomienda VALUES ('C102', 'P06', 2, 'NO', '2024-03-22');
INSERT INTO seguro_g30124802.recomienda VALUES ('C113', 'P09', 3, 'SI', '2023-07-20');
INSERT INTO seguro_g30124802.recomienda VALUES ('C098', 'P05', 5, 'SI', '2026-05-06');
INSERT INTO seguro_g30124802.recomienda VALUES ('C023', 'P15', 5, 'SI', '2026-03-15');
INSERT INTO seguro_g30124802.recomienda VALUES ('C043', 'P04', 4, 'SI', '2023-06-08');
INSERT INTO seguro_g30124802.recomienda VALUES ('C015', 'P03', 2, 'NO', '2024-10-23');
INSERT INTO seguro_g30124802.recomienda VALUES ('C003', 'P08', 1, 'NO', '2026-04-08');
INSERT INTO seguro_g30124802.recomienda VALUES ('C110', 'P04', 3, 'SI', '2023-11-11');
INSERT INTO seguro_g30124802.recomienda VALUES ('C065', 'P10', 4, 'SI', '2025-12-08');
INSERT INTO seguro_g30124802.recomienda VALUES ('C055', 'P04', 3, 'SI', '2023-10-10');
INSERT INTO seguro_g30124802.recomienda VALUES ('C038', 'P02', 3, 'SI', '2025-02-25');
INSERT INTO seguro_g30124802.recomienda VALUES ('C015', 'P02', 1, 'NO', '2024-12-30');
INSERT INTO seguro_g30124802.recomienda VALUES ('C066', 'P11', 3, 'SI', '2023-06-09');
INSERT INTO seguro_g30124802.recomienda VALUES ('C046', 'P14', 5, 'SI', '2025-11-10');
INSERT INTO seguro_g30124802.recomienda VALUES ('C119', 'P01', 5, 'SI', '2023-12-06');
INSERT INTO seguro_g30124802.recomienda VALUES ('C008', 'P04', 2, 'NO', '2024-09-03');
INSERT INTO seguro_g30124802.recomienda VALUES ('C104', 'P04', 5, 'SI', '2026-01-05');
INSERT INTO seguro_g30124802.recomienda VALUES ('C002', 'P14', 4, 'SI', '2025-01-15');
INSERT INTO seguro_g30124802.recomienda VALUES ('C071', 'P08', 4, 'SI', '2023-01-16');
INSERT INTO seguro_g30124802.recomienda VALUES ('C108', 'P06', 5, 'SI', '2026-01-06');
INSERT INTO seguro_g30124802.recomienda VALUES ('C057', 'P12', 5, 'SI', '2024-06-05');
INSERT INTO seguro_g30124802.recomienda VALUES ('C105', 'P13', 4, 'SI', '2025-03-31');
INSERT INTO seguro_g30124802.recomienda VALUES ('C104', 'P13', 4, 'SI', '2023-06-14');
INSERT INTO seguro_g30124802.recomienda VALUES ('C070', 'P03', 4, 'SI', '2026-04-12');
INSERT INTO seguro_g30124802.recomienda VALUES ('C055', 'P01', 4, 'SI', '2024-07-03');
INSERT INTO seguro_g30124802.recomienda VALUES ('C033', 'P12', 4, 'SI', '2026-06-27');
INSERT INTO seguro_g30124802.recomienda VALUES ('C061', 'P10', 5, 'SI', '2025-11-04');
INSERT INTO seguro_g30124802.recomienda VALUES ('C118', 'P10', 5, 'SI', '2023-01-30');
INSERT INTO seguro_g30124802.recomienda VALUES ('C045', 'P08', 2, 'NO', '2026-04-23');
INSERT INTO seguro_g30124802.recomienda VALUES ('C070', 'P07', 3, 'SI', '2025-03-06');
INSERT INTO seguro_g30124802.recomienda VALUES ('C063', 'P14', 3, 'SI', '2024-12-21');
INSERT INTO seguro_g30124802.recomienda VALUES ('C066', 'P05', 4, 'SI', '2023-08-04');
INSERT INTO seguro_g30124802.recomienda VALUES ('C081', 'P01', 4, 'SI', '2023-03-03');
INSERT INTO seguro_g30124802.recomienda VALUES ('C090', 'P08', 2, 'NO', '2023-08-08');
INSERT INTO seguro_g30124802.recomienda VALUES ('C119', 'P04', 4, 'SI', '2026-01-12');
INSERT INTO seguro_g30124802.recomienda VALUES ('C009', 'P06', 5, 'SI', '2024-03-31');
INSERT INTO seguro_g30124802.recomienda VALUES ('C002', 'P11', 4, 'SI', '2025-06-11');
INSERT INTO seguro_g30124802.recomienda VALUES ('C116', 'P06', 4, 'SI', '2026-05-12');
INSERT INTO seguro_g30124802.recomienda VALUES ('C037', 'P13', 3, 'SI', '2024-01-09');
INSERT INTO seguro_g30124802.recomienda VALUES ('C113', 'P07', 4, 'SI', '2023-02-02');
INSERT INTO seguro_g30124802.recomienda VALUES ('C026', 'P06', 1, 'NO', '2024-10-12');
INSERT INTO seguro_g30124802.recomienda VALUES ('C011', 'P03', 2, 'NO', '2024-01-06');
INSERT INTO seguro_g30124802.recomienda VALUES ('C055', 'P03', 5, 'SI', '2024-09-25');
INSERT INTO seguro_g30124802.recomienda VALUES ('C070', 'P12', 4, 'SI', '2023-12-31');
INSERT INTO seguro_g30124802.recomienda VALUES ('C001', 'P04', 5, 'SI', '2023-05-10');
INSERT INTO seguro_g30124802.recomienda VALUES ('C078', 'P06', 4, 'SI', '2024-09-22');
INSERT INTO seguro_g30124802.recomienda VALUES ('C112', 'P03', 4, 'SI', '2024-08-27');
INSERT INTO seguro_g30124802.recomienda VALUES ('C002', 'P01', 1, 'NO', '2024-01-24');
INSERT INTO seguro_g30124802.recomienda VALUES ('C061', 'P03', 4, 'SI', '2024-09-07');
INSERT INTO seguro_g30124802.recomienda VALUES ('C071', 'P12', 4, 'SI', '2025-03-01');
INSERT INTO seguro_g30124802.recomienda VALUES ('C070', 'P05', 4, 'SI', '2026-03-10');
INSERT INTO seguro_g30124802.recomienda VALUES ('C106', 'P01', 3, 'SI', '2025-03-11');
INSERT INTO seguro_g30124802.recomienda VALUES ('C030', 'P08', 4, 'SI', '2025-08-16');
INSERT INTO seguro_g30124802.recomienda VALUES ('C019', 'P12', 3, 'SI', '2025-01-29');
INSERT INTO seguro_g30124802.recomienda VALUES ('C042', 'P13', 3, 'SI', '2024-11-16');
INSERT INTO seguro_g30124802.recomienda VALUES ('C116', 'P05', 4, 'SI', '2025-04-30');
INSERT INTO seguro_g30124802.recomienda VALUES ('C041', 'P07', 3, 'SI', '2024-07-25');
INSERT INTO seguro_g30124802.recomienda VALUES ('C007', 'P06', 3, 'SI', '2023-04-03');
INSERT INTO seguro_g30124802.recomienda VALUES ('C019', 'P14', 4, 'SI', '2025-01-06');
INSERT INTO seguro_g30124802.recomienda VALUES ('C036', 'P03', 4, 'SI', '2024-12-21');
INSERT INTO seguro_g30124802.recomienda VALUES ('C018', 'P15', 4, 'SI', '2025-08-06');
INSERT INTO seguro_g30124802.recomienda VALUES ('C051', 'P06', 2, 'NO', '2025-12-07');
INSERT INTO seguro_g30124802.recomienda VALUES ('C055', 'P11', 4, 'SI', '2024-05-12');
INSERT INTO seguro_g30124802.recomienda VALUES ('C054', 'P10', 2, 'NO', '2024-03-10');
INSERT INTO seguro_g30124802.recomienda VALUES ('C002', 'P08', 3, 'SI', '2025-06-18');
INSERT INTO seguro_g30124802.recomienda VALUES ('C077', 'P13', 2, 'NO', '2025-08-23');
INSERT INTO seguro_g30124802.recomienda VALUES ('C023', 'P09', 4, 'SI', '2024-10-13');
INSERT INTO seguro_g30124802.recomienda VALUES ('C070', 'P06', 5, 'SI', '2025-06-19');
INSERT INTO seguro_g30124802.recomienda VALUES ('C074', 'P14', 4, 'SI', '2024-11-04');
INSERT INTO seguro_g30124802.recomienda VALUES ('C044', 'P05', 5, 'SI', '2024-10-14');
INSERT INTO seguro_g30124802.recomienda VALUES ('C074', 'P15', 4, 'SI', '2025-09-28');
INSERT INTO seguro_g30124802.recomienda VALUES ('C013', 'P06', 5, 'SI', '2023-07-27');
INSERT INTO seguro_g30124802.recomienda VALUES ('C016', 'P14', 2, 'NO', '2025-07-03');
INSERT INTO seguro_g30124802.recomienda VALUES ('C011', 'P01', 3, 'SI', '2025-10-18');
INSERT INTO seguro_g30124802.recomienda VALUES ('C052', 'P07', 4, 'SI', '2024-08-19');
INSERT INTO seguro_g30124802.recomienda VALUES ('C094', 'P07', 3, 'SI', '2024-02-13');
INSERT INTO seguro_g30124802.recomienda VALUES ('C014', 'P06', 2, 'NO', '2025-11-02');
INSERT INTO seguro_g30124802.recomienda VALUES ('C040', 'P12', 3, 'SI', '2023-09-23');
INSERT INTO seguro_g30124802.recomienda VALUES ('C089', 'P15', 4, 'SI', '2025-02-12');
INSERT INTO seguro_g30124802.recomienda VALUES ('C008', 'P11', 1, 'NO', '2023-03-22');
INSERT INTO seguro_g30124802.recomienda VALUES ('C031', 'P06', 4, 'SI', '2023-03-27');
INSERT INTO seguro_g30124802.recomienda VALUES ('C106', 'P12', 4, 'SI', '2023-09-08');
INSERT INTO seguro_g30124802.recomienda VALUES ('C019', 'P03', 5, 'SI', '2026-01-02');
INSERT INTO seguro_g30124802.recomienda VALUES ('C024', 'P05', 5, 'SI', '2026-02-18');
INSERT INTO seguro_g30124802.recomienda VALUES ('C082', 'P13', 5, 'SI', '2025-04-23');
INSERT INTO seguro_g30124802.recomienda VALUES ('C097', 'P03', 5, 'SI', '2023-06-11');
INSERT INTO seguro_g30124802.recomienda VALUES ('C109', 'P13', 1, 'NO', '2025-10-31');
INSERT INTO seguro_g30124802.recomienda VALUES ('C007', 'P10', 4, 'SI', '2024-01-29');
INSERT INTO seguro_g30124802.recomienda VALUES ('C034', 'P13', 3, 'SI', '2023-07-26');
INSERT INTO seguro_g30124802.recomienda VALUES ('C011', 'P11', 4, 'SI', '2026-06-11');
INSERT INTO seguro_g30124802.recomienda VALUES ('C047', 'P05', 5, 'SI', '2023-10-07');
INSERT INTO seguro_g30124802.recomienda VALUES ('C089', 'P07', 3, 'SI', '2025-12-10');
INSERT INTO seguro_g30124802.recomienda VALUES ('C119', 'P09', 1, 'NO', '2023-02-17');
INSERT INTO seguro_g30124802.recomienda VALUES ('C115', 'P03', 3, 'SI', '2025-01-06');
INSERT INTO seguro_g30124802.recomienda VALUES ('C005', 'P03', 3, 'SI', '2025-05-26');
INSERT INTO seguro_g30124802.recomienda VALUES ('C072', 'P15', 3, 'SI', '2025-12-20');
INSERT INTO seguro_g30124802.recomienda VALUES ('C007', 'P01', 5, 'SI', '2026-02-20');
INSERT INTO seguro_g30124802.recomienda VALUES ('C068', 'P01', 2, 'NO', '2026-05-27');
INSERT INTO seguro_g30124802.recomienda VALUES ('C073', 'P06', 3, 'SI', '2025-06-24');
INSERT INTO seguro_g30124802.recomienda VALUES ('C011', 'P07', 3, 'SI', '2025-05-01');
INSERT INTO seguro_g30124802.recomienda VALUES ('C012', 'P12', 3, 'SI', '2024-06-02');
INSERT INTO seguro_g30124802.recomienda VALUES ('C017', 'P12', 2, 'NO', '2024-12-30');
INSERT INTO seguro_g30124802.recomienda VALUES ('C017', 'P01', 1, 'NO', '2023-11-06');
INSERT INTO seguro_g30124802.recomienda VALUES ('C010', 'P10', 3, 'SI', '2025-03-28');
INSERT INTO seguro_g30124802.recomienda VALUES ('C054', 'P15', 4, 'SI', '2024-10-04');
INSERT INTO seguro_g30124802.recomienda VALUES ('C010', 'P13', 5, 'SI', '2025-04-21');
INSERT INTO seguro_g30124802.recomienda VALUES ('C111', 'P01', 4, 'SI', '2023-08-06');
INSERT INTO seguro_g30124802.recomienda VALUES ('C108', 'P05', 1, 'NO', '2023-11-19');
INSERT INTO seguro_g30124802.recomienda VALUES ('C099', 'P11', 5, 'SI', '2024-03-18');
INSERT INTO seguro_g30124802.recomienda VALUES ('C110', 'P07', 5, 'SI', '2023-06-25');
INSERT INTO seguro_g30124802.recomienda VALUES ('C080', 'P09', 4, 'SI', '2025-11-01');
INSERT INTO seguro_g30124802.recomienda VALUES ('C097', 'P13', 5, 'SI', '2025-01-13');
INSERT INTO seguro_g30124802.recomienda VALUES ('C011', 'P15', 1, 'NO', '2023-07-07');
INSERT INTO seguro_g30124802.recomienda VALUES ('C078', 'P11', 4, 'SI', '2025-05-22');
INSERT INTO seguro_g30124802.recomienda VALUES ('C030', 'P07', 5, 'SI', '2023-01-12');
INSERT INTO seguro_g30124802.recomienda VALUES ('C111', 'P10', 5, 'SI', '2024-01-02');
INSERT INTO seguro_g30124802.recomienda VALUES ('C005', 'P12', 3, 'SI', '2025-01-10');
INSERT INTO seguro_g30124802.recomienda VALUES ('C059', 'P06', 4, 'SI', '2024-11-28');
INSERT INTO seguro_g30124802.recomienda VALUES ('C003', 'P11', 3, 'SI', '2024-02-03');
INSERT INTO seguro_g30124802.recomienda VALUES ('C086', 'P09', 3, 'SI', '2026-03-04');
INSERT INTO seguro_g30124802.recomienda VALUES ('C075', 'P02', 1, 'NO', '2024-09-10');
INSERT INTO seguro_g30124802.recomienda VALUES ('C074', 'P12', 4, 'SI', '2025-11-28');
INSERT INTO seguro_g30124802.recomienda VALUES ('C107', 'P11', 3, 'SI', '2024-02-26');
INSERT INTO seguro_g30124802.recomienda VALUES ('C088', 'P14', 4, 'SI', '2023-12-20');
INSERT INTO seguro_g30124802.recomienda VALUES ('C117', 'P02', 4, 'SI', '2025-05-08');
INSERT INTO seguro_g30124802.recomienda VALUES ('C108', 'P11', 5, 'SI', '2023-01-29');
INSERT INTO seguro_g30124802.recomienda VALUES ('C052', 'P10', 5, 'SI', '2024-06-25');
INSERT INTO seguro_g30124802.recomienda VALUES ('C095', 'P08', 5, 'SI', '2025-05-04');
INSERT INTO seguro_g30124802.recomienda VALUES ('C083', 'P01', 1, 'NO', '2023-06-30');
INSERT INTO seguro_g30124802.recomienda VALUES ('C039', 'P12', 4, 'SI', '2023-12-22');
INSERT INTO seguro_g30124802.recomienda VALUES ('C111', 'P04', 3, 'SI', '2025-07-15');
INSERT INTO seguro_g30124802.recomienda VALUES ('C015', 'P08', 3, 'SI', '2023-04-24');
INSERT INTO seguro_g30124802.recomienda VALUES ('C045', 'P05', 5, 'SI', '2024-07-17');
INSERT INTO seguro_g30124802.recomienda VALUES ('C075', 'P11', 5, 'SI', '2025-12-19');
INSERT INTO seguro_g30124802.recomienda VALUES ('C006', 'P15', 4, 'SI', '2024-07-01');
INSERT INTO seguro_g30124802.recomienda VALUES ('C070', 'P11', 3, 'SI', '2023-02-09');
INSERT INTO seguro_g30124802.recomienda VALUES ('C034', 'P12', 4, 'SI', '2024-04-04');
INSERT INTO seguro_g30124802.recomienda VALUES ('C104', 'P06', 1, 'NO', '2023-07-19');
INSERT INTO seguro_g30124802.recomienda VALUES ('C062', 'P12', 2, 'NO', '2025-08-06');
INSERT INTO seguro_g30124802.recomienda VALUES ('C108', 'P02', 1, 'NO', '2025-11-24');
INSERT INTO seguro_g30124802.recomienda VALUES ('C037', 'P07', 4, 'SI', '2026-01-01');
INSERT INTO seguro_g30124802.recomienda VALUES ('C096', 'P07', 5, 'SI', '2023-10-31');
INSERT INTO seguro_g30124802.recomienda VALUES ('C029', 'P13', 2, 'NO', '2025-08-15');
INSERT INTO seguro_g30124802.recomienda VALUES ('C054', 'P06', 3, 'SI', '2026-03-05');
INSERT INTO seguro_g30124802.recomienda VALUES ('C098', 'P03', 5, 'SI', '2023-12-13');
INSERT INTO seguro_g30124802.recomienda VALUES ('C092', 'P07', 4, 'SI', '2026-07-05');
INSERT INTO seguro_g30124802.recomienda VALUES ('C040', 'P10', 3, 'SI', '2025-11-04');
INSERT INTO seguro_g30124802.recomienda VALUES ('C085', 'P10', 5, 'SI', '2023-04-10');
INSERT INTO seguro_g30124802.recomienda VALUES ('C114', 'P11', 3, 'SI', '2023-12-05');
INSERT INTO seguro_g30124802.recomienda VALUES ('C047', 'P12', 2, 'NO', '2025-04-30');
INSERT INTO seguro_g30124802.recomienda VALUES ('C051', 'P09', 3, 'SI', '2023-07-05');
INSERT INTO seguro_g30124802.recomienda VALUES ('C048', 'P14', 4, 'SI', '2023-05-05');
INSERT INTO seguro_g30124802.recomienda VALUES ('C083', 'P11', 3, 'SI', '2026-05-05');
INSERT INTO seguro_g30124802.recomienda VALUES ('C041', 'P08', 4, 'SI', '2024-12-19');
INSERT INTO seguro_g30124802.recomienda VALUES ('C060', 'P10', 3, 'SI', '2023-06-30');
INSERT INTO seguro_g30124802.recomienda VALUES ('C037', 'P11', 4, 'SI', '2023-05-18');
INSERT INTO seguro_g30124802.recomienda VALUES ('C032', 'P02', 4, 'SI', '2024-08-12');
INSERT INTO seguro_g30124802.recomienda VALUES ('C058', 'P03', 3, 'SI', '2024-12-28');
INSERT INTO seguro_g30124802.recomienda VALUES ('C117', 'P01', 5, 'SI', '2025-10-15');
INSERT INTO seguro_g30124802.recomienda VALUES ('C070', 'P08', 3, 'SI', '2025-03-23');
INSERT INTO seguro_g30124802.recomienda VALUES ('C010', 'P08', 5, 'SI', '2026-03-28');
INSERT INTO seguro_g30124802.recomienda VALUES ('C074', 'P07', 3, 'SI', '2025-12-31');
INSERT INTO seguro_g30124802.recomienda VALUES ('C113', 'P02', 4, 'SI', '2023-03-09');
INSERT INTO seguro_g30124802.recomienda VALUES ('C104', 'P15', 4, 'SI', '2024-10-05');
INSERT INTO seguro_g30124802.recomienda VALUES ('C071', 'P03', 2, 'NO', '2023-10-29');
INSERT INTO seguro_g30124802.recomienda VALUES ('C009', 'P03', 4, 'SI', '2024-07-23');
INSERT INTO seguro_g30124802.recomienda VALUES ('C091', 'P14', 5, 'SI', '2023-10-15');
INSERT INTO seguro_g30124802.recomienda VALUES ('C010', 'P12', 4, 'SI', '2023-05-19');
INSERT INTO seguro_g30124802.recomienda VALUES ('C029', 'P01', 5, 'SI', '2023-06-10');
INSERT INTO seguro_g30124802.recomienda VALUES ('C065', 'P08', 3, 'SI', '2026-03-06');
INSERT INTO seguro_g30124802.recomienda VALUES ('C106', 'P05', 5, 'SI', '2025-09-22');
INSERT INTO seguro_g30124802.recomienda VALUES ('C083', 'P09', 5, 'SI', '2023-01-28');
INSERT INTO seguro_g30124802.recomienda VALUES ('C022', 'P12', 2, 'NO', '2024-12-27');
INSERT INTO seguro_g30124802.recomienda VALUES ('C093', 'P13', 5, 'SI', '2025-09-09');
INSERT INTO seguro_g30124802.recomienda VALUES ('C046', 'P06', 2, 'NO', '2025-01-20');
INSERT INTO seguro_g30124802.recomienda VALUES ('C038', 'P03', 4, 'SI', '2023-03-12');
INSERT INTO seguro_g30124802.recomienda VALUES ('C059', 'P11', 4, 'SI', '2025-09-06');
INSERT INTO seguro_g30124802.recomienda VALUES ('C024', 'P10', 3, 'SI', '2023-05-05');
INSERT INTO seguro_g30124802.recomienda VALUES ('C014', 'P04', 4, 'SI', '2025-04-19');
INSERT INTO seguro_g30124802.recomienda VALUES ('C066', 'P03', 4, 'SI', '2024-12-19');
INSERT INTO seguro_g30124802.recomienda VALUES ('C033', 'P03', 4, 'SI', '2025-08-08');
INSERT INTO seguro_g30124802.recomienda VALUES ('C034', 'P09', 5, 'SI', '2024-06-18');
INSERT INTO seguro_g30124802.recomienda VALUES ('C021', 'P02', 2, 'NO', '2023-07-13');
INSERT INTO seguro_g30124802.recomienda VALUES ('C079', 'P15', 2, 'NO', '2023-08-23');
INSERT INTO seguro_g30124802.recomienda VALUES ('C087', 'P09', 2, 'NO', '2023-04-06');
INSERT INTO seguro_g30124802.recomienda VALUES ('C099', 'P09', 5, 'SI', '2026-06-18');
INSERT INTO seguro_g30124802.recomienda VALUES ('C021', 'P15', 3, 'SI', '2025-07-01');
INSERT INTO seguro_g30124802.recomienda VALUES ('C015', 'P10', 4, 'SI', '2024-04-16');
INSERT INTO seguro_g30124802.recomienda VALUES ('C042', 'P06', 2, 'NO', '2025-06-18');
INSERT INTO seguro_g30124802.recomienda VALUES ('C014', 'P10', 2, 'NO', '2025-12-07');
INSERT INTO seguro_g30124802.recomienda VALUES ('C036', 'P13', 4, 'SI', '2025-04-04');
INSERT INTO seguro_g30124802.recomienda VALUES ('C045', 'P13', 3, 'SI', '2025-08-28');
INSERT INTO seguro_g30124802.recomienda VALUES ('C084', 'P10', 5, 'SI', '2025-07-11');
INSERT INTO seguro_g30124802.recomienda VALUES ('C005', 'P11', 3, 'SI', '2026-05-19');
INSERT INTO seguro_g30124802.recomienda VALUES ('C002', 'P07', 5, 'SI', '2023-11-27');
INSERT INTO seguro_g30124802.recomienda VALUES ('C091', 'P02', 5, 'SI', '2024-04-06');
INSERT INTO seguro_g30124802.recomienda VALUES ('C034', 'P02', 3, 'SI', '2025-03-12');
INSERT INTO seguro_g30124802.recomienda VALUES ('C059', 'P07', 1, 'NO', '2023-02-13');
INSERT INTO seguro_g30124802.recomienda VALUES ('C012', 'P11', 4, 'SI', '2023-02-19');
INSERT INTO seguro_g30124802.recomienda VALUES ('C118', 'P03', 3, 'SI', '2026-06-27');
INSERT INTO seguro_g30124802.recomienda VALUES ('C053', 'P07', 4, 'SI', '2024-12-07');
INSERT INTO seguro_g30124802.recomienda VALUES ('C072', 'P13', 2, 'NO', '2024-05-04');
INSERT INTO seguro_g30124802.recomienda VALUES ('C076', 'P11', 5, 'SI', '2024-12-09');
INSERT INTO seguro_g30124802.recomienda VALUES ('C069', 'P12', 3, 'SI', '2024-03-09');
INSERT INTO seguro_g30124802.recomienda VALUES ('C027', 'P06', 2, 'NO', '2024-10-18');
INSERT INTO seguro_g30124802.recomienda VALUES ('C041', 'P12', 4, 'SI', '2025-04-15');
INSERT INTO seguro_g30124802.recomienda VALUES ('C080', 'P05', 4, 'SI', '2023-10-07');
INSERT INTO seguro_g30124802.recomienda VALUES ('C092', 'P08', 3, 'SI', '2025-05-26');
INSERT INTO seguro_g30124802.recomienda VALUES ('C039', 'P06', 5, 'SI', '2026-06-21');
INSERT INTO seguro_g30124802.recomienda VALUES ('C057', 'P05', 5, 'SI', '2023-08-19');
INSERT INTO seguro_g30124802.recomienda VALUES ('C058', 'P01', 4, 'SI', '2023-02-20');
INSERT INTO seguro_g30124802.recomienda VALUES ('C064', 'P09', 3, 'SI', '2025-09-05');
INSERT INTO seguro_g30124802.recomienda VALUES ('C095', 'P12', 4, 'SI', '2026-01-13');
INSERT INTO seguro_g30124802.recomienda VALUES ('C115', 'P12', 4, 'SI', '2025-10-02');
INSERT INTO seguro_g30124802.recomienda VALUES ('C097', 'P12', 5, 'SI', '2024-07-13');
INSERT INTO seguro_g30124802.recomienda VALUES ('C109', 'P07', 4, 'SI', '2024-07-22');
INSERT INTO seguro_g30124802.recomienda VALUES ('C078', 'P02', 3, 'SI', '2023-07-21');
INSERT INTO seguro_g30124802.recomienda VALUES ('C063', 'P13', 3, 'SI', '2026-01-16');
INSERT INTO seguro_g30124802.recomienda VALUES ('C119', 'P07', 4, 'SI', '2025-05-03');
INSERT INTO seguro_g30124802.recomienda VALUES ('C065', 'P04', 5, 'SI', '2023-08-12');
INSERT INTO seguro_g30124802.recomienda VALUES ('C112', 'P10', 4, 'SI', '2023-06-30');
INSERT INTO seguro_g30124802.recomienda VALUES ('C101', 'P06', 4, 'SI', '2023-09-02');
INSERT INTO seguro_g30124802.recomienda VALUES ('C031', 'P15', 3, 'SI', '2024-03-05');
INSERT INTO seguro_g30124802.recomienda VALUES ('C085', 'P03', 4, 'SI', '2023-07-01');
INSERT INTO seguro_g30124802.recomienda VALUES ('C054', 'P09', 2, 'NO', '2025-12-08');
INSERT INTO seguro_g30124802.recomienda VALUES ('C054', 'P13', 1, 'NO', '2023-03-06');
INSERT INTO seguro_g30124802.recomienda VALUES ('C025', 'P03', 3, 'SI', '2024-11-04');
INSERT INTO seguro_g30124802.recomienda VALUES ('C058', 'P08', 5, 'SI', '2023-12-31');
INSERT INTO seguro_g30124802.recomienda VALUES ('C033', 'P06', 3, 'SI', '2024-09-15');
INSERT INTO seguro_g30124802.recomienda VALUES ('C118', 'P04', 2, 'NO', '2023-04-19');
INSERT INTO seguro_g30124802.recomienda VALUES ('C009', 'P08', 5, 'SI', '2025-05-27');
INSERT INTO seguro_g30124802.recomienda VALUES ('C120', 'P06', 5, 'SI', '2024-07-09');
INSERT INTO seguro_g30124802.recomienda VALUES ('C077', 'P09', 5, 'SI', '2023-08-28');
INSERT INTO seguro_g30124802.recomienda VALUES ('C111', 'P03', 5, 'SI', '2024-04-14');
INSERT INTO seguro_g30124802.recomienda VALUES ('C117', 'P06', 3, 'SI', '2024-04-04');
INSERT INTO seguro_g30124802.recomienda VALUES ('C108', 'P08', 4, 'SI', '2026-05-17');
INSERT INTO seguro_g30124802.recomienda VALUES ('C090', 'P12', 5, 'SI', '2026-02-05');
INSERT INTO seguro_g30124802.recomienda VALUES ('C114', 'P05', 4, 'SI', '2026-01-15');
INSERT INTO seguro_g30124802.recomienda VALUES ('C028', 'P06', 5, 'SI', '2025-12-24');
INSERT INTO seguro_g30124802.recomienda VALUES ('C095', 'P01', 3, 'SI', '2025-03-21');
INSERT INTO seguro_g30124802.recomienda VALUES ('C072', 'P06', 4, 'SI', '2025-05-15');
INSERT INTO seguro_g30124802.recomienda VALUES ('C013', 'P09', 2, 'NO', '2024-07-26');
INSERT INTO seguro_g30124802.recomienda VALUES ('C012', 'P07', 5, 'SI', '2025-05-09');
INSERT INTO seguro_g30124802.recomienda VALUES ('C068', 'P05', 4, 'SI', '2025-07-06');
INSERT INTO seguro_g30124802.recomienda VALUES ('C004', 'P14', 4, 'SI', '2025-02-15');


--
-- Data for Name: registro_contrato; Type: TABLE DATA; Schema: seguro_g30124802; Owner: postgres
--

INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00001', 'P01', 'C034', '2023-09-18', '2024-09-17', 1219.53, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00002', 'P02', 'C052', '2023-09-07', '2024-09-06', 1608.17, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00003', 'P11', 'C098', '2024-10-08', '2025-10-08', 259.77, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00004', 'P14', 'C017', '2025-12-21', '2026-12-21', 237.73, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00005', 'P04', 'C106', '2023-08-14', '2024-08-13', 739.04, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00006', 'P01', 'C076', '2025-04-09', '2026-04-09', 831.97, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00007', 'P11', 'C010', '2024-01-29', '2025-01-28', 345.42, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00008', 'P03', 'C007', '2024-03-15', '2025-03-15', 756.08, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00009', 'P02', 'C045', '2022-10-04', '2023-10-04', 1076.82, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00010', 'P03', 'C093', '2025-04-29', '2026-04-29', 555.72, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00011', 'P13', 'C071', '2025-12-01', '2026-12-01', 646.73, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00012', 'P12', 'C096', '2024-04-02', '2025-04-02', 1601.87, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00013', 'P11', 'C097', '2025-02-16', '2026-02-16', 252.32, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00014', 'P15', 'C032', '2024-03-22', '2025-03-22', 183.66, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00015', 'P03', 'C073', '2023-09-08', '2024-09-07', 691.80, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00016', 'P04', 'C095', '2025-07-11', '2026-07-11', 649.47, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00017', 'P05', 'C092', '2022-12-05', '2023-12-05', 728.38, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00018', 'P13', 'C021', '2023-05-18', '2024-05-17', 1180.54, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00019', 'P06', 'C080', '2025-05-22', '2026-05-22', 1494.77, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00020', 'P15', 'C082', '2023-09-12', '2024-09-11', 237.52, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00021', 'P08', 'C020', '2023-02-12', '2024-02-12', 427.87, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00022', 'P14', 'C066', '2023-04-27', '2024-04-26', 256.03, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00023', 'P10', 'C093', '2024-07-25', '2025-07-25', 454.88, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00024', 'P08', 'C002', '2026-01-17', '2027-01-17', 503.89, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00025', 'P05', 'C100', '2022-11-11', '2023-11-11', 1073.29, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00026', 'P03', 'C105', '2025-11-06', '2026-11-06', 575.67, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00027', 'P03', 'C090', '2026-02-06', '2027-02-06', 589.87, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00028', 'P03', 'C032', '2024-02-17', '2025-02-16', 506.36, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00029', 'P14', 'C024', '2026-03-27', '2027-03-27', 266.25, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00030', 'P09', 'C078', '2026-04-16', '2027-04-16', 306.14, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00031', 'P08', 'C082', '2022-02-27', '2023-02-27', 507.49, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00032', 'P02', 'C067', '2024-12-18', '2025-12-18', 1860.23, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00033', 'P14', 'C109', '2022-09-12', '2023-09-12', 205.63, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00034', 'P10', 'C107', '2024-08-27', '2025-08-27', 485.62, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00035', 'P08', 'C096', '2023-10-26', '2024-10-25', 511.56, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00036', 'P12', 'C044', '2026-01-05', '2027-01-05', 955.93, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00037', 'P05', 'C025', '2026-06-11', '2027-06-11', 929.48, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00038', 'P04', 'C054', '2023-06-21', '2024-06-20', 656.81, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00039', 'P14', 'C064', '2022-10-05', '2023-10-05', 167.33, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00040', 'P09', 'C120', '2024-11-09', '2025-11-09', 213.00, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00041', 'P04', 'C007', '2023-06-22', '2024-06-21', 434.82, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00042', 'P07', 'C032', '2023-11-11', '2024-11-10', 590.26, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00043', 'P02', 'C037', '2025-10-11', '2026-10-11', 1062.43, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00044', 'P03', 'C108', '2024-03-11', '2025-03-11', 770.42, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00045', 'P02', 'C062', '2024-01-28', '2025-01-27', 1262.36, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00046', 'P12', 'C015', '2024-05-18', '2025-05-18', 1269.39, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00047', 'P11', 'C080', '2026-06-21', '2027-06-21', 248.31, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00048', 'P13', 'C103', '2022-01-19', '2023-01-19', 1095.24, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00049', 'P12', 'C009', '2026-04-28', '2027-04-28', 1183.36, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00050', 'P09', 'C024', '2026-05-30', '2027-05-30', 392.03, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00051', 'P14', 'C044', '2025-10-05', '2026-10-05', 167.71, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00052', 'P08', 'C105', '2022-10-27', '2023-10-27', 309.12, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00053', 'P12', 'C068', '2025-07-14', '2026-07-14', 1221.28, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00054', 'P01', 'C107', '2022-11-18', '2023-11-18', 1263.92, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00055', 'P10', 'C019', '2023-06-05', '2024-06-04', 774.30, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00056', 'P10', 'C099', '2025-03-02', '2026-03-02', 517.14, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00057', 'P04', 'C067', '2026-03-12', '2027-03-12', 624.80, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00058', 'P03', 'C087', '2023-12-23', '2024-12-22', 717.19, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00059', 'P03', 'C085', '2022-05-28', '2023-05-28', 485.00, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00060', 'P11', 'C039', '2025-08-20', '2026-08-20', 342.59, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00061', 'P01', 'C113', '2026-06-14', '2027-06-14', 1010.90, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00062', 'P05', 'C091', '2023-04-03', '2024-04-02', 750.88, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00063', 'P11', 'C013', '2023-09-24', '2024-09-23', 399.21, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00064', 'P10', 'C047', '2023-08-19', '2024-08-18', 725.67, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00065', 'P13', 'C059', '2023-11-18', '2024-11-17', 672.84, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00066', 'P13', 'C111', '2023-08-11', '2024-08-10', 823.52, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00067', 'P15', 'C020', '2023-01-13', '2024-01-13', 192.14, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00068', 'P08', 'C085', '2022-01-26', '2023-01-26', 365.30, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00069', 'P12', 'C021', '2026-05-25', '2027-05-25', 1723.63, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00070', 'P04', 'C055', '2024-08-17', '2025-08-17', 573.31, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00071', 'P11', 'C024', '2025-12-26', '2026-12-26', 367.82, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00072', 'P09', 'C097', '2025-03-10', '2026-03-10', 236.46, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00073', 'P10', 'C046', '2025-07-17', '2026-07-17', 534.17, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00074', 'P03', 'C029', '2023-04-06', '2024-04-05', 817.32, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00075', 'P05', 'C032', '2024-06-04', '2025-06-04', 649.41, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00076', 'P10', 'C022', '2022-06-04', '2023-06-04', 791.33, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00077', 'P12', 'C108', '2024-04-03', '2025-04-03', 1071.57, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00078', 'P11', 'C029', '2023-10-31', '2024-10-30', 271.66, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00079', 'P11', 'C063', '2026-06-04', '2027-06-04', 415.74, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00080', 'P03', 'C029', '2023-03-25', '2024-03-24', 915.44, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00081', 'P13', 'C055', '2022-01-12', '2023-01-12', 1230.28, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00082', 'P08', 'C062', '2024-09-12', '2025-09-12', 413.86, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00083', 'P07', 'C103', '2022-02-12', '2023-02-12', 461.77, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00084', 'P12', 'C102', '2023-03-30', '2024-03-29', 976.72, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00085', 'P05', 'C001', '2024-05-25', '2025-05-25', 1077.65, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00086', 'P11', 'C007', '2024-07-22', '2025-07-22', 326.03, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00087', 'P03', 'C093', '2025-05-18', '2026-05-18', 871.95, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00088', 'P08', 'C079', '2026-03-30', '2027-03-30', 298.81, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00089', 'P11', 'C006', '2026-03-13', '2027-03-13', 466.95, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00090', 'P01', 'C069', '2025-05-08', '2026-05-08', 1143.73, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00091', 'P02', 'C027', '2024-03-21', '2025-03-21', 1167.47, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00092', 'P05', 'C120', '2022-12-28', '2023-12-28', 1024.16, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00093', 'P06', 'C021', '2024-09-10', '2025-09-10', 904.22, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00094', 'P10', 'C006', '2023-09-13', '2024-09-12', 554.82, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00095', 'P07', 'C047', '2025-04-24', '2026-04-24', 633.79, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00096', 'P09', 'C007', '2024-11-09', '2025-11-09', 396.59, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00097', 'P06', 'C024', '2022-06-16', '2023-06-16', 1117.91, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00098', 'P09', 'C111', '2025-11-07', '2026-11-07', 255.80, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00099', 'P06', 'C011', '2025-04-27', '2026-04-27', 1146.82, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00100', 'P12', 'C032', '2025-12-10', '2026-12-10', 957.99, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00101', 'P11', 'C052', '2023-08-03', '2024-08-02', 388.82, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00102', 'P07', 'C081', '2022-09-14', '2023-09-14', 375.04, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00103', 'P06', 'C080', '2025-12-24', '2026-12-24', 804.08, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00104', 'P05', 'C064', '2025-03-28', '2026-03-28', 1042.02, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00105', 'P15', 'C013', '2024-06-03', '2025-06-03', 222.96, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00106', 'P12', 'C063', '2022-05-13', '2023-05-13', 1290.17, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00107', 'P11', 'C025', '2023-01-28', '2024-01-28', 376.38, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00108', 'P14', 'C039', '2023-03-01', '2024-02-29', 249.45, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00109', 'P06', 'C065', '2024-01-29', '2025-01-28', 1452.31, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00110', 'P13', 'C008', '2025-09-19', '2026-09-19', 875.82, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00111', 'P14', 'C073', '2025-08-13', '2026-08-13', 189.32, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00112', 'P14', 'C009', '2023-05-05', '2024-05-04', 203.97, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00113', 'P04', 'C100', '2026-03-02', '2027-03-02', 589.62, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00114', 'P01', 'C031', '2023-09-27', '2024-09-26', 1199.51, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00115', 'P09', 'C010', '2023-09-26', '2024-09-25', 258.76, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00116', 'P01', 'C039', '2025-07-04', '2026-07-04', 1150.71, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00117', 'P12', 'C085', '2024-06-28', '2025-06-28', 1635.29, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00118', 'P13', 'C070', '2023-11-29', '2024-11-28', 806.36, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00119', 'P02', 'C052', '2026-05-13', '2027-05-13', 1839.29, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00120', 'P05', 'C018', '2022-11-23', '2023-11-23', 797.39, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00121', 'P04', 'C059', '2023-10-09', '2024-10-08', 528.90, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00122', 'P15', 'C019', '2022-10-31', '2023-10-31', 263.61, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00123', 'P02', 'C081', '2026-03-08', '2027-03-08', 1417.75, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00124', 'P10', 'C106', '2023-05-01', '2024-04-30', 664.29, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00125', 'P03', 'C090', '2024-06-24', '2025-06-24', 681.59, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00126', 'P01', 'C015', '2024-09-24', '2025-09-24', 1196.52, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00127', 'P04', 'C070', '2026-02-07', '2027-02-07', 483.11, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00128', 'P08', 'C108', '2026-02-21', '2027-02-21', 333.83, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00129', 'P05', 'C098', '2026-04-19', '2027-04-19', 564.43, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00130', 'P07', 'C091', '2024-05-31', '2025-05-31', 357.64, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00131', 'P02', 'C026', '2025-08-15', '2026-08-15', 1800.55, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00132', 'P11', 'C103', '2024-06-29', '2025-06-29', 346.06, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00133', 'P02', 'C043', '2024-04-17', '2025-04-17', 1290.87, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00134', 'P03', 'C120', '2026-04-25', '2027-04-25', 863.28, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00135', 'P06', 'C030', '2024-07-25', '2025-07-25', 1480.03, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00136', 'P11', 'C085', '2022-06-13', '2023-06-13', 397.43, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00137', 'P14', 'C104', '2026-01-08', '2027-01-08', 177.09, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00138', 'P10', 'C034', '2023-05-09', '2024-05-08', 663.71, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00139', 'P06', 'C006', '2023-10-04', '2024-10-03', 1401.11, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00140', 'P15', 'C028', '2025-12-22', '2026-12-22', 278.41, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00141', 'P08', 'C044', '2024-10-19', '2025-10-19', 386.25, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00142', 'P06', 'C078', '2026-01-06', '2027-01-06', 1225.29, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00143', 'P01', 'C031', '2026-01-16', '2027-01-16', 1309.07, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00144', 'P06', 'C085', '2024-02-11', '2025-02-10', 1121.59, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00145', 'P06', 'C103', '2025-12-02', '2026-12-02', 1003.70, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00146', 'P01', 'C064', '2022-10-02', '2023-10-02', 817.68, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00147', 'P11', 'C084', '2025-01-28', '2026-01-28', 409.09, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00148', 'P15', 'C030', '2024-03-20', '2025-03-20', 322.96, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00149', 'P14', 'C087', '2022-06-17', '2023-06-17', 255.31, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00150', 'P04', 'C009', '2022-03-07', '2023-03-07', 419.44, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00151', 'P13', 'C017', '2023-05-05', '2024-05-04', 920.13, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00152', 'P11', 'C022', '2023-10-09', '2024-10-08', 431.81, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00153', 'P04', 'C013', '2023-12-01', '2024-11-30', 608.93, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00154', 'P12', 'C013', '2025-01-05', '2026-01-05', 990.58, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00155', 'P02', 'C046', '2024-02-22', '2025-02-21', 1775.65, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00156', 'P02', 'C082', '2023-03-23', '2024-03-22', 1433.03, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00157', 'P09', 'C084', '2023-08-02', '2024-08-01', 358.26, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00158', 'P08', 'C031', '2023-02-03', '2024-02-03', 284.23, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00159', 'P07', 'C080', '2023-05-20', '2024-05-19', 462.79, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00160', 'P15', 'C049', '2022-06-22', '2023-06-22', 291.59, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00161', 'P07', 'C095', '2022-05-20', '2023-05-20', 399.01, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00162', 'P14', 'C033', '2023-09-21', '2024-09-20', 242.68, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00163', 'P02', 'C110', '2026-05-29', '2027-05-29', 1316.11, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00164', 'P04', 'C090', '2022-05-12', '2023-05-12', 611.22, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00165', 'P07', 'C070', '2024-01-31', '2025-01-30', 323.47, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00166', 'P14', 'C113', '2024-03-16', '2025-03-16', 275.74, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00167', 'P09', 'C011', '2024-03-13', '2025-03-13', 356.29, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00168', 'P06', 'C019', '2026-01-22', '2027-01-22', 983.72, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00169', 'P15', 'C086', '2022-08-23', '2023-08-23', 346.77, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00170', 'P13', 'C053', '2023-01-19', '2024-01-19', 640.47, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00171', 'P04', 'C096', '2026-05-20', '2027-05-20', 658.53, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00172', 'P04', 'C064', '2023-02-01', '2024-02-01', 620.94, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00173', 'P02', 'C115', '2025-10-18', '2026-10-18', 1293.71, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00174', 'P11', 'C039', '2025-08-12', '2026-08-12', 304.69, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00175', 'P09', 'C036', '2023-03-01', '2024-02-29', 209.84, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00176', 'P08', 'C075', '2025-05-04', '2026-05-04', 457.53, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00177', 'P03', 'C092', '2023-08-02', '2024-08-01', 508.69, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00178', 'P09', 'C031', '2025-01-07', '2026-01-07', 266.38, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00179', 'P10', 'C109', '2024-02-03', '2025-02-02', 458.44, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00180', 'P12', 'C040', '2026-03-14', '2027-03-14', 1086.98, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00181', 'P10', 'C076', '2026-05-10', '2027-05-10', 607.59, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00182', 'P14', 'C060', '2026-01-09', '2027-01-09', 238.41, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00183', 'P09', 'C089', '2022-07-10', '2023-07-10', 274.30, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00184', 'P05', 'C027', '2022-11-14', '2023-11-14', 753.93, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00185', 'P02', 'C084', '2023-10-29', '2024-10-28', 1353.42, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00186', 'P01', 'C002', '2026-01-26', '2027-01-26', 903.40, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00187', 'P12', 'C015', '2025-02-16', '2026-02-16', 1738.89, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00188', 'P10', 'C004', '2023-09-12', '2024-09-11', 810.59, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00189', 'P07', 'C049', '2023-05-05', '2024-05-04', 398.38, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00190', 'P02', 'C071', '2026-03-07', '2027-03-07', 1315.14, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00191', 'P09', 'C099', '2025-07-21', '2026-07-21', 325.23, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00192', 'P06', 'C061', '2024-04-27', '2025-04-27', 918.77, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00193', 'P11', 'C060', '2022-09-20', '2023-09-20', 254.89, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00194', 'P09', 'C072', '2024-05-02', '2025-05-02', 275.81, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00195', 'P11', 'C120', '2023-05-16', '2024-05-15', 303.34, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00196', 'P08', 'C052', '2022-11-27', '2023-11-27', 347.52, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00197', 'P03', 'C027', '2022-07-16', '2023-07-16', 928.11, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00198', 'P12', 'C023', '2023-10-01', '2024-09-30', 1108.57, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00199', 'P14', 'C040', '2023-11-04', '2024-11-03', 155.00, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00200', 'P13', 'C062', '2025-12-04', '2026-12-04', 942.61, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00201', 'P14', 'C021', '2023-05-04', '2024-05-03', 153.82, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00202', 'P04', 'C048', '2025-07-02', '2026-07-02', 563.98, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00203', 'P05', 'C084', '2022-07-30', '2023-07-30', 950.18, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00204', 'P09', 'C045', '2024-01-10', '2025-01-09', 338.38, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00205', 'P13', 'C074', '2022-09-15', '2023-09-15', 769.93, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00206', 'P01', 'C055', '2025-04-28', '2026-04-28', 1221.17, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00207', 'P10', 'C004', '2022-10-07', '2023-10-07', 808.04, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00208', 'P12', 'C109', '2023-03-27', '2024-03-26', 1119.90, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00209', 'P07', 'C029', '2023-07-23', '2024-07-22', 416.17, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00210', 'P10', 'C043', '2026-01-24', '2027-01-24', 782.41, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00211', 'P08', 'C043', '2024-08-10', '2025-08-10', 338.39, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00212', 'P04', 'C105', '2023-06-05', '2024-06-04', 457.69, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00213', 'P13', 'C104', '2023-06-03', '2024-06-02', 1182.31, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00214', 'P10', 'C055', '2025-03-31', '2026-03-31', 772.19, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00215', 'P05', 'C025', '2023-04-30', '2024-04-29', 930.43, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00216', 'P13', 'C052', '2022-03-04', '2023-03-04', 1042.96, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00217', 'P07', 'C113', '2022-03-16', '2023-03-16', 513.93, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00218', 'P04', 'C088', '2023-12-15', '2024-12-14', 621.17, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00219', 'P06', 'C020', '2026-02-09', '2027-02-09', 821.21, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00220', 'P05', 'C119', '2023-05-18', '2024-05-17', 947.78, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00221', 'P02', 'C007', '2023-01-29', '2024-01-29', 1746.85, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00222', 'P07', 'C023', '2025-01-15', '2026-01-15', 554.62, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00223', 'P08', 'C091', '2025-03-01', '2026-03-01', 284.58, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00224', 'P08', 'C096', '2024-06-07', '2025-06-07', 408.05, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00225', 'P09', 'C031', '2022-09-07', '2023-09-07', 375.90, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00226', 'P13', 'C018', '2025-10-29', '2026-10-29', 991.79, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00227', 'P05', 'C007', '2023-08-03', '2024-08-02', 935.90, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00228', 'P06', 'C102', '2025-10-22', '2026-10-22', 947.86, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00229', 'P02', 'C015', '2026-02-14', '2027-02-14', 1643.74, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00230', 'P02', 'C077', '2024-11-18', '2025-11-18', 1530.26, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00231', 'P12', 'C032', '2022-11-08', '2023-11-08', 1128.11, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00232', 'P09', 'C063', '2026-03-13', '2027-03-13', 388.40, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00233', 'P09', 'C010', '2023-02-25', '2024-02-25', 307.16, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00234', 'P06', 'C107', '2023-10-30', '2024-10-29', 1454.27, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00235', 'P09', 'C056', '2025-01-03', '2026-01-03', 334.56, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00236', 'P03', 'C049', '2024-01-14', '2025-01-13', 769.40, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00237', 'P02', 'C050', '2024-06-22', '2025-06-22', 1850.18, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00238', 'P11', 'C024', '2024-07-01', '2025-07-01', 251.33, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00239', 'P04', 'C071', '2025-03-18', '2026-03-18', 702.67, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00240', 'P07', 'C031', '2023-10-31', '2024-10-30', 595.29, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00241', 'P10', 'C024', '2025-11-30', '2026-11-30', 462.30, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00242', 'P11', 'C018', '2025-08-01', '2026-08-01', 383.82, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00243', 'P09', 'C058', '2026-03-01', '2027-03-01', 372.56, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00244', 'P13', 'C074', '2023-09-24', '2024-09-23', 1202.56, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00245', 'P15', 'C092', '2025-09-24', '2026-09-24', 198.47, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00246', 'P06', 'C044', '2023-05-13', '2024-05-12', 893.01, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00247', 'P09', 'C118', '2025-12-10', '2026-12-10', 282.43, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00248', 'P10', 'C083', '2022-02-26', '2023-02-26', 655.94, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00249', 'P13', 'C069', '2026-06-17', '2027-06-17', 1003.43, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00250', 'P09', 'C061', '2025-07-16', '2026-07-16', 216.24, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00251', 'P07', 'C058', '2023-11-17', '2024-11-16', 329.04, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00252', 'P11', 'C046', '2024-05-07', '2025-05-07', 308.29, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00253', 'P14', 'C057', '2022-06-25', '2023-06-25', 283.47, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00254', 'P13', 'C110', '2022-07-30', '2023-07-30', 1142.99, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00255', 'P15', 'C119', '2023-03-18', '2024-03-17', 325.33, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00256', 'P02', 'C099', '2024-03-10', '2025-03-10', 1585.50, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00257', 'P11', 'C016', '2024-10-12', '2025-10-12', 405.65, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00258', 'P14', 'C039', '2024-06-29', '2025-06-29', 249.97, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00259', 'P02', 'C096', '2023-06-06', '2024-06-05', 1689.79, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00260', 'P03', 'C075', '2022-04-30', '2023-04-30', 876.04, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00261', 'P09', 'C094', '2022-12-13', '2023-12-13', 343.14, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00262', 'P02', 'C067', '2023-01-06', '2024-01-06', 1073.72, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00263', 'P15', 'C044', '2026-02-22', '2027-02-22', 309.21, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00264', 'P02', 'C026', '2023-12-21', '2024-12-20', 1168.34, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00265', 'P10', 'C025', '2022-01-04', '2023-01-04', 715.06, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00266', 'P07', 'C078', '2022-09-28', '2023-09-28', 574.54, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00267', 'P08', 'C004', '2025-01-07', '2026-01-07', 281.67, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00268', 'P06', 'C104', '2024-05-08', '2025-05-08', 1184.20, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00269', 'P02', 'C087', '2024-10-03', '2025-10-03', 1359.17, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00270', 'P04', 'C087', '2024-11-21', '2025-11-21', 701.99, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00271', 'P05', 'C022', '2023-07-02', '2024-07-01', 890.63, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00272', 'P08', 'C055', '2024-12-30', '2025-12-30', 465.50, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00273', 'P11', 'C002', '2025-04-23', '2026-04-23', 364.40, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00274', 'P07', 'C072', '2022-01-08', '2023-01-08', 583.80, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00275', 'P06', 'C112', '2022-10-26', '2023-10-26', 1261.35, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00276', 'P10', 'C090', '2025-06-19', '2026-06-19', 807.78, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00277', 'P03', 'C059', '2024-06-19', '2025-06-19', 813.89, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00278', 'P06', 'C061', '2024-03-02', '2025-03-02', 1007.00, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00279', 'P15', 'C049', '2024-10-17', '2025-10-17', 309.72, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00280', 'P07', 'C009', '2022-02-07', '2023-02-07', 344.70, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00281', 'P12', 'C017', '2024-02-28', '2025-02-27', 991.65, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00282', 'P06', 'C091', '2024-11-16', '2025-11-16', 1066.89, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00283', 'P15', 'C033', '2026-01-22', '2027-01-22', 191.42, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00284', 'P01', 'C053', '2024-04-14', '2025-04-14', 855.41, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00285', 'P09', 'C065', '2022-10-20', '2023-10-20', 207.42, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00286', 'P08', 'C060', '2024-03-05', '2025-03-05', 281.65, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00287', 'P02', 'C024', '2022-05-07', '2023-05-07', 1414.77, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00288', 'P15', 'C061', '2024-09-27', '2025-09-27', 313.02, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00289', 'P05', 'C110', '2023-07-18', '2024-07-17', 844.55, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00290', 'P06', 'C065', '2022-02-16', '2023-02-16', 1221.54, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00291', 'P04', 'C037', '2026-04-12', '2027-04-12', 732.71, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00292', 'P05', 'C007', '2025-10-31', '2026-10-31', 704.48, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00293', 'P04', 'C072', '2022-09-29', '2023-09-29', 759.62, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00294', 'P15', 'C068', '2025-12-20', '2026-12-20', 222.48, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00295', 'P10', 'C069', '2025-07-21', '2026-07-21', 528.84, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00296', 'P03', 'C004', '2025-09-17', '2026-09-17', 828.30, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00297', 'P12', 'C079', '2022-07-06', '2023-07-06', 1163.11, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00298', 'P14', 'C099', '2023-07-12', '2024-07-11', 159.40, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00299', 'P11', 'C082', '2025-05-10', '2026-05-10', 377.34, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00300', 'P07', 'C023', '2025-09-04', '2026-09-04', 395.66, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00301', 'P03', 'C003', '2022-07-17', '2023-07-17', 730.71, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00302', 'P15', 'C052', '2024-09-22', '2025-09-22', 198.26, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00303', 'P03', 'C051', '2023-11-04', '2024-11-03', 538.06, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00304', 'P03', 'C072', '2023-11-21', '2024-11-20', 915.43, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00305', 'P13', 'C087', '2023-12-20', '2024-12-19', 682.04, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00306', 'P02', 'C060', '2024-03-03', '2025-03-03', 1821.55, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00307', 'P15', 'C075', '2022-04-15', '2023-04-15', 183.46, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00308', 'P03', 'C017', '2024-12-10', '2025-12-10', 792.74, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00309', 'P09', 'C075', '2025-04-16', '2026-04-16', 246.31, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00310', 'P13', 'C076', '2022-11-16', '2023-11-16', 1099.11, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00311', 'P07', 'C113', '2024-03-08', '2025-03-08', 468.74, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00312', 'P06', 'C099', '2022-09-01', '2023-09-01', 869.14, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00313', 'P03', 'C071', '2023-01-04', '2024-01-04', 805.91, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00314', 'P15', 'C044', '2022-10-01', '2023-10-01', 295.05, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00315', 'P05', 'C086', '2022-11-30', '2023-11-30', 758.40, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00316', 'P08', 'C055', '2024-10-21', '2025-10-21', 449.16, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00317', 'P04', 'C100', '2022-08-10', '2023-08-10', 491.44, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00318', 'P06', 'C092', '2022-07-10', '2023-07-10', 807.67, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00319', 'P10', 'C097', '2025-06-02', '2026-06-02', 800.48, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00320', 'P14', 'C007', '2023-04-11', '2024-04-10', 197.29, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00321', 'P11', 'C047', '2022-10-19', '2023-10-19', 419.24, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00322', 'P08', 'C007', '2023-10-19', '2024-10-18', 282.13, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00323', 'P15', 'C007', '2022-02-18', '2023-02-18', 190.49, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00324', 'P05', 'C087', '2023-12-07', '2024-12-06', 779.56, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00325', 'P13', 'C010', '2023-09-05', '2024-09-04', 1024.29, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00326', 'P13', 'C025', '2026-01-14', '2027-01-14', 1146.96, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00327', 'P04', 'C106', '2024-07-10', '2025-07-10', 435.81, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00328', 'P07', 'C043', '2023-02-09', '2024-02-09', 572.34, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00329', 'P04', 'C004', '2023-10-21', '2024-10-20', 442.49, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00330', 'P02', 'C005', '2025-04-19', '2026-04-19', 1686.31, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00331', 'P01', 'C034', '2022-04-04', '2023-04-04', 964.73, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00332', 'P15', 'C116', '2023-06-16', '2024-06-15', 206.06, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00333', 'P06', 'C063', '2024-12-25', '2025-12-25', 1120.09, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00334', 'P08', 'C027', '2026-05-05', '2027-05-05', 327.18, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00335', 'P02', 'C035', '2022-10-17', '2023-10-17', 1812.70, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00336', 'P01', 'C108', '2025-12-23', '2026-12-23', 849.89, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00337', 'P07', 'C093', '2024-01-20', '2025-01-19', 420.27, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00338', 'P05', 'C018', '2023-06-28', '2024-06-27', 744.32, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00339', 'P07', 'C078', '2024-09-08', '2025-09-08', 409.53, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00340', 'P01', 'C074', '2022-11-25', '2023-11-25', 868.83, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00341', 'P10', 'C007', '2023-12-05', '2024-12-04', 467.95, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00342', 'P15', 'C058', '2022-05-10', '2023-05-10', 177.78, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00343', 'P14', 'C006', '2024-11-23', '2025-11-23', 249.23, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00344', 'P13', 'C097', '2023-10-02', '2024-10-01', 1185.22, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00345', 'P04', 'C066', '2024-02-22', '2025-02-21', 636.42, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00346', 'P08', 'C110', '2024-12-18', '2025-12-18', 341.27, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00347', 'P15', 'C030', '2025-09-24', '2026-09-24', 181.59, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00348', 'P08', 'C106', '2023-11-29', '2024-11-28', 477.33, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00349', 'P01', 'C079', '2023-02-24', '2024-02-24', 859.54, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00350', 'P01', 'C040', '2024-08-14', '2025-08-14', 718.39, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00351', 'P04', 'C093', '2024-04-13', '2025-04-13', 633.55, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00352', 'P10', 'C001', '2025-05-14', '2026-05-14', 648.70, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00353', 'P13', 'C059', '2025-03-14', '2026-03-14', 895.25, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00354', 'P04', 'C019', '2024-04-11', '2025-04-11', 602.20, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00355', 'P13', 'C097', '2022-09-08', '2023-09-08', 1055.54, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00356', 'P11', 'C115', '2022-05-10', '2023-05-10', 298.48, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00357', 'P12', 'C043', '2023-11-25', '2024-11-24', 1529.98, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00358', 'P11', 'C011', '2023-08-06', '2024-08-05', 374.63, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00359', 'P15', 'C079', '2026-06-03', '2027-06-03', 217.45, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00360', 'P08', 'C075', '2023-06-21', '2024-06-20', 506.81, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00361', 'P06', 'C002', '2023-06-12', '2024-06-11', 1165.10, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00362', 'P03', 'C086', '2025-03-21', '2026-03-21', 617.29, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00363', 'P09', 'C047', '2024-04-09', '2025-04-09', 338.85, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00364', 'P15', 'C041', '2024-05-20', '2025-05-20', 271.14, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00365', 'P01', 'C104', '2022-11-21', '2023-11-21', 704.50, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00366', 'P08', 'C087', '2022-04-07', '2023-04-07', 490.44, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00367', 'P08', 'C114', '2024-10-02', '2025-10-02', 368.60, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00368', 'P05', 'C103', '2022-08-13', '2023-08-13', 630.36, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00369', 'P05', 'C104', '2024-06-27', '2025-06-27', 678.38, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00370', 'P02', 'C028', '2022-04-22', '2023-04-22', 1838.42, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00371', 'P15', 'C039', '2025-05-21', '2026-05-21', 189.39, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00372', 'P12', 'C070', '2023-12-08', '2024-12-07', 1044.09, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00373', 'P14', 'C032', '2024-04-03', '2025-04-03', 172.94, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00374', 'P02', 'C102', '2025-06-25', '2026-06-25', 1057.97, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00375', 'P08', 'C106', '2024-05-24', '2025-05-24', 499.19, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00376', 'P14', 'C048', '2026-05-18', '2027-05-18', 271.82, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00377', 'P08', 'C078', '2024-01-07', '2025-01-06', 530.17, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00378', 'P06', 'C040', '2022-09-21', '2023-09-21', 885.05, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00379', 'P11', 'C085', '2025-11-18', '2026-11-18', 463.01, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00380', 'P06', 'C089', '2023-01-04', '2024-01-04', 1291.34, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00381', 'P01', 'C084', '2024-08-09', '2025-08-09', 946.96, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00382', 'P06', 'C079', '2023-04-22', '2024-04-21', 942.80, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00383', 'P05', 'C013', '2023-10-22', '2024-10-21', 894.49, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00384', 'P09', 'C069', '2025-12-13', '2026-12-13', 315.28, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00385', 'P01', 'C091', '2023-01-08', '2024-01-08', 929.43, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00386', 'P02', 'C109', '2023-10-14', '2024-10-13', 1091.53, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00387', 'P03', 'C026', '2025-09-06', '2026-09-06', 815.91, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00388', 'P03', 'C032', '2025-12-25', '2026-12-25', 707.18, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00389', 'P15', 'C112', '2023-04-07', '2024-04-06', 251.37, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00390', 'P13', 'C033', '2023-10-11', '2024-10-10', 1236.22, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00391', 'P03', 'C099', '2022-01-13', '2023-01-13', 744.83, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00392', 'P12', 'C058', '2023-12-04', '2024-12-03', 1705.43, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00393', 'P15', 'C094', '2026-04-06', '2027-04-06', 178.61, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00394', 'P05', 'C049', '2025-10-06', '2026-10-06', 776.34, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00395', 'P06', 'C006', '2022-06-06', '2023-06-06', 1124.81, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00396', 'P04', 'C055', '2023-10-07', '2024-10-06', 491.26, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00397', 'P08', 'C119', '2024-11-09', '2025-11-09', 320.85, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00398', 'P08', 'C107', '2025-01-31', '2026-01-31', 367.26, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00399', 'P07', 'C031', '2022-12-24', '2023-12-24', 392.45, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00400', 'P12', 'C056', '2023-02-23', '2024-02-23', 1186.64, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00401', 'P06', 'C105', '2026-05-31', '2027-05-31', 1044.70, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00402', 'P13', 'C112', '2024-10-12', '2025-10-12', 996.47, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00403', 'P01', 'C051', '2023-09-09', '2024-09-08', 1286.13, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00404', 'P10', 'C065', '2026-01-29', '2027-01-29', 498.51, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00405', 'P01', 'C022', '2022-10-24', '2023-10-24', 684.89, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00406', 'P08', 'C100', '2024-10-28', '2025-10-28', 294.28, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00407', 'P02', 'C069', '2023-04-10', '2024-04-09', 1197.48, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00408', 'P03', 'C028', '2023-09-04', '2024-09-03', 796.11, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00409', 'P04', 'C116', '2023-01-12', '2024-01-12', 462.57, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00410', 'P07', 'C055', '2025-06-07', '2026-06-07', 596.81, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00411', 'P06', 'C102', '2023-03-20', '2024-03-19', 1192.81, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00412', 'P08', 'C026', '2025-07-11', '2026-07-11', 525.89, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00413', 'P09', 'C113', '2025-02-19', '2026-02-19', 376.25, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00414', 'P04', 'C068', '2026-06-17', '2027-06-17', 609.16, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00415', 'P05', 'C117', '2023-05-11', '2024-05-10', 1053.04, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00416', 'P05', 'C098', '2025-04-24', '2026-04-24', 632.96, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00417', 'P02', 'C058', '2022-03-07', '2023-03-07', 1677.57, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00418', 'P15', 'C023', '2025-03-05', '2026-03-05', 295.84, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00419', 'P04', 'C043', '2022-05-26', '2023-05-26', 650.86, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00420', 'P15', 'C053', '2022-05-20', '2023-05-20', 270.26, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00421', 'P08', 'C080', '2026-06-15', '2027-06-15', 553.29, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00422', 'P01', 'C058', '2025-11-20', '2026-11-20', 733.60, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00423', 'P12', 'C010', '2026-03-30', '2027-03-30', 1303.93, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00424', 'P06', 'C008', '2025-09-08', '2026-09-08', 878.87, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00425', 'P15', 'C033', '2025-08-24', '2026-08-24', 188.44, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00426', 'P03', 'C015', '2023-10-08', '2024-10-07', 663.79, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00427', 'P08', 'C003', '2025-04-06', '2026-04-06', 490.27, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00428', 'P04', 'C110', '2024-07-01', '2025-07-01', 757.58, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00429', 'P10', 'C065', '2024-12-01', '2025-12-01', 796.26, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00430', 'P13', 'C087', '2025-09-29', '2026-09-29', 797.94, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00431', 'P04', 'C055', '2023-09-15', '2024-09-14', 445.62, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00432', 'P04', 'C116', '2022-09-24', '2023-09-24', 605.48, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00433', 'P02', 'C038', '2022-10-12', '2023-10-12', 1613.36, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00434', 'P02', 'C008', '2022-12-06', '2023-12-06', 1246.45, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00435', 'P02', 'C015', '2023-12-15', '2024-12-14', 1395.41, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00436', 'P11', 'C066', '2024-09-19', '2025-09-19', 307.07, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00437', 'P14', 'C046', '2024-11-08', '2025-11-08', 254.15, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00438', 'P01', 'C119', '2022-11-24', '2023-11-24', 703.35, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00439', 'P04', 'C008', '2024-11-06', '2025-11-06', 631.18, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00440', 'P04', 'C104', '2024-12-26', '2025-12-26', 614.76, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00441', 'P14', 'C002', '2024-01-11', '2025-01-10', 218.89, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00442', 'P11', 'C002', '2025-05-02', '2026-05-02', 364.20, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00443', 'P08', 'C071', '2022-01-08', '2023-01-08', 514.26, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00444', 'P13', 'C073', '2024-01-29', '2025-01-28', 648.14, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00445', 'P10', 'C027', '2022-08-22', '2023-08-22', 454.51, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00446', 'P06', 'C108', '2024-06-23', '2025-06-23', 1286.00, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00447', 'P02', 'C027', '2026-04-29', '2027-04-29', 1828.34, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00448', 'P15', 'C101', '2023-05-05', '2024-05-04', 292.89, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00449', 'P12', 'C057', '2024-02-20', '2025-02-19', 1054.08, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00450', 'P07', 'C074', '2025-12-30', '2026-12-30', 426.54, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00451', 'P02', 'C097', '2025-12-28', '2026-12-28', 1122.66, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00452', 'P15', 'C057', '2024-07-20', '2025-07-20', 257.53, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00453', 'P13', 'C105', '2024-03-21', '2025-03-21', 902.29, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00454', 'P13', 'C009', '2025-10-15', '2026-10-15', 791.67, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00455', 'P13', 'C104', '2022-05-30', '2023-05-30', 978.02, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00456', 'P03', 'C070', '2025-04-02', '2026-04-02', 566.94, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00457', 'P15', 'C042', '2025-11-27', '2026-11-27', 228.31, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00458', 'P11', 'C092', '2024-08-03', '2025-08-03', 353.38, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00459', 'P01', 'C055', '2023-06-16', '2024-06-15', 1150.11, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00460', 'P12', 'C033', '2025-06-09', '2026-06-09', 1294.32, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00461', 'P12', 'C005', '2026-03-07', '2027-03-07', 1069.04, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00462', 'P02', 'C065', '2026-03-11', '2027-03-11', 1465.62, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00463', 'P10', 'C061', '2024-11-01', '2025-11-01', 536.99, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00464', 'P02', 'C065', '2025-10-11', '2026-10-11', 1601.59, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00465', 'P10', 'C118', '2022-01-20', '2023-01-20', 642.65, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00466', 'P08', 'C045', '2025-04-10', '2026-04-10', 347.09, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00467', 'P09', 'C105', '2025-11-25', '2026-11-25', 294.27, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00468', 'P14', 'C031', '2022-08-09', '2023-08-09', 208.82, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00469', 'P07', 'C070', '2024-03-03', '2025-03-03', 350.00, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00470', 'P01', 'C023', '2022-03-11', '2023-03-11', 885.42, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00471', 'P14', 'C063', '2023-12-07', '2024-12-06', 253.20, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00472', 'P12', 'C064', '2023-10-06', '2024-10-05', 1295.33, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00473', 'P03', 'C035', '2023-03-10', '2024-03-09', 940.55, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00474', 'P02', 'C113', '2024-06-24', '2025-06-24', 1460.70, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00475', 'P11', 'C085', '2025-01-28', '2026-01-28', 341.42, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00476', 'P05', 'C066', '2022-07-16', '2023-07-16', 1035.07, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00477', 'P03', 'C113', '2025-07-12', '2026-07-12', 776.75, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00478', 'P01', 'C081', '2022-03-03', '2023-03-03', 1172.99, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00479', 'P07', 'C100', '2024-11-02', '2025-11-02', 364.18, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00480', 'P03', 'C051', '2023-11-17', '2024-11-16', 572.32, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00481', 'P02', 'C040', '2026-02-09', '2027-02-09', 1619.60, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00482', 'P01', 'C031', '2023-03-21', '2024-03-20', 824.40, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00483', 'P07', 'C016', '2025-11-03', '2026-11-03', 606.86, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00484', 'P09', 'C081', '2023-03-02', '2024-03-01', 398.86, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00485', 'P08', 'C090', '2022-07-21', '2023-07-21', 284.06, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00486', 'P04', 'C119', '2024-12-25', '2025-12-25', 612.02, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00487', 'P06', 'C009', '2023-03-12', '2024-03-11', 1013.41, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00488', 'P11', 'C002', '2025-01-06', '2026-01-06', 392.95, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00489', 'P03', 'C032', '2026-04-19', '2027-04-19', 625.68, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00490', 'P12', 'C095', '2023-09-13', '2024-09-12', 1756.81, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00491', 'P06', 'C116', '2023-06-13', '2024-06-12', 1203.43, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00492', 'P06', 'C101', '2026-06-06', '2027-06-06', 901.20, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00493', 'P13', 'C037', '2023-01-08', '2024-01-08', 1109.40, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00494', 'P07', 'C113', '2022-01-25', '2023-01-25', 387.16, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00495', 'P11', 'C020', '2026-03-27', '2027-03-27', 287.19, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00496', 'P06', 'C026', '2023-10-01', '2024-09-30', 1147.28, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00497', 'P13', 'C011', '2022-11-11', '2023-11-11', 1074.89, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00498', 'P03', 'C011', '2022-12-30', '2023-12-30', 909.76, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00499', 'P03', 'C055', '2023-09-16', '2024-09-15', 754.07, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00500', 'P12', 'C070', '2022-12-11', '2023-12-11', 887.16, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00501', 'P04', 'C001', '2022-05-03', '2023-05-03', 579.24, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00502', 'P14', 'C005', '2025-08-15', '2026-08-15', 235.86, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00503', 'P06', 'C078', '2023-09-20', '2024-09-19', 922.88, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00504', 'P03', 'C112', '2023-08-19', '2024-08-18', 893.11, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00505', 'P01', 'C002', '2023-01-24', '2024-01-24', 1112.82, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00506', 'P02', 'C015', '2023-03-15', '2024-03-14', 1282.84, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00507', 'P08', 'C099', '2025-06-13', '2026-06-13', 480.61, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00508', 'P06', 'C011', '2022-09-15', '2023-09-15', 1317.31, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00509', 'P03', 'C034', '2026-05-01', '2027-05-01', 651.79, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00510', 'P02', 'C089', '2024-06-02', '2025-06-02', 1164.75, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00511', 'P03', 'C061', '2023-08-24', '2024-08-23', 766.77, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00512', 'P01', 'C072', '2025-06-23', '2026-06-23', 1008.57, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00513', 'P12', 'C071', '2024-02-17', '2025-02-16', 1541.85, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00514', 'P08', 'C028', '2026-06-23', '2027-06-23', 362.67, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00515', 'P01', 'C017', '2026-05-29', '2027-05-29', 1242.79, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00516', 'P05', 'C070', '2025-03-07', '2026-03-07', 1113.18, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00517', 'P01', 'C106', '2024-01-01', '2024-12-31', 999.60, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00518', 'P08', 'C030', '2024-08-06', '2025-08-06', 409.28, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00519', 'P12', 'C019', '2024-01-26', '2025-01-25', 1328.78, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00520', 'P14', 'C050', '2023-02-19', '2024-02-19', 163.69, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00521', 'P14', 'C039', '2025-01-12', '2026-01-12', 159.85, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00522', 'P13', 'C042', '2023-11-08', '2024-11-07', 1255.85, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00523', 'P05', 'C116', '2024-04-18', '2025-04-18', 734.92, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00524', 'P07', 'C041', '2025-01-08', '2026-01-08', 400.10, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00525', 'P06', 'C007', '2024-04-14', '2025-04-14', 917.16, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00526', 'P15', 'C105', '2025-12-05', '2026-12-05', 193.24, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00527', 'P14', 'C019', '2024-01-02', '2025-01-01', 195.43, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00528', 'P03', 'C036', '2023-12-19', '2024-12-18', 518.56, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00529', 'P15', 'C018', '2024-07-17', '2025-07-17', 177.65, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00530', 'P04', 'C007', '2023-06-12', '2024-06-11', 760.93, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00531', 'P02', 'C010', '2022-11-25', '2023-11-25', 1577.30, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00532', 'P06', 'C051', '2024-12-01', '2025-12-01', 1337.60, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00533', 'P15', 'C004', '2026-04-07', '2027-04-07', 297.11, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00534', 'P11', 'C055', '2023-05-08', '2024-05-07', 369.53, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00535', 'P09', 'C083', '2025-10-15', '2026-10-15', 323.52, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00536', 'P14', 'C075', '2025-02-20', '2026-02-20', 144.52, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00537', 'P06', 'C110', '2024-11-16', '2025-11-16', 1078.20, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00538', 'P10', 'C065', '2023-01-11', '2024-01-11', 548.98, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00539', 'P03', 'C005', '2022-02-05', '2023-02-05', 740.35, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00540', 'P10', 'C054', '2023-03-10', '2024-03-09', 523.05, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00541', 'P08', 'C002', '2024-06-13', '2025-06-13', 481.20, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00542', 'P13', 'C077', '2024-08-22', '2025-08-22', 970.50, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00543', 'P09', 'C023', '2023-10-08', '2024-10-07', 315.55, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00544', 'P06', 'C070', '2024-06-05', '2025-06-05', 1268.03, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00545', 'P14', 'C074', '2023-11-03', '2024-11-02', 163.24, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00546', 'P05', 'C044', '2023-10-06', '2024-10-05', 600.25, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00547', 'P02', 'C097', '2022-12-20', '2023-12-20', 1712.13, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00548', 'P15', 'C074', '2024-09-14', '2025-09-14', 240.20, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00549', 'P06', 'C013', '2022-07-16', '2023-07-16', 1048.78, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00550', 'P02', 'C113', '2024-11-13', '2025-11-13', 1259.67, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00551', 'P14', 'C016', '2024-06-17', '2025-06-17', 271.24, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00552', 'P01', 'C009', '2023-03-07', '2024-03-06', 1272.77, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00553', 'P01', 'C092', '2026-02-06', '2027-02-06', 1120.25, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00554', 'P01', 'C011', '2024-08-25', '2025-08-25', 838.53, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00555', 'P01', 'C007', '2025-10-23', '2026-10-23', 1068.12, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00556', 'P08', 'C098', '2023-04-01', '2024-03-31', 462.78, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00557', 'P13', 'C040', '2024-02-19', '2025-02-18', 922.34, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00558', 'P07', 'C052', '2023-08-03', '2024-08-02', 406.35, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00559', 'P07', 'C035', '2024-05-12', '2025-05-12', 627.84, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00560', 'P07', 'C094', '2022-06-13', '2023-06-13', 413.13, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00561', 'P04', 'C100', '2024-08-23', '2025-08-23', 425.96, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00562', 'P06', 'C014', '2024-10-13', '2025-10-13', 787.53, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00563', 'P07', 'C106', '2024-09-05', '2025-09-05', 568.28, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00564', 'P12', 'C040', '2025-01-30', '2026-01-30', 1358.83, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00565', 'P15', 'C089', '2024-02-02', '2025-02-01', 185.52, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00566', 'P06', 'C096', '2026-03-16', '2027-03-16', 1303.82, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00567', 'P12', 'C013', '2024-03-29', '2025-03-29', 1114.38, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00568', 'P15', 'C064', '2023-02-15', '2024-02-15', 310.61, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00569', 'P11', 'C008', '2022-03-05', '2023-03-05', 306.51, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00570', 'P06', 'C031', '2022-03-19', '2023-03-19', 1162.32, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00571', 'P12', 'C106', '2022-08-20', '2023-08-20', 1068.06, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00572', 'P03', 'C019', '2024-12-28', '2025-12-28', 883.60, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00573', 'P05', 'C024', '2025-02-12', '2026-02-12', 665.34, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00574', 'P13', 'C082', '2024-04-09', '2025-04-09', 1040.23, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00575', 'P06', 'C007', '2022-11-15', '2023-11-15', 1137.96, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00576', 'P10', 'C022', '2023-10-22', '2024-10-21', 732.44, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00577', 'P12', 'C111', '2022-02-04', '2023-02-04', 1695.68, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00578', 'P10', 'C047', '2024-09-09', '2025-09-09', 770.39, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00579', 'P06', 'C109', '2023-04-18', '2024-04-17', 1176.36, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00580', 'P09', 'C013', '2025-11-14', '2026-11-14', 336.21, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00581', 'P03', 'C097', '2022-05-31', '2023-05-31', 786.92, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00582', 'P14', 'C060', '2025-09-30', '2026-09-30', 284.81, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00583', 'P11', 'C082', '2023-08-06', '2024-08-05', 339.90, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00584', 'P09', 'C113', '2022-07-06', '2023-07-06', 224.41, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00585', 'P13', 'C109', '2025-06-11', '2026-06-11', 917.46, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00586', 'P01', 'C106', '2024-02-27', '2025-02-26', 1102.55, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00587', 'P11', 'C008', '2023-01-29', '2024-01-29', 461.02, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00588', 'P06', 'C117', '2022-09-28', '2023-09-28', 1295.95, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00589', 'P10', 'C007', '2023-01-17', '2024-01-17', 585.35, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00590', 'P13', 'C034', '2022-07-21', '2023-07-21', 792.13, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00591', 'P11', 'C011', '2023-03-14', '2024-03-13', 406.42, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00592', 'P14', 'C043', '2022-07-23', '2023-07-23', 268.47, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00593', 'P15', 'C044', '2026-03-11', '2027-03-11', 308.63, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00594', 'P05', 'C047', '2022-09-30', '2023-09-30', 927.05, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00595', 'P07', 'C089', '2024-12-06', '2025-12-06', 583.58, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00596', 'P09', 'C032', '2024-01-01', '2024-12-31', 396.49, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00597', 'P09', 'C119', '2022-02-02', '2023-02-02', 361.88, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00598', 'P02', 'C038', '2024-02-10', '2025-02-09', 1865.76, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00599', 'P14', 'C001', '2022-06-24', '2023-06-24', 277.34, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00600', 'P01', 'C008', '2026-01-05', '2027-01-05', 1319.41, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00601', 'P03', 'C115', '2024-01-07', '2025-01-06', 786.52, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00602', 'P12', 'C056', '2022-01-10', '2023-01-10', 1257.37, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00603', 'P03', 'C005', '2024-05-18', '2025-05-18', 634.86, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00604', 'P06', 'C002', '2024-09-12', '2025-09-12', 1067.44, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00605', 'P11', 'C037', '2023-03-05', '2024-03-04', 336.61, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00606', 'P10', 'C014', '2026-05-20', '2027-05-20', 712.02, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00607', 'P05', 'C086', '2022-12-07', '2023-12-07', 754.39, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00608', 'P15', 'C072', '2024-12-08', '2025-12-08', 264.86, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00609', 'P01', 'C007', '2024-07-03', '2025-07-03', 1017.33, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00610', 'P01', 'C068', '2025-05-11', '2026-05-11', 690.09, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00611', 'P06', 'C073', '2024-06-19', '2025-06-19', 854.54, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00612', 'P07', 'C011', '2022-01-02', '2023-01-02', 431.17, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00613', 'P01', 'C060', '2024-08-08', '2025-08-08', 1222.70, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00614', 'P11', 'C011', '2025-05-27', '2026-05-27', 351.66, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00615', 'P14', 'C093', '2025-11-12', '2026-11-12', 284.53, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00616', 'P04', 'C055', '2022-10-07', '2023-10-07', 784.88, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00617', 'P03', 'C082', '2022-02-19', '2023-02-19', 950.65, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00618', 'P03', 'C075', '2025-09-25', '2026-09-25', 830.09, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00619', 'P12', 'C012', '2023-05-27', '2024-05-26', 1358.48, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00620', 'P01', 'C069', '2023-03-20', '2024-03-19', 837.00, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00621', 'P12', 'C017', '2023-12-11', '2024-12-10', 1576.65, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00622', 'P01', 'C017', '2022-11-03', '2023-11-03', 866.09, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00623', 'P12', 'C056', '2025-04-18', '2026-04-18', 1709.41, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00624', 'P10', 'C010', '2024-03-14', '2025-03-14', 790.54, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00625', 'P15', 'C054', '2022-11-02', '2023-11-02', 249.16, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00626', 'P13', 'C081', '2024-12-11', '2025-12-11', 897.40, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00627', 'P02', 'C025', '2026-03-04', '2027-03-04', 1332.88, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00628', 'P13', 'C010', '2024-04-19', '2025-04-19', 710.32, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00629', 'P01', 'C111', '2022-08-03', '2023-08-03', 690.83, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00630', 'P05', 'C108', '2022-11-17', '2023-11-17', 894.27, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00631', 'P11', 'C112', '2023-03-13', '2024-03-12', 367.66, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00632', 'P13', 'C109', '2024-10-19', '2025-10-19', 1120.32, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00633', 'P15', 'C034', '2026-05-13', '2027-05-13', 349.99, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00634', 'P09', 'C113', '2022-10-14', '2023-10-14', 384.61, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00635', 'P01', 'C065', '2025-04-09', '2026-04-09', 1125.92, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00636', 'P06', 'C079', '2022-05-04', '2023-05-04', 777.03, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00637', 'P11', 'C099', '2023-03-08', '2024-03-07', 477.54, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00638', 'P07', 'C110', '2022-06-05', '2023-06-05', 370.96, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00639', 'P09', 'C080', '2024-10-24', '2025-10-24', 289.47, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00640', 'P13', 'C097', '2024-01-04', '2025-01-03', 737.81, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00641', 'P15', 'C011', '2022-06-19', '2023-06-19', 205.08, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00642', 'P03', 'C024', '2023-08-27', '2024-08-26', 816.06, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00643', 'P07', 'C041', '2023-07-11', '2024-07-10', 511.46, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00644', 'P11', 'C078', '2024-05-10', '2025-05-10', 275.93, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00645', 'P07', 'C030', '2022-01-08', '2023-01-08', 324.60, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00646', 'P03', 'C020', '2024-05-28', '2025-05-28', 859.41, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00647', 'P10', 'C111', '2023-01-01', '2024-01-01', 830.11, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00648', 'P10', 'C076', '2025-09-15', '2026-09-15', 815.51, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00649', 'P12', 'C005', '2022-07-18', '2023-07-18', 1734.25, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00650', 'P06', 'C059', '2023-11-19', '2024-11-18', 925.77, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00651', 'P12', 'C040', '2022-09-04', '2023-09-04', 1217.94, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00652', 'P11', 'C003', '2022-01-01', '2023-01-01', 283.72, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00653', 'P10', 'C005', '2022-01-28', '2023-01-28', 736.44, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00654', 'P12', 'C005', '2023-12-25', '2024-12-24', 1675.52, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00655', 'P13', 'C042', '2022-09-01', '2023-09-01', 909.38, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00656', 'P11', 'C002', '2025-04-13', '2026-04-13', 338.36, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00657', 'P09', 'C086', '2024-11-27', '2025-11-27', 269.73, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00658', 'P02', 'C075', '2023-08-29', '2024-08-28', 965.84, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00659', 'P12', 'C074', '2024-11-13', '2025-11-13', 1032.96, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00660', 'P11', 'C107', '2023-02-18', '2024-02-18', 275.58, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00661', 'P14', 'C104', '2024-11-23', '2025-11-23', 178.56, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00662', 'P06', 'C101', '2022-02-06', '2023-02-06', 1153.14, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00663', 'P14', 'C088', '2022-12-20', '2023-12-20', 256.41, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00664', 'P04', 'C065', '2025-07-21', '2026-07-21', 640.14, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00665', 'P09', 'C023', '2024-11-18', '2025-11-18', 323.92, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00666', 'P08', 'C044', '2024-06-06', '2025-06-06', 422.46, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00667', 'P02', 'C025', '2025-07-14', '2026-07-14', 1126.38, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00668', 'P05', 'C028', '2026-06-03', '2027-06-03', 604.25, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00669', 'P02', 'C117', '2024-05-07', '2025-05-07', 1144.88, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00670', 'P01', 'C096', '2024-08-05', '2025-08-05', 820.82, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00671', 'P06', 'C021', '2023-03-28', '2024-03-27', 1385.41, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00672', 'P04', 'C008', '2023-08-25', '2024-08-24', 602.52, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00673', 'P11', 'C002', '2024-06-09', '2025-06-09', 470.26, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00674', 'P05', 'C099', '2026-03-12', '2027-03-12', 929.03, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00675', 'P06', 'C116', '2025-04-23', '2026-04-23', 1267.36, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00676', 'P11', 'C108', '2022-01-16', '2023-01-16', 461.20, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00677', 'P10', 'C052', '2023-06-21', '2024-06-20', 489.86, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00678', 'P08', 'C095', '2024-04-16', '2025-04-16', 398.54, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00679', 'P04', 'C079', '2026-03-16', '2027-03-16', 600.67, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00680', 'P14', 'C097', '2025-12-19', '2026-12-19', 239.70, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00681', 'P15', 'C054', '2023-09-15', '2024-09-14', 280.45, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00682', 'P09', 'C111', '2024-05-27', '2025-05-27', 222.12, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00683', 'P09', 'C042', '2026-06-08', '2027-06-08', 268.81, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00684', 'P01', 'C083', '2022-06-14', '2023-06-14', 724.90, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00685', 'P14', 'C114', '2026-01-06', '2027-01-06', 226.45, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00686', 'P05', 'C050', '2025-10-14', '2026-10-14', 635.69, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00687', 'P04', 'C071', '2025-02-28', '2026-02-28', 553.65, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00688', 'P01', 'C088', '2022-03-17', '2023-03-17', 1189.82, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00689', 'P03', 'C051', '2022-07-03', '2023-07-03', 635.08, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00690', 'P02', 'C060', '2026-03-30', '2027-03-30', 1709.52, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00691', 'P14', 'C109', '2024-04-17', '2025-04-17', 249.25, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00692', 'P12', 'C039', '2022-12-20', '2023-12-20', 1399.95, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00693', 'P04', 'C111', '2024-06-30', '2025-06-30', 409.83, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00694', 'P13', 'C048', '2025-12-26', '2026-12-26', 842.35, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00695', 'P11', 'C115', '2025-07-03', '2026-07-03', 272.41, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00696', 'P08', 'C015', '2022-04-10', '2023-04-10', 527.82, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00697', 'P05', 'C045', '2023-07-06', '2024-07-05', 967.57, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00698', 'P11', 'C075', '2024-12-12', '2025-12-12', 435.50, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00699', 'P04', 'C114', '2025-09-04', '2026-09-04', 435.64, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00700', 'P15', 'C006', '2023-06-16', '2024-06-15', 220.90, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00701', 'P07', 'C092', '2026-02-16', '2027-02-16', 455.19, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00702', 'P11', 'C070', '2022-02-02', '2023-02-02', 253.92, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00703', 'P12', 'C034', '2023-04-04', '2024-04-03', 1459.73, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00704', 'P06', 'C104', '2022-07-14', '2023-07-14', 1383.21, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00705', 'P04', 'C110', '2022-10-24', '2023-10-24', 766.17, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00706', 'P05', 'C022', '2023-04-05', '2024-04-04', 899.20, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00707', 'P12', 'C062', '2024-07-26', '2025-07-26', 923.76, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00708', 'P02', 'C108', '2024-11-08', '2025-11-08', 979.94, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00709', 'P03', 'C114', '2024-03-11', '2025-03-11', 832.34, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00710', 'P04', 'C087', '2023-02-04', '2024-02-04', 691.27, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00711', 'P01', 'C017', '2026-06-12', '2027-06-12', 751.56, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00712', 'P11', 'C003', '2023-01-17', '2024-01-17', 426.86, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00713', 'P09', 'C013', '2025-11-13', '2026-11-13', 251.79, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00714', 'P15', 'C046', '2022-01-05', '2023-01-05', 191.83, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00715', 'P13', 'C008', '2023-03-24', '2024-03-23', 1250.47, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00716', 'P07', 'C109', '2024-05-11', '2025-05-11', 546.70, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00717', 'P01', 'C071', '2023-12-03', '2024-12-02', 929.81, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00718', 'P03', 'C053', '2024-10-13', '2025-10-13', 898.77, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00719', 'P07', 'C037', '2025-01-01', '2026-01-01', 492.27, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00720', 'P07', 'C096', '2022-10-21', '2023-10-21', 569.53, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00721', 'P09', 'C045', '2025-08-07', '2026-08-07', 270.03, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00722', 'P05', 'C118', '2025-04-27', '2026-04-27', 655.23, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00723', 'P13', 'C029', '2024-08-04', '2025-08-04', 839.62, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00724', 'P06', 'C054', '2022-01-03', '2023-01-03', 1084.12, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00725', 'P03', 'C098', '2022-12-04', '2023-12-04', 856.88, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00726', 'P06', 'C108', '2024-12-21', '2025-12-21', 1294.51, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00727', 'P09', 'C101', '2025-07-27', '2026-07-27', 303.70, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00728', 'P07', 'C052', '2022-09-09', '2023-09-09', 461.41, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00729', 'P07', 'C092', '2025-06-24', '2026-06-24', 628.14, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00730', 'P09', 'C018', '2022-08-07', '2023-08-07', 246.03, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00731', 'P01', 'C119', '2025-09-28', '2026-09-28', 1246.34, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00732', 'P12', 'C021', '2025-04-15', '2026-04-15', 1481.93, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00733', 'P07', 'C113', '2022-01-22', '2023-01-22', 484.92, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00734', 'P09', 'C015', '2024-11-03', '2025-11-03', 300.72, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00735', 'P13', 'C070', '2025-10-19', '2026-10-19', 928.35, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00736', 'P10', 'C040', '2024-10-26', '2025-10-26', 555.34, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00737', 'P09', 'C070', '2026-05-09', '2027-05-09', 366.43, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00738', 'P01', 'C011', '2024-10-11', '2025-10-11', 1131.79, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00739', 'P12', 'C057', '2023-06-03', '2024-06-02', 1368.38, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00740', 'P03', 'C036', '2023-11-09', '2024-11-08', 834.52, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00741', 'P10', 'C085', '2022-03-28', '2023-03-28', 449.15, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00742', 'P11', 'C114', '2022-11-24', '2023-11-24', 289.99, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00743', 'P11', 'C064', '2026-04-21', '2027-04-21', 315.63, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00744', 'P02', 'C109', '2025-04-05', '2026-04-05', 1515.54, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00745', 'P10', 'C096', '2022-01-16', '2023-01-16', 712.14, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00746', 'P07', 'C094', '2023-02-07', '2024-02-07', 636.08, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00747', 'P06', 'C118', '2026-05-19', '2027-05-19', 798.54, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00748', 'P04', 'C069', '2026-05-12', '2027-05-12', 738.06, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00749', 'P15', 'C047', '2025-09-14', '2026-09-14', 217.27, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00750', 'P15', 'C105', '2025-08-20', '2026-08-20', 262.13, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00751', 'P12', 'C047', '2024-04-27', '2025-04-27', 1499.94, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00752', 'P13', 'C052', '2024-05-09', '2025-05-09', 1156.80, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00753', 'P05', 'C113', '2025-08-14', '2026-08-14', 720.23, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00754', 'P09', 'C051', '2022-06-30', '2023-06-30', 385.19, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00755', 'P14', 'C048', '2022-04-23', '2023-04-23', 240.42, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00756', 'P05', 'C110', '2023-04-30', '2024-04-29', 630.49, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00757', 'P11', 'C083', '2025-01-03', '2026-01-03', 356.56, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00758', 'P14', 'C029', '2026-05-22', '2027-05-22', 283.31, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00759', 'P04', 'C063', '2026-06-12', '2027-06-12', 614.60, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00760', 'P03', 'C110', '2025-07-30', '2026-07-30', 822.68, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00761', 'P08', 'C041', '2023-11-30', '2024-11-29', 365.73, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00762', 'P10', 'C060', '2022-06-20', '2023-06-20', 603.28, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00763', 'P02', 'C056', '2026-04-17', '2027-04-17', 1709.89, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00764', 'P02', 'C094', '2024-05-05', '2025-05-05', 1133.30, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00765', 'P08', 'C018', '2025-03-19', '2026-03-19', 497.95, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00766', 'P15', 'C073', '2025-01-17', '2026-01-17', 283.45, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00767', 'P11', 'C037', '2022-05-12', '2023-05-12', 270.10, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00768', 'P15', 'C103', '2025-03-08', '2026-03-08', 185.09, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00769', 'P12', 'C077', '2023-12-25', '2024-12-24', 957.76, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00770', 'P09', 'C086', '2025-02-26', '2026-02-26', 318.49, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00771', 'P04', 'C028', '2024-04-22', '2025-04-22', 605.14, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00772', 'P02', 'C032', '2023-08-04', '2024-08-03', 1629.07, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00773', 'P14', 'C066', '2026-04-15', '2027-04-15', 255.49, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00774', 'P03', 'C058', '2023-12-10', '2024-12-09', 656.74, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00775', 'P09', 'C051', '2024-06-13', '2025-06-13', 219.85, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00776', 'P07', 'C026', '2024-11-01', '2025-11-01', 447.47, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00777', 'P01', 'C117', '2024-10-01', '2025-10-01', 913.86, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00778', 'P04', 'C088', '2025-02-02', '2026-02-02', 680.15, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00779', 'P08', 'C070', '2024-03-14', '2025-03-14', 467.29, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00780', 'P08', 'C010', '2025-03-08', '2026-03-08', 557.73, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00781', 'P07', 'C074', '2024-12-18', '2025-12-18', 572.98, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00782', 'P02', 'C114', '2023-08-17', '2024-08-16', 1371.81, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00783', 'P15', 'C078', '2023-05-13', '2024-05-12', 276.69, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00784', 'P01', 'C090', '2022-12-13', '2023-12-13', 1141.74, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00785', 'P13', 'C049', '2025-09-13', '2026-09-13', 1033.46, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00786', 'P02', 'C113', '2022-03-05', '2023-03-05', 1059.10, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00787', 'P14', 'C085', '2024-08-11', '2025-08-11', 276.05, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00788', 'P15', 'C104', '2023-09-23', '2024-09-22', 256.68, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00789', 'P03', 'C071', '2022-10-23', '2023-10-23', 828.04, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00790', 'P03', 'C009', '2023-07-04', '2024-07-03', 921.59, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00791', 'P14', 'C091', '2022-10-15', '2023-10-15', 152.14, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00792', 'P07', 'C093', '2022-08-30', '2023-08-30', 413.77, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00793', 'P05', 'C059', '2022-05-23', '2023-05-23', 620.93, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00794', 'P01', 'C107', '2022-10-26', '2023-10-26', 776.84, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00795', 'P07', 'C008', '2025-11-13', '2026-11-13', 573.53, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00796', 'P12', 'C010', '2022-05-08', '2023-05-08', 1738.47, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00797', 'P13', 'C085', '2023-08-11', '2024-08-10', 1004.89, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00798', 'P09', 'C097', '2023-09-05', '2024-09-04', 262.31, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00799', 'P01', 'C029', '2022-05-30', '2023-05-30', 1162.53, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00800', 'P09', 'C056', '2024-08-04', '2025-08-04', 250.39, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00801', 'P08', 'C065', '2025-03-05', '2026-03-05', 407.83, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00802', 'P10', 'C040', '2023-11-01', '2024-10-31', 768.22, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00803', 'P05', 'C106', '2024-09-02', '2025-09-02', 862.84, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00804', 'P05', 'C059', '2025-01-27', '2026-01-27', 1065.78, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00805', 'P09', 'C083', '2022-01-28', '2023-01-28', 249.43, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00806', 'P08', 'C004', '2024-01-08', '2025-01-07', 484.90, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00807', 'P07', 'C088', '2023-07-06', '2024-07-05', 387.14, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00808', 'P09', 'C103', '2026-04-20', '2027-04-20', 293.26, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00809', 'P10', 'C027', '2026-04-02', '2027-04-02', 492.84, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00810', 'P04', 'C080', '2026-02-03', '2027-02-03', 764.40, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00811', 'P12', 'C022', '2023-12-18', '2024-12-17', 1348.88, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00812', 'P10', 'C030', '2025-10-15', '2026-10-15', 816.04, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00813', 'P08', 'C019', '2025-08-10', '2026-08-10', 458.00, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00814', 'P13', 'C093', '2024-08-25', '2025-08-25', 771.37, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00815', 'P07', 'C075', '2026-02-15', '2027-02-15', 562.12, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00816', 'P12', 'C053', '2026-04-25', '2027-04-25', 890.98, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00817', 'P06', 'C046', '2024-01-05', '2025-01-04', 1127.47, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00818', 'P14', 'C036', '2023-12-11', '2024-12-10', 169.75, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00819', 'P03', 'C038', '2022-02-28', '2023-02-28', 612.34, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00820', 'P04', 'C086', '2024-11-24', '2025-11-24', 634.00, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00821', 'P11', 'C059', '2024-09-02', '2025-09-02', 416.84, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00822', 'P10', 'C024', '2022-04-19', '2023-04-19', 797.83, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00823', 'P14', 'C109', '2025-09-25', '2026-09-25', 287.31, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00824', 'P04', 'C014', '2024-04-14', '2025-04-14', 791.58, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00825', 'P12', 'C116', '2025-06-28', '2026-06-28', 1558.80, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00826', 'P12', 'C032', '2023-06-25', '2024-06-24', 992.01, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00827', 'P11', 'C083', '2025-12-05', '2026-12-05', 465.75, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00828', 'P03', 'C066', '2023-12-05', '2024-12-04', 885.61, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00829', 'P10', 'C067', '2025-10-11', '2026-10-11', 520.48, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00830', 'P05', 'C070', '2026-03-10', '2027-03-10', 964.85, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00831', 'P03', 'C033', '2024-07-28', '2025-07-28', 588.06, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00832', 'P09', 'C034', '2023-05-30', '2024-05-29', 243.35, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00833', 'P02', 'C021', '2022-07-04', '2023-07-04', 1528.95, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00834', 'P15', 'C079', '2022-08-17', '2023-08-17', 297.61, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00835', 'P08', 'C029', '2025-07-19', '2026-07-19', 516.42, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00836', 'P09', 'C104', '2023-02-11', '2024-02-11', 239.28, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00837', 'P15', 'C075', '2022-01-29', '2023-01-29', 190.29, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00838', 'P09', 'C087', '2022-03-31', '2023-03-31', 302.96, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00839', 'P09', 'C099', '2025-06-04', '2026-06-04', 367.46, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00840', 'P15', 'C021', '2024-06-27', '2025-06-27', 226.75, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00841', 'P03', 'C054', '2026-05-10', '2027-05-10', 560.73, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00842', 'P10', 'C015', '2023-04-04', '2024-04-03', 734.86, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00843', 'P09', 'C007', '2022-06-02', '2023-06-02', 327.94, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00844', 'P06', 'C042', '2024-06-08', '2025-06-08', 1321.10, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00845', 'P10', 'C014', '2024-12-07', '2025-12-07', 716.11, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00846', 'P01', 'C042', '2022-12-24', '2023-12-24', 1275.23, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00847', 'P13', 'C036', '2024-04-02', '2025-04-02', 994.52, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00848', 'P13', 'C045', '2024-08-12', '2025-08-12', 728.44, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00849', 'P05', 'C028', '2025-09-27', '2026-09-27', 800.69, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00850', 'P11', 'C086', '2025-09-04', '2026-09-04', 356.35, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00851', 'P06', 'C070', '2026-01-02', '2027-01-02', 822.00, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00852', 'P10', 'C084', '2024-07-06', '2025-07-06', 620.11, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00853', 'P04', 'C027', '2022-01-26', '2023-01-26', 662.20, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00854', 'P11', 'C005', '2025-04-30', '2026-04-30', 301.60, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00855', 'P06', 'C119', '2025-03-05', '2026-03-05', 1447.06, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00856', 'P07', 'C002', '2022-11-15', '2023-11-15', 516.43, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00857', 'P01', 'C008', '2025-02-06', '2026-02-06', 1358.19, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00858', 'P01', 'C110', '2023-03-06', '2024-03-05', 722.90, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00859', 'P02', 'C091', '2023-03-27', '2024-03-26', 1525.26, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00860', 'P09', 'C022', '2023-05-20', '2024-05-19', 204.52, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00861', 'P02', 'C034', '2024-03-03', '2025-03-03', 1692.52, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00862', 'P12', 'C026', '2025-09-07', '2026-09-07', 936.16, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00863', 'P06', 'C029', '2022-04-29', '2023-04-29', 1191.07, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00864', 'P07', 'C059', '2022-02-07', '2023-02-07', 382.51, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00865', 'P11', 'C012', '2022-02-19', '2023-02-19', 434.61, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00866', 'P03', 'C118', '2025-06-17', '2026-06-17', 740.01, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00867', 'P07', 'C053', '2023-11-20', '2024-11-19', 528.28, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00868', 'P13', 'C072', '2023-04-27', '2024-04-26', 1057.97, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00869', 'P15', 'C087', '2025-08-03', '2026-08-03', 193.02, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00870', 'P11', 'C076', '2023-12-04', '2024-12-03', 474.46, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00871', 'P07', 'C011', '2024-04-14', '2025-04-14', 579.80, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00872', 'P12', 'C069', '2023-02-26', '2024-02-26', 894.68, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00873', 'P14', 'C006', '2023-01-19', '2024-01-19', 204.66, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00874', 'P15', 'C089', '2025-12-13', '2026-12-13', 286.45, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00875', 'P02', 'C092', '2026-02-11', '2027-02-11', 1293.87, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00876', 'P12', 'C108', '2024-10-19', '2025-10-19', 1635.55, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00877', 'P03', 'C051', '2022-06-24', '2023-06-24', 773.19, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00878', 'P13', 'C054', '2026-06-14', '2027-06-14', 985.32, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00879', 'P10', 'C013', '2024-05-15', '2025-05-15', 846.09, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00880', 'P07', 'C084', '2022-01-03', '2023-01-03', 635.31, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00881', 'P06', 'C027', '2023-10-05', '2024-10-04', 1504.95, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00882', 'P08', 'C095', '2022-03-15', '2023-03-15', 445.82, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00883', 'P12', 'C041', '2024-06-13', '2025-06-13', 1641.11, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00884', 'P14', 'C066', '2024-10-28', '2025-10-28', 235.18, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00885', 'P05', 'C080', '2022-09-25', '2023-09-25', 806.92, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00886', 'P02', 'C053', '2024-10-09', '2025-10-09', 1637.67, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00887', 'P11', 'C066', '2022-06-02', '2023-06-02', 387.19, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00888', 'P08', 'C092', '2024-05-26', '2025-05-26', 411.61, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00889', 'P12', 'C113', '2026-04-30', '2027-04-30', 1732.93, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00890', 'P08', 'C019', '2024-10-01', '2025-10-01', 539.47, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00891', 'P09', 'C066', '2026-02-06', '2027-02-06', 381.09, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00892', 'P01', 'C104', '2025-11-11', '2026-11-11', 1219.64, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00893', 'P06', 'C039', '2025-06-01', '2026-06-01', 1011.57, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00894', 'P05', 'C057', '2022-08-01', '2023-08-01', 734.38, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00895', 'P12', 'C042', '2026-04-22', '2027-04-22', 1351.83, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00896', 'P15', 'C058', '2026-06-03', '2027-06-03', 270.58, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00897', 'P08', 'C110', '2023-01-31', '2024-01-31', 455.12, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00898', 'P01', 'C058', '2022-02-12', '2023-02-12', 750.78, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00899', 'P06', 'C055', '2023-01-27', '2024-01-27', 886.94, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00900', 'P11', 'C083', '2025-05-01', '2026-05-01', 339.82, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00901', 'P09', 'C064', '2024-09-05', '2025-09-05', 212.50, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00902', 'P12', 'C095', '2025-01-02', '2026-01-02', 1690.10, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00903', 'P01', 'C103', '2022-08-23', '2023-08-23', 722.82, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00904', 'P02', 'C013', '2026-03-06', '2027-03-06', 1094.85, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00905', 'P03', 'C104', '2024-08-14', '2025-08-14', 556.57, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00906', 'P06', 'C096', '2026-03-27', '2027-03-27', 1358.25, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00907', 'P06', 'C032', '2024-06-06', '2025-06-06', 1465.28, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00908', 'P06', 'C033', '2022-07-09', '2023-07-09', 1306.03, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00909', 'P09', 'C012', '2023-05-26', '2024-05-25', 311.59, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00910', 'P15', 'C114', '2025-05-28', '2026-05-28', 323.53, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00911', 'P05', 'C058', '2025-11-23', '2026-11-23', 593.06, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00912', 'P12', 'C115', '2024-09-22', '2025-09-22', 1718.14, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00913', 'P12', 'C097', '2023-06-27', '2024-06-26', 1140.63, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00914', 'P12', 'C015', '2026-03-13', '2027-03-13', 1481.37, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00915', 'P07', 'C109', '2023-07-04', '2024-07-03', 618.73, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00916', 'P09', 'C064', '2024-11-12', '2025-11-12', 291.40, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00917', 'P09', 'C104', '2026-05-21', '2027-05-21', 257.31, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00918', 'P01', 'C109', '2024-08-15', '2025-08-15', 1344.84, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00919', 'P02', 'C078', '2022-07-08', '2023-07-08', 1564.92, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00920', 'P13', 'C063', '2024-12-29', '2025-12-29', 1258.72, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00921', 'P15', 'C103', '2025-09-24', '2026-09-24', 288.49, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00922', 'P07', 'C119', '2024-04-24', '2025-04-24', 495.29, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00923', 'P04', 'C065', '2022-08-10', '2023-08-10', 662.63, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00924', 'P05', 'C092', '2025-11-04', '2026-11-04', 1061.49, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00925', 'P10', 'C112', '2022-06-28', '2023-06-28', 516.75, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00926', 'P13', 'C089', '2025-08-12', '2026-08-12', 841.10, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00927', 'P06', 'C101', '2022-08-14', '2023-08-14', 1354.76, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00928', 'P06', 'C104', '2024-04-10', '2025-04-10', 1175.50, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00929', 'P15', 'C031', '2023-02-14', '2024-02-14', 316.82, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00930', 'P03', 'C085', '2022-06-29', '2023-06-29', 931.21, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00931', 'P08', 'C054', '2026-03-02', '2027-03-02', 391.65, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00932', 'P14', 'C042', '2025-12-28', '2026-12-28', 235.67, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00933', 'P01', 'C007', '2025-02-04', '2026-02-04', 1093.42, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00934', 'P07', 'C094', '2026-03-21', '2027-03-21', 476.90, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00935', 'P06', 'C046', '2026-06-21', '2027-06-21', 1306.87, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00936', 'P09', 'C054', '2024-11-28', '2025-11-28', 317.04, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00937', 'P09', 'C073', '2023-09-17', '2024-09-16', 285.60, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00938', 'P10', 'C067', '2025-12-31', '2026-12-31', 578.50, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00939', 'P10', 'C005', '2022-09-17', '2023-09-17', 725.12, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00940', 'P12', 'C004', '2022-03-23', '2023-03-23', 1506.38, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00941', 'P13', 'C054', '2022-02-17', '2023-02-17', 824.64, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00942', 'P12', 'C014', '2023-11-05', '2024-11-04', 1295.82, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00943', 'P03', 'C025', '2023-10-18', '2024-10-17', 831.45, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00944', 'P12', 'C041', '2024-03-26', '2025-03-26', 1018.03, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00945', 'P04', 'C065', '2025-11-12', '2026-11-12', 688.72, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00946', 'P06', 'C099', '2024-08-29', '2025-08-29', 1150.85, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00947', 'P06', 'C054', '2025-02-22', '2026-02-22', 845.80, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00948', 'P08', 'C058', '2022-12-26', '2023-12-26', 340.13, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00949', 'P06', 'C033', '2023-08-29', '2024-08-28', 853.24, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00950', 'P04', 'C048', '2024-04-01', '2025-04-01', 422.98, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00951', 'P07', 'C043', '2022-07-06', '2023-07-06', 474.25, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00952', 'P04', 'C118', '2022-04-07', '2023-04-07', 408.58, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00953', 'P11', 'C115', '2026-03-14', '2027-03-14', 447.03, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00954', 'P09', 'C049', '2025-08-19', '2026-08-19', 338.24, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00955', 'P08', 'C009', '2024-05-16', '2025-05-16', 312.55, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00956', 'P05', 'C090', '2025-09-16', '2026-09-16', 1036.90, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00957', 'P14', 'C028', '2026-06-21', '2027-06-21', 281.14, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00958', 'P15', 'C024', '2024-08-25', '2025-08-25', 282.30, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00959', 'P05', 'C109', '2026-03-07', '2027-03-07', 838.08, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00960', 'P06', 'C007', '2022-03-27', '2023-03-27', 1063.14, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00961', 'P04', 'C035', '2023-04-26', '2024-04-25', 581.53, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00962', 'P09', 'C003', '2022-04-17', '2023-04-17', 280.45, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00963', 'P02', 'C034', '2023-06-23', '2024-06-22', 1719.83, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00964', 'P06', 'C120', '2023-06-22', '2024-06-21', 1013.54, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00965', 'P09', 'C077', '2022-08-14', '2023-08-14', 303.99, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00966', 'P15', 'C102', '2022-06-20', '2023-06-20', 330.30, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00967', 'P14', 'C101', '2024-06-10', '2025-06-10', 257.20, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00968', 'P07', 'C021', '2026-05-17', '2027-05-17', 547.98, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00969', 'P15', 'C054', '2022-05-11', '2023-05-11', 239.12, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00970', 'P08', 'C085', '2024-11-09', '2025-11-09', 475.44, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00971', 'P09', 'C101', '2022-08-10', '2023-08-10', 362.91, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00972', 'P03', 'C050', '2025-07-12', '2026-07-12', 619.65, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00973', 'P11', 'C070', '2025-06-26', '2026-06-26', 388.87, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00974', 'P03', 'C111', '2023-03-31', '2024-03-30', 559.96, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00975', 'P06', 'C106', '2026-03-30', '2027-03-30', 1472.18, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00976', 'P06', 'C117', '2023-03-25', '2024-03-24', 1278.99, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00977', 'P08', 'C108', '2025-04-29', '2026-04-29', 292.49, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00978', 'P12', 'C090', '2025-01-16', '2026-01-16', 1009.20, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00979', 'P04', 'C094', '2024-10-08', '2025-10-08', 734.28, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00980', 'P06', 'C090', '2022-05-08', '2023-05-08', 1173.32, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00981', 'P03', 'C112', '2022-01-13', '2023-01-13', 508.82, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00982', 'P05', 'C020', '2025-08-13', '2026-08-13', 999.54, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00983', 'P01', 'C118', '2022-05-11', '2023-05-11', 897.97, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00984', 'P07', 'C099', '2023-10-17', '2024-10-16', 383.62, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00985', 'P06', 'C004', '2022-12-10', '2023-12-10', 1035.92, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00986', 'P05', 'C114', '2025-01-01', '2026-01-01', 1004.53, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00987', 'P15', 'C097', '2024-11-11', '2025-11-11', 242.15, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00988', 'P06', 'C028', '2024-12-15', '2025-12-15', 1179.67, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00989', 'P01', 'C095', '2024-03-05', '2025-03-05', 841.93, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00990', 'P06', 'C072', '2024-05-10', '2025-05-10', 1009.94, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00991', 'P11', 'C042', '2024-03-28', '2025-03-28', 278.01, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00992', 'P15', 'C035', '2024-03-11', '2025-03-11', 223.34, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00993', 'P09', 'C013', '2023-07-18', '2024-07-17', 397.11, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00994', 'P07', 'C012', '2024-04-27', '2025-04-27', 455.19, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00995', 'P13', 'C120', '2022-04-17', '2023-04-17', 790.80, 'Suspendido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00996', 'P05', 'C068', '2024-06-20', '2025-06-20', 1066.24, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00997', 'P14', 'C004', '2024-02-13', '2025-02-12', 210.51, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00998', 'P13', 'C104', '2022-07-22', '2023-07-22', 1023.11, 'Vencido');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT00999', 'P11', 'C074', '2025-11-06', '2026-11-06', 294.73, 'Activo');
INSERT INTO seguro_g30124802.registro_contrato VALUES ('CT01000', 'P05', 'C074', '2024-11-16', '2025-11-16', 990.09, 'Suspendido');


--
-- Data for Name: registro_siniestro; Type: TABLE DATA; Schema: seguro_g30124802; Owner: postgres
--

INSERT INTO seguro_g30124802.registro_siniestro VALUES (1, 'SN04', 'CT00689', '2023-01-12', '2023-02-19', 'SI', 0.00, 8505.60);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (2, 'SN02', 'CT00573', '2025-10-25', '2025-11-23', 'NO', 9105.81, 9975.12);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (3, 'SN01', 'CT00073', '2026-06-25', '2026-07-07', 'NO', 1740.63, 1934.79);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (4, 'SN04', 'CT00587', '2023-10-24', '2023-11-24', 'SI', 0.00, 2195.85);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (5, 'SN05', 'CT00170', '2023-07-10', '2023-08-16', 'SI', 0.00, 9946.80);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (6, 'SN06', 'CT00187', '2025-02-24', '2025-03-10', 'NO', 1853.11, 2259.58);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (7, 'SN01', 'CT00270', '2025-06-21', '2025-06-26', 'NO', 10281.55, 11171.46);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (8, 'SN04', 'CT00114', '2023-12-12', '2023-12-24', 'NO', 2126.54, 3314.50);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (9, 'SN04', 'CT00756', '2023-07-01', '2023-07-13', 'NO', 7761.20, 11262.61);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (10, 'SN01', 'CT00114', '2023-11-21', '2023-12-14', 'NO', 7987.73, 12119.09);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (11, 'SN06', 'CT00882', '2022-10-24', '2022-11-22', 'NO', 7722.97, 10638.08);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (12, 'SN02', 'CT00680', '2026-05-19', '2026-05-26', 'SI', 0.00, 8058.24);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (13, 'SN03', 'CT00266', '2023-08-10', '2023-08-20', 'NO', 5596.02, 6929.65);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (14, 'SN06', 'CT00445', '2022-10-03', '2022-10-20', 'NO', 4471.39, 6769.74);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (15, 'SN03', 'CT00083', '2023-01-19', '2023-02-10', 'NO', 10315.34, 13531.80);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (16, 'SN05', 'CT00861', '2024-08-24', '2024-09-12', 'NO', 8535.37, 11396.63);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (17, 'SN04', 'CT00660', '2023-11-30', '2023-12-28', 'NO', 13402.54, 13516.35);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (18, 'SN05', 'CT00551', '2025-04-12', '2025-05-04', 'NO', 7417.98, 7938.37);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (19, 'SN01', 'CT00784', '2023-09-22', '2023-10-05', 'NO', 9030.96, 9887.24);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (20, 'SN01', 'CT00569', '2022-06-06', '2022-06-21', 'NO', 11579.25, 13177.14);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (21, 'SN02', 'CT00576', '2024-10-17', '2024-11-12', 'SI', 0.00, 14792.93);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (22, 'SN03', 'CT00327', '2025-02-01', '2025-03-15', 'NO', 520.90, 614.92);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (23, 'SN01', 'CT00695', '2025-09-21', '2025-09-25', 'SI', 0.00, 7680.80);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (24, 'SN02', 'CT00562', '2025-01-24', '2025-02-27', 'NO', 10232.39, 10902.02);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (25, 'SN07', 'CT00482', '2023-04-14', '2023-05-28', 'NO', 7894.80, 9080.93);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (26, 'SN06', 'CT00508', '2022-09-19', '2022-10-05', 'NO', 10522.21, 13236.14);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (27, 'SN06', 'CT00661', '2025-01-27', '2025-02-15', 'NO', 5352.50, 5725.67);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (28, 'SN04', 'CT00452', '2024-10-04', '2024-10-25', 'NO', 1341.76, 1417.51);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (29, 'SN05', 'CT00720', '2023-02-10', '2023-02-25', 'NO', 5688.58, 5957.22);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (30, 'SN03', 'CT00095', '2025-06-09', '2025-07-21', 'NO', 7624.05, 10780.10);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (31, 'SN05', 'CT00212', '2023-09-26', '2023-10-26', 'SI', 0.00, 10972.40);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (32, 'SN04', 'CT00685', '2026-04-14', '2026-05-20', 'SI', 0.00, 8142.44);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (33, 'SN05', 'CT00876', '2025-08-10', '2025-09-23', 'SI', 0.00, 7939.26);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (34, 'SN03', 'CT00934', '2026-03-26', '2026-05-03', 'SI', 0.00, 5164.56);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (35, 'SN02', 'CT00935', '2026-06-21', '2026-07-04', 'NO', 7036.48, 7598.98);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (36, 'SN01', 'CT00119', '2026-06-03', '2026-06-18', 'NO', 8239.44, 8814.11);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (37, 'SN05', 'CT00574', '2024-08-25', '2024-09-20', 'NO', 6374.94, 7890.79);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (38, 'SN05', 'CT00265', '2022-01-12', '2022-02-17', 'SI', 0.00, 14634.14);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (39, 'SN04', 'CT00001', '2024-08-28', '2024-09-12', 'NO', 1438.36, 1628.95);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (40, 'SN03', 'CT00572', '2025-01-05', '2025-02-02', 'NO', 1778.52, 2416.18);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (41, 'SN02', 'CT00813', '2025-09-28', '2025-10-26', 'SI', 0.00, 9793.34);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (42, 'SN07', 'CT00315', '2023-04-16', '2023-04-22', 'SI', 0.00, 4622.75);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (43, 'SN05', 'CT00425', '2025-10-22', '2025-11-02', 'NO', 13228.97, 13973.87);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (44, 'SN07', 'CT00388', '2026-04-15', '2026-05-17', 'NO', 9808.00, 9889.96);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (45, 'SN05', 'CT00388', '2026-02-19', '2026-04-04', 'SI', 0.00, 13682.47);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (46, 'SN04', 'CT00295', '2026-03-25', '2026-04-13', 'NO', 6728.66, 9936.72);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (47, 'SN06', 'CT00326', '2026-03-21', '2026-04-06', 'NO', 8985.24, 13086.90);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (48, 'SN07', 'CT00877', '2023-05-09', '2023-06-18', 'NO', 10640.67, 10949.13);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (49, 'SN01', 'CT00340', '2023-10-28', '2023-11-28', 'NO', 1654.70, 2151.74);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (50, 'SN02', 'CT00808', '2026-05-28', '2026-07-08', 'NO', 4022.54, 4497.52);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (51, 'SN02', 'CT00892', '2026-01-29', '2026-03-11', 'SI', 0.00, 10724.29);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (52, 'SN04', 'CT00246', '2023-05-23', '2023-06-01', 'NO', 4824.50, 5140.57);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (53, 'SN03', 'CT00771', '2024-10-11', '2024-11-14', 'NO', 1380.98, 1968.36);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (54, 'SN02', 'CT00062', '2024-03-02', '2024-04-12', 'NO', 8724.53, 10892.23);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (55, 'SN03', 'CT00731', '2025-12-17', '2025-12-21', 'NO', 4688.31, 5139.83);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (56, 'SN04', 'CT00586', '2024-11-01', '2024-11-07', 'NO', 4592.90, 7127.02);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (57, 'SN07', 'CT00016', '2026-04-24', '2026-06-02', 'NO', 3734.13, 4957.33);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (58, 'SN03', 'CT00705', '2023-03-29', '2023-04-10', 'NO', 8077.83, 11469.00);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (59, 'SN02', 'CT00298', '2024-02-13', '2024-02-20', 'SI', 0.00, 4797.51);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (60, 'SN03', 'CT00270', '2025-09-18', '2025-10-30', 'SI', 0.00, 2697.21);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (61, 'SN05', 'CT00316', '2024-12-14', '2024-12-17', 'NO', 10156.59, 13521.35);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (62, 'SN01', 'CT00966', '2022-07-13', '2022-08-07', 'NO', 6003.74, 7511.64);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (63, 'SN01', 'CT00067', '2023-03-09', '2023-04-15', 'SI', 0.00, 10682.92);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (64, 'SN07', 'CT00588', '2022-10-29', '2022-11-09', 'NO', 4959.84, 5528.44);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (65, 'SN07', 'CT00405', '2023-10-24', '2023-12-07', 'NO', 10072.98, 13879.65);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (66, 'SN03', 'CT00001', '2023-10-13', '2023-11-25', 'NO', 5568.93, 8331.79);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (67, 'SN05', 'CT00739', '2023-06-30', '2023-07-15', 'NO', 7287.92, 11638.09);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (68, 'SN05', 'CT00931', '2026-05-22', '2026-06-25', 'NO', 8616.83, 11761.06);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (69, 'SN06', 'CT00605', '2023-05-11', '2023-06-24', 'NO', 7477.91, 10309.75);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (70, 'SN05', 'CT00512', '2025-07-28', '2025-07-31', 'SI', 0.00, 12948.23);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (71, 'SN07', 'CT00992', '2024-10-21', '2024-10-25', 'NO', 5890.18, 6324.40);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (72, 'SN04', 'CT00324', '2024-10-19', '2024-10-24', 'NO', 8295.42, 12294.85);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (73, 'SN01', 'CT00009', '2022-11-04', '2022-11-07', 'NO', 8597.78, 13522.24);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (74, 'SN07', 'CT00629', '2023-03-11', '2023-03-30', 'NO', 1048.91, 1654.49);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (75, 'SN02', 'CT00666', '2024-12-05', '2024-12-29', 'NO', 1206.03, 1234.19);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (76, 'SN03', 'CT00933', '2025-05-12', '2025-05-18', 'SI', 0.00, 10774.93);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (77, 'SN03', 'CT00087', '2026-03-15', '2026-03-19', 'SI', 0.00, 11851.75);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (78, 'SN05', 'CT00627', '2026-05-10', '2026-06-17', 'NO', 5048.39, 5641.68);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (79, 'SN01', 'CT00091', '2025-02-26', '2025-03-15', 'SI', 0.00, 11663.33);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (80, 'SN02', 'CT00986', '2025-12-08', '2025-12-21', 'NO', 6242.66, 9582.83);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (81, 'SN04', 'CT00949', '2023-11-06', '2023-11-24', 'NO', 5772.69, 7320.90);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (82, 'SN01', 'CT00517', '2024-04-22', '2024-04-30', 'NO', 7553.09, 8832.16);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (83, 'SN01', 'CT00649', '2022-10-04', '2022-11-01', 'NO', 7165.91, 11664.76);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (84, 'SN05', 'CT00375', '2024-08-14', '2024-08-20', 'NO', 6025.82, 6140.07);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (85, 'SN03', 'CT00502', '2026-06-23', '2026-08-07', 'NO', 7843.89, 9350.99);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (86, 'SN06', 'CT00504', '2023-09-08', '2023-09-25', 'NO', 6652.00, 8477.10);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (87, 'SN03', 'CT00388', '2026-04-19', '2026-05-04', 'SI', 0.00, 6799.25);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (88, 'SN02', 'CT00473', '2023-09-01', '2023-09-08', 'NO', 1210.96, 1705.89);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (89, 'SN01', 'CT00438', '2022-12-07', '2022-12-23', 'SI', 0.00, 13193.23);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (90, 'SN06', 'CT00871', '2024-09-18', '2024-10-04', 'NO', 4999.34, 5959.00);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (91, 'SN05', 'CT00900', '2025-05-22', '2025-06-06', 'NO', 11121.40, 12559.04);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (92, 'SN07', 'CT00364', '2025-05-14', '2025-05-31', 'SI', 0.00, 3383.50);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (93, 'SN07', 'CT00668', '2026-06-09', '2026-07-08', 'NO', 8918.94, 10837.25);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (94, 'SN04', 'CT00001', '2023-12-16', '2024-01-17', 'NO', 4879.05, 5626.93);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (95, 'SN04', 'CT00726', '2025-03-08', '2025-03-30', 'NO', 2538.99, 3442.04);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (96, 'SN06', 'CT00464', '2025-10-17', '2025-11-06', 'NO', 2552.74, 3869.73);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (97, 'SN02', 'CT00321', '2023-01-19', '2023-01-25', 'NO', 10519.20, 11927.97);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (98, 'SN01', 'CT00557', '2024-12-02', '2024-12-14', 'NO', 6448.73, 10385.05);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (99, 'SN01', 'CT00949', '2024-04-18', '2024-05-31', 'NO', 10678.37, 12948.07);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (100, 'SN03', 'CT00547', '2023-12-07', '2023-12-20', 'NO', 8984.82, 13087.75);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (101, 'SN01', 'CT00299', '2025-06-17', '2025-07-13', 'NO', 6390.63, 8447.40);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (102, 'SN03', 'CT00032', '2025-08-31', '2025-10-10', 'NO', 5905.64, 7840.36);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (103, 'SN03', 'CT00110', '2026-06-11', '2026-07-18', 'SI', 0.00, 5292.55);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (104, 'SN01', 'CT00077', '2024-11-09', '2024-12-06', 'NO', 12806.12, 13112.83);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (105, 'SN02', 'CT00643', '2023-12-21', '2024-01-04', 'SI', 0.00, 14211.14);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (106, 'SN04', 'CT00502', '2025-11-03', '2025-11-24', 'NO', 10238.33, 14800.84);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (107, 'SN06', 'CT00569', '2023-01-28', '2023-02-18', 'NO', 5015.48, 8043.32);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (108, 'SN04', 'CT00103', '2026-01-13', '2026-02-11', 'NO', 4349.03, 4413.11);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (109, 'SN06', 'CT00746', '2023-08-10', '2023-08-26', 'NO', 3224.20, 4754.47);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (110, 'SN05', 'CT00009', '2022-12-02', '2022-12-18', 'NO', 4802.21, 6042.19);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (111, 'SN07', 'CT00255', '2023-10-20', '2023-11-10', 'NO', 1216.66, 1833.45);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (112, 'SN06', 'CT00298', '2024-01-09', '2024-01-26', 'NO', 4958.86, 6477.24);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (113, 'SN01', 'CT00296', '2025-11-08', '2025-12-18', 'NO', 1238.21, 1933.36);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (114, 'SN02', 'CT00044', '2025-03-04', '2025-03-29', 'NO', 556.33, 753.36);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (115, 'SN05', 'CT00869', '2026-05-05', '2026-06-07', 'SI', 0.00, 9262.42);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (116, 'SN06', 'CT00786', '2023-02-19', '2023-03-03', 'SI', 0.00, 9769.10);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (117, 'SN02', 'CT00987', '2025-03-22', '2025-04-30', 'NO', 4167.47, 5576.72);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (118, 'SN02', 'CT00609', '2025-05-15', '2025-06-24', 'NO', 6103.36, 6234.83);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (119, 'SN04', 'CT00607', '2023-01-07', '2023-01-26', 'NO', 10312.39, 13581.00);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (120, 'SN04', 'CT00705', '2023-07-09', '2023-08-14', 'NO', 5337.90, 6567.27);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (121, 'SN07', 'CT00766', '2025-07-28', '2025-09-11', 'NO', 5409.00, 7038.14);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (122, 'SN03', 'CT00929', '2023-05-17', '2023-06-22', 'NO', 1664.14, 2572.35);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (123, 'SN06', 'CT00828', '2024-02-05', '2024-02-22', 'NO', 2188.01, 2777.00);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (124, 'SN07', 'CT00415', '2023-10-11', '2023-11-06', 'NO', 1560.66, 2324.37);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (125, 'SN04', 'CT00992', '2024-09-05', '2024-09-11', 'SI', 0.00, 14737.54);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (126, 'SN04', 'CT00645', '2022-05-04', '2022-05-25', 'SI', 0.00, 7247.54);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (127, 'SN07', 'CT00025', '2022-11-14', '2022-12-01', 'SI', 0.00, 1328.11);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (128, 'SN06', 'CT00999', '2026-01-23', '2026-02-16', 'SI', 0.00, 8752.90);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (129, 'SN01', 'CT00517', '2024-07-31', '2024-09-08', 'NO', 415.15, 510.49);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (130, 'SN05', 'CT00503', '2024-05-18', '2024-06-16', 'SI', 0.00, 5788.37);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (131, 'SN01', 'CT00150', '2022-09-29', '2022-10-19', 'SI', 0.00, 11527.55);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (132, 'SN03', 'CT00800', '2025-02-03', '2025-02-26', 'SI', 0.00, 11780.59);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (133, 'SN01', 'CT00162', '2023-11-30', '2024-01-12', 'NO', 2939.94, 3134.84);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (134, 'SN02', 'CT00701', '2026-05-10', '2026-06-07', 'SI', 0.00, 1699.67);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (135, 'SN07', 'CT00702', '2022-07-27', '2022-08-02', 'NO', 4690.53, 4941.56);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (136, 'SN01', 'CT00460', '2026-04-20', '2026-05-09', 'NO', 8676.67, 9060.20);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (137, 'SN05', 'CT00015', '2024-04-29', '2024-05-20', 'NO', 9643.82, 12805.73);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (138, 'SN01', 'CT00429', '2024-12-31', '2025-02-13', 'NO', 9301.06, 11543.24);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (139, 'SN07', 'CT00584', '2022-07-25', '2022-09-02', 'SI', 0.00, 14196.39);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (140, 'SN04', 'CT00736', '2025-08-15', '2025-09-29', 'NO', 6140.20, 6555.07);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (141, 'SN04', 'CT00666', '2025-04-05', '2025-04-16', 'NO', 533.39, 720.66);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (142, 'SN06', 'CT00471', '2023-12-20', '2024-01-02', 'NO', 14456.16, 14804.97);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (143, 'SN01', 'CT00027', '2026-06-16', '2026-07-15', 'NO', 3653.01, 4323.48);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (144, 'SN06', 'CT00042', '2024-09-14', '2024-09-26', 'NO', 1679.76, 2226.98);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (145, 'SN04', 'CT00840', '2024-07-30', '2024-08-05', 'NO', 11141.03, 13348.17);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (146, 'SN04', 'CT00017', '2023-07-10', '2023-07-18', 'NO', 10024.90, 10613.36);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (147, 'SN04', 'CT00375', '2025-02-22', '2025-03-05', 'NO', 8351.87, 13243.58);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (148, 'SN01', 'CT00402', '2025-06-02', '2025-06-08', 'NO', 8893.29, 14573.75);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (149, 'SN02', 'CT00293', '2022-11-04', '2022-11-25', 'SI', 0.00, 4754.35);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (150, 'SN06', 'CT00729', '2025-07-04', '2025-08-07', 'NO', 5395.96, 7684.81);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (151, 'SN03', 'CT00411', '2023-04-28', '2023-05-01', 'NO', 6076.25, 7042.00);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (152, 'SN05', 'CT00841', '2026-05-17', '2026-06-03', 'NO', 1211.43, 1386.10);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (153, 'SN06', 'CT00411', '2023-12-24', '2024-01-18', 'SI', 0.00, 5314.76);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (154, 'SN03', 'CT00023', '2025-02-04', '2025-02-15', 'SI', 0.00, 14114.79);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (155, 'SN02', 'CT00491', '2023-11-07', '2023-12-03', 'NO', 8059.70, 9242.35);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (156, 'SN04', 'CT00989', '2025-02-01', '2025-03-15', 'SI', 0.00, 3136.24);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (157, 'SN06', 'CT00293', '2023-04-30', '2023-05-15', 'NO', 8599.01, 9414.34);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (158, 'SN03', 'CT00093', '2024-10-03', '2024-10-13', 'NO', 1127.93, 1358.23);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (159, 'SN03', 'CT00938', '2026-03-20', '2026-04-24', 'NO', 4586.89, 5186.43);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (160, 'SN03', 'CT00665', '2025-09-27', '2025-10-25', 'NO', 6654.56, 10357.72);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (161, 'SN03', 'CT00052', '2023-03-20', '2023-04-26', 'NO', 4284.80, 5053.48);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (162, 'SN04', 'CT00759', '2026-06-23', '2026-07-15', 'SI', 0.00, 11870.52);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (163, 'SN06', 'CT00567', '2024-07-03', '2024-07-21', 'SI', 0.00, 10914.42);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (164, 'SN05', 'CT00276', '2026-01-31', '2026-02-16', 'NO', 12299.19, 14356.19);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (165, 'SN03', 'CT00867', '2024-02-08', '2024-02-26', 'SI', 0.00, 13100.14);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (166, 'SN06', 'CT00156', '2023-04-01', '2023-04-18', 'NO', 3275.08, 3393.20);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (167, 'SN01', 'CT00261', '2023-06-05', '2023-06-13', 'NO', 6492.35, 9305.41);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (168, 'SN01', 'CT00229', '2026-06-28', '2026-08-12', 'SI', 0.00, 13966.70);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (169, 'SN06', 'CT00791', '2023-02-03', '2023-03-20', 'SI', 0.00, 8468.52);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (170, 'SN07', 'CT00797', '2023-11-02', '2023-11-12', 'NO', 2751.09, 3161.03);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (171, 'SN02', 'CT00872', '2023-06-20', '2023-07-30', 'SI', 0.00, 9077.44);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (172, 'SN06', 'CT00113', '2026-06-05', '2026-07-17', 'NO', 7626.01, 10003.35);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (173, 'SN06', 'CT00481', '2026-03-13', '2026-03-23', 'NO', 8058.22, 10149.11);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (174, 'SN03', 'CT00510', '2025-04-28', '2025-05-16', 'NO', 8663.16, 9317.71);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (175, 'SN04', 'CT00643', '2023-08-26', '2023-09-15', 'NO', 11190.19, 13833.77);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (176, 'SN07', 'CT00127', '2026-06-27', '2026-08-09', 'NO', 2679.58, 3795.84);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (177, 'SN04', 'CT00427', '2025-06-30', '2025-07-14', 'NO', 1490.62, 2449.02);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (178, 'SN02', 'CT00233', '2023-08-04', '2023-09-05', 'NO', 2079.15, 2728.37);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (179, 'SN03', 'CT00613', '2025-01-21', '2025-01-29', 'SI', 0.00, 12434.16);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (180, 'SN01', 'CT00921', '2026-05-08', '2026-06-15', 'SI', 0.00, 2992.63);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (181, 'SN07', 'CT00180', '2026-03-14', '2026-04-07', 'SI', 0.00, 7230.25);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (182, 'SN02', 'CT00366', '2023-01-20', '2023-02-22', 'NO', 9314.57, 9329.13);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (183, 'SN07', 'CT00817', '2024-11-06', '2024-12-10', 'NO', 1594.03, 1871.61);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (184, 'SN03', 'CT00660', '2023-04-03', '2023-05-10', 'NO', 6524.33, 7804.33);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (185, 'SN07', 'CT00517', '2024-04-26', '2024-06-06', 'SI', 0.00, 11546.38);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (186, 'SN05', 'CT00415', '2024-05-06', '2024-06-17', 'NO', 9229.57, 13349.62);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (187, 'SN05', 'CT00773', '2026-04-17', '2026-05-13', 'NO', 11886.62, 13860.13);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (188, 'SN04', 'CT00646', '2025-03-26', '2025-05-03', 'NO', 3833.05, 4747.89);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (189, 'SN04', 'CT00575', '2023-09-21', '2023-11-01', 'NO', 11350.85, 11633.29);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (190, 'SN02', 'CT00212', '2024-05-05', '2024-05-18', 'SI', 0.00, 12233.97);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (191, 'SN06', 'CT00015', '2024-08-08', '2024-09-03', 'NO', 4325.87, 6501.01);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (192, 'SN07', 'CT00324', '2024-10-21', '2024-10-28', 'NO', 7192.42, 7433.48);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (193, 'SN04', 'CT00650', '2023-12-03', '2024-01-12', 'NO', 6935.06, 10069.38);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (194, 'SN01', 'CT00926', '2025-09-10', '2025-10-11', 'NO', 14593.64, 14927.89);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (195, 'SN01', 'CT00694', '2026-06-23', '2026-07-07', 'SI', 0.00, 14283.92);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (196, 'SN02', 'CT00006', '2025-07-30', '2025-09-06', 'NO', 9201.49, 14204.23);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (197, 'SN07', 'CT00572', '2025-10-07', '2025-10-16', 'NO', 2983.42, 3771.48);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (198, 'SN07', 'CT00365', '2023-04-28', '2023-05-27', 'NO', 8933.38, 10796.95);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (199, 'SN02', 'CT00734', '2025-10-21', '2025-10-30', 'NO', 13991.36, 14309.78);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (200, 'SN01', 'CT00383', '2024-08-04', '2024-08-25', 'SI', 0.00, 4572.06);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (201, 'SN06', 'CT00354', '2024-09-07', '2024-10-17', 'NO', 4551.19, 5786.12);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (202, 'SN07', 'CT00681', '2024-03-20', '2024-04-30', 'NO', 6237.62, 7728.50);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (203, 'SN06', 'CT00294', '2026-04-20', '2026-04-23', 'SI', 0.00, 2382.87);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (204, 'SN06', 'CT00050', '2026-06-30', '2026-08-05', 'NO', 2367.90, 2449.66);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (205, 'SN07', 'CT00544', '2025-04-28', '2025-05-29', 'NO', 3345.25, 4753.33);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (206, 'SN03', 'CT00864', '2022-11-18', '2022-11-25', 'NO', 6261.74, 9638.70);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (207, 'SN04', 'CT00352', '2025-08-26', '2025-09-04', 'NO', 5099.45, 5432.58);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (208, 'SN03', 'CT00396', '2024-06-21', '2024-07-29', 'NO', 2969.18, 4467.97);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (209, 'SN06', 'CT00722', '2025-10-27', '2025-11-29', 'NO', 2611.73, 4117.25);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (210, 'SN02', 'CT00017', '2023-01-05', '2023-01-28', 'NO', 7174.60, 11028.55);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (211, 'SN02', 'CT00088', '2026-04-27', '2026-05-03', 'SI', 0.00, 5885.14);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (212, 'SN02', 'CT00971', '2023-04-18', '2023-05-15', 'NO', 7078.52, 11387.32);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (213, 'SN07', 'CT00316', '2025-04-09', '2025-05-07', 'SI', 0.00, 5916.76);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (214, 'SN05', 'CT00901', '2025-03-09', '2025-03-24', 'NO', 1824.24, 2077.07);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (215, 'SN03', 'CT00132', '2025-01-26', '2025-03-07', 'NO', 11956.51, 12867.27);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (216, 'SN04', 'CT00570', '2022-12-03', '2023-01-15', 'NO', 6554.36, 7830.20);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (217, 'SN04', 'CT00732', '2026-04-07', '2026-05-22', 'NO', 3722.02, 5406.19);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (218, 'SN05', 'CT00281', '2024-12-11', '2024-12-31', 'NO', 11955.83, 12076.29);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (219, 'SN03', 'CT00844', '2024-08-18', '2024-09-06', 'SI', 0.00, 10543.47);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (220, 'SN02', 'CT00209', '2024-03-30', '2024-05-11', 'SI', 0.00, 2652.77);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (221, 'SN06', 'CT00588', '2023-04-15', '2023-05-26', 'NO', 4468.59, 6034.34);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (222, 'SN01', 'CT00737', '2026-06-21', '2026-07-14', 'NO', 4387.03, 6155.07);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (223, 'SN07', 'CT00430', '2025-10-29', '2025-12-01', 'NO', 5465.95, 6751.29);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (224, 'SN03', 'CT00930', '2022-11-26', '2022-12-12', 'NO', 2455.48, 3385.50);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (225, 'SN07', 'CT00268', '2024-10-07', '2024-10-25', 'NO', 1376.55, 1800.48);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (226, 'SN03', 'CT00914', '2026-06-14', '2026-07-23', 'NO', 8547.44, 9317.25);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (227, 'SN02', 'CT00927', '2023-08-13', '2023-08-31', 'SI', 0.00, 9570.16);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (228, 'SN05', 'CT00515', '2026-06-04', '2026-07-14', 'SI', 0.00, 13750.86);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (229, 'SN06', 'CT00556', '2023-07-18', '2023-07-23', 'NO', 3717.61, 4721.15);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (230, 'SN07', 'CT00733', '2022-11-20', '2022-12-12', 'NO', 8172.25, 9829.03);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (231, 'SN06', 'CT00043', '2026-03-26', '2026-05-04', 'NO', 8362.14, 9844.76);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (232, 'SN02', 'CT00369', '2024-09-21', '2024-10-29', 'NO', 7624.24, 11082.34);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (233, 'SN04', 'CT00441', '2024-08-22', '2024-08-27', 'SI', 0.00, 6891.07);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (234, 'SN06', 'CT00536', '2026-01-17', '2026-02-01', 'NO', 8190.41, 13114.83);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (235, 'SN01', 'CT00179', '2024-04-17', '2024-05-08', 'NO', 5347.44, 5732.37);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (236, 'SN03', 'CT00020', '2024-07-31', '2024-09-05', 'NO', 7623.74, 9065.30);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (237, 'SN06', 'CT00649', '2022-07-28', '2022-08-01', 'SI', 0.00, 9077.73);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (238, 'SN01', 'CT00392', '2024-11-15', '2024-12-11', 'NO', 4433.39, 4553.07);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (239, 'SN02', 'CT00224', '2024-08-14', '2024-09-12', 'SI', 0.00, 11212.98);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (240, 'SN02', 'CT00977', '2025-10-07', '2025-10-30', 'NO', 9129.17, 12004.37);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (241, 'SN04', 'CT00299', '2025-11-19', '2025-12-21', 'NO', 9080.64, 9106.88);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (242, 'SN04', 'CT00451', '2026-01-28', '2026-02-04', 'NO', 4455.54, 5163.52);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (243, 'SN05', 'CT00743', '2026-04-27', '2026-05-21', 'NO', 1256.22, 1483.67);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (244, 'SN02', 'CT00966', '2023-03-06', '2023-03-18', 'NO', 1585.26, 2196.93);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (245, 'SN04', 'CT00021', '2023-10-11', '2023-11-04', 'SI', 0.00, 3668.67);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (246, 'SN03', 'CT00722', '2025-07-25', '2025-08-13', 'SI', 0.00, 14190.10);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (247, 'SN06', 'CT00855', '2025-04-10', '2025-05-07', 'SI', 0.00, 13079.73);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (248, 'SN02', 'CT00232', '2026-06-14', '2026-06-19', 'NO', 6450.47, 10410.65);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (249, 'SN03', 'CT00113', '2026-05-17', '2026-06-09', 'SI', 0.00, 597.04);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (250, 'SN04', 'CT00088', '2026-06-25', '2026-07-18', 'SI', 0.00, 10007.15);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (251, 'SN07', 'CT00158', '2023-02-20', '2023-03-02', 'SI', 0.00, 12567.37);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (252, 'SN02', 'CT00299', '2025-07-11', '2025-08-14', 'NO', 8774.88, 10632.55);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (253, 'SN01', 'CT00613', '2024-09-03', '2024-09-23', 'NO', 5968.58, 8926.47);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (254, 'SN05', 'CT00919', '2023-04-03', '2023-04-11', 'NO', 6407.86, 7705.81);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (255, 'SN05', 'CT00565', '2025-01-01', '2025-01-07', 'NO', 7335.55, 8037.39);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (256, 'SN04', 'CT00624', '2024-12-19', '2024-12-23', 'NO', 8842.99, 9043.40);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (257, 'SN05', 'CT00084', '2024-01-26', '2024-02-19', 'NO', 5722.74, 6161.57);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (258, 'SN07', 'CT00704', '2023-07-03', '2023-07-07', 'NO', 8533.64, 10502.48);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (259, 'SN04', 'CT00355', '2023-07-05', '2023-07-17', 'NO', 459.35, 718.62);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (260, 'SN03', 'CT00849', '2025-10-31', '2025-12-05', 'NO', 5915.86, 6772.43);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (261, 'SN06', 'CT00445', '2022-10-15', '2022-10-29', 'NO', 7629.10, 12016.86);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (262, 'SN01', 'CT00757', '2025-04-25', '2025-05-10', 'NO', 7551.41, 12486.91);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (263, 'SN06', 'CT00021', '2023-05-01', '2023-05-29', 'SI', 0.00, 4652.24);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (264, 'SN06', 'CT00131', '2025-12-24', '2026-01-18', 'NO', 3605.39, 3662.80);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (265, 'SN02', 'CT00623', '2025-12-10', '2025-12-22', 'SI', 0.00, 13034.11);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (266, 'SN02', 'CT00126', '2025-01-19', '2025-01-27', 'NO', 1112.77, 1554.56);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (267, 'SN01', 'CT00286', '2024-10-03', '2024-10-26', 'SI', 0.00, 7651.10);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (268, 'SN07', 'CT00507', '2026-04-14', '2026-05-21', 'NO', 10299.09, 14196.06);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (269, 'SN03', 'CT00965', '2022-11-02', '2022-12-04', 'NO', 1244.26, 1630.65);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (270, 'SN07', 'CT00958', '2025-01-14', '2025-02-21', 'NO', 10641.46, 11914.98);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (271, 'SN02', 'CT00907', '2024-07-22', '2024-08-15', 'NO', 11162.42, 14064.72);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (272, 'SN07', 'CT00717', '2024-09-25', '2024-10-15', 'SI', 0.00, 13522.41);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (273, 'SN06', 'CT00481', '2026-02-16', '2026-03-03', 'NO', 5440.54, 8841.43);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (274, 'SN04', 'CT00926', '2025-12-31', '2026-01-07', 'NO', 8252.93, 12521.66);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (275, 'SN03', 'CT00719', '2025-02-27', '2025-04-01', 'NO', 13193.91, 13380.00);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (276, 'SN03', 'CT00976', '2024-03-06', '2024-03-20', 'SI', 0.00, 8170.57);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (277, 'SN02', 'CT00315', '2023-05-25', '2023-06-05', 'NO', 1068.32, 1768.16);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (278, 'SN02', 'CT00532', '2025-04-14', '2025-05-10', 'SI', 0.00, 12047.12);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (279, 'SN03', 'CT00148', '2024-09-12', '2024-09-24', 'NO', 695.49, 1144.05);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (280, 'SN06', 'CT00867', '2024-01-10', '2024-02-11', 'NO', 9176.25, 10393.31);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (281, 'SN01', 'CT00406', '2025-07-09', '2025-08-10', 'NO', 5171.65, 5176.42);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (282, 'SN07', 'CT00624', '2024-05-15', '2024-06-17', 'NO', 4739.94, 4995.63);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (283, 'SN05', 'CT00802', '2024-02-28', '2024-04-05', 'SI', 0.00, 2675.65);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (284, 'SN04', 'CT00693', '2024-08-26', '2024-10-01', 'NO', 3299.25, 3800.68);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (285, 'SN01', 'CT00315', '2023-06-13', '2023-07-19', 'NO', 12306.16, 14274.26);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (286, 'SN02', 'CT00216', '2022-04-30', '2022-05-16', 'NO', 10244.70, 11944.99);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (287, 'SN04', 'CT00775', '2024-06-28', '2024-08-07', 'SI', 0.00, 2523.17);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (288, 'SN05', 'CT00326', '2026-01-15', '2026-02-06', 'NO', 4485.29, 6870.37);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (289, 'SN02', 'CT00358', '2024-01-11', '2024-01-22', 'NO', 10235.53, 11075.07);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (290, 'SN02', 'CT00935', '2026-07-04', '2026-07-28', 'NO', 6004.89, 9778.19);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (291, 'SN07', 'CT00218', '2024-07-14', '2024-08-02', 'NO', 5631.74, 8474.34);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (292, 'SN02', 'CT00832', '2024-01-09', '2024-01-18', 'NO', 9622.10, 10074.00);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (293, 'SN04', 'CT00371', '2026-01-09', '2026-01-15', 'NO', 4736.20, 6294.35);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (294, 'SN03', 'CT00976', '2023-09-30', '2023-10-20', 'NO', 467.83, 622.73);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (295, 'SN02', 'CT00533', '2026-07-04', '2026-07-27', 'NO', 2995.44, 4684.28);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (296, 'SN07', 'CT00519', '2024-08-24', '2024-09-30', 'NO', 7659.06, 12356.07);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (297, 'SN07', 'CT00473', '2024-01-18', '2024-01-29', 'NO', 4609.23, 4978.54);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (298, 'SN04', 'CT00895', '2026-04-30', '2026-05-30', 'NO', 10395.21, 12041.60);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (299, 'SN03', 'CT00480', '2023-12-16', '2023-12-25', 'SI', 0.00, 7071.72);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (300, 'SN05', 'CT00308', '2025-08-28', '2025-09-25', 'NO', 10357.60, 14013.35);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (301, 'SN05', 'CT00874', '2026-05-29', '2026-07-13', 'SI', 0.00, 10609.46);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (302, 'SN03', 'CT00702', '2022-04-25', '2022-05-31', 'SI', 0.00, 12626.82);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (303, 'SN07', 'CT00696', '2022-10-04', '2022-10-10', 'NO', 5296.22, 5794.16);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (304, 'SN04', 'CT00891', '2026-04-28', '2026-05-13', 'NO', 1815.06, 2301.59);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (305, 'SN05', 'CT00352', '2025-11-01', '2025-12-08', 'NO', 979.35, 1103.18);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (306, 'SN03', 'CT00247', '2026-04-04', '2026-05-05', 'NO', 4891.63, 6367.54);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (307, 'SN07', 'CT00985', '2023-01-21', '2023-02-27', 'NO', 1090.35, 1763.85);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (308, 'SN07', 'CT00531', '2023-02-06', '2023-02-24', 'SI', 0.00, 6920.64);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (309, 'SN07', 'CT00128', '2026-05-12', '2026-05-16', 'SI', 0.00, 14319.58);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (310, 'SN04', 'CT00963', '2023-12-01', '2023-12-26', 'SI', 0.00, 12998.47);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (311, 'SN06', 'CT00474', '2024-07-15', '2024-07-23', 'NO', 7145.13, 10699.25);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (312, 'SN04', 'CT00633', '2026-06-26', '2026-07-03', 'SI', 0.00, 9681.32);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (313, 'SN03', 'CT00553', '2026-03-31', '2026-04-06', 'NO', 8875.64, 11656.82);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (314, 'SN07', 'CT00331', '2022-08-31', '2022-09-24', 'NO', 8222.18, 8683.37);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (315, 'SN02', 'CT00575', '2023-03-13', '2023-04-22', 'NO', 546.59, 555.04);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (316, 'SN01', 'CT00129', '2026-06-04', '2026-06-19', 'NO', 9795.22, 12380.55);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (317, 'SN03', 'CT00841', '2026-07-05', '2026-08-06', 'NO', 6984.32, 7344.62);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (318, 'SN04', 'CT00975', '2026-04-13', '2026-04-21', 'NO', 3000.23, 4562.78);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (319, 'SN01', 'CT00907', '2024-08-30', '2024-10-01', 'NO', 9188.27, 14005.12);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (320, 'SN04', 'CT00686', '2026-03-19', '2026-04-25', 'NO', 8061.52, 12928.30);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (321, 'SN05', 'CT00295', '2026-01-23', '2026-02-01', 'NO', 13135.22, 13506.77);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (322, 'SN01', 'CT00351', '2024-10-29', '2024-12-13', 'SI', 0.00, 12803.87);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (323, 'SN01', 'CT00867', '2024-10-13', '2024-11-02', 'NO', 6406.47, 10452.41);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (324, 'SN02', 'CT00439', '2024-12-18', '2025-01-10', 'NO', 2218.94, 3431.42);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (325, 'SN05', 'CT00110', '2026-02-15', '2026-03-09', 'NO', 6734.53, 10552.54);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (326, 'SN01', 'CT00950', '2024-07-13', '2024-07-20', 'SI', 0.00, 1349.44);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (327, 'SN03', 'CT00572', '2025-09-05', '2025-10-20', 'NO', 14562.93, 14692.40);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (328, 'SN01', 'CT00988', '2025-08-05', '2025-08-13', 'NO', 7986.19, 10487.67);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (329, 'SN01', 'CT00979', '2025-02-06', '2025-03-05', 'NO', 8148.42, 12997.19);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (330, 'SN05', 'CT00362', '2025-09-09', '2025-09-26', 'SI', 0.00, 3233.61);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (331, 'SN03', 'CT00819', '2022-08-06', '2022-08-10', 'SI', 0.00, 12428.20);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (332, 'SN03', 'CT00585', '2026-01-16', '2026-02-20', 'NO', 1571.04, 2115.18);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (333, 'SN04', 'CT00887', '2022-08-14', '2022-08-18', 'NO', 2744.15, 4396.62);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (334, 'SN07', 'CT00625', '2023-04-05', '2023-05-04', 'SI', 0.00, 692.94);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (335, 'SN07', 'CT00595', '2025-07-03', '2025-08-08', 'NO', 3674.75, 3917.76);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (336, 'SN02', 'CT00505', '2023-03-27', '2023-04-18', 'NO', 1856.68, 2172.49);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (337, 'SN01', 'CT00195', '2023-07-23', '2023-08-09', 'NO', 7617.12, 9023.65);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (338, 'SN04', 'CT00226', '2026-05-12', '2026-05-17', 'NO', 13076.79, 13593.93);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (339, 'SN01', 'CT00215', '2023-09-20', '2023-09-30', 'NO', 991.08, 1538.62);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (340, 'SN05', 'CT00063', '2024-03-07', '2024-04-04', 'NO', 11581.40, 13031.74);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (341, 'SN02', 'CT00235', '2025-03-02', '2025-03-15', 'SI', 0.00, 5651.78);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (342, 'SN04', 'CT00840', '2025-05-11', '2025-06-08', 'SI', 0.00, 13870.83);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (343, 'SN04', 'CT00968', '2026-05-23', '2026-06-01', 'NO', 12057.58, 14483.23);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (344, 'SN04', 'CT00125', '2025-03-25', '2025-04-17', 'NO', 10796.76, 13631.85);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (345, 'SN01', 'CT00367', '2025-05-01', '2025-06-13', 'NO', 5450.26, 6276.15);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (346, 'SN02', 'CT00173', '2026-05-31', '2026-06-20', 'NO', 6600.78, 7791.61);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (347, 'SN07', 'CT00593', '2026-05-26', '2026-05-31', 'NO', 4255.00, 5064.00);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (348, 'SN02', 'CT00165', '2024-09-25', '2024-10-04', 'SI', 0.00, 7341.22);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (349, 'SN04', 'CT00096', '2025-07-07', '2025-07-16', 'NO', 4751.00, 6345.70);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (350, 'SN07', 'CT00545', '2024-04-04', '2024-04-21', 'NO', 7479.52, 7575.07);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (351, 'SN02', 'CT00906', '2026-06-19', '2026-07-07', 'NO', 5570.67, 7082.25);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (352, 'SN06', 'CT00276', '2026-06-05', '2026-06-15', 'NO', 8293.61, 9470.51);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (353, 'SN03', 'CT00859', '2024-01-20', '2024-03-05', 'NO', 1102.00, 1200.93);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (354, 'SN01', 'CT00530', '2024-02-01', '2024-02-27', 'NO', 5672.84, 7650.50);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (355, 'SN01', 'CT00763', '2026-06-12', '2026-06-21', 'NO', 5858.91, 8000.28);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (356, 'SN02', 'CT00106', '2022-05-25', '2022-06-24', 'NO', 10719.51, 11309.52);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (357, 'SN02', 'CT00099', '2025-10-20', '2025-11-19', 'NO', 6316.27, 9581.67);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (358, 'SN06', 'CT00965', '2023-04-09', '2023-05-14', 'NO', 10148.50, 10554.27);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (359, 'SN06', 'CT00760', '2026-01-04', '2026-01-21', 'SI', 0.00, 5394.95);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (360, 'SN04', 'CT00933', '2025-09-15', '2025-10-22', 'NO', 9896.02, 12872.44);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (361, 'SN04', 'CT00569', '2022-04-17', '2022-05-11', 'SI', 0.00, 8710.57);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (362, 'SN06', 'CT00449', '2024-11-03', '2024-12-12', 'NO', 10604.10, 12610.81);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (363, 'SN02', 'CT00820', '2025-03-08', '2025-04-16', 'NO', 5366.63, 7588.02);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (364, 'SN03', 'CT00932', '2026-03-15', '2026-04-07', 'NO', 5412.83, 7672.69);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (365, 'SN04', 'CT00267', '2025-04-13', '2025-05-22', 'NO', 407.38, 567.42);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (366, 'SN03', 'CT00823', '2026-06-12', '2026-06-16', 'SI', 0.00, 7326.75);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (367, 'SN02', 'CT00365', '2023-03-18', '2023-04-22', 'SI', 0.00, 4817.06);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (368, 'SN04', 'CT00111', '2025-09-22', '2025-11-01', 'NO', 7936.50, 8372.96);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (369, 'SN07', 'CT00528', '2024-11-03', '2024-11-30', 'NO', 3249.97, 3351.86);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (370, 'SN03', 'CT00307', '2022-11-16', '2022-12-20', 'NO', 2896.26, 3693.60);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (371, 'SN04', 'CT00311', '2024-04-29', '2024-05-31', 'NO', 954.63, 1571.53);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (372, 'SN05', 'CT00374', '2026-06-23', '2026-07-07', 'SI', 0.00, 6815.42);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (373, 'SN03', 'CT00997', '2024-05-27', '2024-06-29', 'NO', 13309.89, 14496.10);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (374, 'SN03', 'CT00591', '2023-06-21', '2023-08-04', 'NO', 11967.97, 14999.54);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (375, 'SN04', 'CT00799', '2023-04-28', '2023-05-27', 'NO', 2389.58, 2987.09);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (376, 'SN07', 'CT00540', '2023-09-21', '2023-09-30', 'SI', 0.00, 4775.28);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (377, 'SN03', 'CT00429', '2025-06-13', '2025-07-03', 'SI', 0.00, 12035.32);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (378, 'SN07', 'CT00155', '2024-06-18', '2024-07-04', 'NO', 8628.21, 9550.98);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (379, 'SN01', 'CT00684', '2022-12-19', '2022-12-22', 'NO', 590.25, 897.61);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (380, 'SN05', 'CT00351', '2024-10-07', '2024-10-14', 'NO', 4353.83, 4597.46);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (381, 'SN06', 'CT00866', '2025-07-09', '2025-08-02', 'NO', 6341.97, 10146.70);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (382, 'SN04', 'CT00444', '2024-12-06', '2024-12-28', 'NO', 4795.15, 7102.24);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (383, 'SN04', 'CT00228', '2026-04-07', '2026-05-15', 'NO', 6539.04, 7063.38);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (384, 'SN06', 'CT00912', '2025-08-31', '2025-10-01', 'NO', 9571.93, 14797.58);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (385, 'SN07', 'CT00103', '2026-03-01', '2026-03-12', 'NO', 12528.17, 13909.77);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (386, 'SN03', 'CT00821', '2024-10-19', '2024-11-27', 'NO', 6132.26, 8142.79);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (387, 'SN04', 'CT00125', '2025-03-04', '2025-03-17', 'NO', 2143.41, 3155.95);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (388, 'SN06', 'CT00687', '2025-06-16', '2025-06-27', 'NO', 2755.10, 4291.24);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (389, 'SN05', 'CT00602', '2022-05-04', '2022-06-13', 'NO', 9160.54, 10577.99);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (390, 'SN02', 'CT00374', '2025-10-30', '2025-11-19', 'NO', 6746.33, 7041.60);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (391, 'SN04', 'CT00250', '2025-10-08', '2025-11-05', 'SI', 0.00, 1456.27);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (392, 'SN03', 'CT00234', '2024-06-26', '2024-08-02', 'NO', 852.60, 1047.59);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (393, 'SN04', 'CT00300', '2026-04-15', '2026-05-14', 'SI', 0.00, 7875.08);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (394, 'SN02', 'CT00801', '2026-02-28', '2026-03-24', 'NO', 2533.90, 3322.05);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (395, 'SN02', 'CT00304', '2024-11-09', '2024-12-11', 'SI', 0.00, 2018.06);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (396, 'SN02', 'CT00947', '2025-06-15', '2025-07-14', 'NO', 3681.99, 4581.70);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (397, 'SN07', 'CT00099', '2026-04-25', '2026-06-03', 'NO', 6725.91, 9373.19);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (398, 'SN02', 'CT00797', '2024-04-23', '2024-05-16', 'NO', 6300.31, 8393.19);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (399, 'SN01', 'CT00024', '2026-06-06', '2026-07-17', 'NO', 9000.97, 10510.85);
INSERT INTO seguro_g30124802.registro_siniestro VALUES (400, 'SN02', 'CT00809', '2026-04-13', '2026-04-17', 'NO', 1121.34, 1706.54);


--
-- Data for Name: siniestro; Type: TABLE DATA; Schema: seguro_g30124802; Owner: postgres
--

INSERT INTO seguro_g30124802.siniestro VALUES ('SN01', 'Choque vehicular');
INSERT INTO seguro_g30124802.siniestro VALUES ('SN02', 'Robo total');
INSERT INTO seguro_g30124802.siniestro VALUES ('SN03', 'Incendio');
INSERT INTO seguro_g30124802.siniestro VALUES ('SN04', 'Danos por agua');
INSERT INTO seguro_g30124802.siniestro VALUES ('SN05', 'Accidente personal');
INSERT INTO seguro_g30124802.siniestro VALUES ('SN06', 'Robo parcial');
INSERT INTO seguro_g30124802.siniestro VALUES ('SN07', 'Fenomeno natural');


--
-- Data for Name: sucursal; Type: TABLE DATA; Schema: seguro_g30124802; Owner: postgres
--

INSERT INTO seguro_g30124802.sucursal VALUES ('S01', 'Sucursal Caracas', 'CAR');
INSERT INTO seguro_g30124802.sucursal VALUES ('S02', 'Sucursal Zulia', 'MAR');
INSERT INTO seguro_g30124802.sucursal VALUES ('S03', 'Sucursal Valencia', 'VAL');
INSERT INTO seguro_g30124802.sucursal VALUES ('S04', 'Sucursal Lara', 'BQT');
INSERT INTO seguro_g30124802.sucursal VALUES ('S05', 'Sucursal Guayana', 'GUA');
INSERT INTO seguro_g30124802.sucursal VALUES ('S06', 'Sucursal Aragua', 'MCY');
INSERT INTO seguro_g30124802.sucursal VALUES ('S07', 'Sucursal Andes', 'MER');
INSERT INTO seguro_g30124802.sucursal VALUES ('S08', 'Sucursal Bogota', 'BOG');


--
-- Data for Name: tipo_producto; Type: TABLE DATA; Schema: seguro_g30124802; Owner: postgres
--

INSERT INTO seguro_g30124802.tipo_producto VALUES ('TP01', 'Personales');
INSERT INTO seguro_g30124802.tipo_producto VALUES ('TP02', 'Danos');
INSERT INTO seguro_g30124802.tipo_producto VALUES ('TP03', 'Patrimoniales');
INSERT INTO seguro_g30124802.tipo_producto VALUES ('TP04', 'Prestacion de Servicios');


--
-- Name: registro_siniestro_id_registro_siniestro_seq; Type: SEQUENCE SET; Schema: seguro_g30124802; Owner: postgres
--

SELECT pg_catalog.setval('seguro_g30124802.registro_siniestro_id_registro_siniestro_seq', 400, true);


--
-- Name: ciudad ciudad_pkey; Type: CONSTRAINT; Schema: seguro_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_g30124802.ciudad
    ADD CONSTRAINT ciudad_pkey PRIMARY KEY (cod_ciudad);


--
-- Name: cliente cliente_pkey; Type: CONSTRAINT; Schema: seguro_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_g30124802.cliente
    ADD CONSTRAINT cliente_pkey PRIMARY KEY (cod_cliente);


--
-- Name: contrato contrato_pkey; Type: CONSTRAINT; Schema: seguro_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_g30124802.contrato
    ADD CONSTRAINT contrato_pkey PRIMARY KEY (nro_contrato);


--
-- Name: evaluacion_servicio evaluacion_servicio_pkey; Type: CONSTRAINT; Schema: seguro_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_g30124802.evaluacion_servicio
    ADD CONSTRAINT evaluacion_servicio_pkey PRIMARY KEY (cod_evaluacion_servicio);


--
-- Name: pais pais_pkey; Type: CONSTRAINT; Schema: seguro_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_g30124802.pais
    ADD CONSTRAINT pais_pkey PRIMARY KEY (cod_pais);


--
-- Name: producto producto_pkey; Type: CONSTRAINT; Schema: seguro_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_g30124802.producto
    ADD CONSTRAINT producto_pkey PRIMARY KEY (cod_producto);


--
-- Name: recomienda recomienda_pkey; Type: CONSTRAINT; Schema: seguro_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_g30124802.recomienda
    ADD CONSTRAINT recomienda_pkey PRIMARY KEY (cod_cliente, cod_producto);


--
-- Name: registro_contrato registro_contrato_pkey; Type: CONSTRAINT; Schema: seguro_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_g30124802.registro_contrato
    ADD CONSTRAINT registro_contrato_pkey PRIMARY KEY (nro_contrato);


--
-- Name: registro_siniestro registro_siniestro_pkey; Type: CONSTRAINT; Schema: seguro_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_g30124802.registro_siniestro
    ADD CONSTRAINT registro_siniestro_pkey PRIMARY KEY (id_registro_siniestro);


--
-- Name: siniestro siniestro_pkey; Type: CONSTRAINT; Schema: seguro_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_g30124802.siniestro
    ADD CONSTRAINT siniestro_pkey PRIMARY KEY (nro_siniestro);


--
-- Name: sucursal sucursal_pkey; Type: CONSTRAINT; Schema: seguro_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_g30124802.sucursal
    ADD CONSTRAINT sucursal_pkey PRIMARY KEY (cod_sucursal);


--
-- Name: tipo_producto tipo_producto_pkey; Type: CONSTRAINT; Schema: seguro_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_g30124802.tipo_producto
    ADD CONSTRAINT tipo_producto_pkey PRIMARY KEY (cod_tipo_producto);


--
-- Name: idx_recomienda_fecha; Type: INDEX; Schema: seguro_g30124802; Owner: postgres
--

CREATE INDEX idx_recomienda_fecha ON seguro_g30124802.recomienda USING btree (fecha_evaluacion);


--
-- Name: idx_reg_contrato_fecha; Type: INDEX; Schema: seguro_g30124802; Owner: postgres
--

CREATE INDEX idx_reg_contrato_fecha ON seguro_g30124802.registro_contrato USING btree (fecha_inicio);


--
-- Name: idx_reg_siniestro_fecha; Type: INDEX; Schema: seguro_g30124802; Owner: postgres
--

CREATE INDEX idx_reg_siniestro_fecha ON seguro_g30124802.registro_siniestro USING btree (fecha_siniestro);


--
-- Name: ciudad ciudad_cod_pais_fkey; Type: FK CONSTRAINT; Schema: seguro_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_g30124802.ciudad
    ADD CONSTRAINT ciudad_cod_pais_fkey FOREIGN KEY (cod_pais) REFERENCES seguro_g30124802.pais(cod_pais);


--
-- Name: cliente cliente_cod_sucursal_fkey; Type: FK CONSTRAINT; Schema: seguro_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_g30124802.cliente
    ADD CONSTRAINT cliente_cod_sucursal_fkey FOREIGN KEY (cod_sucursal) REFERENCES seguro_g30124802.sucursal(cod_sucursal);


--
-- Name: producto producto_cod_tipo_producto_fkey; Type: FK CONSTRAINT; Schema: seguro_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_g30124802.producto
    ADD CONSTRAINT producto_cod_tipo_producto_fkey FOREIGN KEY (cod_tipo_producto) REFERENCES seguro_g30124802.tipo_producto(cod_tipo_producto);


--
-- Name: recomienda recomienda_cod_cliente_fkey; Type: FK CONSTRAINT; Schema: seguro_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_g30124802.recomienda
    ADD CONSTRAINT recomienda_cod_cliente_fkey FOREIGN KEY (cod_cliente) REFERENCES seguro_g30124802.cliente(cod_cliente);


--
-- Name: recomienda recomienda_cod_evaluacion_servicio_fkey; Type: FK CONSTRAINT; Schema: seguro_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_g30124802.recomienda
    ADD CONSTRAINT recomienda_cod_evaluacion_servicio_fkey FOREIGN KEY (cod_evaluacion_servicio) REFERENCES seguro_g30124802.evaluacion_servicio(cod_evaluacion_servicio);


--
-- Name: recomienda recomienda_cod_producto_fkey; Type: FK CONSTRAINT; Schema: seguro_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_g30124802.recomienda
    ADD CONSTRAINT recomienda_cod_producto_fkey FOREIGN KEY (cod_producto) REFERENCES seguro_g30124802.producto(cod_producto);


--
-- Name: registro_contrato registro_contrato_cod_cliente_fkey; Type: FK CONSTRAINT; Schema: seguro_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_g30124802.registro_contrato
    ADD CONSTRAINT registro_contrato_cod_cliente_fkey FOREIGN KEY (cod_cliente) REFERENCES seguro_g30124802.cliente(cod_cliente);


--
-- Name: registro_contrato registro_contrato_cod_producto_fkey; Type: FK CONSTRAINT; Schema: seguro_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_g30124802.registro_contrato
    ADD CONSTRAINT registro_contrato_cod_producto_fkey FOREIGN KEY (cod_producto) REFERENCES seguro_g30124802.producto(cod_producto);


--
-- Name: registro_contrato registro_contrato_nro_contrato_fkey; Type: FK CONSTRAINT; Schema: seguro_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_g30124802.registro_contrato
    ADD CONSTRAINT registro_contrato_nro_contrato_fkey FOREIGN KEY (nro_contrato) REFERENCES seguro_g30124802.contrato(nro_contrato);


--
-- Name: registro_siniestro registro_siniestro_nro_contrato_fkey; Type: FK CONSTRAINT; Schema: seguro_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_g30124802.registro_siniestro
    ADD CONSTRAINT registro_siniestro_nro_contrato_fkey FOREIGN KEY (nro_contrato) REFERENCES seguro_g30124802.registro_contrato(nro_contrato);


--
-- Name: registro_siniestro registro_siniestro_nro_siniestro_fkey; Type: FK CONSTRAINT; Schema: seguro_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_g30124802.registro_siniestro
    ADD CONSTRAINT registro_siniestro_nro_siniestro_fkey FOREIGN KEY (nro_siniestro) REFERENCES seguro_g30124802.siniestro(nro_siniestro);


--
-- Name: sucursal sucursal_cod_ciudad_fkey; Type: FK CONSTRAINT; Schema: seguro_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_g30124802.sucursal
    ADD CONSTRAINT sucursal_cod_ciudad_fkey FOREIGN KEY (cod_ciudad) REFERENCES seguro_g30124802.ciudad(cod_ciudad);


--
-- PostgreSQL database dump complete
--

\unrestrict 1sLVQIveNUqxiDMBfiwfOdaYxfbv5ixe9YUquV8egt4SJhep6DcoS0ZKl0uL5uc

