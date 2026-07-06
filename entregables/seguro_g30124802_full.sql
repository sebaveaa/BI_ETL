--
-- PostgreSQL database dump
--

\restrict W2D0AS8i7tKO1Mcs4zL6uquVT2ef8zz0YxBJWleRLjtR4NGFjg9GPxs52bjyuk2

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

COPY seguro_g30124802.ciudad (cod_ciudad, nb_ciudad, cod_pais) FROM stdin;
CAR	Caracas	VE
MAR	Maracaibo	VE
VAL	Valencia	VE
BQT	Barquisimeto	VE
GUA	Ciudad Guayana	VE
MCY	Maracay	VE
MER	Merida	VE
BOG	Bogota	CO
\.


--
-- Data for Name: cliente; Type: TABLE DATA; Schema: seguro_g30124802; Owner: postgres
--

COPY seguro_g30124802.cliente (cod_cliente, nb_cliente, ci_rif, telefono, direccion, sexo, email, cod_sucursal) FROM stdin;
C001	Curro Tello-Albero	79315886	+34 927796266	Acceso Genoveva Peláez 90, Huelva, 37278	M	bernardinoreig@example.com	S02
C002	José Antonio Llamas Linares	78005426	+34 924346644	Callejón Horacio Casares 76 Piso 8 , Santa Cruz de Tenerife, 24313	M	alejandra32@example.org	S06
C003	Noemí de Torrents	21764511	+34 800464381	Cuesta Andrés Felipe Velasco 121 Piso 9 , Sevilla, 21516	F	hbarcena@example.net	S03
C004	Rafael de Alegria	23742536	+34944 103 201	Avenida Modesta Haro 1, Guadalajara, 24893	M	cbayo@example.com	S03
C005	Nélida de Camino	66518646	+34849 95 90 92	Paseo Jenny Díaz 138, Lugo, 23032	F	martiatilio@example.net	S03
C006	Lino Bermejo Moles	63978206	+34 985 428 672	Cañada Blanca Domínguez 5 Apt. 62 , Ceuta, 41184	M	sebastiandaniel@example.org	S07
C007	Nilda Soler Figuerola	55188293	+34 824 26 49 72	Calle Goyo Batlle 2, Alicante, 06166	F	ffonseca@example.com	S02
C008	Rosalva Acuña Valbuena	48983307	+34873794021	C. de Amaro Salmerón 37 Piso 8 , Ciudad, 16274	F	conradogras@example.com	S05
C009	Zaira Mariana Piquer Herrera	40136705	+34 887 59 84 68	Calle de Ciro Simó 965, Ciudad, 37322	F	malena89@example.net	S04
C010	Paola Sáez Valle	58112224	+34806286209	Glorieta Nazaret Pera 88 Apt. 69 , La Coruña, 42151	F	leopoldo00@example.net	S07
C011	Noemí Nereida Coloma Rueda	73956043	+34 971 64 25 19	Vial Juan Carlos Arrieta 62, Badajoz, 20674	F	cebrian71@example.org	S05
C012	Belén Guerrero Maldonado	87472574	+34841909374	Paseo de Marisol Carro 3 Piso 9 , Huelva, 06169	F	domingopalmer@example.com	S08
C013	Palmira de Cruz	93941945	+34820 80 69 80	C. Armando Boada 824, Ourense, 49551	F	eusebiamalo@example.org	S04
C014	Dulce Cáceres Higueras	84418127	+34924971454	Glorieta de Belén Vigil 73, Alicante, 23971	F	ealberto@example.net	S04
C015	Carmelo Monreal Elías	36751923	+34844 323 260	Pasaje Elisabet Arco 50 Apt. 18 , Melilla, 40300	M	casanovatiburcio@example.org	S05
C016	Silvia Sáenz Calleja	69575647	+34885275845	Ronda de Jose Francisco Juárez 86, Cáceres, 20653	F	evergara@example.org	S07
C017	Angélica Ayala Gonzalo	45196438	+34823 13 93 65	Avenida de Ignacia Campillo 72 Puerta 0 , Almería, 32549	F	pelayomaxi@example.org	S08
C018	Irma Carnero Rodrigo	69389988	+34 946990300	Urbanización de Gilberto Quirós 82, Badajoz, 02706	F	juanito86@example.org	S06
C019	Tecla Simó Chico	87937756	+34 882 99 99 22	Acceso Ana Cámara 22, Zamora, 09955	F	hortensia62@example.org	S04
C020	Pastor del Godoy	55747968	+34846 514 493	Vial Álvaro Naranjo 4 Apt. 44 , Las Palmas, 18255	M	teresaespinosa@example.org	S04
C021	Flavia Sanjuan Alberola	50890341	+34886 256 376	Urbanización Cándido Ferrero 49 Apt. 23 , La Rioja, 03928	F	juanitorosell@example.org	S02
C022	Ester Roman Diéguez	88000072	+34821 90 63 13	Alameda de Jordana Tovar 42, Las Palmas, 51962	F	parejaalma@example.com	S02
C023	Jorge del Soler	40577906	+34943076431	Avenida de Águeda Ballester 25 Apt. 42 , Burgos, 49823	M	dbautista@example.org	S05
C024	Luna Acosta	90190615	+34 871043163	Avenida Hernán Crespi 47 Piso 0 , Córdoba, 41124	F	porfirio69@example.com	S05
C025	Leoncio Vergara Garcés	24629941	+34 865 17 63 84	Camino de Araceli Novoa 71, Salamanca, 44744	M	ogimenez@example.com	S02
C026	Chema Noriega Barco	11301128	+34980 497 164	Cuesta de Martirio Bernad 53, Valencia, 20900	M	lupitavalentin@example.org	S05
C027	Fidel Pellicer-Costa	50149805	+34 815 29 52 13	Cuesta Fortunata Hernando 5 Apt. 18 , Girona, 23428	M	marcaller@example.net	S08
C028	Nando del Flor	98655846	+34988 54 16 96	Cañada Feliciano Rodrigo 86, Guadalajara, 22118	M	jcazorla@example.org	S03
C029	Urbano del Alsina	94808960	+34827 79 38 40	Ronda de Matilde Morillo 11, Valladolid, 42331	M	camila33@example.net	S01
C030	Pepita de Lledó	11061143	+34 966 61 31 77	Avenida de Sebastian Ocaña 42, Guipúzcoa, 30959	F	mateopineiro@example.net	S07
C031	Morena Real Cerro	10425353	+34 878493882	Rambla de Maximiliano Garmendia 857 Piso 3 , Pontevedra, 24294	F	joelaviles@example.net	S08
C032	Narciso Olmedo Peñas	73857972	+34915 55 57 02	Calle Jeremías Prats 28 Piso 0 , Castellón, 03086	M	bonillajose-antonio@example.com	S02
C033	Rosa María Haro Río	48958186	+34807 25 31 35	Paseo Edgardo Moya 25, Málaga, 06864	F	gibertamerica@example.net	S04
C034	Nacio Lumbreras Pagès	35183117	+34 880730029	Vial de Rico Blasco 757, Ciudad, 46444	M	rosa-maria42@example.org	S02
C035	Bernarda Granados Baró	80873930	+34 872 286 504	Vial de Cesar Pou 632 Puerta 4 , Sevilla, 08517	F	atrujillo@example.org	S02
C036	Cosme Vilar Garriga	96746614	+34980338155	Pasadizo de Hipólito Avilés 679 Piso 0 , Girona, 04917	M	jorge88@example.com	S04
C037	Faustino Gelabert Peralta	15624198	+34 824 143 099	Acceso Marcial Cabo 34 Piso 7 , Guadalajara, 27857	M	alegrialucila@example.com	S01
C038	Plácido Frutos Cuéllar	12144802	+34 739 49 96 63	Paseo Cruz Pelayo 88, La Rioja, 14691	M	maria-jose72@example.org	S01
C039	Aurelio Rico Pinilla	10495466	+34880482967	Avenida de Horacio Crespo 3, Córdoba, 46724	M	rosalia51@example.net	S03
C040	Ruperto del Campillo	31761953	+34879192539	Via de Josefina Galán 68 Puerta 9 , Guadalajara, 38748	M	hermenegildoroig@example.org	S04
C041	Rómulo Xavier Anaya Cerezo	59994126	+34876 401 364	Camino de Luciana Sebastián 87, Burgos, 05617	M	oriana34@example.org	S01
C042	Feliciana Áurea Isern Santamaria	66941658	+34 975 634 323	Ronda Angelino Pedraza 95, Burgos, 24510	F	lobojose-luis@example.net	S06
C043	Amanda Berenguer Fernandez	47977336	+34 856 870 179	Pasaje de Toño Sebastián 49 Puerta 1 , Barcelona, 09961	F	llorentelorenzo@example.net	S08
C044	Clemente Ocaña Huertas	25418754	+34 831 918 923	Rambla Graciela Tovar 418 Puerta 3 , Huelva, 22357	M	almarubio@example.net	S08
C045	Nerea Carmona-Piquer	31804815	+34927 93 06 17	Pasaje Asdrubal Fonseca 48 Puerta 4 , Vizcaya, 16383	F	dmorera@example.net	S08
C046	Ciro Ayuso Gomila	28316095	+34 902 789 442	Alameda de Natanael Herrero 21, Huelva, 43473	M	tudelaguiomar@example.com	S02
C047	Lupita Tamayo Villar	94714255	+34822 76 50 56	Pasaje Laura Calderon 44 Apt. 61 , Segovia, 44889	F	desideriovalcarcel@example.net	S03
C048	Emperatriz Tamara Sales Alemany	23256323	+34 882 25 92 01	Pasadizo Chuy Escrivá 5, Guipúzcoa, 49419	F	hermenegildoborrego@example.com	S01
C049	Eugenio Fabra Abellán	93903820	+34981 962 107	Ronda de Celestina Mur 717 Apt. 32 , Málaga, 50477	M	roldan82@example.com	S05
C050	Manolo Casanovas Roma	74746975	+34 987930985	Vial Ibán Murillo 89 Puerta 9 , Burgos, 29816	M	mariana75@example.com	S02
\.


--
-- Data for Name: contrato; Type: TABLE DATA; Schema: seguro_g30124802; Owner: postgres
--

COPY seguro_g30124802.contrato (nro_contrato, descrip_contrato) FROM stdin;
CT00001	Contrato de transporte de carga
CT00002	Contrato de equipos electronicos
CT00003	Contrato de automovil
CT00004	Contrato de automovil
CT00005	Contrato de equipos electronicos
CT00006	Contrato de accidentes personales
CT00007	Contrato de hogar
CT00008	Contrato de responsabilidad civil
CT00009	Contrato de vida
CT00010	Contrato de responsabilidad civil
CT00011	Contrato de mascotas
CT00012	Contrato de credito y caucion
CT00013	Contrato de salud
CT00014	Contrato de responsabilidad civil
CT00015	Contrato de salud
CT00016	Contrato de vida
CT00017	Contrato de fianzas
CT00018	Contrato de fianzas
CT00019	Contrato de fianzas
CT00020	Contrato de mascotas
CT00021	Contrato de automovil
CT00022	Contrato de robo
CT00023	Contrato de hogar
CT00024	Contrato de hogar
CT00025	Contrato de responsabilidad civil
CT00026	Contrato de accidentes personales
CT00027	Contrato de mascotas
CT00028	Contrato de viaje
CT00029	Contrato de viaje
CT00030	Contrato de viaje
CT00031	Contrato de viaje
CT00032	Contrato de transporte de carga
CT00033	Contrato de vida
CT00034	Contrato de asistencia educativa
CT00035	Contrato de hogar
CT00036	Contrato de incendios
CT00037	Contrato de equipos electronicos
CT00038	Contrato de incendios
CT00039	Contrato de automovil
CT00040	Contrato de asistencia educativa
CT00041	Contrato de salud
CT00042	Contrato de equipos electronicos
CT00043	Contrato de mascotas
CT00044	Contrato de incendios
CT00045	Contrato de hogar
CT00046	Contrato de credito y caucion
CT00047	Contrato de robo
CT00048	Contrato de vida
CT00049	Contrato de responsabilidad civil
CT00050	Contrato de asistencia educativa
CT00051	Contrato de transporte de carga
CT00052	Contrato de equipos electronicos
CT00053	Contrato de asistencia educativa
CT00054	Contrato de vida
CT00055	Contrato de hogar
CT00056	Contrato de incendios
CT00057	Contrato de fianzas
CT00058	Contrato de credito y caucion
CT00059	Contrato de asistencia educativa
CT00060	Contrato de accidentes personales
CT00061	Contrato de mascotas
CT00062	Contrato de responsabilidad civil
CT00063	Contrato de accidentes personales
CT00064	Contrato de incendios
CT00065	Contrato de equipos electronicos
CT00066	Contrato de vida
CT00067	Contrato de credito y caucion
CT00068	Contrato de responsabilidad civil
CT00069	Contrato de automovil
CT00070	Contrato de responsabilidad civil
CT00071	Contrato de salud
CT00072	Contrato de accidentes personales
CT00073	Contrato de credito y caucion
CT00074	Contrato de salud
CT00075	Contrato de equipos electronicos
CT00076	Contrato de robo
CT00077	Contrato de asistencia educativa
CT00078	Contrato de automovil
CT00079	Contrato de hogar
CT00080	Contrato de incendios
CT00081	Contrato de robo
CT00082	Contrato de credito y caucion
CT00083	Contrato de robo
CT00084	Contrato de mascotas
CT00085	Contrato de automovil
CT00086	Contrato de salud
CT00087	Contrato de credito y caucion
CT00088	Contrato de credito y caucion
CT00089	Contrato de vida
CT00090	Contrato de equipos electronicos
CT00091	Contrato de accidentes personales
CT00092	Contrato de equipos electronicos
CT00093	Contrato de vida
CT00094	Contrato de hogar
CT00095	Contrato de vida
CT00096	Contrato de vida
CT00097	Contrato de equipos electronicos
CT00098	Contrato de fianzas
CT00099	Contrato de transporte de carga
CT00100	Contrato de incendios
CT00101	Contrato de equipos electronicos
CT00102	Contrato de fianzas
CT00103	Contrato de incendios
CT00104	Contrato de salud
CT00105	Contrato de incendios
CT00106	Contrato de robo
CT00107	Contrato de vida
CT00108	Contrato de fianzas
CT00109	Contrato de credito y caucion
CT00110	Contrato de hogar
CT00111	Contrato de hogar
CT00112	Contrato de credito y caucion
CT00113	Contrato de fianzas
CT00114	Contrato de hogar
CT00115	Contrato de mascotas
CT00116	Contrato de equipos electronicos
CT00117	Contrato de vida
CT00118	Contrato de fianzas
CT00119	Contrato de accidentes personales
CT00120	Contrato de automovil
CT00121	Contrato de hogar
CT00122	Contrato de asistencia educativa
CT00123	Contrato de equipos electronicos
CT00124	Contrato de vida
CT00125	Contrato de accidentes personales
CT00126	Contrato de equipos electronicos
CT00127	Contrato de automovil
CT00128	Contrato de salud
CT00129	Contrato de vida
CT00130	Contrato de credito y caucion
CT00131	Contrato de responsabilidad civil
CT00132	Contrato de robo
CT00133	Contrato de viaje
CT00134	Contrato de credito y caucion
CT00135	Contrato de equipos electronicos
CT00136	Contrato de mascotas
CT00137	Contrato de transporte de carga
CT00138	Contrato de equipos electronicos
CT00139	Contrato de robo
CT00140	Contrato de credito y caucion
CT00141	Contrato de incendios
CT00142	Contrato de asistencia educativa
CT00143	Contrato de transporte de carga
CT00144	Contrato de equipos electronicos
CT00145	Contrato de mascotas
CT00146	Contrato de credito y caucion
CT00147	Contrato de fianzas
CT00148	Contrato de mascotas
CT00149	Contrato de mascotas
CT00150	Contrato de hogar
CT00151	Contrato de automovil
CT00152	Contrato de viaje
CT00153	Contrato de automovil
CT00154	Contrato de transporte de carga
CT00155	Contrato de fianzas
CT00156	Contrato de salud
CT00157	Contrato de incendios
CT00158	Contrato de hogar
CT00159	Contrato de asistencia educativa
CT00160	Contrato de salud
CT00161	Contrato de hogar
CT00162	Contrato de accidentes personales
CT00163	Contrato de accidentes personales
CT00164	Contrato de viaje
CT00165	Contrato de transporte de carga
CT00166	Contrato de robo
CT00167	Contrato de asistencia educativa
CT00168	Contrato de asistencia educativa
CT00169	Contrato de accidentes personales
CT00170	Contrato de salud
CT00171	Contrato de fianzas
CT00172	Contrato de accidentes personales
CT00173	Contrato de equipos electronicos
CT00174	Contrato de hogar
CT00175	Contrato de vida
CT00176	Contrato de credito y caucion
CT00177	Contrato de accidentes personales
CT00178	Contrato de credito y caucion
CT00179	Contrato de automovil
CT00180	Contrato de credito y caucion
CT00181	Contrato de transporte de carga
CT00182	Contrato de hogar
CT00183	Contrato de equipos electronicos
CT00184	Contrato de asistencia educativa
CT00185	Contrato de mascotas
CT00186	Contrato de hogar
CT00187	Contrato de fianzas
CT00188	Contrato de equipos electronicos
CT00189	Contrato de hogar
CT00190	Contrato de transporte de carga
CT00191	Contrato de salud
CT00192	Contrato de salud
CT00193	Contrato de viaje
CT00194	Contrato de accidentes personales
CT00195	Contrato de robo
CT00196	Contrato de asistencia educativa
CT00197	Contrato de robo
CT00198	Contrato de mascotas
CT00199	Contrato de asistencia educativa
CT00200	Contrato de hogar
CT00201	Contrato de robo
CT00202	Contrato de asistencia educativa
CT00203	Contrato de fianzas
CT00204	Contrato de incendios
CT00205	Contrato de accidentes personales
CT00206	Contrato de mascotas
CT00207	Contrato de fianzas
CT00208	Contrato de mascotas
CT00209	Contrato de equipos electronicos
CT00210	Contrato de asistencia educativa
CT00211	Contrato de mascotas
CT00212	Contrato de vida
CT00213	Contrato de viaje
CT00214	Contrato de credito y caucion
CT00215	Contrato de transporte de carga
CT00216	Contrato de responsabilidad civil
CT00217	Contrato de viaje
CT00218	Contrato de incendios
CT00219	Contrato de salud
CT00220	Contrato de automovil
CT00221	Contrato de transporte de carga
CT00222	Contrato de responsabilidad civil
CT00223	Contrato de robo
CT00224	Contrato de salud
CT00225	Contrato de viaje
CT00226	Contrato de credito y caucion
CT00227	Contrato de equipos electronicos
CT00228	Contrato de viaje
CT00229	Contrato de fianzas
CT00230	Contrato de accidentes personales
CT00231	Contrato de vida
CT00232	Contrato de transporte de carga
CT00233	Contrato de mascotas
CT00234	Contrato de fianzas
CT00235	Contrato de mascotas
CT00236	Contrato de hogar
CT00237	Contrato de incendios
CT00238	Contrato de viaje
CT00239	Contrato de fianzas
CT00240	Contrato de automovil
CT00241	Contrato de responsabilidad civil
CT00242	Contrato de hogar
CT00243	Contrato de incendios
CT00244	Contrato de transporte de carga
CT00245	Contrato de asistencia educativa
CT00246	Contrato de incendios
CT00247	Contrato de mascotas
CT00248	Contrato de transporte de carga
CT00249	Contrato de mascotas
CT00250	Contrato de mascotas
CT00251	Contrato de credito y caucion
CT00252	Contrato de viaje
CT00253	Contrato de transporte de carga
CT00254	Contrato de equipos electronicos
CT00255	Contrato de responsabilidad civil
CT00256	Contrato de transporte de carga
CT00257	Contrato de automovil
CT00258	Contrato de accidentes personales
CT00259	Contrato de viaje
CT00260	Contrato de fianzas
CT00261	Contrato de incendios
CT00262	Contrato de mascotas
CT00263	Contrato de salud
CT00264	Contrato de salud
CT00265	Contrato de transporte de carga
CT00266	Contrato de viaje
CT00267	Contrato de viaje
CT00268	Contrato de credito y caucion
CT00269	Contrato de viaje
CT00270	Contrato de vida
CT00271	Contrato de salud
CT00272	Contrato de equipos electronicos
CT00273	Contrato de hogar
CT00274	Contrato de robo
CT00275	Contrato de responsabilidad civil
CT00276	Contrato de equipos electronicos
CT00277	Contrato de viaje
CT00278	Contrato de fianzas
CT00279	Contrato de asistencia educativa
CT00280	Contrato de credito y caucion
CT00281	Contrato de transporte de carga
CT00282	Contrato de hogar
CT00283	Contrato de mascotas
CT00284	Contrato de robo
CT00285	Contrato de equipos electronicos
CT00286	Contrato de mascotas
CT00287	Contrato de fianzas
CT00288	Contrato de mascotas
CT00289	Contrato de salud
CT00290	Contrato de equipos electronicos
CT00291	Contrato de mascotas
CT00292	Contrato de salud
CT00293	Contrato de vida
CT00294	Contrato de viaje
CT00295	Contrato de salud
CT00296	Contrato de asistencia educativa
CT00297	Contrato de salud
CT00298	Contrato de responsabilidad civil
CT00299	Contrato de robo
CT00300	Contrato de accidentes personales
CT00301	Contrato de robo
CT00302	Contrato de accidentes personales
CT00303	Contrato de viaje
CT00304	Contrato de vida
CT00305	Contrato de robo
CT00306	Contrato de automovil
CT00307	Contrato de salud
CT00308	Contrato de mascotas
CT00309	Contrato de responsabilidad civil
CT00310	Contrato de vida
CT00311	Contrato de credito y caucion
CT00312	Contrato de asistencia educativa
CT00313	Contrato de robo
CT00314	Contrato de transporte de carga
CT00315	Contrato de credito y caucion
CT00316	Contrato de asistencia educativa
CT00317	Contrato de automovil
CT00318	Contrato de viaje
CT00319	Contrato de accidentes personales
CT00320	Contrato de salud
CT00321	Contrato de asistencia educativa
CT00322	Contrato de incendios
CT00323	Contrato de automovil
CT00324	Contrato de fianzas
CT00325	Contrato de viaje
CT00326	Contrato de asistencia educativa
CT00327	Contrato de responsabilidad civil
CT00328	Contrato de vida
CT00329	Contrato de transporte de carga
CT00330	Contrato de mascotas
CT00331	Contrato de equipos electronicos
CT00332	Contrato de robo
CT00333	Contrato de vida
CT00334	Contrato de asistencia educativa
CT00335	Contrato de vida
CT00336	Contrato de vida
CT00337	Contrato de fianzas
CT00338	Contrato de salud
CT00339	Contrato de asistencia educativa
CT00340	Contrato de vida
CT00341	Contrato de viaje
CT00342	Contrato de fianzas
CT00343	Contrato de robo
CT00344	Contrato de mascotas
CT00345	Contrato de vida
CT00346	Contrato de asistencia educativa
CT00347	Contrato de incendios
CT00348	Contrato de accidentes personales
CT00349	Contrato de hogar
CT00350	Contrato de credito y caucion
CT00351	Contrato de responsabilidad civil
CT00352	Contrato de mascotas
CT00353	Contrato de equipos electronicos
CT00354	Contrato de accidentes personales
CT00355	Contrato de asistencia educativa
CT00356	Contrato de incendios
CT00357	Contrato de fianzas
CT00358	Contrato de fianzas
CT00359	Contrato de accidentes personales
CT00360	Contrato de hogar
CT00361	Contrato de automovil
CT00362	Contrato de automovil
CT00363	Contrato de automovil
CT00364	Contrato de vida
CT00365	Contrato de credito y caucion
CT00366	Contrato de accidentes personales
CT00367	Contrato de salud
CT00368	Contrato de transporte de carga
CT00369	Contrato de automovil
CT00370	Contrato de incendios
CT00371	Contrato de accidentes personales
CT00372	Contrato de vida
CT00373	Contrato de asistencia educativa
CT00374	Contrato de asistencia educativa
CT00375	Contrato de mascotas
CT00376	Contrato de fianzas
CT00377	Contrato de hogar
CT00378	Contrato de viaje
CT00379	Contrato de automovil
CT00380	Contrato de hogar
CT00381	Contrato de credito y caucion
CT00382	Contrato de credito y caucion
CT00383	Contrato de automovil
CT00384	Contrato de incendios
CT00385	Contrato de credito y caucion
CT00386	Contrato de viaje
CT00387	Contrato de transporte de carga
CT00388	Contrato de salud
CT00389	Contrato de credito y caucion
CT00390	Contrato de salud
CT00391	Contrato de responsabilidad civil
CT00392	Contrato de accidentes personales
CT00393	Contrato de credito y caucion
CT00394	Contrato de vida
CT00395	Contrato de viaje
CT00396	Contrato de asistencia educativa
CT00397	Contrato de vida
CT00398	Contrato de automovil
CT00399	Contrato de asistencia educativa
CT00400	Contrato de fianzas
\.


--
-- Data for Name: evaluacion_servicio; Type: TABLE DATA; Schema: seguro_g30124802; Owner: postgres
--

COPY seguro_g30124802.evaluacion_servicio (cod_evaluacion_servicio, nb_descripcion) FROM stdin;
1	Malo
2	Regular
3	Bueno
4	Muy Bueno
5	Excelente
\.


--
-- Data for Name: pais; Type: TABLE DATA; Schema: seguro_g30124802; Owner: postgres
--

COPY seguro_g30124802.pais (cod_pais, nb_pais) FROM stdin;
VE	Venezuela
CO	Colombia
\.


--
-- Data for Name: producto; Type: TABLE DATA; Schema: seguro_g30124802; Owner: postgres
--

COPY seguro_g30124802.producto (cod_producto, nb_producto, descripcion, cod_tipo_producto, calificacion) FROM stdin;
P01	Automovil	Poliza de seguro de automovil	TP02	5
P02	Salud	Poliza de seguro de salud	TP01	3
P03	Vida	Poliza de seguro de vida	TP01	4
P04	Hogar	Poliza de seguro de hogar	TP03	3
P05	Incendios	Poliza de seguro de incendios	TP03	5
P06	Credito y Caucion	Poliza de seguro de credito y caucion	TP03	5
P07	Robo	Poliza de seguro de robo	TP02	5
P08	Accidentes Personales	Poliza de seguro de accidentes personales	TP01	4
P09	Viaje	Poliza de seguro de viaje	TP01	4
P10	Responsabilidad Civil	Poliza de seguro de responsabilidad civil	TP02	5
P11	Equipos Electronicos	Poliza de seguro de equipos electronicos	TP03	5
P12	Transporte de Carga	Poliza de seguro de transporte de carga	TP02	4
P13	Fianzas	Poliza de seguro de fianzas	TP04	3
P14	Mascotas	Poliza de seguro de mascotas	TP01	4
P15	Asistencia Educativa	Poliza de seguro de asistencia educativa	TP04	4
\.


--
-- Data for Name: recomienda; Type: TABLE DATA; Schema: seguro_g30124802; Owner: postgres
--

COPY seguro_g30124802.recomienda (cod_cliente, cod_producto, cod_evaluacion_servicio, recomienda_amigo, fecha_evaluacion) FROM stdin;
C036	P12	4	SI	2024-01-01
C034	P11	2	NO	2024-06-22
C026	P08	3	SI	2025-04-27
C023	P04	5	SI	2024-08-31
C020	P03	3	SI	2025-06-19
C011	P10	4	SI	2024-12-13
C042	P13	5	SI	2024-02-26
C001	P13	3	SI	2025-10-20
C014	P13	4	SI	2025-10-28
C025	P01	4	SI	2025-07-12
C009	P07	2	NO	2025-10-31
C007	P04	5	SI	2024-12-19
C025	P04	3	SI	2024-04-07
C021	P10	4	SI	2026-02-08
C030	P14	3	SI	2026-05-11
C022	P09	5	SI	2025-10-31
C048	P09	3	SI	2026-05-25
C031	P09	3	SI	2024-04-12
C048	P12	3	SI	2024-05-06
C040	P03	5	SI	2024-01-29
C045	P11	5	SI	2024-12-12
C049	P11	5	SI	2026-03-01
C015	P05	2	NO	2026-04-08
C044	P06	3	SI	2025-06-24
C012	P07	4	SI	2026-06-11
C006	P03	4	SI	2023-09-20
C016	P15	4	SI	2025-04-03
C046	P05	5	SI	2023-12-16
C011	P13	4	SI	2024-06-01
C040	P06	1	NO	2026-06-03
C010	P08	4	SI	2024-02-28
C033	P14	2	NO	2024-05-01
C047	P10	5	SI	2025-08-08
C050	P05	5	SI	2024-08-17
C012	P11	5	SI	2025-07-09
C015	P03	3	SI	2024-05-17
C029	P10	3	SI	2026-02-22
C031	P01	4	SI	2024-06-16
C034	P10	3	SI	2026-03-21
C040	P08	5	SI	2023-08-21
C043	P11	3	SI	2025-05-22
C050	P07	3	SI	2025-10-20
C005	P01	1	NO	2024-04-26
C038	P04	4	SI	2025-03-05
C007	P06	5	SI	2024-10-17
C050	P06	5	SI	2024-04-11
C031	P03	5	SI	2023-08-04
C044	P08	3	SI	2023-10-17
C044	P03	3	SI	2025-01-01
C022	P12	3	SI	2024-10-21
C043	P05	4	SI	2023-12-01
C012	P02	5	SI	2023-05-14
C022	P07	4	SI	2024-03-22
C029	P13	4	SI	2026-01-06
C013	P06	5	SI	2026-04-02
C017	P06	4	SI	2026-05-14
C041	P14	2	NO	2025-12-07
C028	P13	3	SI	2023-01-12
C026	P01	4	SI	2025-07-02
C048	P04	5	SI	2023-08-20
C020	P15	4	SI	2025-05-25
C004	P11	4	SI	2025-08-02
C047	P03	4	SI	2026-05-18
C014	P02	1	NO	2025-04-01
C011	P06	4	SI	2025-09-11
C003	P10	4	SI	2024-09-22
C012	P06	5	SI	2023-06-22
C033	P11	5	SI	2024-07-29
C026	P11	4	SI	2024-08-13
C041	P07	4	SI	2023-09-24
C032	P05	4	SI	2026-04-11
C007	P15	4	SI	2025-06-15
C013	P11	4	SI	2024-02-04
C033	P06	4	SI	2025-02-17
C016	P01	4	SI	2024-10-16
C005	P09	3	SI	2024-03-04
C035	P13	4	SI	2024-12-17
C030	P04	2	NO	2024-10-24
C040	P04	4	SI	2025-11-16
C011	P08	5	SI	2025-05-13
C029	P12	4	SI	2024-02-03
C022	P02	4	SI	2025-04-20
C022	P08	1	NO	2025-10-25
C006	P11	1	NO	2025-04-16
C042	P11	5	SI	2024-07-23
C015	P15	4	SI	2025-03-20
C044	P14	3	SI	2023-06-19
C005	P04	2	NO	2023-03-16
C007	P12	5	SI	2026-01-23
C041	P02	1	NO	2024-04-09
C042	P09	3	SI	2024-08-11
C040	P07	3	SI	2024-05-28
C025	P15	3	SI	2023-06-23
C048	P07	4	SI	2023-06-06
C017	P14	4	SI	2025-07-24
C045	P04	5	SI	2023-05-29
C035	P07	4	SI	2025-01-30
C026	P13	5	SI	2026-06-10
C047	P05	4	SI	2024-05-23
C036	P14	3	SI	2023-06-26
C031	P14	4	SI	2026-05-09
C046	P03	1	NO	2024-08-13
C016	P09	4	SI	2023-09-16
C025	P10	2	NO	2025-08-25
C045	P09	3	SI	2023-07-27
C014	P05	5	SI	2023-11-19
C042	P02	2	NO	2024-11-10
C025	P07	5	SI	2024-05-10
C031	P06	4	SI	2025-03-13
C030	P11	3	SI	2023-09-29
C036	P09	3	SI	2025-05-07
C014	P03	3	SI	2023-08-05
C020	P14	3	SI	2025-07-05
C011	P14	1	NO	2024-05-18
C023	P09	2	NO	2025-01-17
C037	P13	5	SI	2024-09-23
C002	P10	3	SI	2023-10-12
C047	P04	1	NO	2024-07-29
C025	P05	3	SI	2024-09-08
C049	P12	4	SI	2025-08-26
C043	P14	5	SI	2023-12-25
C023	P12	4	SI	2023-06-25
C048	P08	5	SI	2025-06-17
C004	P05	5	SI	2024-08-10
C039	P02	4	SI	2025-11-21
C025	P02	4	SI	2025-06-29
C016	P07	4	SI	2024-11-04
C022	P06	3	SI	2024-06-01
C033	P12	4	SI	2025-05-10
C037	P14	5	SI	2025-09-20
C029	P07	5	SI	2024-11-30
C007	P13	3	SI	2024-12-05
C050	P02	1	NO	2025-03-20
C008	P11	5	SI	2025-10-15
C038	P03	4	SI	2023-05-13
C034	P02	4	SI	2024-01-21
C013	P02	4	SI	2024-12-30
C013	P10	3	SI	2023-01-21
C023	P07	2	NO	2026-02-27
C007	P08	3	SI	2025-05-11
C008	P07	4	SI	2025-09-21
C014	P14	2	NO	2024-11-20
C030	P03	5	SI	2025-06-21
C046	P06	5	SI	2023-07-27
C031	P15	5	SI	2025-09-27
C016	P13	5	SI	2023-04-29
C047	P09	4	SI	2024-05-12
C040	P12	4	SI	2023-07-18
C050	P14	4	SI	2024-07-18
C041	P11	3	SI	2026-05-20
C002	P03	4	SI	2024-07-30
C026	P03	1	NO	2024-11-18
C030	P02	4	SI	2025-03-12
C038	P15	5	SI	2023-05-02
C038	P09	3	SI	2026-04-29
C038	P13	2	NO	2023-11-22
C027	P07	4	SI	2025-08-28
C022	P14	5	SI	2023-09-07
C036	P03	4	SI	2024-01-05
C022	P15	5	SI	2023-10-20
C028	P08	3	SI	2025-10-24
C004	P14	3	SI	2024-04-27
C004	P08	4	SI	2024-10-30
C044	P05	4	SI	2024-12-10
C005	P13	4	SI	2024-09-09
C016	P08	5	SI	2023-07-03
C017	P01	4	SI	2023-04-04
C032	P06	5	SI	2026-01-10
C018	P02	4	SI	2023-10-26
C019	P05	1	NO	2024-11-08
C029	P15	3	SI	2023-05-20
C003	P14	3	SI	2025-12-13
C049	P13	2	NO	2024-10-12
C046	P04	3	SI	2025-06-14
C038	P01	5	SI	2025-12-14
C026	P06	5	SI	2024-12-22
C042	P12	4	SI	2024-08-08
C044	P02	5	SI	2024-05-27
C001	P06	5	SI	2024-06-28
C024	P09	2	NO	2025-04-18
C021	P15	1	NO	2025-05-29
C004	P03	4	SI	2023-04-02
C044	P13	2	NO	2024-06-16
\.


--
-- Data for Name: registro_contrato; Type: TABLE DATA; Schema: seguro_g30124802; Owner: postgres
--

COPY seguro_g30124802.registro_contrato (nro_contrato, cod_producto, cod_cliente, fecha_inicio, fecha_fin, monto, estado_contrato) FROM stdin;
CT00001	P12	C036	2022-12-24	2023-12-24	1365.02	Vencido
CT00002	P11	C034	2022-01-08	2023-01-08	425.29	Vencido
CT00003	P01	C022	2025-12-09	2026-12-09	882.76	Activo
CT00004	P01	C043	2025-02-21	2026-02-21	732.94	Vencido
CT00005	P11	C034	2023-06-04	2024-06-03	281.49	Vencido
CT00006	P08	C026	2022-10-04	2023-10-04	362.94	Suspendido
CT00007	P04	C023	2023-08-14	2024-08-13	614.21	Suspendido
CT00008	P10	C035	2025-01-27	2026-01-27	514.89	Vencido
CT00009	P03	C020	2024-06-11	2025-06-11	543.56	Vencido
CT00010	P10	C001	2026-05-29	2027-05-29	830.33	Activo
CT00011	P14	C044	2025-10-19	2026-10-19	209.83	Activo
CT00012	P06	C011	2025-10-28	2026-10-28	1114.42	Activo
CT00013	P02	C022	2022-10-21	2023-10-21	1324.36	Vencido
CT00014	P10	C011	2023-12-13	2024-12-12	663.89	Vencido
CT00015	P02	C013	2025-11-05	2026-11-05	1034.22	Activo
CT00016	P03	C039	2022-03-29	2023-03-29	923.23	Suspendido
CT00017	P13	C042	2023-02-15	2024-02-15	697.79	Vencido
CT00018	P13	C001	2024-10-11	2025-10-11	825.89	Vencido
CT00019	P13	C014	2024-10-08	2025-10-08	1015.14	Vencido
CT00020	P14	C011	2022-08-04	2023-08-04	203.40	Vencido
CT00021	P01	C025	2024-07-02	2025-07-02	949.00	Vencido
CT00022	P07	C009	2024-10-25	2025-10-25	435.20	Vencido
CT00023	P04	C007	2024-03-17	2025-03-17	726.20	Suspendido
CT00024	P04	C025	2023-04-05	2024-04-04	513.42	Vencido
CT00025	P10	C021	2025-01-27	2026-01-27	557.10	Vencido
CT00026	P08	C015	2025-05-06	2026-05-06	296.19	Vencido
CT00027	P14	C030	2025-05-11	2026-05-11	248.99	Vencido
CT00028	P09	C022	2024-10-16	2025-10-16	384.81	Vencido
CT00029	P09	C048	2025-05-17	2026-05-17	325.50	Vencido
CT00030	P09	C031	2024-01-05	2025-01-04	371.07	Suspendido
CT00031	P09	C010	2025-08-08	2026-08-08	353.89	Activo
CT00032	P12	C048	2022-10-14	2023-10-14	900.29	Vencido
CT00033	P03	C040	2023-01-21	2024-01-21	863.18	Vencido
CT00034	P15	C035	2026-06-09	2027-06-09	326.23	Activo
CT00035	P04	C031	2024-03-23	2025-03-23	657.38	Vencido
CT00036	P05	C041	2023-07-23	2024-07-22	585.84	Vencido
CT00037	P11	C045	2022-10-30	2023-10-30	344.78	Vencido
CT00038	P05	C028	2022-10-20	2023-10-20	735.58	Vencido
CT00039	P01	C043	2022-04-17	2023-04-17	1223.96	Vencido
CT00040	P15	C003	2023-09-18	2024-09-17	315.64	Vencido
CT00041	P02	C026	2023-09-07	2024-09-06	1608.17	Vencido
CT00042	P11	C049	2024-10-08	2025-10-08	259.77	Vencido
CT00043	P14	C009	2025-12-21	2026-12-21	237.73	Activo
CT00044	P05	C015	2025-03-28	2026-03-28	1041.14	Vencido
CT00045	P04	C038	2024-08-11	2025-08-11	523.36	Suspendido
CT00046	P06	C044	2024-06-18	2025-06-18	1185.15	Vencido
CT00047	P07	C012	2025-03-23	2026-03-23	611.91	Vencido
CT00048	P03	C006	2022-09-07	2023-09-07	652.21	Vencido
CT00049	P10	C012	2022-11-20	2023-11-20	715.18	Vencido
CT00050	P15	C050	2025-12-01	2026-12-01	177.85	Activo
CT00051	P12	C048	2024-04-02	2025-04-02	1601.87	Vencido
CT00052	P11	C049	2025-02-16	2026-02-16	252.32	Vencido
CT00053	P15	C016	2024-03-22	2025-03-22	183.66	Vencido
CT00054	P03	C037	2023-09-08	2024-09-07	691.80	Suspendido
CT00055	P04	C048	2025-07-11	2026-07-11	649.47	Activo
CT00056	P05	C046	2022-12-05	2023-12-05	728.38	Suspendido
CT00057	P13	C011	2023-05-18	2024-05-17	1180.54	Suspendido
CT00058	P06	C040	2025-05-22	2026-05-22	1494.77	Suspendido
CT00059	P15	C041	2023-09-12	2024-09-11	237.52	Vencido
CT00060	P08	C010	2023-02-12	2024-02-12	427.87	Suspendido
CT00061	P14	C033	2023-04-27	2024-04-26	256.03	Vencido
CT00062	P10	C047	2024-07-25	2025-07-25	454.88	Vencido
CT00063	P08	C001	2026-01-17	2027-01-17	503.89	Activo
CT00064	P05	C050	2022-11-11	2023-11-11	1073.29	Vencido
CT00065	P11	C012	2023-02-13	2024-02-13	381.96	Vencido
CT00066	P03	C015	2023-05-13	2024-05-12	541.04	Vencido
CT00067	P06	C037	2024-08-23	2025-08-23	899.97	Suspendido
CT00068	P10	C029	2025-02-17	2026-02-17	776.49	Vencido
CT00069	P01	C031	2023-06-05	2024-06-04	813.23	Vencido
CT00070	P10	C034	2025-03-11	2026-03-11	476.60	Suspendido
CT00071	P02	C028	2026-05-14	2027-05-14	1045.33	Activo
CT00072	P08	C040	2022-08-01	2023-08-01	404.28	Vencido
CT00073	P06	C032	2024-12-02	2025-12-02	1517.84	Vencido
CT00074	P02	C046	2026-04-06	2027-04-06	1142.88	Activo
CT00075	P11	C043	2024-05-06	2025-05-06	298.59	Vencido
CT00076	P07	C050	2024-10-10	2025-10-10	590.14	Vencido
CT00077	P15	C031	2025-01-19	2026-01-19	265.71	Vencido
CT00078	P01	C005	2023-04-09	2024-04-08	858.32	Vencido
CT00079	P04	C038	2024-03-04	2025-03-04	532.73	Vencido
CT00080	P05	C022	2022-07-04	2023-07-04	937.10	Vencido
CT00081	P07	C012	2025-05-24	2026-05-24	325.84	Vencido
CT00082	P06	C007	2023-10-08	2024-10-07	853.98	Vencido
CT00083	P07	C047	2024-06-25	2025-06-25	449.69	Vencido
CT00084	P14	C043	2026-06-21	2027-06-21	148.99	Activo
CT00085	P01	C049	2025-12-27	2026-12-27	1200.39	Activo
CT00086	P02	C019	2025-11-15	2026-11-15	1734.30	Activo
CT00087	P06	C050	2023-03-29	2024-03-28	901.26	Vencido
CT00088	P06	C026	2025-10-05	2026-10-05	885.15	Activo
CT00089	P03	C031	2022-08-02	2023-08-02	492.50	Vencido
CT00090	P11	C045	2024-03-05	2025-03-05	451.54	Vencido
CT00091	P08	C044	2022-10-16	2023-10-16	442.59	Vencido
CT00092	P11	C039	2026-04-21	2027-04-21	470.96	Activo
CT00093	P03	C037	2026-05-20	2027-05-20	543.16	Activo
CT00094	P04	C034	2026-03-12	2027-03-12	624.80	Activo
CT00095	P03	C044	2023-12-23	2024-12-22	717.19	Vencido
CT00096	P03	C043	2022-05-28	2023-05-28	485.00	Vencido
CT00097	P11	C020	2025-08-20	2026-08-20	342.59	Activo
CT00098	P13	C003	2024-09-23	2025-09-23	1243.92	Vencido
CT00099	P12	C022	2022-11-16	2023-11-16	1171.53	Vencido
CT00100	P05	C043	2025-05-28	2026-05-28	690.95	Vencido
CT00101	P11	C019	2026-04-28	2027-04-28	271.72	Activo
CT00102	P13	C030	2023-11-18	2024-11-17	672.84	Vencido
CT00103	P05	C050	2023-08-11	2024-08-10	832.15	Vencido
CT00104	P02	C012	2022-10-06	2023-10-06	1859.64	Vencido
CT00105	P05	C001	2023-07-26	2024-07-25	1045.62	Vencido
CT00106	P07	C022	2023-03-19	2024-03-18	469.90	Suspendido
CT00107	P03	C050	2025-09-09	2026-09-09	821.16	Activo
CT00108	P13	C029	2025-01-02	2026-01-02	1003.97	Vencido
CT00109	P06	C013	2025-04-01	2026-04-01	1239.97	Vencido
CT00110	P04	C012	2025-12-10	2026-12-10	501.80	Activo
CT00111	P04	C003	2023-07-01	2024-06-30	744.38	Vencido
CT00112	P06	C017	2024-05-26	2025-05-26	887.67	Vencido
CT00113	P13	C037	2022-01-10	2023-01-10	1176.01	Suspendido
CT00114	P04	C026	2022-05-17	2023-05-17	793.57	Suspendido
CT00115	P14	C041	2023-10-31	2024-10-30	162.99	Vencido
CT00116	P11	C032	2026-06-04	2027-06-04	415.74	Activo
CT00117	P03	C015	2023-03-25	2024-03-24	915.44	Vencido
CT00118	P13	C028	2022-01-12	2023-01-12	1230.28	Suspendido
CT00119	P08	C031	2024-09-12	2025-09-12	413.86	Vencido
CT00120	P01	C026	2024-06-26	2025-06-26	936.29	Suspendido
CT00121	P04	C048	2022-08-14	2023-08-14	732.26	Vencido
CT00122	P15	C020	2024-05-25	2025-05-25	338.69	Vencido
CT00123	P11	C004	2024-07-22	2025-07-22	326.03	Vencido
CT00124	P03	C047	2025-05-18	2026-05-18	871.95	Vencido
CT00125	P08	C040	2026-03-30	2027-03-30	298.81	Activo
CT00126	P11	C003	2026-03-13	2027-03-13	466.95	Activo
CT00127	P01	C035	2025-05-08	2026-05-08	1143.73	Vencido
CT00128	P02	C014	2024-03-21	2025-03-21	1167.47	Vencido
CT00129	P03	C019	2025-10-18	2026-10-18	511.53	Activo
CT00130	P06	C011	2024-09-10	2025-09-10	904.22	Suspendido
CT00131	P10	C003	2023-09-13	2024-09-12	554.82	Vencido
CT00132	P07	C024	2025-04-24	2026-04-24	633.79	Suspendido
CT00133	P09	C004	2024-11-09	2025-11-09	396.59	Vencido
CT00134	P06	C012	2022-06-16	2023-06-16	1117.91	Vencido
CT00135	P11	C033	2023-07-26	2024-07-25	331.24	Vencido
CT00136	P14	C033	2026-05-29	2027-05-29	193.39	Activo
CT00137	P12	C016	2025-12-10	2026-12-10	957.99	Activo
CT00138	P11	C026	2023-08-03	2024-08-02	388.82	Vencido
CT00139	P07	C041	2022-09-14	2023-09-14	375.04	Vencido
CT00140	P06	C040	2025-12-24	2026-12-24	804.08	Activo
CT00141	P05	C032	2025-03-28	2026-03-28	1042.02	Suspendido
CT00142	P15	C007	2024-06-03	2025-06-03	222.96	Suspendido
CT00143	P12	C032	2022-05-13	2023-05-13	1290.17	Vencido
CT00144	P11	C013	2023-01-28	2024-01-28	376.38	Vencido
CT00145	P14	C020	2023-03-01	2024-02-29	249.45	Suspendido
CT00146	P06	C033	2024-01-29	2025-01-28	1452.31	Vencido
CT00147	P13	C004	2025-09-19	2026-09-19	875.82	Activo
CT00148	P14	C037	2025-08-13	2026-08-13	189.32	Activo
CT00149	P14	C005	2023-05-05	2024-05-04	203.97	Vencido
CT00150	P04	C050	2026-03-02	2027-03-02	589.62	Activo
CT00151	P01	C016	2023-09-27	2024-09-26	1199.51	Suspendido
CT00152	P09	C005	2023-09-26	2024-09-25	258.76	Suspendido
CT00153	P01	C020	2025-07-04	2026-07-04	1150.71	Vencido
CT00154	P12	C043	2024-06-28	2025-06-28	1635.29	Vencido
CT00155	P13	C035	2023-11-29	2024-11-28	806.36	Vencido
CT00156	P02	C026	2026-05-13	2027-05-13	1839.29	Activo
CT00157	P05	C009	2022-11-23	2023-11-23	797.39	Vencido
CT00158	P04	C030	2023-10-09	2024-10-08	528.90	Vencido
CT00159	P15	C010	2022-10-31	2023-10-31	263.61	Vencido
CT00160	P02	C041	2026-03-08	2027-03-08	1417.75	Activo
CT00161	P04	C040	2024-11-09	2025-11-09	511.64	Vencido
CT00162	P08	C011	2024-05-10	2025-05-10	497.06	Vencido
CT00163	P08	C001	2026-04-05	2027-04-05	456.59	Activo
CT00164	P09	C017	2023-02-17	2024-02-17	346.32	Vencido
CT00165	P12	C029	2023-01-29	2024-01-29	1392.92	Vencido
CT00166	P07	C001	2025-12-17	2026-12-17	443.25	Activo
CT00167	P15	C008	2025-09-25	2026-09-25	210.77	Activo
CT00168	P15	C042	2026-04-15	2027-04-15	316.27	Activo
CT00169	P08	C029	2026-06-08	2027-06-08	392.36	Activo
CT00170	P02	C022	2024-04-17	2025-04-17	1290.87	Vencido
CT00171	P13	C010	2026-06-24	2027-06-24	767.63	Activo
CT00172	P08	C022	2023-02-13	2024-02-13	367.26	Vencido
CT00173	P11	C006	2024-04-16	2025-04-16	272.88	Suspendido
CT00174	P04	C046	2023-06-23	2024-06-22	634.95	Vencido
CT00175	P03	C046	2022-03-23	2023-03-23	646.39	Suspendido
CT00176	P06	C012	2023-03-16	2024-03-15	1430.49	Vencido
CT00177	P08	C022	2024-10-19	2025-10-19	386.25	Vencido
CT00178	P06	C039	2026-01-06	2027-01-06	1225.29	Activo
CT00179	P01	C016	2026-01-16	2027-01-16	1309.07	Activo
CT00180	P06	C043	2024-02-11	2025-02-10	1121.59	Vencido
CT00181	P12	C022	2023-10-19	2024-10-18	1204.68	Vencido
CT00182	P04	C009	2026-01-06	2027-01-06	769.65	Activo
CT00183	P11	C042	2025-01-28	2026-01-28	409.09	Vencido
CT00184	P15	C015	2024-03-20	2025-03-20	322.96	Suspendido
CT00185	P14	C044	2022-06-17	2023-06-17	255.31	Vencido
CT00186	P04	C005	2022-03-07	2023-03-07	419.44	Vencido
CT00187	P13	C009	2023-05-05	2024-05-04	920.13	Vencido
CT00188	P11	C011	2023-10-09	2024-10-08	431.81	Suspendido
CT00189	P04	C007	2023-12-01	2024-11-30	608.93	Suspendido
CT00190	P12	C007	2025-01-05	2026-01-05	990.58	Vencido
CT00191	P02	C023	2024-02-22	2025-02-21	1775.65	Vencido
CT00192	P02	C041	2023-03-23	2024-03-22	1433.03	Vencido
CT00193	P09	C042	2023-08-02	2024-08-01	358.26	Vencido
CT00194	P08	C016	2023-02-03	2024-02-03	284.23	Vencido
CT00195	P07	C040	2023-05-20	2024-05-19	462.79	Vencido
CT00196	P15	C025	2022-06-22	2023-06-22	291.59	Vencido
CT00197	P07	C048	2022-05-20	2023-05-20	399.01	Suspendido
CT00198	P14	C017	2023-09-21	2024-09-20	242.68	Vencido
CT00199	P15	C006	2026-05-29	2027-05-29	241.29	Activo
CT00200	P04	C045	2022-05-12	2023-05-12	611.22	Vencido
CT00201	P07	C035	2024-01-31	2025-01-30	323.47	Vencido
CT00202	P15	C026	2024-05-02	2025-05-02	300.39	Vencido
CT00203	P13	C026	2025-05-31	2026-05-31	1092.51	Vencido
CT00204	P05	C047	2023-05-07	2024-05-06	1090.36	Suspendido
CT00205	P08	C026	2024-04-20	2025-04-20	507.39	Vencido
CT00206	P14	C033	2026-03-14	2027-03-14	175.07	Activo
CT00207	P13	C042	2024-10-13	2025-10-13	782.83	Suspendido
CT00208	P14	C036	2022-06-16	2023-06-16	241.49	Vencido
CT00209	P11	C042	2023-07-07	2024-07-06	422.99	Vencido
CT00210	P15	C004	2026-01-31	2027-01-31	296.51	Activo
CT00211	P14	C031	2025-05-04	2026-05-04	235.30	Vencido
CT00212	P03	C046	2023-08-02	2024-08-01	508.69	Suspendido
CT00213	P09	C016	2025-01-07	2026-01-07	266.38	Vencido
CT00214	P06	C037	2022-03-27	2023-03-27	1280.27	Vencido
CT00215	P12	C048	2023-04-27	2024-04-26	905.39	Vencido
CT00216	P10	C025	2024-08-16	2025-08-16	821.13	Vencido
CT00217	P09	C045	2022-07-10	2023-07-10	274.30	Vencido
CT00218	P05	C014	2022-11-14	2023-11-14	753.93	Suspendido
CT00219	P02	C042	2023-10-29	2024-10-28	1353.42	Vencido
CT00220	P01	C001	2026-01-26	2027-01-26	903.40	Activo
CT00221	P12	C008	2025-02-16	2026-02-16	1738.89	Vencido
CT00222	P10	C002	2023-09-12	2024-09-11	810.59	Suspendido
CT00223	P07	C025	2023-05-05	2024-05-04	398.38	Suspendido
CT00224	P02	C036	2026-03-07	2027-03-07	1315.14	Activo
CT00225	P09	C050	2025-07-21	2026-07-21	325.23	Activo
CT00226	P06	C031	2024-04-27	2025-04-27	918.77	Vencido
CT00227	P11	C030	2022-09-20	2023-09-20	254.89	Vencido
CT00228	P09	C036	2024-05-02	2025-05-02	275.81	Vencido
CT00229	P13	C044	2023-05-16	2024-05-15	808.90	Vencido
CT00230	P08	C026	2022-11-27	2023-11-27	347.52	Vencido
CT00231	P03	C014	2022-07-16	2023-07-16	928.11	Suspendido
CT00232	P12	C012	2023-10-01	2024-09-30	1108.57	Vencido
CT00233	P14	C020	2023-11-04	2024-11-03	155.00	Vencido
CT00234	P13	C031	2025-12-04	2026-12-04	942.61	Activo
CT00235	P14	C011	2023-05-04	2024-05-03	153.82	Vencido
CT00236	P04	C024	2025-07-02	2026-07-02	563.98	Suspendido
CT00237	P05	C042	2022-07-30	2023-07-30	950.18	Vencido
CT00238	P09	C023	2024-01-10	2025-01-09	338.38	Vencido
CT00239	P13	C037	2022-09-15	2023-09-15	769.93	Vencido
CT00240	P01	C028	2025-04-28	2026-04-28	1221.17	Vencido
CT00241	P10	C002	2022-10-07	2023-10-07	808.04	Vencido
CT00242	P04	C047	2023-07-13	2024-07-12	401.40	Vencido
CT00243	P05	C025	2023-09-08	2024-09-07	658.97	Vencido
CT00244	P12	C037	2026-05-13	2027-05-13	1282.56	Activo
CT00245	P15	C031	2024-08-10	2025-08-10	212.70	Vencido
CT00246	P05	C015	2022-10-23	2023-10-23	904.09	Suspendido
CT00247	P14	C017	2024-07-15	2025-07-15	205.09	Suspendido
CT00248	P12	C049	2024-08-07	2025-08-07	1232.00	Vencido
CT00249	P14	C043	2022-12-24	2023-12-24	176.84	Vencido
CT00250	P14	C041	2024-12-06	2025-12-06	172.13	Vencido
CT00251	P06	C039	2025-08-27	2026-08-27	1281.47	Activo
CT00252	P09	C023	2026-02-06	2027-02-06	245.63	Activo
CT00253	P12	C023	2022-06-14	2023-06-14	1386.82	Vencido
CT00254	P11	C045	2023-12-01	2024-11-30	467.74	Vencido
CT00255	P10	C019	2025-08-11	2026-08-11	517.59	Activo
CT00256	P12	C035	2024-09-08	2025-09-08	888.69	Vencido
CT00257	P01	C037	2025-10-01	2026-10-01	984.30	Activo
CT00258	P08	C048	2024-06-07	2025-06-07	408.05	Vencido
CT00259	P09	C016	2022-09-07	2023-09-07	375.90	Suspendido
CT00260	P13	C009	2025-10-29	2026-10-29	991.79	Activo
CT00261	P05	C004	2023-08-03	2024-08-02	935.90	Vencido
CT00262	P14	C023	2025-10-22	2026-10-22	179.60	Activo
CT00263	P02	C008	2026-02-14	2027-02-14	1643.74	Activo
CT00264	P02	C039	2024-11-18	2025-11-18	1530.26	Vencido
CT00265	P12	C016	2022-11-08	2023-11-08	1128.11	Vencido
CT00266	P09	C032	2026-03-13	2027-03-13	388.40	Activo
CT00267	P09	C005	2023-02-25	2024-02-25	307.16	Suspendido
CT00268	P06	C023	2025-12-27	2026-12-27	916.63	Activo
CT00269	P09	C028	2025-01-03	2026-01-03	334.56	Vencido
CT00270	P03	C025	2024-01-14	2025-01-13	769.40	Suspendido
CT00271	P02	C025	2024-06-22	2025-06-22	1850.18	Vencido
CT00272	P11	C012	2024-07-01	2025-07-01	251.33	Vencido
CT00273	P04	C036	2025-03-18	2026-03-18	702.67	Vencido
CT00274	P07	C016	2023-10-31	2024-10-30	595.29	Vencido
CT00275	P10	C012	2025-11-30	2026-11-30	462.30	Activo
CT00276	P11	C009	2025-08-01	2026-08-01	383.82	Activo
CT00277	P09	C029	2026-03-01	2027-03-01	372.56	Activo
CT00278	P13	C037	2023-09-24	2024-09-23	1202.56	Vencido
CT00279	P15	C046	2025-09-24	2026-09-24	198.47	Activo
CT00280	P06	C022	2023-05-13	2024-05-12	893.01	Vencido
CT00281	P12	C033	2024-04-24	2025-04-24	1191.61	Vencido
CT00282	P04	C032	2024-05-06	2025-05-06	461.19	Vencido
CT00283	P14	C037	2024-09-02	2025-09-02	218.46	Vencido
CT00284	P07	C029	2023-11-17	2024-11-16	329.04	Vencido
CT00285	P11	C023	2024-05-07	2025-05-07	308.29	Vencido
CT00286	P14	C029	2022-06-25	2023-06-25	283.47	Vencido
CT00287	P13	C007	2023-12-04	2024-12-03	834.02	Suspendido
CT00288	P14	C014	2026-05-04	2027-05-04	151.27	Activo
CT00289	P02	C050	2024-03-10	2025-03-10	1585.50	Vencido
CT00290	P11	C008	2024-10-12	2025-10-12	405.65	Vencido
CT00291	P14	C020	2024-06-29	2025-06-29	249.97	Vencido
CT00292	P02	C048	2023-06-06	2024-06-05	1689.79	Vencido
CT00293	P03	C038	2022-04-30	2023-04-30	876.04	Vencido
CT00294	P09	C047	2022-12-13	2023-12-13	343.14	Vencido
CT00295	P02	C034	2023-01-06	2024-01-06	1073.72	Vencido
CT00296	P15	C022	2026-02-22	2027-02-22	309.21	Activo
CT00297	P02	C013	2023-12-21	2024-12-20	1168.34	Vencido
CT00298	P10	C013	2022-01-04	2023-01-04	715.06	Suspendido
CT00299	P07	C039	2022-09-28	2023-09-28	574.54	Vencido
CT00300	P08	C002	2025-01-07	2026-01-07	281.67	Vencido
CT00301	P07	C023	2025-02-17	2026-02-17	425.41	Vencido
CT00302	P08	C007	2024-05-01	2025-05-01	342.24	Vencido
CT00303	P09	C014	2026-03-27	2027-03-27	262.00	Activo
CT00304	P03	C034	2023-07-14	2024-07-13	608.32	Vencido
CT00305	P07	C008	2024-09-14	2025-09-14	491.03	Suspendido
CT00306	P01	C013	2025-11-07	2026-11-07	1081.28	Activo
CT00307	P02	C023	2025-02-18	2026-02-18	1356.13	Suspendido
CT00308	P14	C014	2023-11-08	2024-11-07	165.01	Vencido
CT00309	P10	C045	2025-06-19	2026-06-19	807.78	Vencido
CT00310	P03	C030	2024-06-19	2025-06-19	813.89	Vencido
CT00311	P06	C031	2024-03-02	2025-03-02	1007.00	Vencido
CT00312	P15	C025	2024-10-17	2025-10-17	309.72	Vencido
CT00313	P07	C005	2022-02-07	2023-02-07	344.70	Vencido
CT00314	P12	C009	2024-02-28	2025-02-27	991.65	Vencido
CT00315	P06	C046	2024-11-16	2025-11-16	1066.89	Vencido
CT00316	P15	C017	2026-01-22	2027-01-22	191.42	Activo
CT00317	P01	C027	2024-04-14	2025-04-14	855.41	Suspendido
CT00318	P09	C033	2022-10-20	2023-10-20	207.42	Vencido
CT00319	P08	C030	2024-03-05	2025-03-05	281.65	Suspendido
CT00320	P02	C012	2022-05-07	2023-05-07	1414.77	Suspendido
CT00321	P15	C031	2024-09-27	2025-09-27	313.02	Suspendido
CT00322	P05	C020	2024-11-06	2025-11-06	849.44	Vencido
CT00323	P01	C024	2025-05-28	2026-05-28	811.98	Suspendido
CT00324	P13	C016	2022-04-09	2023-04-09	1265.53	Vencido
CT00325	P09	C047	2023-05-01	2024-04-30	226.53	Suspendido
CT00326	P15	C034	2025-12-20	2026-12-20	222.48	Activo
CT00327	P10	C035	2025-07-21	2026-07-21	528.84	Activo
CT00328	P03	C002	2025-09-17	2026-09-17	828.30	Activo
CT00329	P12	C040	2022-07-06	2023-07-06	1163.11	Vencido
CT00330	P14	C050	2023-07-12	2024-07-11	159.40	Suspendido
CT00331	P11	C041	2025-05-10	2026-05-10	377.34	Vencido
CT00332	P07	C012	2025-09-04	2026-09-04	395.66	Activo
CT00333	P03	C002	2022-07-17	2023-07-17	730.71	Vencido
CT00334	P15	C026	2024-09-22	2025-09-22	198.26	Vencido
CT00335	P03	C026	2023-11-04	2024-11-03	538.06	Vencido
CT00336	P03	C036	2023-11-21	2024-11-20	915.43	Vencido
CT00337	P13	C044	2023-12-20	2024-12-19	682.04	Vencido
CT00338	P02	C030	2024-03-03	2025-03-03	1821.55	Vencido
CT00339	P15	C038	2022-04-15	2023-04-15	183.46	Vencido
CT00340	P03	C009	2024-12-10	2025-12-10	792.74	Suspendido
CT00341	P09	C038	2025-04-16	2026-04-16	246.31	Vencido
CT00342	P13	C038	2022-11-16	2023-11-16	1099.11	Suspendido
CT00343	P07	C027	2024-08-09	2025-08-09	542.29	Vencido
CT00344	P14	C022	2022-09-01	2023-09-01	164.68	Suspendido
CT00345	P03	C036	2023-01-04	2024-01-04	805.91	Vencido
CT00346	P15	C022	2022-10-01	2023-10-01	295.05	Vencido
CT00347	P05	C043	2022-11-30	2023-11-30	758.40	Suspendido
CT00348	P08	C028	2024-10-21	2025-10-21	449.16	Vencido
CT00349	P04	C050	2022-08-10	2023-08-10	491.44	Vencido
CT00350	P06	C046	2022-07-10	2023-07-10	807.67	Vencido
CT00351	P10	C049	2025-06-02	2026-06-02	800.48	Vencido
CT00352	P14	C004	2023-04-11	2024-04-10	197.29	Vencido
CT00353	P11	C024	2022-10-19	2023-10-19	419.24	Vencido
CT00354	P08	C004	2023-10-19	2024-10-18	282.13	Vencido
CT00355	P15	C004	2022-02-18	2023-02-18	190.49	Vencido
CT00356	P05	C044	2023-12-07	2024-12-06	779.56	Vencido
CT00357	P13	C005	2023-09-05	2024-09-04	1024.29	Vencido
CT00358	P13	C013	2026-01-14	2027-01-14	1146.96	Activo
CT00359	P08	C016	2022-07-03	2023-07-03	390.85	Vencido
CT00360	P04	C027	2026-06-03	2027-06-03	538.73	Activo
CT00361	P01	C017	2023-01-20	2024-01-20	898.72	Vencido
CT00362	P01	C018	2022-05-17	2023-05-17	1079.90	Vencido
CT00363	P01	C017	2022-04-04	2023-04-04	964.73	Suspendido
CT00364	P03	C017	2025-10-31	2026-10-31	640.54	Activo
CT00365	P06	C032	2024-12-25	2025-12-25	1120.09	Suspendido
CT00366	P08	C014	2026-05-05	2027-05-05	327.18	Activo
CT00367	P02	C018	2022-10-17	2023-10-17	1812.70	Vencido
CT00368	P12	C003	2023-05-27	2024-05-26	1586.20	Vencido
CT00369	P01	C021	2025-10-08	2026-10-08	954.14	Activo
CT00370	P05	C019	2023-11-06	2024-11-05	806.18	Vencido
CT00371	P08	C027	2023-07-27	2024-07-26	491.19	Suspendido
CT00372	P03	C002	2023-07-23	2024-07-22	634.06	Vencido
CT00373	P15	C040	2023-12-05	2024-12-04	187.18	Suspendido
CT00374	P15	C029	2022-05-10	2023-05-10	177.78	Vencido
CT00375	P14	C003	2024-11-23	2025-11-23	249.23	Suspendido
CT00376	P13	C049	2023-10-02	2024-10-01	1185.22	Vencido
CT00377	P04	C033	2024-02-22	2025-02-21	636.42	Suspendido
CT00378	P09	C031	2023-03-25	2024-03-24	386.89	Vencido
CT00379	P01	C043	2025-06-22	2026-06-22	1240.64	Suspendido
CT00380	P04	C046	2024-06-11	2025-06-11	673.39	Vencido
CT00381	P06	C017	2025-05-12	2026-05-12	797.97	Vencido
CT00382	P06	C004	2022-09-25	2023-09-25	818.65	Vencido
CT00383	P01	C038	2024-12-04	2025-12-04	1087.24	Vencido
CT00384	P05	C031	2024-04-10	2025-04-10	843.89	Vencido
CT00385	P06	C026	2023-12-13	2024-12-12	1176.86	Vencido
CT00386	P09	C033	2025-02-27	2026-02-27	226.44	Vencido
CT00387	P12	C042	2023-08-05	2024-08-04	1750.35	Suspendido
CT00388	P02	C044	2023-05-15	2024-05-14	1467.33	Vencido
CT00389	P06	C046	2026-02-21	2027-02-21	1031.16	Activo
CT00390	P02	C043	2025-07-25	2026-07-25	1233.19	Activo
CT00391	P10	C029	2026-06-03	2027-06-03	543.63	Activo
CT00392	P08	C038	2023-06-21	2024-06-20	506.81	Vencido
CT00393	P06	C001	2023-06-12	2024-06-11	1165.10	Vencido
CT00394	P03	C043	2025-03-21	2026-03-21	617.29	Vencido
CT00395	P09	C024	2024-04-09	2025-04-09	338.85	Vencido
CT00396	P15	C021	2024-05-20	2025-05-20	271.14	Vencido
CT00397	P03	C004	2022-03-15	2023-03-15	888.95	Vencido
CT00398	P01	C031	2026-03-20	2027-03-20	1002.57	Activo
CT00399	P15	C025	2024-07-30	2025-07-30	262.43	Vencido
CT00400	P13	C044	2023-06-10	2024-06-09	1226.06	Vencido
\.


--
-- Data for Name: registro_siniestro; Type: TABLE DATA; Schema: seguro_g30124802; Owner: postgres
--

COPY seguro_g30124802.registro_siniestro (id_registro_siniestro, nro_siniestro, nro_contrato, fecha_siniestro, fecha_respuesta, id_rechazo, monto_reconocido, monto_solicitado) FROM stdin;
1	SN03	CT00222	2023-09-14	2023-10-14	NO	8456.51	12630.47
2	SN03	CT00288	2026-06-10	2026-06-13	NO	4849.98	6365.66
3	SN01	CT00324	2022-07-25	2022-08-22	SI	0.00	10280.47
4	SN07	CT00315	2025-09-28	2025-10-11	NO	2068.08	2910.24
5	SN04	CT00285	2025-01-30	2025-03-06	NO	8988.09	14397.43
6	SN05	CT00095	2024-02-19	2024-03-26	NO	600.91	715.19
7	SN03	CT00165	2023-09-11	2023-09-21	NO	6344.04	8337.86
8	SN02	CT00378	2023-07-10	2023-08-20	NO	5902.48	7231.96
9	SN06	CT00042	2025-09-17	2025-10-28	NO	5933.50	6685.60
10	SN06	CT00217	2022-11-14	2022-11-25	SI	0.00	8013.71
11	SN06	CT00070	2025-03-23	2025-03-27	NO	8717.32	8891.43
12	SN02	CT00158	2023-11-22	2023-12-10	NO	426.43	523.74
13	SN07	CT00119	2025-07-24	2025-07-28	NO	1748.43	2367.15
14	SN06	CT00066	2023-05-18	2023-05-30	NO	8382.22	8475.22
15	SN04	CT00301	2026-01-05	2026-01-12	NO	9492.37	12051.75
16	SN05	CT00077	2025-08-19	2025-10-02	SI	0.00	9584.30
17	SN01	CT00206	2026-06-02	2026-07-05	NO	1456.52	1928.23
18	SN01	CT00390	2026-02-19	2026-03-01	NO	8665.98	14300.08
19	SN06	CT00075	2025-01-21	2025-02-11	NO	4096.52	6092.66
20	SN07	CT00110	2026-04-25	2026-06-08	NO	10438.48	11595.75
21	SN04	CT00237	2022-12-10	2022-12-16	SI	0.00	2528.83
22	SN03	CT00041	2024-05-22	2024-05-27	NO	2511.94	4172.57
23	SN02	CT00031	2025-08-19	2025-09-20	SI	0.00	11678.86
24	SN05	CT00054	2024-09-07	2024-10-07	NO	3913.93	6253.37
25	SN03	CT00257	2026-05-18	2026-05-21	NO	10693.23	11482.85
26	SN05	CT00079	2024-05-08	2024-05-21	NO	9301.59	13964.30
27	SN04	CT00290	2025-01-12	2025-01-26	NO	6093.69	10072.93
28	SN04	CT00140	2026-05-26	2026-06-16	SI	0.00	9250.74
29	SN01	CT00077	2026-01-13	2026-01-22	SI	0.00	6186.53
30	SN04	CT00311	2024-06-03	2024-06-18	NO	5982.93	6718.68
31	SN01	CT00316	2026-03-08	2026-03-26	NO	7867.46	9102.96
32	SN07	CT00368	2023-07-15	2023-08-19	NO	3912.50	5693.01
33	SN02	CT00157	2023-01-23	2023-02-19	NO	8443.01	9834.95
34	SN01	CT00054	2024-05-22	2024-05-27	NO	432.58	693.14
35	SN04	CT00369	2026-04-06	2026-04-12	NO	5132.23	5225.04
36	SN03	CT00139	2022-10-22	2022-10-28	NO	10380.01	13587.65
37	SN01	CT00195	2024-04-24	2024-05-30	NO	5743.56	7965.76
38	SN05	CT00152	2023-09-29	2023-10-23	NO	7102.96	8828.47
39	SN07	CT00223	2024-04-16	2024-05-01	NO	2383.36	2585.06
40	SN05	CT00265	2023-03-10	2023-03-24	NO	7187.15	11838.39
41	SN05	CT00292	2024-05-21	2024-06-04	SI	0.00	9515.76
42	SN02	CT00103	2024-06-30	2024-08-10	NO	7047.47	8312.25
43	SN01	CT00040	2024-03-09	2024-04-11	NO	11806.53	14097.45
44	SN01	CT00323	2025-08-24	2025-09-25	NO	7370.28	11931.98
45	SN03	CT00215	2023-08-03	2023-08-21	NO	8862.19	11287.48
46	SN01	CT00258	2025-01-02	2025-01-15	NO	7474.41	12432.11
47	SN03	CT00110	2026-02-23	2026-03-30	NO	1851.84	2133.05
48	SN06	CT00160	2026-05-21	2026-06-12	NO	8082.53	11128.40
49	SN04	CT00242	2024-06-11	2024-06-14	SI	0.00	2519.75
50	SN04	CT00301	2025-07-01	2025-07-11	SI	0.00	3252.55
51	SN07	CT00210	2026-05-19	2026-06-27	NO	2847.74	3556.69
52	SN02	CT00363	2023-03-10	2023-04-05	NO	3087.51	4908.39
53	SN03	CT00273	2025-10-23	2025-11-02	NO	10422.12	13012.34
54	SN07	CT00334	2025-08-17	2025-08-21	NO	580.09	695.52
55	SN02	CT00367	2023-08-06	2023-09-02	NO	6486.89	10289.21
56	SN01	CT00289	2024-09-22	2024-09-30	NO	6368.59	10361.27
57	SN07	CT00202	2024-08-03	2024-08-11	NO	4326.45	5514.92
58	SN02	CT00400	2023-10-26	2023-11-24	NO	3606.92	5000.78
59	SN01	CT00303	2026-04-04	2026-05-06	SI	0.00	3801.58
60	SN06	CT00016	2023-03-22	2023-04-22	NO	8427.69	10807.45
61	SN06	CT00320	2022-07-15	2022-08-17	NO	1343.64	2169.12
62	SN05	CT00005	2023-07-24	2023-08-18	NO	8681.16	11053.08
63	SN06	CT00333	2023-04-12	2023-05-02	SI	0.00	13336.83
64	SN06	CT00046	2024-07-08	2024-07-27	NO	4194.50	4731.69
65	SN02	CT00217	2023-04-13	2023-04-17	NO	6293.10	8936.76
66	SN04	CT00338	2024-09-20	2024-10-06	NO	5361.76	5777.73
67	SN02	CT00238	2024-05-15	2024-05-27	SI	0.00	1782.33
68	SN04	CT00152	2024-01-18	2024-02-28	NO	3628.36	4129.29
69	SN01	CT00026	2025-07-13	2025-07-28	SI	0.00	12752.83
70	SN07	CT00052	2025-05-11	2025-06-08	NO	12899.00	14822.24
71	SN06	CT00100	2026-05-15	2026-06-29	NO	8112.33	11993.95
72	SN01	CT00096	2022-09-16	2022-10-15	NO	7884.51	10497.20
73	SN07	CT00047	2025-08-12	2025-08-15	NO	11518.38	11734.96
74	SN01	CT00017	2023-09-07	2023-10-06	NO	10329.78	10593.22
75	SN04	CT00176	2023-09-20	2023-10-31	SI	0.00	6409.41
76	SN03	CT00004	2025-11-22	2025-12-21	NO	5863.79	8264.79
77	SN03	CT00382	2023-04-12	2023-04-24	SI	0.00	3530.40
78	SN06	CT00284	2024-10-10	2024-11-04	NO	3055.01	4573.21
79	SN04	CT00115	2024-06-23	2024-07-15	NO	6476.85	8732.42
80	SN04	CT00009	2025-03-29	2025-05-04	SI	0.00	2887.24
81	SN05	CT00048	2023-04-21	2023-05-17	NO	9140.73	12775.00
82	SN02	CT00326	2026-05-01	2026-06-05	NO	2273.09	2283.73
83	SN02	CT00366	2026-05-30	2026-07-11	SI	0.00	7292.81
84	SN06	CT00273	2025-05-11	2025-05-28	NO	7661.72	7887.33
85	SN01	CT00205	2024-07-11	2024-08-20	NO	2088.70	2192.27
86	SN05	CT00264	2025-09-08	2025-09-18	NO	5348.66	7802.16
87	SN06	CT00390	2026-03-12	2026-03-26	NO	5610.17	7787.72
88	SN04	CT00277	2026-05-06	2026-05-14	NO	7536.50	10133.84
89	SN06	CT00368	2023-10-03	2023-11-10	NO	5109.58	7839.04
90	SN02	CT00339	2023-02-20	2023-02-25	NO	1552.71	1626.75
91	SN01	CT00107	2026-05-16	2026-05-20	NO	7933.01	11623.50
92	SN02	CT00298	2022-10-27	2022-11-04	NO	6802.35	11282.12
93	SN03	CT00199	2026-06-25	2026-07-10	SI	0.00	2464.31
94	SN06	CT00400	2023-07-05	2023-08-02	NO	10190.08	11771.57
95	SN06	CT00121	2023-05-27	2023-07-10	NO	13181.83	14968.59
96	SN01	CT00399	2024-10-20	2024-11-17	SI	0.00	6582.74
97	SN04	CT00151	2024-08-22	2024-09-12	NO	8142.58	8391.17
98	SN03	CT00190	2025-02-02	2025-03-19	SI	0.00	6313.42
99	SN01	CT00122	2024-07-28	2024-08-07	NO	8047.02	10131.47
100	SN02	CT00115	2024-07-07	2024-07-22	SI	0.00	10424.46
101	SN05	CT00327	2025-12-30	2026-02-02	NO	775.89	903.95
102	SN02	CT00043	2026-03-26	2026-04-17	NO	1993.90	2200.35
103	SN05	CT00376	2023-11-12	2023-12-11	NO	7832.81	11981.59
104	SN01	CT00399	2025-05-14	2025-06-20	NO	601.50	841.22
105	SN01	CT00065	2023-12-19	2024-02-02	NO	12546.80	13239.54
106	SN05	CT00077	2025-11-20	2025-12-15	NO	4030.10	4648.97
107	SN06	CT00304	2023-12-21	2024-01-18	NO	3274.76	4067.30
108	SN07	CT00125	2026-04-07	2026-04-28	NO	1283.44	1592.78
109	SN04	CT00397	2022-11-26	2022-12-27	NO	5095.17	5838.88
110	SN04	CT00257	2026-05-12	2026-05-21	SI	0.00	11091.82
111	SN04	CT00259	2023-03-29	2023-04-12	NO	8631.03	14313.79
112	SN04	CT00177	2024-11-28	2024-12-24	NO	2815.96	3432.65
113	SN04	CT00316	2026-06-10	2026-07-12	NO	8813.14	9153.89
114	SN07	CT00291	2025-02-20	2025-03-31	NO	7193.33	8165.48
115	SN05	CT00064	2023-04-08	2023-05-08	NO	9444.78	9689.14
116	SN07	CT00177	2025-06-11	2025-06-14	NO	9729.97	14793.81
117	SN01	CT00338	2025-01-11	2025-02-02	SI	0.00	952.23
118	SN06	CT00151	2023-10-05	2023-11-19	SI	0.00	13796.75
119	SN02	CT00158	2024-05-30	2024-06-09	SI	0.00	8504.53
120	SN03	CT00372	2024-05-11	2024-06-02	NO	2759.96	4388.56
121	SN03	CT00363	2022-06-14	2022-06-20	NO	8632.32	11205.99
122	SN07	CT00393	2023-12-12	2024-01-13	NO	2074.16	2077.67
123	SN07	CT00003	2026-01-15	2026-01-27	NO	3050.62	3950.13
124	SN06	CT00033	2023-02-27	2023-03-05	SI	0.00	2960.04
125	SN05	CT00398	2026-04-25	2026-06-03	SI	0.00	10421.62
126	SN01	CT00154	2024-12-04	2024-12-09	NO	2319.80	3686.50
127	SN04	CT00030	2024-08-14	2024-09-18	NO	739.10	1060.31
128	SN03	CT00290	2025-06-02	2025-07-16	NO	4839.25	4964.80
129	SN07	CT00382	2023-04-03	2023-05-04	SI	0.00	7403.99
130	SN03	CT00197	2023-01-10	2023-01-29	SI	0.00	8445.08
131	SN01	CT00378	2023-08-16	2023-09-29	NO	2501.00	4083.69
132	SN03	CT00246	2023-04-25	2023-05-15	NO	7366.15	10407.73
133	SN05	CT00224	2026-05-09	2026-06-14	SI	0.00	13726.92
134	SN03	CT00389	2026-03-23	2026-05-04	NO	9130.08	13709.46
135	SN02	CT00273	2025-07-13	2025-08-24	SI	0.00	12892.12
136	SN04	CT00229	2024-04-09	2024-05-22	NO	8376.07	12279.70
137	SN03	CT00300	2025-07-27	2025-08-25	NO	9925.01	11656.86
138	SN02	CT00184	2024-11-22	2024-12-17	NO	4313.82	4541.57
139	SN06	CT00207	2025-04-10	2025-05-20	NO	806.39	914.91
140	SN04	CT00344	2022-12-16	2023-01-21	NO	9129.07	11674.64
141	SN06	CT00378	2023-11-30	2024-01-01	NO	8043.03	8692.35
142	SN06	CT00058	2026-04-27	2026-05-08	NO	14512.61	14635.86
143	SN02	CT00369	2026-04-02	2026-04-09	NO	9136.37	14036.25
144	SN03	CT00241	2023-09-01	2023-10-14	NO	2796.01	4249.28
145	SN05	CT00266	2026-06-16	2026-07-22	NO	8693.31	10265.64
146	SN03	CT00131	2024-03-30	2024-04-18	NO	2700.01	3764.43
147	SN01	CT00279	2026-01-30	2026-02-15	NO	9253.65	14608.71
148	SN02	CT00304	2024-04-05	2024-05-16	NO	11625.37	13265.25
149	SN02	CT00114	2022-12-29	2023-02-10	SI	0.00	12233.17
150	SN01	CT00101	2026-06-06	2026-06-17	NO	8708.36	13768.51
\.


--
-- Data for Name: siniestro; Type: TABLE DATA; Schema: seguro_g30124802; Owner: postgres
--

COPY seguro_g30124802.siniestro (nro_siniestro, descripcion_siniestro) FROM stdin;
SN01	Choque vehicular
SN02	Robo total
SN03	Incendio
SN04	Danos por agua
SN05	Accidente personal
SN06	Robo parcial
SN07	Fenomeno natural
\.


--
-- Data for Name: sucursal; Type: TABLE DATA; Schema: seguro_g30124802; Owner: postgres
--

COPY seguro_g30124802.sucursal (cod_sucursal, nb_sucursal, cod_ciudad) FROM stdin;
S01	Sucursal Caracas	CAR
S02	Sucursal Zulia	MAR
S03	Sucursal Valencia	VAL
S04	Sucursal Lara	BQT
S05	Sucursal Guayana	GUA
S06	Sucursal Aragua	MCY
S07	Sucursal Andes	MER
S08	Sucursal Bogota	BOG
\.


--
-- Data for Name: tipo_producto; Type: TABLE DATA; Schema: seguro_g30124802; Owner: postgres
--

COPY seguro_g30124802.tipo_producto (cod_tipo_producto, nb_tipo_producto) FROM stdin;
TP01	Personales
TP02	Danos
TP03	Patrimoniales
TP04	Prestacion de Servicios
\.


--
-- Name: registro_siniestro_id_registro_siniestro_seq; Type: SEQUENCE SET; Schema: seguro_g30124802; Owner: postgres
--

SELECT pg_catalog.setval('seguro_g30124802.registro_siniestro_id_registro_siniestro_seq', 150, true);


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

\unrestrict W2D0AS8i7tKO1Mcs4zL6uquVT2ef8zz0YxBJWleRLjtR4NGFjg9GPxs52bjyuk2

