--
-- PostgreSQL database dump
--

\restrict IE8emTFjsBnhfUVtr9z7TDu3zIcNxQUWPsazeYoTNONHR5LqxHVQdidMCGxp4GA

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
-- Name: seguro_dw_g30124802; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA seguro_dw_g30124802;


ALTER SCHEMA seguro_dw_g30124802 OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: dim_cliente; Type: TABLE; Schema: seguro_dw_g30124802; Owner: postgres
--

CREATE TABLE seguro_dw_g30124802.dim_cliente (
    sk_dim_cliente integer NOT NULL,
    cod_cliente character varying(10) NOT NULL,
    nb_cliente character varying(100),
    ci_rif character varying(20),
    telefono character varying(20),
    direccion character varying(200),
    sexo character(1),
    email character varying(120)
);


ALTER TABLE seguro_dw_g30124802.dim_cliente OWNER TO postgres;

--
-- Name: dim_contrato; Type: TABLE; Schema: seguro_dw_g30124802; Owner: postgres
--

CREATE TABLE seguro_dw_g30124802.dim_contrato (
    sk_dim_contrato integer NOT NULL,
    nro_contrato character varying(15) NOT NULL,
    descrip_contrato character varying(200)
);


ALTER TABLE seguro_dw_g30124802.dim_contrato OWNER TO postgres;

--
-- Name: dim_estado_contrato; Type: TABLE; Schema: seguro_dw_g30124802; Owner: postgres
--

CREATE TABLE seguro_dw_g30124802.dim_estado_contrato (
    sk_dim_estado integer NOT NULL,
    cod_estado character(2) NOT NULL,
    descrip_estado character varying(20) NOT NULL
);


ALTER TABLE seguro_dw_g30124802.dim_estado_contrato OWNER TO postgres;

--
-- Name: dim_evaluacion_servicio; Type: TABLE; Schema: seguro_dw_g30124802; Owner: postgres
--

CREATE TABLE seguro_dw_g30124802.dim_evaluacion_servicio (
    sk_dim_evaluacion integer NOT NULL,
    cod_evaluacion character varying(10) NOT NULL,
    nb_descrip character varying(20)
);


ALTER TABLE seguro_dw_g30124802.dim_evaluacion_servicio OWNER TO postgres;

--
-- Name: dim_producto; Type: TABLE; Schema: seguro_dw_g30124802; Owner: postgres
--

CREATE TABLE seguro_dw_g30124802.dim_producto (
    sk_dim_producto integer NOT NULL,
    cod_producto character varying(10) NOT NULL,
    nb_producto character varying(80),
    descrip_producto character varying(200),
    cod_tipo_producto character varying(10),
    nb_tipo_producto character varying(60),
    calificacion integer
);


ALTER TABLE seguro_dw_g30124802.dim_producto OWNER TO postgres;

--
-- Name: dim_siniestro; Type: TABLE; Schema: seguro_dw_g30124802; Owner: postgres
--

CREATE TABLE seguro_dw_g30124802.dim_siniestro (
    sk_dim_siniestro integer NOT NULL,
    nro_siniestro character varying(15) NOT NULL,
    descrip_siniestro character varying(120)
);


ALTER TABLE seguro_dw_g30124802.dim_siniestro OWNER TO postgres;

--
-- Name: dim_sucursal; Type: TABLE; Schema: seguro_dw_g30124802; Owner: postgres
--

CREATE TABLE seguro_dw_g30124802.dim_sucursal (
    sk_dim_sucursal integer NOT NULL,
    cod_sucursal character varying(10) NOT NULL,
    nb_sucursal character varying(80),
    cod_ciudad character varying(10),
    nb_ciudad character varying(60),
    cod_pais character varying(10),
    nb_pais character varying(60)
);


ALTER TABLE seguro_dw_g30124802.dim_sucursal OWNER TO postgres;

--
-- Name: dim_tiempo; Type: TABLE; Schema: seguro_dw_g30124802; Owner: postgres
--

CREATE TABLE seguro_dw_g30124802.dim_tiempo (
    sk_dim_tiempo integer NOT NULL,
    cod_annio integer NOT NULL,
    cod_mes integer NOT NULL,
    cod_dia integer NOT NULL,
    desc_mes character varying(15) NOT NULL,
    desc_trimestre character varying(4) NOT NULL,
    desc_semestre character varying(4) NOT NULL,
    fecha_completa date NOT NULL
);


ALTER TABLE seguro_dw_g30124802.dim_tiempo OWNER TO postgres;

--
-- Name: fact_evaluacion_servicio; Type: TABLE; Schema: seguro_dw_g30124802; Owner: postgres
--

CREATE TABLE seguro_dw_g30124802.fact_evaluacion_servicio (
    sk_dim_cliente integer NOT NULL,
    sk_dim_producto integer NOT NULL,
    sk_dim_evaluacion_servicio integer NOT NULL,
    sk_dim_tiempo integer NOT NULL,
    cantidad integer DEFAULT 1,
    recomienda_amigo real
);


ALTER TABLE seguro_dw_g30124802.fact_evaluacion_servicio OWNER TO postgres;

--
-- Name: fact_metas; Type: TABLE; Schema: seguro_dw_g30124802; Owner: postgres
--

CREATE TABLE seguro_dw_g30124802.fact_metas (
    sk_dim_fecha_inicio_meta integer NOT NULL,
    sk_dim_fecha_fin_meta integer NOT NULL,
    sk_dim_cliente integer,
    sk_dim_producto integer NOT NULL,
    sk_dim_contrato integer,
    monto_meta_ingreso real,
    meta_renovacion integer,
    meta_asegurados integer
);


ALTER TABLE seguro_dw_g30124802.fact_metas OWNER TO postgres;

--
-- Name: fact_registro_contrato; Type: TABLE; Schema: seguro_dw_g30124802; Owner: postgres
--

CREATE TABLE seguro_dw_g30124802.fact_registro_contrato (
    sk_dim_tiempo_fecha_inicio integer NOT NULL,
    sk_dim_tiempo_fecha_fin integer NOT NULL,
    sk_dim_cliente integer NOT NULL,
    sk_dim_contrato integer NOT NULL,
    sk_dim_producto integer NOT NULL,
    sk_dim_estado_contrato integer NOT NULL,
    monto real,
    cantidad integer DEFAULT 1,
    cantidad_cliente integer DEFAULT 1,
    cantidad_producto integer DEFAULT 1,
    cantidad_contrato integer DEFAULT 1
);


ALTER TABLE seguro_dw_g30124802.fact_registro_contrato OWNER TO postgres;

--
-- Name: fact_registro_siniestro; Type: TABLE; Schema: seguro_dw_g30124802; Owner: postgres
--

CREATE TABLE seguro_dw_g30124802.fact_registro_siniestro (
    sk_fecha_siniestro integer NOT NULL,
    sk_fecha_respuesta integer,
    sk_dim_cliente integer NOT NULL,
    sk_dim_contrato integer NOT NULL,
    sk_dim_sucursal integer NOT NULL,
    sk_dim_producto integer NOT NULL,
    sk_dim_siniestro integer NOT NULL,
    cantidad integer DEFAULT 1,
    monto_reconocido real,
    monto_solicitado real,
    id_rechazo character(2)
);


ALTER TABLE seguro_dw_g30124802.fact_registro_siniestro OWNER TO postgres;

--
-- Data for Name: dim_cliente; Type: TABLE DATA; Schema: seguro_dw_g30124802; Owner: postgres
--

COPY seguro_dw_g30124802.dim_cliente (sk_dim_cliente, cod_cliente, nb_cliente, ci_rif, telefono, direccion, sexo, email) FROM stdin;
1	C001	Curro Tello-Albero	79315886	+34 927796266	Acceso Genoveva Peláez 90, Huelva, 37278	M	bernardinoreig@example.com
2	C002	José Antonio Llamas Linares	78005426	+34 924346644	Callejón Horacio Casares 76 Piso 8 , Santa Cruz de Tenerife, 24313	M	alejandra32@example.org
3	C003	Noemí de Torrents	21764511	+34 800464381	Cuesta Andrés Felipe Velasco 121 Piso 9 , Sevilla, 21516	F	hbarcena@example.net
4	C004	Rafael de Alegria	23742536	+34944 103 201	Avenida Modesta Haro 1, Guadalajara, 24893	M	cbayo@example.com
5	C005	Nélida de Camino	66518646	+34849 95 90 92	Paseo Jenny Díaz 138, Lugo, 23032	F	martiatilio@example.net
6	C006	Lino Bermejo Moles	63978206	+34 985 428 672	Cañada Blanca Domínguez 5 Apt. 62 , Ceuta, 41184	M	sebastiandaniel@example.org
7	C007	Nilda Soler Figuerola	55188293	+34 824 26 49 72	Calle Goyo Batlle 2, Alicante, 06166	F	ffonseca@example.com
8	C008	Rosalva Acuña Valbuena	48983307	+34873794021	C. de Amaro Salmerón 37 Piso 8 , Ciudad, 16274	F	conradogras@example.com
9	C009	Zaira Mariana Piquer Herrera	40136705	+34 887 59 84 68	Calle de Ciro Simó 965, Ciudad, 37322	F	malena89@example.net
10	C010	Paola Sáez Valle	58112224	+34806286209	Glorieta Nazaret Pera 88 Apt. 69 , La Coruña, 42151	F	leopoldo00@example.net
11	C011	Noemí Nereida Coloma Rueda	73956043	+34 971 64 25 19	Vial Juan Carlos Arrieta 62, Badajoz, 20674	F	cebrian71@example.org
12	C012	Belén Guerrero Maldonado	87472574	+34841909374	Paseo de Marisol Carro 3 Piso 9 , Huelva, 06169	F	domingopalmer@example.com
13	C013	Palmira de Cruz	93941945	+34820 80 69 80	C. Armando Boada 824, Ourense, 49551	F	eusebiamalo@example.org
14	C014	Dulce Cáceres Higueras	84418127	+34924971454	Glorieta de Belén Vigil 73, Alicante, 23971	F	ealberto@example.net
15	C015	Carmelo Monreal Elías	36751923	+34844 323 260	Pasaje Elisabet Arco 50 Apt. 18 , Melilla, 40300	M	casanovatiburcio@example.org
16	C016	Silvia Sáenz Calleja	69575647	+34885275845	Ronda de Jose Francisco Juárez 86, Cáceres, 20653	F	evergara@example.org
17	C017	Angélica Ayala Gonzalo	45196438	+34823 13 93 65	Avenida de Ignacia Campillo 72 Puerta 0 , Almería, 32549	F	pelayomaxi@example.org
18	C018	Irma Carnero Rodrigo	69389988	+34 946990300	Urbanización de Gilberto Quirós 82, Badajoz, 02706	F	juanito86@example.org
19	C019	Tecla Simó Chico	87937756	+34 882 99 99 22	Acceso Ana Cámara 22, Zamora, 09955	F	hortensia62@example.org
20	C020	Pastor del Godoy	55747968	+34846 514 493	Vial Álvaro Naranjo 4 Apt. 44 , Las Palmas, 18255	M	teresaespinosa@example.org
21	C021	Flavia Sanjuan Alberola	50890341	+34886 256 376	Urbanización Cándido Ferrero 49 Apt. 23 , La Rioja, 03928	F	juanitorosell@example.org
22	C022	Ester Roman Diéguez	88000072	+34821 90 63 13	Alameda de Jordana Tovar 42, Las Palmas, 51962	F	parejaalma@example.com
23	C023	Jorge del Soler	40577906	+34943076431	Avenida de Águeda Ballester 25 Apt. 42 , Burgos, 49823	M	dbautista@example.org
24	C024	Luna Acosta	90190615	+34 871043163	Avenida Hernán Crespi 47 Piso 0 , Córdoba, 41124	F	porfirio69@example.com
25	C025	Leoncio Vergara Garcés	24629941	+34 865 17 63 84	Camino de Araceli Novoa 71, Salamanca, 44744	M	ogimenez@example.com
26	C026	Chema Noriega Barco	11301128	+34980 497 164	Cuesta de Martirio Bernad 53, Valencia, 20900	M	lupitavalentin@example.org
27	C027	Fidel Pellicer-Costa	50149805	+34 815 29 52 13	Cuesta Fortunata Hernando 5 Apt. 18 , Girona, 23428	M	marcaller@example.net
28	C028	Nando del Flor	98655846	+34988 54 16 96	Cañada Feliciano Rodrigo 86, Guadalajara, 22118	M	jcazorla@example.org
29	C029	Urbano del Alsina	94808960	+34827 79 38 40	Ronda de Matilde Morillo 11, Valladolid, 42331	M	camila33@example.net
30	C030	Pepita de Lledó	11061143	+34 966 61 31 77	Avenida de Sebastian Ocaña 42, Guipúzcoa, 30959	F	mateopineiro@example.net
31	C031	Morena Real Cerro	10425353	+34 878493882	Rambla de Maximiliano Garmendia 857 Piso 3 , Pontevedra, 24294	F	joelaviles@example.net
32	C032	Narciso Olmedo Peñas	73857972	+34915 55 57 02	Calle Jeremías Prats 28 Piso 0 , Castellón, 03086	M	bonillajose-antonio@example.com
33	C033	Rosa María Haro Río	48958186	+34807 25 31 35	Paseo Edgardo Moya 25, Málaga, 06864	F	gibertamerica@example.net
34	C034	Nacio Lumbreras Pagès	35183117	+34 880730029	Vial de Rico Blasco 757, Ciudad, 46444	M	rosa-maria42@example.org
35	C035	Bernarda Granados Baró	80873930	+34 872 286 504	Vial de Cesar Pou 632 Puerta 4 , Sevilla, 08517	F	atrujillo@example.org
36	C036	Cosme Vilar Garriga	96746614	+34980338155	Pasadizo de Hipólito Avilés 679 Piso 0 , Girona, 04917	M	jorge88@example.com
37	C037	Faustino Gelabert Peralta	15624198	+34 824 143 099	Acceso Marcial Cabo 34 Piso 7 , Guadalajara, 27857	M	alegrialucila@example.com
38	C038	Plácido Frutos Cuéllar	12144802	+34 739 49 96 63	Paseo Cruz Pelayo 88, La Rioja, 14691	M	maria-jose72@example.org
39	C039	Aurelio Rico Pinilla	10495466	+34880482967	Avenida de Horacio Crespo 3, Córdoba, 46724	M	rosalia51@example.net
40	C040	Ruperto del Campillo	31761953	+34879192539	Via de Josefina Galán 68 Puerta 9 , Guadalajara, 38748	M	hermenegildoroig@example.org
41	C041	Rómulo Xavier Anaya Cerezo	59994126	+34876 401 364	Camino de Luciana Sebastián 87, Burgos, 05617	M	oriana34@example.org
42	C042	Feliciana Áurea Isern Santamaria	66941658	+34 975 634 323	Ronda Angelino Pedraza 95, Burgos, 24510	F	lobojose-luis@example.net
43	C043	Amanda Berenguer Fernandez	47977336	+34 856 870 179	Pasaje de Toño Sebastián 49 Puerta 1 , Barcelona, 09961	F	llorentelorenzo@example.net
44	C044	Clemente Ocaña Huertas	25418754	+34 831 918 923	Rambla Graciela Tovar 418 Puerta 3 , Huelva, 22357	M	almarubio@example.net
45	C045	Nerea Carmona-Piquer	31804815	+34927 93 06 17	Pasaje Asdrubal Fonseca 48 Puerta 4 , Vizcaya, 16383	F	dmorera@example.net
46	C046	Ciro Ayuso Gomila	28316095	+34 902 789 442	Alameda de Natanael Herrero 21, Huelva, 43473	M	tudelaguiomar@example.com
47	C047	Lupita Tamayo Villar	94714255	+34822 76 50 56	Pasaje Laura Calderon 44 Apt. 61 , Segovia, 44889	F	desideriovalcarcel@example.net
48	C048	Emperatriz Tamara Sales Alemany	23256323	+34 882 25 92 01	Pasadizo Chuy Escrivá 5, Guipúzcoa, 49419	F	hermenegildoborrego@example.com
49	C049	Eugenio Fabra Abellán	93903820	+34981 962 107	Ronda de Celestina Mur 717 Apt. 32 , Málaga, 50477	M	roldan82@example.com
50	C050	Manolo Casanovas Roma	74746975	+34 987930985	Vial Ibán Murillo 89 Puerta 9 , Burgos, 29816	M	mariana75@example.com
\.


--
-- Data for Name: dim_contrato; Type: TABLE DATA; Schema: seguro_dw_g30124802; Owner: postgres
--

COPY seguro_dw_g30124802.dim_contrato (sk_dim_contrato, nro_contrato, descrip_contrato) FROM stdin;
1	CT00001	Contrato de transporte de carga
2	CT00002	Contrato de equipos electronicos
3	CT00003	Contrato de automovil
4	CT00004	Contrato de automovil
5	CT00005	Contrato de equipos electronicos
6	CT00006	Contrato de accidentes personales
7	CT00007	Contrato de hogar
8	CT00008	Contrato de responsabilidad civil
9	CT00009	Contrato de vida
10	CT00010	Contrato de responsabilidad civil
11	CT00011	Contrato de mascotas
12	CT00012	Contrato de credito y caucion
13	CT00013	Contrato de salud
14	CT00014	Contrato de responsabilidad civil
15	CT00015	Contrato de salud
16	CT00016	Contrato de vida
17	CT00017	Contrato de fianzas
18	CT00018	Contrato de fianzas
19	CT00019	Contrato de fianzas
20	CT00020	Contrato de mascotas
21	CT00021	Contrato de automovil
22	CT00022	Contrato de robo
23	CT00023	Contrato de hogar
24	CT00024	Contrato de hogar
25	CT00025	Contrato de responsabilidad civil
26	CT00026	Contrato de accidentes personales
27	CT00027	Contrato de mascotas
28	CT00028	Contrato de viaje
29	CT00029	Contrato de viaje
30	CT00030	Contrato de viaje
31	CT00031	Contrato de viaje
32	CT00032	Contrato de transporte de carga
33	CT00033	Contrato de vida
34	CT00034	Contrato de asistencia educativa
35	CT00035	Contrato de hogar
36	CT00036	Contrato de incendios
37	CT00037	Contrato de equipos electronicos
38	CT00038	Contrato de incendios
39	CT00039	Contrato de automovil
40	CT00040	Contrato de asistencia educativa
41	CT00041	Contrato de salud
42	CT00042	Contrato de equipos electronicos
43	CT00043	Contrato de mascotas
44	CT00044	Contrato de incendios
45	CT00045	Contrato de hogar
46	CT00046	Contrato de credito y caucion
47	CT00047	Contrato de robo
48	CT00048	Contrato de vida
49	CT00049	Contrato de responsabilidad civil
50	CT00050	Contrato de asistencia educativa
51	CT00051	Contrato de transporte de carga
52	CT00052	Contrato de equipos electronicos
53	CT00053	Contrato de asistencia educativa
54	CT00054	Contrato de vida
55	CT00055	Contrato de hogar
56	CT00056	Contrato de incendios
57	CT00057	Contrato de fianzas
58	CT00058	Contrato de credito y caucion
59	CT00059	Contrato de asistencia educativa
60	CT00060	Contrato de accidentes personales
61	CT00061	Contrato de mascotas
62	CT00062	Contrato de responsabilidad civil
63	CT00063	Contrato de accidentes personales
64	CT00064	Contrato de incendios
65	CT00065	Contrato de equipos electronicos
66	CT00066	Contrato de vida
67	CT00067	Contrato de credito y caucion
68	CT00068	Contrato de responsabilidad civil
69	CT00069	Contrato de automovil
70	CT00070	Contrato de responsabilidad civil
71	CT00071	Contrato de salud
72	CT00072	Contrato de accidentes personales
73	CT00073	Contrato de credito y caucion
74	CT00074	Contrato de salud
75	CT00075	Contrato de equipos electronicos
76	CT00076	Contrato de robo
77	CT00077	Contrato de asistencia educativa
78	CT00078	Contrato de automovil
79	CT00079	Contrato de hogar
80	CT00080	Contrato de incendios
81	CT00081	Contrato de robo
82	CT00082	Contrato de credito y caucion
83	CT00083	Contrato de robo
84	CT00084	Contrato de mascotas
85	CT00085	Contrato de automovil
86	CT00086	Contrato de salud
87	CT00087	Contrato de credito y caucion
88	CT00088	Contrato de credito y caucion
89	CT00089	Contrato de vida
90	CT00090	Contrato de equipos electronicos
91	CT00091	Contrato de accidentes personales
92	CT00092	Contrato de equipos electronicos
93	CT00093	Contrato de vida
94	CT00094	Contrato de hogar
95	CT00095	Contrato de vida
96	CT00096	Contrato de vida
97	CT00097	Contrato de equipos electronicos
98	CT00098	Contrato de fianzas
99	CT00099	Contrato de transporte de carga
100	CT00100	Contrato de incendios
101	CT00101	Contrato de equipos electronicos
102	CT00102	Contrato de fianzas
103	CT00103	Contrato de incendios
104	CT00104	Contrato de salud
105	CT00105	Contrato de incendios
106	CT00106	Contrato de robo
107	CT00107	Contrato de vida
108	CT00108	Contrato de fianzas
109	CT00109	Contrato de credito y caucion
110	CT00110	Contrato de hogar
111	CT00111	Contrato de hogar
112	CT00112	Contrato de credito y caucion
113	CT00113	Contrato de fianzas
114	CT00114	Contrato de hogar
115	CT00115	Contrato de mascotas
116	CT00116	Contrato de equipos electronicos
117	CT00117	Contrato de vida
118	CT00118	Contrato de fianzas
119	CT00119	Contrato de accidentes personales
120	CT00120	Contrato de automovil
121	CT00121	Contrato de hogar
122	CT00122	Contrato de asistencia educativa
123	CT00123	Contrato de equipos electronicos
124	CT00124	Contrato de vida
125	CT00125	Contrato de accidentes personales
126	CT00126	Contrato de equipos electronicos
127	CT00127	Contrato de automovil
128	CT00128	Contrato de salud
129	CT00129	Contrato de vida
130	CT00130	Contrato de credito y caucion
131	CT00131	Contrato de responsabilidad civil
132	CT00132	Contrato de robo
133	CT00133	Contrato de viaje
134	CT00134	Contrato de credito y caucion
135	CT00135	Contrato de equipos electronicos
136	CT00136	Contrato de mascotas
137	CT00137	Contrato de transporte de carga
138	CT00138	Contrato de equipos electronicos
139	CT00139	Contrato de robo
140	CT00140	Contrato de credito y caucion
141	CT00141	Contrato de incendios
142	CT00142	Contrato de asistencia educativa
143	CT00143	Contrato de transporte de carga
144	CT00144	Contrato de equipos electronicos
145	CT00145	Contrato de mascotas
146	CT00146	Contrato de credito y caucion
147	CT00147	Contrato de fianzas
148	CT00148	Contrato de mascotas
149	CT00149	Contrato de mascotas
150	CT00150	Contrato de hogar
151	CT00151	Contrato de automovil
152	CT00152	Contrato de viaje
153	CT00153	Contrato de automovil
154	CT00154	Contrato de transporte de carga
155	CT00155	Contrato de fianzas
156	CT00156	Contrato de salud
157	CT00157	Contrato de incendios
158	CT00158	Contrato de hogar
159	CT00159	Contrato de asistencia educativa
160	CT00160	Contrato de salud
161	CT00161	Contrato de hogar
162	CT00162	Contrato de accidentes personales
163	CT00163	Contrato de accidentes personales
164	CT00164	Contrato de viaje
165	CT00165	Contrato de transporte de carga
166	CT00166	Contrato de robo
167	CT00167	Contrato de asistencia educativa
168	CT00168	Contrato de asistencia educativa
169	CT00169	Contrato de accidentes personales
170	CT00170	Contrato de salud
171	CT00171	Contrato de fianzas
172	CT00172	Contrato de accidentes personales
173	CT00173	Contrato de equipos electronicos
174	CT00174	Contrato de hogar
175	CT00175	Contrato de vida
176	CT00176	Contrato de credito y caucion
177	CT00177	Contrato de accidentes personales
178	CT00178	Contrato de credito y caucion
179	CT00179	Contrato de automovil
180	CT00180	Contrato de credito y caucion
181	CT00181	Contrato de transporte de carga
182	CT00182	Contrato de hogar
183	CT00183	Contrato de equipos electronicos
184	CT00184	Contrato de asistencia educativa
185	CT00185	Contrato de mascotas
186	CT00186	Contrato de hogar
187	CT00187	Contrato de fianzas
188	CT00188	Contrato de equipos electronicos
189	CT00189	Contrato de hogar
190	CT00190	Contrato de transporte de carga
191	CT00191	Contrato de salud
192	CT00192	Contrato de salud
193	CT00193	Contrato de viaje
194	CT00194	Contrato de accidentes personales
195	CT00195	Contrato de robo
196	CT00196	Contrato de asistencia educativa
197	CT00197	Contrato de robo
198	CT00198	Contrato de mascotas
199	CT00199	Contrato de asistencia educativa
200	CT00200	Contrato de hogar
201	CT00201	Contrato de robo
202	CT00202	Contrato de asistencia educativa
203	CT00203	Contrato de fianzas
204	CT00204	Contrato de incendios
205	CT00205	Contrato de accidentes personales
206	CT00206	Contrato de mascotas
207	CT00207	Contrato de fianzas
208	CT00208	Contrato de mascotas
209	CT00209	Contrato de equipos electronicos
210	CT00210	Contrato de asistencia educativa
211	CT00211	Contrato de mascotas
212	CT00212	Contrato de vida
213	CT00213	Contrato de viaje
214	CT00214	Contrato de credito y caucion
215	CT00215	Contrato de transporte de carga
216	CT00216	Contrato de responsabilidad civil
217	CT00217	Contrato de viaje
218	CT00218	Contrato de incendios
219	CT00219	Contrato de salud
220	CT00220	Contrato de automovil
221	CT00221	Contrato de transporte de carga
222	CT00222	Contrato de responsabilidad civil
223	CT00223	Contrato de robo
224	CT00224	Contrato de salud
225	CT00225	Contrato de viaje
226	CT00226	Contrato de credito y caucion
227	CT00227	Contrato de equipos electronicos
228	CT00228	Contrato de viaje
229	CT00229	Contrato de fianzas
230	CT00230	Contrato de accidentes personales
231	CT00231	Contrato de vida
232	CT00232	Contrato de transporte de carga
233	CT00233	Contrato de mascotas
234	CT00234	Contrato de fianzas
235	CT00235	Contrato de mascotas
236	CT00236	Contrato de hogar
237	CT00237	Contrato de incendios
238	CT00238	Contrato de viaje
239	CT00239	Contrato de fianzas
240	CT00240	Contrato de automovil
241	CT00241	Contrato de responsabilidad civil
242	CT00242	Contrato de hogar
243	CT00243	Contrato de incendios
244	CT00244	Contrato de transporte de carga
245	CT00245	Contrato de asistencia educativa
246	CT00246	Contrato de incendios
247	CT00247	Contrato de mascotas
248	CT00248	Contrato de transporte de carga
249	CT00249	Contrato de mascotas
250	CT00250	Contrato de mascotas
251	CT00251	Contrato de credito y caucion
252	CT00252	Contrato de viaje
253	CT00253	Contrato de transporte de carga
254	CT00254	Contrato de equipos electronicos
255	CT00255	Contrato de responsabilidad civil
256	CT00256	Contrato de transporte de carga
257	CT00257	Contrato de automovil
258	CT00258	Contrato de accidentes personales
259	CT00259	Contrato de viaje
260	CT00260	Contrato de fianzas
261	CT00261	Contrato de incendios
262	CT00262	Contrato de mascotas
263	CT00263	Contrato de salud
264	CT00264	Contrato de salud
265	CT00265	Contrato de transporte de carga
266	CT00266	Contrato de viaje
267	CT00267	Contrato de viaje
268	CT00268	Contrato de credito y caucion
269	CT00269	Contrato de viaje
270	CT00270	Contrato de vida
271	CT00271	Contrato de salud
272	CT00272	Contrato de equipos electronicos
273	CT00273	Contrato de hogar
274	CT00274	Contrato de robo
275	CT00275	Contrato de responsabilidad civil
276	CT00276	Contrato de equipos electronicos
277	CT00277	Contrato de viaje
278	CT00278	Contrato de fianzas
279	CT00279	Contrato de asistencia educativa
280	CT00280	Contrato de credito y caucion
281	CT00281	Contrato de transporte de carga
282	CT00282	Contrato de hogar
283	CT00283	Contrato de mascotas
284	CT00284	Contrato de robo
285	CT00285	Contrato de equipos electronicos
286	CT00286	Contrato de mascotas
287	CT00287	Contrato de fianzas
288	CT00288	Contrato de mascotas
289	CT00289	Contrato de salud
290	CT00290	Contrato de equipos electronicos
291	CT00291	Contrato de mascotas
292	CT00292	Contrato de salud
293	CT00293	Contrato de vida
294	CT00294	Contrato de viaje
295	CT00295	Contrato de salud
296	CT00296	Contrato de asistencia educativa
297	CT00297	Contrato de salud
298	CT00298	Contrato de responsabilidad civil
299	CT00299	Contrato de robo
300	CT00300	Contrato de accidentes personales
301	CT00301	Contrato de robo
302	CT00302	Contrato de accidentes personales
303	CT00303	Contrato de viaje
304	CT00304	Contrato de vida
305	CT00305	Contrato de robo
306	CT00306	Contrato de automovil
307	CT00307	Contrato de salud
308	CT00308	Contrato de mascotas
309	CT00309	Contrato de responsabilidad civil
310	CT00310	Contrato de vida
311	CT00311	Contrato de credito y caucion
312	CT00312	Contrato de asistencia educativa
313	CT00313	Contrato de robo
314	CT00314	Contrato de transporte de carga
315	CT00315	Contrato de credito y caucion
316	CT00316	Contrato de asistencia educativa
317	CT00317	Contrato de automovil
318	CT00318	Contrato de viaje
319	CT00319	Contrato de accidentes personales
320	CT00320	Contrato de salud
321	CT00321	Contrato de asistencia educativa
322	CT00322	Contrato de incendios
323	CT00323	Contrato de automovil
324	CT00324	Contrato de fianzas
325	CT00325	Contrato de viaje
326	CT00326	Contrato de asistencia educativa
327	CT00327	Contrato de responsabilidad civil
328	CT00328	Contrato de vida
329	CT00329	Contrato de transporte de carga
330	CT00330	Contrato de mascotas
331	CT00331	Contrato de equipos electronicos
332	CT00332	Contrato de robo
333	CT00333	Contrato de vida
334	CT00334	Contrato de asistencia educativa
335	CT00335	Contrato de vida
336	CT00336	Contrato de vida
337	CT00337	Contrato de fianzas
338	CT00338	Contrato de salud
339	CT00339	Contrato de asistencia educativa
340	CT00340	Contrato de vida
341	CT00341	Contrato de viaje
342	CT00342	Contrato de fianzas
343	CT00343	Contrato de robo
344	CT00344	Contrato de mascotas
345	CT00345	Contrato de vida
346	CT00346	Contrato de asistencia educativa
347	CT00347	Contrato de incendios
348	CT00348	Contrato de accidentes personales
349	CT00349	Contrato de hogar
350	CT00350	Contrato de credito y caucion
351	CT00351	Contrato de responsabilidad civil
352	CT00352	Contrato de mascotas
353	CT00353	Contrato de equipos electronicos
354	CT00354	Contrato de accidentes personales
355	CT00355	Contrato de asistencia educativa
356	CT00356	Contrato de incendios
357	CT00357	Contrato de fianzas
358	CT00358	Contrato de fianzas
359	CT00359	Contrato de accidentes personales
360	CT00360	Contrato de hogar
361	CT00361	Contrato de automovil
362	CT00362	Contrato de automovil
363	CT00363	Contrato de automovil
364	CT00364	Contrato de vida
365	CT00365	Contrato de credito y caucion
366	CT00366	Contrato de accidentes personales
367	CT00367	Contrato de salud
368	CT00368	Contrato de transporte de carga
369	CT00369	Contrato de automovil
370	CT00370	Contrato de incendios
371	CT00371	Contrato de accidentes personales
372	CT00372	Contrato de vida
373	CT00373	Contrato de asistencia educativa
374	CT00374	Contrato de asistencia educativa
375	CT00375	Contrato de mascotas
376	CT00376	Contrato de fianzas
377	CT00377	Contrato de hogar
378	CT00378	Contrato de viaje
379	CT00379	Contrato de automovil
380	CT00380	Contrato de hogar
381	CT00381	Contrato de credito y caucion
382	CT00382	Contrato de credito y caucion
383	CT00383	Contrato de automovil
384	CT00384	Contrato de incendios
385	CT00385	Contrato de credito y caucion
386	CT00386	Contrato de viaje
387	CT00387	Contrato de transporte de carga
388	CT00388	Contrato de salud
389	CT00389	Contrato de credito y caucion
390	CT00390	Contrato de salud
391	CT00391	Contrato de responsabilidad civil
392	CT00392	Contrato de accidentes personales
393	CT00393	Contrato de credito y caucion
394	CT00394	Contrato de vida
395	CT00395	Contrato de viaje
396	CT00396	Contrato de asistencia educativa
397	CT00397	Contrato de vida
398	CT00398	Contrato de automovil
399	CT00399	Contrato de asistencia educativa
400	CT00400	Contrato de fianzas
\.


--
-- Data for Name: dim_estado_contrato; Type: TABLE DATA; Schema: seguro_dw_g30124802; Owner: postgres
--

COPY seguro_dw_g30124802.dim_estado_contrato (sk_dim_estado, cod_estado, descrip_estado) FROM stdin;
1	AC	Activo
2	VE	Vencido
3	SU	Suspendido
\.


--
-- Data for Name: dim_evaluacion_servicio; Type: TABLE DATA; Schema: seguro_dw_g30124802; Owner: postgres
--

COPY seguro_dw_g30124802.dim_evaluacion_servicio (sk_dim_evaluacion, cod_evaluacion, nb_descrip) FROM stdin;
1	1	Malo
2	2	Regular
3	3	Bueno
4	4	Muy Bueno
5	5	Excelente
\.


--
-- Data for Name: dim_producto; Type: TABLE DATA; Schema: seguro_dw_g30124802; Owner: postgres
--

COPY seguro_dw_g30124802.dim_producto (sk_dim_producto, cod_producto, nb_producto, descrip_producto, cod_tipo_producto, nb_tipo_producto, calificacion) FROM stdin;
1	P01	Automovil	Poliza de seguro de automovil	TP02	Danos	5
2	P02	Salud	Poliza de seguro de salud	TP01	Personales	3
3	P03	Vida	Poliza de seguro de vida	TP01	Personales	4
4	P04	Hogar	Poliza de seguro de hogar	TP03	Patrimoniales	3
5	P05	Incendios	Poliza de seguro de incendios	TP03	Patrimoniales	5
6	P06	Credito y Caucion	Poliza de seguro de credito y caucion	TP03	Patrimoniales	5
7	P07	Robo	Poliza de seguro de robo	TP02	Danos	5
8	P08	Accidentes Personales	Poliza de seguro de accidentes personales	TP01	Personales	4
9	P09	Viaje	Poliza de seguro de viaje	TP01	Personales	4
10	P10	Responsabilidad Civil	Poliza de seguro de responsabilidad civil	TP02	Danos	5
11	P11	Equipos Electronicos	Poliza de seguro de equipos electronicos	TP03	Patrimoniales	5
12	P12	Transporte de Carga	Poliza de seguro de transporte de carga	TP02	Danos	4
13	P13	Fianzas	Poliza de seguro de fianzas	TP04	Prestacion de Servicios	3
14	P14	Mascotas	Poliza de seguro de mascotas	TP01	Personales	4
15	P15	Asistencia Educativa	Poliza de seguro de asistencia educativa	TP04	Prestacion de Servicios	4
\.


--
-- Data for Name: dim_siniestro; Type: TABLE DATA; Schema: seguro_dw_g30124802; Owner: postgres
--

COPY seguro_dw_g30124802.dim_siniestro (sk_dim_siniestro, nro_siniestro, descrip_siniestro) FROM stdin;
1	SN01	Choque vehicular
2	SN02	Robo total
3	SN03	Incendio
4	SN04	Danos por agua
5	SN05	Accidente personal
6	SN06	Robo parcial
7	SN07	Fenomeno natural
\.


--
-- Data for Name: dim_sucursal; Type: TABLE DATA; Schema: seguro_dw_g30124802; Owner: postgres
--

COPY seguro_dw_g30124802.dim_sucursal (sk_dim_sucursal, cod_sucursal, nb_sucursal, cod_ciudad, nb_ciudad, cod_pais, nb_pais) FROM stdin;
1	S01	Sucursal Caracas	CAR	Caracas	VE	Venezuela
2	S02	Sucursal Zulia	MAR	Maracaibo	VE	Venezuela
3	S03	Sucursal Valencia	VAL	Valencia	VE	Venezuela
4	S04	Sucursal Lara	BQT	Barquisimeto	VE	Venezuela
5	S05	Sucursal Guayana	GUA	Ciudad Guayana	VE	Venezuela
6	S06	Sucursal Aragua	MCY	Maracay	VE	Venezuela
7	S07	Sucursal Andes	MER	Merida	VE	Venezuela
8	S08	Sucursal Bogota	BOG	Bogota	CO	Colombia
\.


--
-- Data for Name: dim_tiempo; Type: TABLE DATA; Schema: seguro_dw_g30124802; Owner: postgres
--

COPY seguro_dw_g30124802.dim_tiempo (sk_dim_tiempo, cod_annio, cod_mes, cod_dia, desc_mes, desc_trimestre, desc_semestre, fecha_completa) FROM stdin;
20220101	2022	1	1	Enero	Q1	S1	2022-01-01
20220102	2022	1	2	Enero	Q1	S1	2022-01-02
20220103	2022	1	3	Enero	Q1	S1	2022-01-03
20220104	2022	1	4	Enero	Q1	S1	2022-01-04
20220105	2022	1	5	Enero	Q1	S1	2022-01-05
20220106	2022	1	6	Enero	Q1	S1	2022-01-06
20220107	2022	1	7	Enero	Q1	S1	2022-01-07
20220108	2022	1	8	Enero	Q1	S1	2022-01-08
20220109	2022	1	9	Enero	Q1	S1	2022-01-09
20220110	2022	1	10	Enero	Q1	S1	2022-01-10
20220111	2022	1	11	Enero	Q1	S1	2022-01-11
20220112	2022	1	12	Enero	Q1	S1	2022-01-12
20220113	2022	1	13	Enero	Q1	S1	2022-01-13
20220114	2022	1	14	Enero	Q1	S1	2022-01-14
20220115	2022	1	15	Enero	Q1	S1	2022-01-15
20220116	2022	1	16	Enero	Q1	S1	2022-01-16
20220117	2022	1	17	Enero	Q1	S1	2022-01-17
20220118	2022	1	18	Enero	Q1	S1	2022-01-18
20220119	2022	1	19	Enero	Q1	S1	2022-01-19
20220120	2022	1	20	Enero	Q1	S1	2022-01-20
20220121	2022	1	21	Enero	Q1	S1	2022-01-21
20220122	2022	1	22	Enero	Q1	S1	2022-01-22
20220123	2022	1	23	Enero	Q1	S1	2022-01-23
20220124	2022	1	24	Enero	Q1	S1	2022-01-24
20220125	2022	1	25	Enero	Q1	S1	2022-01-25
20220126	2022	1	26	Enero	Q1	S1	2022-01-26
20220127	2022	1	27	Enero	Q1	S1	2022-01-27
20220128	2022	1	28	Enero	Q1	S1	2022-01-28
20220129	2022	1	29	Enero	Q1	S1	2022-01-29
20220130	2022	1	30	Enero	Q1	S1	2022-01-30
20220131	2022	1	31	Enero	Q1	S1	2022-01-31
20220201	2022	2	1	Febrero	Q1	S1	2022-02-01
20220202	2022	2	2	Febrero	Q1	S1	2022-02-02
20220203	2022	2	3	Febrero	Q1	S1	2022-02-03
20220204	2022	2	4	Febrero	Q1	S1	2022-02-04
20220205	2022	2	5	Febrero	Q1	S1	2022-02-05
20220206	2022	2	6	Febrero	Q1	S1	2022-02-06
20220207	2022	2	7	Febrero	Q1	S1	2022-02-07
20220208	2022	2	8	Febrero	Q1	S1	2022-02-08
20220209	2022	2	9	Febrero	Q1	S1	2022-02-09
20220210	2022	2	10	Febrero	Q1	S1	2022-02-10
20220211	2022	2	11	Febrero	Q1	S1	2022-02-11
20220212	2022	2	12	Febrero	Q1	S1	2022-02-12
20220213	2022	2	13	Febrero	Q1	S1	2022-02-13
20220214	2022	2	14	Febrero	Q1	S1	2022-02-14
20220215	2022	2	15	Febrero	Q1	S1	2022-02-15
20220216	2022	2	16	Febrero	Q1	S1	2022-02-16
20220217	2022	2	17	Febrero	Q1	S1	2022-02-17
20220218	2022	2	18	Febrero	Q1	S1	2022-02-18
20220219	2022	2	19	Febrero	Q1	S1	2022-02-19
20220220	2022	2	20	Febrero	Q1	S1	2022-02-20
20220221	2022	2	21	Febrero	Q1	S1	2022-02-21
20220222	2022	2	22	Febrero	Q1	S1	2022-02-22
20220223	2022	2	23	Febrero	Q1	S1	2022-02-23
20220224	2022	2	24	Febrero	Q1	S1	2022-02-24
20220225	2022	2	25	Febrero	Q1	S1	2022-02-25
20220226	2022	2	26	Febrero	Q1	S1	2022-02-26
20220227	2022	2	27	Febrero	Q1	S1	2022-02-27
20220228	2022	2	28	Febrero	Q1	S1	2022-02-28
20220301	2022	3	1	Marzo	Q1	S1	2022-03-01
20220302	2022	3	2	Marzo	Q1	S1	2022-03-02
20220303	2022	3	3	Marzo	Q1	S1	2022-03-03
20220304	2022	3	4	Marzo	Q1	S1	2022-03-04
20220305	2022	3	5	Marzo	Q1	S1	2022-03-05
20220306	2022	3	6	Marzo	Q1	S1	2022-03-06
20220307	2022	3	7	Marzo	Q1	S1	2022-03-07
20220308	2022	3	8	Marzo	Q1	S1	2022-03-08
20220309	2022	3	9	Marzo	Q1	S1	2022-03-09
20220310	2022	3	10	Marzo	Q1	S1	2022-03-10
20220311	2022	3	11	Marzo	Q1	S1	2022-03-11
20220312	2022	3	12	Marzo	Q1	S1	2022-03-12
20220313	2022	3	13	Marzo	Q1	S1	2022-03-13
20220314	2022	3	14	Marzo	Q1	S1	2022-03-14
20220315	2022	3	15	Marzo	Q1	S1	2022-03-15
20220316	2022	3	16	Marzo	Q1	S1	2022-03-16
20220317	2022	3	17	Marzo	Q1	S1	2022-03-17
20220318	2022	3	18	Marzo	Q1	S1	2022-03-18
20220319	2022	3	19	Marzo	Q1	S1	2022-03-19
20220320	2022	3	20	Marzo	Q1	S1	2022-03-20
20220321	2022	3	21	Marzo	Q1	S1	2022-03-21
20220322	2022	3	22	Marzo	Q1	S1	2022-03-22
20220323	2022	3	23	Marzo	Q1	S1	2022-03-23
20220324	2022	3	24	Marzo	Q1	S1	2022-03-24
20220325	2022	3	25	Marzo	Q1	S1	2022-03-25
20220326	2022	3	26	Marzo	Q1	S1	2022-03-26
20220327	2022	3	27	Marzo	Q1	S1	2022-03-27
20220328	2022	3	28	Marzo	Q1	S1	2022-03-28
20220329	2022	3	29	Marzo	Q1	S1	2022-03-29
20220330	2022	3	30	Marzo	Q1	S1	2022-03-30
20220331	2022	3	31	Marzo	Q1	S1	2022-03-31
20220401	2022	4	1	Abril	Q2	S1	2022-04-01
20220402	2022	4	2	Abril	Q2	S1	2022-04-02
20220403	2022	4	3	Abril	Q2	S1	2022-04-03
20220404	2022	4	4	Abril	Q2	S1	2022-04-04
20220405	2022	4	5	Abril	Q2	S1	2022-04-05
20220406	2022	4	6	Abril	Q2	S1	2022-04-06
20220407	2022	4	7	Abril	Q2	S1	2022-04-07
20220408	2022	4	8	Abril	Q2	S1	2022-04-08
20220409	2022	4	9	Abril	Q2	S1	2022-04-09
20220410	2022	4	10	Abril	Q2	S1	2022-04-10
20220411	2022	4	11	Abril	Q2	S1	2022-04-11
20220412	2022	4	12	Abril	Q2	S1	2022-04-12
20220413	2022	4	13	Abril	Q2	S1	2022-04-13
20220414	2022	4	14	Abril	Q2	S1	2022-04-14
20220415	2022	4	15	Abril	Q2	S1	2022-04-15
20220416	2022	4	16	Abril	Q2	S1	2022-04-16
20220417	2022	4	17	Abril	Q2	S1	2022-04-17
20220418	2022	4	18	Abril	Q2	S1	2022-04-18
20220419	2022	4	19	Abril	Q2	S1	2022-04-19
20220420	2022	4	20	Abril	Q2	S1	2022-04-20
20220421	2022	4	21	Abril	Q2	S1	2022-04-21
20220422	2022	4	22	Abril	Q2	S1	2022-04-22
20220423	2022	4	23	Abril	Q2	S1	2022-04-23
20220424	2022	4	24	Abril	Q2	S1	2022-04-24
20220425	2022	4	25	Abril	Q2	S1	2022-04-25
20220426	2022	4	26	Abril	Q2	S1	2022-04-26
20220427	2022	4	27	Abril	Q2	S1	2022-04-27
20220428	2022	4	28	Abril	Q2	S1	2022-04-28
20220429	2022	4	29	Abril	Q2	S1	2022-04-29
20220430	2022	4	30	Abril	Q2	S1	2022-04-30
20220501	2022	5	1	Mayo	Q2	S1	2022-05-01
20220502	2022	5	2	Mayo	Q2	S1	2022-05-02
20220503	2022	5	3	Mayo	Q2	S1	2022-05-03
20220504	2022	5	4	Mayo	Q2	S1	2022-05-04
20220505	2022	5	5	Mayo	Q2	S1	2022-05-05
20220506	2022	5	6	Mayo	Q2	S1	2022-05-06
20220507	2022	5	7	Mayo	Q2	S1	2022-05-07
20220508	2022	5	8	Mayo	Q2	S1	2022-05-08
20220509	2022	5	9	Mayo	Q2	S1	2022-05-09
20220510	2022	5	10	Mayo	Q2	S1	2022-05-10
20220511	2022	5	11	Mayo	Q2	S1	2022-05-11
20220512	2022	5	12	Mayo	Q2	S1	2022-05-12
20220513	2022	5	13	Mayo	Q2	S1	2022-05-13
20220514	2022	5	14	Mayo	Q2	S1	2022-05-14
20220515	2022	5	15	Mayo	Q2	S1	2022-05-15
20220516	2022	5	16	Mayo	Q2	S1	2022-05-16
20220517	2022	5	17	Mayo	Q2	S1	2022-05-17
20220518	2022	5	18	Mayo	Q2	S1	2022-05-18
20220519	2022	5	19	Mayo	Q2	S1	2022-05-19
20220520	2022	5	20	Mayo	Q2	S1	2022-05-20
20220521	2022	5	21	Mayo	Q2	S1	2022-05-21
20220522	2022	5	22	Mayo	Q2	S1	2022-05-22
20220523	2022	5	23	Mayo	Q2	S1	2022-05-23
20220524	2022	5	24	Mayo	Q2	S1	2022-05-24
20220525	2022	5	25	Mayo	Q2	S1	2022-05-25
20220526	2022	5	26	Mayo	Q2	S1	2022-05-26
20220527	2022	5	27	Mayo	Q2	S1	2022-05-27
20220528	2022	5	28	Mayo	Q2	S1	2022-05-28
20220529	2022	5	29	Mayo	Q2	S1	2022-05-29
20220530	2022	5	30	Mayo	Q2	S1	2022-05-30
20220531	2022	5	31	Mayo	Q2	S1	2022-05-31
20220601	2022	6	1	Junio	Q2	S1	2022-06-01
20220602	2022	6	2	Junio	Q2	S1	2022-06-02
20220603	2022	6	3	Junio	Q2	S1	2022-06-03
20220604	2022	6	4	Junio	Q2	S1	2022-06-04
20220605	2022	6	5	Junio	Q2	S1	2022-06-05
20220606	2022	6	6	Junio	Q2	S1	2022-06-06
20220607	2022	6	7	Junio	Q2	S1	2022-06-07
20220608	2022	6	8	Junio	Q2	S1	2022-06-08
20220609	2022	6	9	Junio	Q2	S1	2022-06-09
20220610	2022	6	10	Junio	Q2	S1	2022-06-10
20220611	2022	6	11	Junio	Q2	S1	2022-06-11
20220612	2022	6	12	Junio	Q2	S1	2022-06-12
20220613	2022	6	13	Junio	Q2	S1	2022-06-13
20220614	2022	6	14	Junio	Q2	S1	2022-06-14
20220615	2022	6	15	Junio	Q2	S1	2022-06-15
20220616	2022	6	16	Junio	Q2	S1	2022-06-16
20220617	2022	6	17	Junio	Q2	S1	2022-06-17
20220618	2022	6	18	Junio	Q2	S1	2022-06-18
20220619	2022	6	19	Junio	Q2	S1	2022-06-19
20220620	2022	6	20	Junio	Q2	S1	2022-06-20
20220621	2022	6	21	Junio	Q2	S1	2022-06-21
20220622	2022	6	22	Junio	Q2	S1	2022-06-22
20220623	2022	6	23	Junio	Q2	S1	2022-06-23
20220624	2022	6	24	Junio	Q2	S1	2022-06-24
20220625	2022	6	25	Junio	Q2	S1	2022-06-25
20220626	2022	6	26	Junio	Q2	S1	2022-06-26
20220627	2022	6	27	Junio	Q2	S1	2022-06-27
20220628	2022	6	28	Junio	Q2	S1	2022-06-28
20220629	2022	6	29	Junio	Q2	S1	2022-06-29
20220630	2022	6	30	Junio	Q2	S1	2022-06-30
20220701	2022	7	1	Julio	Q3	S2	2022-07-01
20220702	2022	7	2	Julio	Q3	S2	2022-07-02
20220703	2022	7	3	Julio	Q3	S2	2022-07-03
20220704	2022	7	4	Julio	Q3	S2	2022-07-04
20220705	2022	7	5	Julio	Q3	S2	2022-07-05
20220706	2022	7	6	Julio	Q3	S2	2022-07-06
20220707	2022	7	7	Julio	Q3	S2	2022-07-07
20220708	2022	7	8	Julio	Q3	S2	2022-07-08
20220709	2022	7	9	Julio	Q3	S2	2022-07-09
20220710	2022	7	10	Julio	Q3	S2	2022-07-10
20220711	2022	7	11	Julio	Q3	S2	2022-07-11
20220712	2022	7	12	Julio	Q3	S2	2022-07-12
20220713	2022	7	13	Julio	Q3	S2	2022-07-13
20220714	2022	7	14	Julio	Q3	S2	2022-07-14
20220715	2022	7	15	Julio	Q3	S2	2022-07-15
20220716	2022	7	16	Julio	Q3	S2	2022-07-16
20220717	2022	7	17	Julio	Q3	S2	2022-07-17
20220718	2022	7	18	Julio	Q3	S2	2022-07-18
20220719	2022	7	19	Julio	Q3	S2	2022-07-19
20220720	2022	7	20	Julio	Q3	S2	2022-07-20
20220721	2022	7	21	Julio	Q3	S2	2022-07-21
20220722	2022	7	22	Julio	Q3	S2	2022-07-22
20220723	2022	7	23	Julio	Q3	S2	2022-07-23
20220724	2022	7	24	Julio	Q3	S2	2022-07-24
20220725	2022	7	25	Julio	Q3	S2	2022-07-25
20220726	2022	7	26	Julio	Q3	S2	2022-07-26
20220727	2022	7	27	Julio	Q3	S2	2022-07-27
20220728	2022	7	28	Julio	Q3	S2	2022-07-28
20220729	2022	7	29	Julio	Q3	S2	2022-07-29
20220730	2022	7	30	Julio	Q3	S2	2022-07-30
20220731	2022	7	31	Julio	Q3	S2	2022-07-31
20220801	2022	8	1	Agosto	Q3	S2	2022-08-01
20220802	2022	8	2	Agosto	Q3	S2	2022-08-02
20220803	2022	8	3	Agosto	Q3	S2	2022-08-03
20220804	2022	8	4	Agosto	Q3	S2	2022-08-04
20220805	2022	8	5	Agosto	Q3	S2	2022-08-05
20220806	2022	8	6	Agosto	Q3	S2	2022-08-06
20220807	2022	8	7	Agosto	Q3	S2	2022-08-07
20220808	2022	8	8	Agosto	Q3	S2	2022-08-08
20220809	2022	8	9	Agosto	Q3	S2	2022-08-09
20220810	2022	8	10	Agosto	Q3	S2	2022-08-10
20220811	2022	8	11	Agosto	Q3	S2	2022-08-11
20220812	2022	8	12	Agosto	Q3	S2	2022-08-12
20220813	2022	8	13	Agosto	Q3	S2	2022-08-13
20220814	2022	8	14	Agosto	Q3	S2	2022-08-14
20220815	2022	8	15	Agosto	Q3	S2	2022-08-15
20220816	2022	8	16	Agosto	Q3	S2	2022-08-16
20220817	2022	8	17	Agosto	Q3	S2	2022-08-17
20220818	2022	8	18	Agosto	Q3	S2	2022-08-18
20220819	2022	8	19	Agosto	Q3	S2	2022-08-19
20220820	2022	8	20	Agosto	Q3	S2	2022-08-20
20220821	2022	8	21	Agosto	Q3	S2	2022-08-21
20220822	2022	8	22	Agosto	Q3	S2	2022-08-22
20220823	2022	8	23	Agosto	Q3	S2	2022-08-23
20220824	2022	8	24	Agosto	Q3	S2	2022-08-24
20220825	2022	8	25	Agosto	Q3	S2	2022-08-25
20220826	2022	8	26	Agosto	Q3	S2	2022-08-26
20220827	2022	8	27	Agosto	Q3	S2	2022-08-27
20220828	2022	8	28	Agosto	Q3	S2	2022-08-28
20220829	2022	8	29	Agosto	Q3	S2	2022-08-29
20220830	2022	8	30	Agosto	Q3	S2	2022-08-30
20220831	2022	8	31	Agosto	Q3	S2	2022-08-31
20220901	2022	9	1	Septiembre	Q3	S2	2022-09-01
20220902	2022	9	2	Septiembre	Q3	S2	2022-09-02
20220903	2022	9	3	Septiembre	Q3	S2	2022-09-03
20220904	2022	9	4	Septiembre	Q3	S2	2022-09-04
20220905	2022	9	5	Septiembre	Q3	S2	2022-09-05
20220906	2022	9	6	Septiembre	Q3	S2	2022-09-06
20220907	2022	9	7	Septiembre	Q3	S2	2022-09-07
20220908	2022	9	8	Septiembre	Q3	S2	2022-09-08
20220909	2022	9	9	Septiembre	Q3	S2	2022-09-09
20220910	2022	9	10	Septiembre	Q3	S2	2022-09-10
20220911	2022	9	11	Septiembre	Q3	S2	2022-09-11
20220912	2022	9	12	Septiembre	Q3	S2	2022-09-12
20220913	2022	9	13	Septiembre	Q3	S2	2022-09-13
20220914	2022	9	14	Septiembre	Q3	S2	2022-09-14
20220915	2022	9	15	Septiembre	Q3	S2	2022-09-15
20220916	2022	9	16	Septiembre	Q3	S2	2022-09-16
20220917	2022	9	17	Septiembre	Q3	S2	2022-09-17
20220918	2022	9	18	Septiembre	Q3	S2	2022-09-18
20220919	2022	9	19	Septiembre	Q3	S2	2022-09-19
20220920	2022	9	20	Septiembre	Q3	S2	2022-09-20
20220921	2022	9	21	Septiembre	Q3	S2	2022-09-21
20220922	2022	9	22	Septiembre	Q3	S2	2022-09-22
20220923	2022	9	23	Septiembre	Q3	S2	2022-09-23
20220924	2022	9	24	Septiembre	Q3	S2	2022-09-24
20220925	2022	9	25	Septiembre	Q3	S2	2022-09-25
20220926	2022	9	26	Septiembre	Q3	S2	2022-09-26
20220927	2022	9	27	Septiembre	Q3	S2	2022-09-27
20220928	2022	9	28	Septiembre	Q3	S2	2022-09-28
20220929	2022	9	29	Septiembre	Q3	S2	2022-09-29
20220930	2022	9	30	Septiembre	Q3	S2	2022-09-30
20221001	2022	10	1	Octubre	Q4	S2	2022-10-01
20221002	2022	10	2	Octubre	Q4	S2	2022-10-02
20221003	2022	10	3	Octubre	Q4	S2	2022-10-03
20221004	2022	10	4	Octubre	Q4	S2	2022-10-04
20221005	2022	10	5	Octubre	Q4	S2	2022-10-05
20221006	2022	10	6	Octubre	Q4	S2	2022-10-06
20221007	2022	10	7	Octubre	Q4	S2	2022-10-07
20221008	2022	10	8	Octubre	Q4	S2	2022-10-08
20221009	2022	10	9	Octubre	Q4	S2	2022-10-09
20221010	2022	10	10	Octubre	Q4	S2	2022-10-10
20221011	2022	10	11	Octubre	Q4	S2	2022-10-11
20221012	2022	10	12	Octubre	Q4	S2	2022-10-12
20221013	2022	10	13	Octubre	Q4	S2	2022-10-13
20221014	2022	10	14	Octubre	Q4	S2	2022-10-14
20221015	2022	10	15	Octubre	Q4	S2	2022-10-15
20221016	2022	10	16	Octubre	Q4	S2	2022-10-16
20221017	2022	10	17	Octubre	Q4	S2	2022-10-17
20221018	2022	10	18	Octubre	Q4	S2	2022-10-18
20221019	2022	10	19	Octubre	Q4	S2	2022-10-19
20221020	2022	10	20	Octubre	Q4	S2	2022-10-20
20221021	2022	10	21	Octubre	Q4	S2	2022-10-21
20221022	2022	10	22	Octubre	Q4	S2	2022-10-22
20221023	2022	10	23	Octubre	Q4	S2	2022-10-23
20221024	2022	10	24	Octubre	Q4	S2	2022-10-24
20221025	2022	10	25	Octubre	Q4	S2	2022-10-25
20221026	2022	10	26	Octubre	Q4	S2	2022-10-26
20221027	2022	10	27	Octubre	Q4	S2	2022-10-27
20221028	2022	10	28	Octubre	Q4	S2	2022-10-28
20221029	2022	10	29	Octubre	Q4	S2	2022-10-29
20221030	2022	10	30	Octubre	Q4	S2	2022-10-30
20221031	2022	10	31	Octubre	Q4	S2	2022-10-31
20221101	2022	11	1	Noviembre	Q4	S2	2022-11-01
20221102	2022	11	2	Noviembre	Q4	S2	2022-11-02
20221103	2022	11	3	Noviembre	Q4	S2	2022-11-03
20221104	2022	11	4	Noviembre	Q4	S2	2022-11-04
20221105	2022	11	5	Noviembre	Q4	S2	2022-11-05
20221106	2022	11	6	Noviembre	Q4	S2	2022-11-06
20221107	2022	11	7	Noviembre	Q4	S2	2022-11-07
20221108	2022	11	8	Noviembre	Q4	S2	2022-11-08
20221109	2022	11	9	Noviembre	Q4	S2	2022-11-09
20221110	2022	11	10	Noviembre	Q4	S2	2022-11-10
20221111	2022	11	11	Noviembre	Q4	S2	2022-11-11
20221112	2022	11	12	Noviembre	Q4	S2	2022-11-12
20221113	2022	11	13	Noviembre	Q4	S2	2022-11-13
20221114	2022	11	14	Noviembre	Q4	S2	2022-11-14
20221115	2022	11	15	Noviembre	Q4	S2	2022-11-15
20221116	2022	11	16	Noviembre	Q4	S2	2022-11-16
20221117	2022	11	17	Noviembre	Q4	S2	2022-11-17
20221118	2022	11	18	Noviembre	Q4	S2	2022-11-18
20221119	2022	11	19	Noviembre	Q4	S2	2022-11-19
20221120	2022	11	20	Noviembre	Q4	S2	2022-11-20
20221121	2022	11	21	Noviembre	Q4	S2	2022-11-21
20221122	2022	11	22	Noviembre	Q4	S2	2022-11-22
20221123	2022	11	23	Noviembre	Q4	S2	2022-11-23
20221124	2022	11	24	Noviembre	Q4	S2	2022-11-24
20221125	2022	11	25	Noviembre	Q4	S2	2022-11-25
20221126	2022	11	26	Noviembre	Q4	S2	2022-11-26
20221127	2022	11	27	Noviembre	Q4	S2	2022-11-27
20221128	2022	11	28	Noviembre	Q4	S2	2022-11-28
20221129	2022	11	29	Noviembre	Q4	S2	2022-11-29
20221130	2022	11	30	Noviembre	Q4	S2	2022-11-30
20221201	2022	12	1	Diciembre	Q4	S2	2022-12-01
20221202	2022	12	2	Diciembre	Q4	S2	2022-12-02
20221203	2022	12	3	Diciembre	Q4	S2	2022-12-03
20221204	2022	12	4	Diciembre	Q4	S2	2022-12-04
20221205	2022	12	5	Diciembre	Q4	S2	2022-12-05
20221206	2022	12	6	Diciembre	Q4	S2	2022-12-06
20221207	2022	12	7	Diciembre	Q4	S2	2022-12-07
20221208	2022	12	8	Diciembre	Q4	S2	2022-12-08
20221209	2022	12	9	Diciembre	Q4	S2	2022-12-09
20221210	2022	12	10	Diciembre	Q4	S2	2022-12-10
20221211	2022	12	11	Diciembre	Q4	S2	2022-12-11
20221212	2022	12	12	Diciembre	Q4	S2	2022-12-12
20221213	2022	12	13	Diciembre	Q4	S2	2022-12-13
20221214	2022	12	14	Diciembre	Q4	S2	2022-12-14
20221215	2022	12	15	Diciembre	Q4	S2	2022-12-15
20221216	2022	12	16	Diciembre	Q4	S2	2022-12-16
20221217	2022	12	17	Diciembre	Q4	S2	2022-12-17
20221218	2022	12	18	Diciembre	Q4	S2	2022-12-18
20221219	2022	12	19	Diciembre	Q4	S2	2022-12-19
20221220	2022	12	20	Diciembre	Q4	S2	2022-12-20
20221221	2022	12	21	Diciembre	Q4	S2	2022-12-21
20221222	2022	12	22	Diciembre	Q4	S2	2022-12-22
20221223	2022	12	23	Diciembre	Q4	S2	2022-12-23
20221224	2022	12	24	Diciembre	Q4	S2	2022-12-24
20221225	2022	12	25	Diciembre	Q4	S2	2022-12-25
20221226	2022	12	26	Diciembre	Q4	S2	2022-12-26
20221227	2022	12	27	Diciembre	Q4	S2	2022-12-27
20221228	2022	12	28	Diciembre	Q4	S2	2022-12-28
20221229	2022	12	29	Diciembre	Q4	S2	2022-12-29
20221230	2022	12	30	Diciembre	Q4	S2	2022-12-30
20221231	2022	12	31	Diciembre	Q4	S2	2022-12-31
20230101	2023	1	1	Enero	Q1	S1	2023-01-01
20230102	2023	1	2	Enero	Q1	S1	2023-01-02
20230103	2023	1	3	Enero	Q1	S1	2023-01-03
20230104	2023	1	4	Enero	Q1	S1	2023-01-04
20230105	2023	1	5	Enero	Q1	S1	2023-01-05
20230106	2023	1	6	Enero	Q1	S1	2023-01-06
20230107	2023	1	7	Enero	Q1	S1	2023-01-07
20230108	2023	1	8	Enero	Q1	S1	2023-01-08
20230109	2023	1	9	Enero	Q1	S1	2023-01-09
20230110	2023	1	10	Enero	Q1	S1	2023-01-10
20230111	2023	1	11	Enero	Q1	S1	2023-01-11
20230112	2023	1	12	Enero	Q1	S1	2023-01-12
20230113	2023	1	13	Enero	Q1	S1	2023-01-13
20230114	2023	1	14	Enero	Q1	S1	2023-01-14
20230115	2023	1	15	Enero	Q1	S1	2023-01-15
20230116	2023	1	16	Enero	Q1	S1	2023-01-16
20230117	2023	1	17	Enero	Q1	S1	2023-01-17
20230118	2023	1	18	Enero	Q1	S1	2023-01-18
20230119	2023	1	19	Enero	Q1	S1	2023-01-19
20230120	2023	1	20	Enero	Q1	S1	2023-01-20
20230121	2023	1	21	Enero	Q1	S1	2023-01-21
20230122	2023	1	22	Enero	Q1	S1	2023-01-22
20230123	2023	1	23	Enero	Q1	S1	2023-01-23
20230124	2023	1	24	Enero	Q1	S1	2023-01-24
20230125	2023	1	25	Enero	Q1	S1	2023-01-25
20230126	2023	1	26	Enero	Q1	S1	2023-01-26
20230127	2023	1	27	Enero	Q1	S1	2023-01-27
20230128	2023	1	28	Enero	Q1	S1	2023-01-28
20230129	2023	1	29	Enero	Q1	S1	2023-01-29
20230130	2023	1	30	Enero	Q1	S1	2023-01-30
20230131	2023	1	31	Enero	Q1	S1	2023-01-31
20230201	2023	2	1	Febrero	Q1	S1	2023-02-01
20230202	2023	2	2	Febrero	Q1	S1	2023-02-02
20230203	2023	2	3	Febrero	Q1	S1	2023-02-03
20230204	2023	2	4	Febrero	Q1	S1	2023-02-04
20230205	2023	2	5	Febrero	Q1	S1	2023-02-05
20230206	2023	2	6	Febrero	Q1	S1	2023-02-06
20230207	2023	2	7	Febrero	Q1	S1	2023-02-07
20230208	2023	2	8	Febrero	Q1	S1	2023-02-08
20230209	2023	2	9	Febrero	Q1	S1	2023-02-09
20230210	2023	2	10	Febrero	Q1	S1	2023-02-10
20230211	2023	2	11	Febrero	Q1	S1	2023-02-11
20230212	2023	2	12	Febrero	Q1	S1	2023-02-12
20230213	2023	2	13	Febrero	Q1	S1	2023-02-13
20230214	2023	2	14	Febrero	Q1	S1	2023-02-14
20230215	2023	2	15	Febrero	Q1	S1	2023-02-15
20230216	2023	2	16	Febrero	Q1	S1	2023-02-16
20230217	2023	2	17	Febrero	Q1	S1	2023-02-17
20230218	2023	2	18	Febrero	Q1	S1	2023-02-18
20230219	2023	2	19	Febrero	Q1	S1	2023-02-19
20230220	2023	2	20	Febrero	Q1	S1	2023-02-20
20230221	2023	2	21	Febrero	Q1	S1	2023-02-21
20230222	2023	2	22	Febrero	Q1	S1	2023-02-22
20230223	2023	2	23	Febrero	Q1	S1	2023-02-23
20230224	2023	2	24	Febrero	Q1	S1	2023-02-24
20230225	2023	2	25	Febrero	Q1	S1	2023-02-25
20230226	2023	2	26	Febrero	Q1	S1	2023-02-26
20230227	2023	2	27	Febrero	Q1	S1	2023-02-27
20230228	2023	2	28	Febrero	Q1	S1	2023-02-28
20230301	2023	3	1	Marzo	Q1	S1	2023-03-01
20230302	2023	3	2	Marzo	Q1	S1	2023-03-02
20230303	2023	3	3	Marzo	Q1	S1	2023-03-03
20230304	2023	3	4	Marzo	Q1	S1	2023-03-04
20230305	2023	3	5	Marzo	Q1	S1	2023-03-05
20230306	2023	3	6	Marzo	Q1	S1	2023-03-06
20230307	2023	3	7	Marzo	Q1	S1	2023-03-07
20230308	2023	3	8	Marzo	Q1	S1	2023-03-08
20230309	2023	3	9	Marzo	Q1	S1	2023-03-09
20230310	2023	3	10	Marzo	Q1	S1	2023-03-10
20230311	2023	3	11	Marzo	Q1	S1	2023-03-11
20230312	2023	3	12	Marzo	Q1	S1	2023-03-12
20230313	2023	3	13	Marzo	Q1	S1	2023-03-13
20230314	2023	3	14	Marzo	Q1	S1	2023-03-14
20230315	2023	3	15	Marzo	Q1	S1	2023-03-15
20230316	2023	3	16	Marzo	Q1	S1	2023-03-16
20230317	2023	3	17	Marzo	Q1	S1	2023-03-17
20230318	2023	3	18	Marzo	Q1	S1	2023-03-18
20230319	2023	3	19	Marzo	Q1	S1	2023-03-19
20230320	2023	3	20	Marzo	Q1	S1	2023-03-20
20230321	2023	3	21	Marzo	Q1	S1	2023-03-21
20230322	2023	3	22	Marzo	Q1	S1	2023-03-22
20230323	2023	3	23	Marzo	Q1	S1	2023-03-23
20230324	2023	3	24	Marzo	Q1	S1	2023-03-24
20230325	2023	3	25	Marzo	Q1	S1	2023-03-25
20230326	2023	3	26	Marzo	Q1	S1	2023-03-26
20230327	2023	3	27	Marzo	Q1	S1	2023-03-27
20230328	2023	3	28	Marzo	Q1	S1	2023-03-28
20230329	2023	3	29	Marzo	Q1	S1	2023-03-29
20230330	2023	3	30	Marzo	Q1	S1	2023-03-30
20230331	2023	3	31	Marzo	Q1	S1	2023-03-31
20230401	2023	4	1	Abril	Q2	S1	2023-04-01
20230402	2023	4	2	Abril	Q2	S1	2023-04-02
20230403	2023	4	3	Abril	Q2	S1	2023-04-03
20230404	2023	4	4	Abril	Q2	S1	2023-04-04
20230405	2023	4	5	Abril	Q2	S1	2023-04-05
20230406	2023	4	6	Abril	Q2	S1	2023-04-06
20230407	2023	4	7	Abril	Q2	S1	2023-04-07
20230408	2023	4	8	Abril	Q2	S1	2023-04-08
20230409	2023	4	9	Abril	Q2	S1	2023-04-09
20230410	2023	4	10	Abril	Q2	S1	2023-04-10
20230411	2023	4	11	Abril	Q2	S1	2023-04-11
20230412	2023	4	12	Abril	Q2	S1	2023-04-12
20230413	2023	4	13	Abril	Q2	S1	2023-04-13
20230414	2023	4	14	Abril	Q2	S1	2023-04-14
20230415	2023	4	15	Abril	Q2	S1	2023-04-15
20230416	2023	4	16	Abril	Q2	S1	2023-04-16
20230417	2023	4	17	Abril	Q2	S1	2023-04-17
20230418	2023	4	18	Abril	Q2	S1	2023-04-18
20230419	2023	4	19	Abril	Q2	S1	2023-04-19
20230420	2023	4	20	Abril	Q2	S1	2023-04-20
20230421	2023	4	21	Abril	Q2	S1	2023-04-21
20230422	2023	4	22	Abril	Q2	S1	2023-04-22
20230423	2023	4	23	Abril	Q2	S1	2023-04-23
20230424	2023	4	24	Abril	Q2	S1	2023-04-24
20230425	2023	4	25	Abril	Q2	S1	2023-04-25
20230426	2023	4	26	Abril	Q2	S1	2023-04-26
20230427	2023	4	27	Abril	Q2	S1	2023-04-27
20230428	2023	4	28	Abril	Q2	S1	2023-04-28
20230429	2023	4	29	Abril	Q2	S1	2023-04-29
20230430	2023	4	30	Abril	Q2	S1	2023-04-30
20230501	2023	5	1	Mayo	Q2	S1	2023-05-01
20230502	2023	5	2	Mayo	Q2	S1	2023-05-02
20230503	2023	5	3	Mayo	Q2	S1	2023-05-03
20230504	2023	5	4	Mayo	Q2	S1	2023-05-04
20230505	2023	5	5	Mayo	Q2	S1	2023-05-05
20230506	2023	5	6	Mayo	Q2	S1	2023-05-06
20230507	2023	5	7	Mayo	Q2	S1	2023-05-07
20230508	2023	5	8	Mayo	Q2	S1	2023-05-08
20230509	2023	5	9	Mayo	Q2	S1	2023-05-09
20230510	2023	5	10	Mayo	Q2	S1	2023-05-10
20230511	2023	5	11	Mayo	Q2	S1	2023-05-11
20230512	2023	5	12	Mayo	Q2	S1	2023-05-12
20230513	2023	5	13	Mayo	Q2	S1	2023-05-13
20230514	2023	5	14	Mayo	Q2	S1	2023-05-14
20230515	2023	5	15	Mayo	Q2	S1	2023-05-15
20230516	2023	5	16	Mayo	Q2	S1	2023-05-16
20230517	2023	5	17	Mayo	Q2	S1	2023-05-17
20230518	2023	5	18	Mayo	Q2	S1	2023-05-18
20230519	2023	5	19	Mayo	Q2	S1	2023-05-19
20230520	2023	5	20	Mayo	Q2	S1	2023-05-20
20230521	2023	5	21	Mayo	Q2	S1	2023-05-21
20230522	2023	5	22	Mayo	Q2	S1	2023-05-22
20230523	2023	5	23	Mayo	Q2	S1	2023-05-23
20230524	2023	5	24	Mayo	Q2	S1	2023-05-24
20230525	2023	5	25	Mayo	Q2	S1	2023-05-25
20230526	2023	5	26	Mayo	Q2	S1	2023-05-26
20230527	2023	5	27	Mayo	Q2	S1	2023-05-27
20230528	2023	5	28	Mayo	Q2	S1	2023-05-28
20230529	2023	5	29	Mayo	Q2	S1	2023-05-29
20230530	2023	5	30	Mayo	Q2	S1	2023-05-30
20230531	2023	5	31	Mayo	Q2	S1	2023-05-31
20230601	2023	6	1	Junio	Q2	S1	2023-06-01
20230602	2023	6	2	Junio	Q2	S1	2023-06-02
20230603	2023	6	3	Junio	Q2	S1	2023-06-03
20230604	2023	6	4	Junio	Q2	S1	2023-06-04
20230605	2023	6	5	Junio	Q2	S1	2023-06-05
20230606	2023	6	6	Junio	Q2	S1	2023-06-06
20230607	2023	6	7	Junio	Q2	S1	2023-06-07
20230608	2023	6	8	Junio	Q2	S1	2023-06-08
20230609	2023	6	9	Junio	Q2	S1	2023-06-09
20230610	2023	6	10	Junio	Q2	S1	2023-06-10
20230611	2023	6	11	Junio	Q2	S1	2023-06-11
20230612	2023	6	12	Junio	Q2	S1	2023-06-12
20230613	2023	6	13	Junio	Q2	S1	2023-06-13
20230614	2023	6	14	Junio	Q2	S1	2023-06-14
20230615	2023	6	15	Junio	Q2	S1	2023-06-15
20230616	2023	6	16	Junio	Q2	S1	2023-06-16
20230617	2023	6	17	Junio	Q2	S1	2023-06-17
20230618	2023	6	18	Junio	Q2	S1	2023-06-18
20230619	2023	6	19	Junio	Q2	S1	2023-06-19
20230620	2023	6	20	Junio	Q2	S1	2023-06-20
20230621	2023	6	21	Junio	Q2	S1	2023-06-21
20230622	2023	6	22	Junio	Q2	S1	2023-06-22
20230623	2023	6	23	Junio	Q2	S1	2023-06-23
20230624	2023	6	24	Junio	Q2	S1	2023-06-24
20230625	2023	6	25	Junio	Q2	S1	2023-06-25
20230626	2023	6	26	Junio	Q2	S1	2023-06-26
20230627	2023	6	27	Junio	Q2	S1	2023-06-27
20230628	2023	6	28	Junio	Q2	S1	2023-06-28
20230629	2023	6	29	Junio	Q2	S1	2023-06-29
20230630	2023	6	30	Junio	Q2	S1	2023-06-30
20230701	2023	7	1	Julio	Q3	S2	2023-07-01
20230702	2023	7	2	Julio	Q3	S2	2023-07-02
20230703	2023	7	3	Julio	Q3	S2	2023-07-03
20230704	2023	7	4	Julio	Q3	S2	2023-07-04
20230705	2023	7	5	Julio	Q3	S2	2023-07-05
20230706	2023	7	6	Julio	Q3	S2	2023-07-06
20230707	2023	7	7	Julio	Q3	S2	2023-07-07
20230708	2023	7	8	Julio	Q3	S2	2023-07-08
20230709	2023	7	9	Julio	Q3	S2	2023-07-09
20230710	2023	7	10	Julio	Q3	S2	2023-07-10
20230711	2023	7	11	Julio	Q3	S2	2023-07-11
20230712	2023	7	12	Julio	Q3	S2	2023-07-12
20230713	2023	7	13	Julio	Q3	S2	2023-07-13
20230714	2023	7	14	Julio	Q3	S2	2023-07-14
20230715	2023	7	15	Julio	Q3	S2	2023-07-15
20230716	2023	7	16	Julio	Q3	S2	2023-07-16
20230717	2023	7	17	Julio	Q3	S2	2023-07-17
20230718	2023	7	18	Julio	Q3	S2	2023-07-18
20230719	2023	7	19	Julio	Q3	S2	2023-07-19
20230720	2023	7	20	Julio	Q3	S2	2023-07-20
20230721	2023	7	21	Julio	Q3	S2	2023-07-21
20230722	2023	7	22	Julio	Q3	S2	2023-07-22
20230723	2023	7	23	Julio	Q3	S2	2023-07-23
20230724	2023	7	24	Julio	Q3	S2	2023-07-24
20230725	2023	7	25	Julio	Q3	S2	2023-07-25
20230726	2023	7	26	Julio	Q3	S2	2023-07-26
20230727	2023	7	27	Julio	Q3	S2	2023-07-27
20230728	2023	7	28	Julio	Q3	S2	2023-07-28
20230729	2023	7	29	Julio	Q3	S2	2023-07-29
20230730	2023	7	30	Julio	Q3	S2	2023-07-30
20230731	2023	7	31	Julio	Q3	S2	2023-07-31
20230801	2023	8	1	Agosto	Q3	S2	2023-08-01
20230802	2023	8	2	Agosto	Q3	S2	2023-08-02
20230803	2023	8	3	Agosto	Q3	S2	2023-08-03
20230804	2023	8	4	Agosto	Q3	S2	2023-08-04
20230805	2023	8	5	Agosto	Q3	S2	2023-08-05
20230806	2023	8	6	Agosto	Q3	S2	2023-08-06
20230807	2023	8	7	Agosto	Q3	S2	2023-08-07
20230808	2023	8	8	Agosto	Q3	S2	2023-08-08
20230809	2023	8	9	Agosto	Q3	S2	2023-08-09
20230810	2023	8	10	Agosto	Q3	S2	2023-08-10
20230811	2023	8	11	Agosto	Q3	S2	2023-08-11
20230812	2023	8	12	Agosto	Q3	S2	2023-08-12
20230813	2023	8	13	Agosto	Q3	S2	2023-08-13
20230814	2023	8	14	Agosto	Q3	S2	2023-08-14
20230815	2023	8	15	Agosto	Q3	S2	2023-08-15
20230816	2023	8	16	Agosto	Q3	S2	2023-08-16
20230817	2023	8	17	Agosto	Q3	S2	2023-08-17
20230818	2023	8	18	Agosto	Q3	S2	2023-08-18
20230819	2023	8	19	Agosto	Q3	S2	2023-08-19
20230820	2023	8	20	Agosto	Q3	S2	2023-08-20
20230821	2023	8	21	Agosto	Q3	S2	2023-08-21
20230822	2023	8	22	Agosto	Q3	S2	2023-08-22
20230823	2023	8	23	Agosto	Q3	S2	2023-08-23
20230824	2023	8	24	Agosto	Q3	S2	2023-08-24
20230825	2023	8	25	Agosto	Q3	S2	2023-08-25
20230826	2023	8	26	Agosto	Q3	S2	2023-08-26
20230827	2023	8	27	Agosto	Q3	S2	2023-08-27
20230828	2023	8	28	Agosto	Q3	S2	2023-08-28
20230829	2023	8	29	Agosto	Q3	S2	2023-08-29
20230830	2023	8	30	Agosto	Q3	S2	2023-08-30
20230831	2023	8	31	Agosto	Q3	S2	2023-08-31
20230901	2023	9	1	Septiembre	Q3	S2	2023-09-01
20230902	2023	9	2	Septiembre	Q3	S2	2023-09-02
20230903	2023	9	3	Septiembre	Q3	S2	2023-09-03
20230904	2023	9	4	Septiembre	Q3	S2	2023-09-04
20230905	2023	9	5	Septiembre	Q3	S2	2023-09-05
20230906	2023	9	6	Septiembre	Q3	S2	2023-09-06
20230907	2023	9	7	Septiembre	Q3	S2	2023-09-07
20230908	2023	9	8	Septiembre	Q3	S2	2023-09-08
20230909	2023	9	9	Septiembre	Q3	S2	2023-09-09
20230910	2023	9	10	Septiembre	Q3	S2	2023-09-10
20230911	2023	9	11	Septiembre	Q3	S2	2023-09-11
20230912	2023	9	12	Septiembre	Q3	S2	2023-09-12
20230913	2023	9	13	Septiembre	Q3	S2	2023-09-13
20230914	2023	9	14	Septiembre	Q3	S2	2023-09-14
20230915	2023	9	15	Septiembre	Q3	S2	2023-09-15
20230916	2023	9	16	Septiembre	Q3	S2	2023-09-16
20230917	2023	9	17	Septiembre	Q3	S2	2023-09-17
20230918	2023	9	18	Septiembre	Q3	S2	2023-09-18
20230919	2023	9	19	Septiembre	Q3	S2	2023-09-19
20230920	2023	9	20	Septiembre	Q3	S2	2023-09-20
20230921	2023	9	21	Septiembre	Q3	S2	2023-09-21
20230922	2023	9	22	Septiembre	Q3	S2	2023-09-22
20230923	2023	9	23	Septiembre	Q3	S2	2023-09-23
20230924	2023	9	24	Septiembre	Q3	S2	2023-09-24
20230925	2023	9	25	Septiembre	Q3	S2	2023-09-25
20230926	2023	9	26	Septiembre	Q3	S2	2023-09-26
20230927	2023	9	27	Septiembre	Q3	S2	2023-09-27
20230928	2023	9	28	Septiembre	Q3	S2	2023-09-28
20230929	2023	9	29	Septiembre	Q3	S2	2023-09-29
20230930	2023	9	30	Septiembre	Q3	S2	2023-09-30
20231001	2023	10	1	Octubre	Q4	S2	2023-10-01
20231002	2023	10	2	Octubre	Q4	S2	2023-10-02
20231003	2023	10	3	Octubre	Q4	S2	2023-10-03
20231004	2023	10	4	Octubre	Q4	S2	2023-10-04
20231005	2023	10	5	Octubre	Q4	S2	2023-10-05
20231006	2023	10	6	Octubre	Q4	S2	2023-10-06
20231007	2023	10	7	Octubre	Q4	S2	2023-10-07
20231008	2023	10	8	Octubre	Q4	S2	2023-10-08
20231009	2023	10	9	Octubre	Q4	S2	2023-10-09
20231010	2023	10	10	Octubre	Q4	S2	2023-10-10
20231011	2023	10	11	Octubre	Q4	S2	2023-10-11
20231012	2023	10	12	Octubre	Q4	S2	2023-10-12
20231013	2023	10	13	Octubre	Q4	S2	2023-10-13
20231014	2023	10	14	Octubre	Q4	S2	2023-10-14
20231015	2023	10	15	Octubre	Q4	S2	2023-10-15
20231016	2023	10	16	Octubre	Q4	S2	2023-10-16
20231017	2023	10	17	Octubre	Q4	S2	2023-10-17
20231018	2023	10	18	Octubre	Q4	S2	2023-10-18
20231019	2023	10	19	Octubre	Q4	S2	2023-10-19
20231020	2023	10	20	Octubre	Q4	S2	2023-10-20
20231021	2023	10	21	Octubre	Q4	S2	2023-10-21
20231022	2023	10	22	Octubre	Q4	S2	2023-10-22
20231023	2023	10	23	Octubre	Q4	S2	2023-10-23
20231024	2023	10	24	Octubre	Q4	S2	2023-10-24
20231025	2023	10	25	Octubre	Q4	S2	2023-10-25
20231026	2023	10	26	Octubre	Q4	S2	2023-10-26
20231027	2023	10	27	Octubre	Q4	S2	2023-10-27
20231028	2023	10	28	Octubre	Q4	S2	2023-10-28
20231029	2023	10	29	Octubre	Q4	S2	2023-10-29
20231030	2023	10	30	Octubre	Q4	S2	2023-10-30
20231031	2023	10	31	Octubre	Q4	S2	2023-10-31
20231101	2023	11	1	Noviembre	Q4	S2	2023-11-01
20231102	2023	11	2	Noviembre	Q4	S2	2023-11-02
20231103	2023	11	3	Noviembre	Q4	S2	2023-11-03
20231104	2023	11	4	Noviembre	Q4	S2	2023-11-04
20231105	2023	11	5	Noviembre	Q4	S2	2023-11-05
20231106	2023	11	6	Noviembre	Q4	S2	2023-11-06
20231107	2023	11	7	Noviembre	Q4	S2	2023-11-07
20231108	2023	11	8	Noviembre	Q4	S2	2023-11-08
20231109	2023	11	9	Noviembre	Q4	S2	2023-11-09
20231110	2023	11	10	Noviembre	Q4	S2	2023-11-10
20231111	2023	11	11	Noviembre	Q4	S2	2023-11-11
20231112	2023	11	12	Noviembre	Q4	S2	2023-11-12
20231113	2023	11	13	Noviembre	Q4	S2	2023-11-13
20231114	2023	11	14	Noviembre	Q4	S2	2023-11-14
20231115	2023	11	15	Noviembre	Q4	S2	2023-11-15
20231116	2023	11	16	Noviembre	Q4	S2	2023-11-16
20231117	2023	11	17	Noviembre	Q4	S2	2023-11-17
20231118	2023	11	18	Noviembre	Q4	S2	2023-11-18
20231119	2023	11	19	Noviembre	Q4	S2	2023-11-19
20231120	2023	11	20	Noviembre	Q4	S2	2023-11-20
20231121	2023	11	21	Noviembre	Q4	S2	2023-11-21
20231122	2023	11	22	Noviembre	Q4	S2	2023-11-22
20231123	2023	11	23	Noviembre	Q4	S2	2023-11-23
20231124	2023	11	24	Noviembre	Q4	S2	2023-11-24
20231125	2023	11	25	Noviembre	Q4	S2	2023-11-25
20231126	2023	11	26	Noviembre	Q4	S2	2023-11-26
20231127	2023	11	27	Noviembre	Q4	S2	2023-11-27
20231128	2023	11	28	Noviembre	Q4	S2	2023-11-28
20231129	2023	11	29	Noviembre	Q4	S2	2023-11-29
20231130	2023	11	30	Noviembre	Q4	S2	2023-11-30
20231201	2023	12	1	Diciembre	Q4	S2	2023-12-01
20231202	2023	12	2	Diciembre	Q4	S2	2023-12-02
20231203	2023	12	3	Diciembre	Q4	S2	2023-12-03
20231204	2023	12	4	Diciembre	Q4	S2	2023-12-04
20231205	2023	12	5	Diciembre	Q4	S2	2023-12-05
20231206	2023	12	6	Diciembre	Q4	S2	2023-12-06
20231207	2023	12	7	Diciembre	Q4	S2	2023-12-07
20231208	2023	12	8	Diciembre	Q4	S2	2023-12-08
20231209	2023	12	9	Diciembre	Q4	S2	2023-12-09
20231210	2023	12	10	Diciembre	Q4	S2	2023-12-10
20231211	2023	12	11	Diciembre	Q4	S2	2023-12-11
20231212	2023	12	12	Diciembre	Q4	S2	2023-12-12
20231213	2023	12	13	Diciembre	Q4	S2	2023-12-13
20231214	2023	12	14	Diciembre	Q4	S2	2023-12-14
20231215	2023	12	15	Diciembre	Q4	S2	2023-12-15
20231216	2023	12	16	Diciembre	Q4	S2	2023-12-16
20231217	2023	12	17	Diciembre	Q4	S2	2023-12-17
20231218	2023	12	18	Diciembre	Q4	S2	2023-12-18
20231219	2023	12	19	Diciembre	Q4	S2	2023-12-19
20231220	2023	12	20	Diciembre	Q4	S2	2023-12-20
20231221	2023	12	21	Diciembre	Q4	S2	2023-12-21
20231222	2023	12	22	Diciembre	Q4	S2	2023-12-22
20231223	2023	12	23	Diciembre	Q4	S2	2023-12-23
20231224	2023	12	24	Diciembre	Q4	S2	2023-12-24
20231225	2023	12	25	Diciembre	Q4	S2	2023-12-25
20231226	2023	12	26	Diciembre	Q4	S2	2023-12-26
20231227	2023	12	27	Diciembre	Q4	S2	2023-12-27
20231228	2023	12	28	Diciembre	Q4	S2	2023-12-28
20231229	2023	12	29	Diciembre	Q4	S2	2023-12-29
20231230	2023	12	30	Diciembre	Q4	S2	2023-12-30
20231231	2023	12	31	Diciembre	Q4	S2	2023-12-31
20240101	2024	1	1	Enero	Q1	S1	2024-01-01
20240102	2024	1	2	Enero	Q1	S1	2024-01-02
20240103	2024	1	3	Enero	Q1	S1	2024-01-03
20240104	2024	1	4	Enero	Q1	S1	2024-01-04
20240105	2024	1	5	Enero	Q1	S1	2024-01-05
20240106	2024	1	6	Enero	Q1	S1	2024-01-06
20240107	2024	1	7	Enero	Q1	S1	2024-01-07
20240108	2024	1	8	Enero	Q1	S1	2024-01-08
20240109	2024	1	9	Enero	Q1	S1	2024-01-09
20240110	2024	1	10	Enero	Q1	S1	2024-01-10
20240111	2024	1	11	Enero	Q1	S1	2024-01-11
20240112	2024	1	12	Enero	Q1	S1	2024-01-12
20240113	2024	1	13	Enero	Q1	S1	2024-01-13
20240114	2024	1	14	Enero	Q1	S1	2024-01-14
20240115	2024	1	15	Enero	Q1	S1	2024-01-15
20240116	2024	1	16	Enero	Q1	S1	2024-01-16
20240117	2024	1	17	Enero	Q1	S1	2024-01-17
20240118	2024	1	18	Enero	Q1	S1	2024-01-18
20240119	2024	1	19	Enero	Q1	S1	2024-01-19
20240120	2024	1	20	Enero	Q1	S1	2024-01-20
20240121	2024	1	21	Enero	Q1	S1	2024-01-21
20240122	2024	1	22	Enero	Q1	S1	2024-01-22
20240123	2024	1	23	Enero	Q1	S1	2024-01-23
20240124	2024	1	24	Enero	Q1	S1	2024-01-24
20240125	2024	1	25	Enero	Q1	S1	2024-01-25
20240126	2024	1	26	Enero	Q1	S1	2024-01-26
20240127	2024	1	27	Enero	Q1	S1	2024-01-27
20240128	2024	1	28	Enero	Q1	S1	2024-01-28
20240129	2024	1	29	Enero	Q1	S1	2024-01-29
20240130	2024	1	30	Enero	Q1	S1	2024-01-30
20240131	2024	1	31	Enero	Q1	S1	2024-01-31
20240201	2024	2	1	Febrero	Q1	S1	2024-02-01
20240202	2024	2	2	Febrero	Q1	S1	2024-02-02
20240203	2024	2	3	Febrero	Q1	S1	2024-02-03
20240204	2024	2	4	Febrero	Q1	S1	2024-02-04
20240205	2024	2	5	Febrero	Q1	S1	2024-02-05
20240206	2024	2	6	Febrero	Q1	S1	2024-02-06
20240207	2024	2	7	Febrero	Q1	S1	2024-02-07
20240208	2024	2	8	Febrero	Q1	S1	2024-02-08
20240209	2024	2	9	Febrero	Q1	S1	2024-02-09
20240210	2024	2	10	Febrero	Q1	S1	2024-02-10
20240211	2024	2	11	Febrero	Q1	S1	2024-02-11
20240212	2024	2	12	Febrero	Q1	S1	2024-02-12
20240213	2024	2	13	Febrero	Q1	S1	2024-02-13
20240214	2024	2	14	Febrero	Q1	S1	2024-02-14
20240215	2024	2	15	Febrero	Q1	S1	2024-02-15
20240216	2024	2	16	Febrero	Q1	S1	2024-02-16
20240217	2024	2	17	Febrero	Q1	S1	2024-02-17
20240218	2024	2	18	Febrero	Q1	S1	2024-02-18
20240219	2024	2	19	Febrero	Q1	S1	2024-02-19
20240220	2024	2	20	Febrero	Q1	S1	2024-02-20
20240221	2024	2	21	Febrero	Q1	S1	2024-02-21
20240222	2024	2	22	Febrero	Q1	S1	2024-02-22
20240223	2024	2	23	Febrero	Q1	S1	2024-02-23
20240224	2024	2	24	Febrero	Q1	S1	2024-02-24
20240225	2024	2	25	Febrero	Q1	S1	2024-02-25
20240226	2024	2	26	Febrero	Q1	S1	2024-02-26
20240227	2024	2	27	Febrero	Q1	S1	2024-02-27
20240228	2024	2	28	Febrero	Q1	S1	2024-02-28
20240229	2024	2	29	Febrero	Q1	S1	2024-02-29
20240301	2024	3	1	Marzo	Q1	S1	2024-03-01
20240302	2024	3	2	Marzo	Q1	S1	2024-03-02
20240303	2024	3	3	Marzo	Q1	S1	2024-03-03
20240304	2024	3	4	Marzo	Q1	S1	2024-03-04
20240305	2024	3	5	Marzo	Q1	S1	2024-03-05
20240306	2024	3	6	Marzo	Q1	S1	2024-03-06
20240307	2024	3	7	Marzo	Q1	S1	2024-03-07
20240308	2024	3	8	Marzo	Q1	S1	2024-03-08
20240309	2024	3	9	Marzo	Q1	S1	2024-03-09
20240310	2024	3	10	Marzo	Q1	S1	2024-03-10
20240311	2024	3	11	Marzo	Q1	S1	2024-03-11
20240312	2024	3	12	Marzo	Q1	S1	2024-03-12
20240313	2024	3	13	Marzo	Q1	S1	2024-03-13
20240314	2024	3	14	Marzo	Q1	S1	2024-03-14
20240315	2024	3	15	Marzo	Q1	S1	2024-03-15
20240316	2024	3	16	Marzo	Q1	S1	2024-03-16
20240317	2024	3	17	Marzo	Q1	S1	2024-03-17
20240318	2024	3	18	Marzo	Q1	S1	2024-03-18
20240319	2024	3	19	Marzo	Q1	S1	2024-03-19
20240320	2024	3	20	Marzo	Q1	S1	2024-03-20
20240321	2024	3	21	Marzo	Q1	S1	2024-03-21
20240322	2024	3	22	Marzo	Q1	S1	2024-03-22
20240323	2024	3	23	Marzo	Q1	S1	2024-03-23
20240324	2024	3	24	Marzo	Q1	S1	2024-03-24
20240325	2024	3	25	Marzo	Q1	S1	2024-03-25
20240326	2024	3	26	Marzo	Q1	S1	2024-03-26
20240327	2024	3	27	Marzo	Q1	S1	2024-03-27
20240328	2024	3	28	Marzo	Q1	S1	2024-03-28
20240329	2024	3	29	Marzo	Q1	S1	2024-03-29
20240330	2024	3	30	Marzo	Q1	S1	2024-03-30
20240331	2024	3	31	Marzo	Q1	S1	2024-03-31
20240401	2024	4	1	Abril	Q2	S1	2024-04-01
20240402	2024	4	2	Abril	Q2	S1	2024-04-02
20240403	2024	4	3	Abril	Q2	S1	2024-04-03
20240404	2024	4	4	Abril	Q2	S1	2024-04-04
20240405	2024	4	5	Abril	Q2	S1	2024-04-05
20240406	2024	4	6	Abril	Q2	S1	2024-04-06
20240407	2024	4	7	Abril	Q2	S1	2024-04-07
20240408	2024	4	8	Abril	Q2	S1	2024-04-08
20240409	2024	4	9	Abril	Q2	S1	2024-04-09
20240410	2024	4	10	Abril	Q2	S1	2024-04-10
20240411	2024	4	11	Abril	Q2	S1	2024-04-11
20240412	2024	4	12	Abril	Q2	S1	2024-04-12
20240413	2024	4	13	Abril	Q2	S1	2024-04-13
20240414	2024	4	14	Abril	Q2	S1	2024-04-14
20240415	2024	4	15	Abril	Q2	S1	2024-04-15
20240416	2024	4	16	Abril	Q2	S1	2024-04-16
20240417	2024	4	17	Abril	Q2	S1	2024-04-17
20240418	2024	4	18	Abril	Q2	S1	2024-04-18
20240419	2024	4	19	Abril	Q2	S1	2024-04-19
20240420	2024	4	20	Abril	Q2	S1	2024-04-20
20240421	2024	4	21	Abril	Q2	S1	2024-04-21
20240422	2024	4	22	Abril	Q2	S1	2024-04-22
20240423	2024	4	23	Abril	Q2	S1	2024-04-23
20240424	2024	4	24	Abril	Q2	S1	2024-04-24
20240425	2024	4	25	Abril	Q2	S1	2024-04-25
20240426	2024	4	26	Abril	Q2	S1	2024-04-26
20240427	2024	4	27	Abril	Q2	S1	2024-04-27
20240428	2024	4	28	Abril	Q2	S1	2024-04-28
20240429	2024	4	29	Abril	Q2	S1	2024-04-29
20240430	2024	4	30	Abril	Q2	S1	2024-04-30
20240501	2024	5	1	Mayo	Q2	S1	2024-05-01
20240502	2024	5	2	Mayo	Q2	S1	2024-05-02
20240503	2024	5	3	Mayo	Q2	S1	2024-05-03
20240504	2024	5	4	Mayo	Q2	S1	2024-05-04
20240505	2024	5	5	Mayo	Q2	S1	2024-05-05
20240506	2024	5	6	Mayo	Q2	S1	2024-05-06
20240507	2024	5	7	Mayo	Q2	S1	2024-05-07
20240508	2024	5	8	Mayo	Q2	S1	2024-05-08
20240509	2024	5	9	Mayo	Q2	S1	2024-05-09
20240510	2024	5	10	Mayo	Q2	S1	2024-05-10
20240511	2024	5	11	Mayo	Q2	S1	2024-05-11
20240512	2024	5	12	Mayo	Q2	S1	2024-05-12
20240513	2024	5	13	Mayo	Q2	S1	2024-05-13
20240514	2024	5	14	Mayo	Q2	S1	2024-05-14
20240515	2024	5	15	Mayo	Q2	S1	2024-05-15
20240516	2024	5	16	Mayo	Q2	S1	2024-05-16
20240517	2024	5	17	Mayo	Q2	S1	2024-05-17
20240518	2024	5	18	Mayo	Q2	S1	2024-05-18
20240519	2024	5	19	Mayo	Q2	S1	2024-05-19
20240520	2024	5	20	Mayo	Q2	S1	2024-05-20
20240521	2024	5	21	Mayo	Q2	S1	2024-05-21
20240522	2024	5	22	Mayo	Q2	S1	2024-05-22
20240523	2024	5	23	Mayo	Q2	S1	2024-05-23
20240524	2024	5	24	Mayo	Q2	S1	2024-05-24
20240525	2024	5	25	Mayo	Q2	S1	2024-05-25
20240526	2024	5	26	Mayo	Q2	S1	2024-05-26
20240527	2024	5	27	Mayo	Q2	S1	2024-05-27
20240528	2024	5	28	Mayo	Q2	S1	2024-05-28
20240529	2024	5	29	Mayo	Q2	S1	2024-05-29
20240530	2024	5	30	Mayo	Q2	S1	2024-05-30
20240531	2024	5	31	Mayo	Q2	S1	2024-05-31
20240601	2024	6	1	Junio	Q2	S1	2024-06-01
20240602	2024	6	2	Junio	Q2	S1	2024-06-02
20240603	2024	6	3	Junio	Q2	S1	2024-06-03
20240604	2024	6	4	Junio	Q2	S1	2024-06-04
20240605	2024	6	5	Junio	Q2	S1	2024-06-05
20240606	2024	6	6	Junio	Q2	S1	2024-06-06
20240607	2024	6	7	Junio	Q2	S1	2024-06-07
20240608	2024	6	8	Junio	Q2	S1	2024-06-08
20240609	2024	6	9	Junio	Q2	S1	2024-06-09
20240610	2024	6	10	Junio	Q2	S1	2024-06-10
20240611	2024	6	11	Junio	Q2	S1	2024-06-11
20240612	2024	6	12	Junio	Q2	S1	2024-06-12
20240613	2024	6	13	Junio	Q2	S1	2024-06-13
20240614	2024	6	14	Junio	Q2	S1	2024-06-14
20240615	2024	6	15	Junio	Q2	S1	2024-06-15
20240616	2024	6	16	Junio	Q2	S1	2024-06-16
20240617	2024	6	17	Junio	Q2	S1	2024-06-17
20240618	2024	6	18	Junio	Q2	S1	2024-06-18
20240619	2024	6	19	Junio	Q2	S1	2024-06-19
20240620	2024	6	20	Junio	Q2	S1	2024-06-20
20240621	2024	6	21	Junio	Q2	S1	2024-06-21
20240622	2024	6	22	Junio	Q2	S1	2024-06-22
20240623	2024	6	23	Junio	Q2	S1	2024-06-23
20240624	2024	6	24	Junio	Q2	S1	2024-06-24
20240625	2024	6	25	Junio	Q2	S1	2024-06-25
20240626	2024	6	26	Junio	Q2	S1	2024-06-26
20240627	2024	6	27	Junio	Q2	S1	2024-06-27
20240628	2024	6	28	Junio	Q2	S1	2024-06-28
20240629	2024	6	29	Junio	Q2	S1	2024-06-29
20240630	2024	6	30	Junio	Q2	S1	2024-06-30
20240701	2024	7	1	Julio	Q3	S2	2024-07-01
20240702	2024	7	2	Julio	Q3	S2	2024-07-02
20240703	2024	7	3	Julio	Q3	S2	2024-07-03
20240704	2024	7	4	Julio	Q3	S2	2024-07-04
20240705	2024	7	5	Julio	Q3	S2	2024-07-05
20240706	2024	7	6	Julio	Q3	S2	2024-07-06
20240707	2024	7	7	Julio	Q3	S2	2024-07-07
20240708	2024	7	8	Julio	Q3	S2	2024-07-08
20240709	2024	7	9	Julio	Q3	S2	2024-07-09
20240710	2024	7	10	Julio	Q3	S2	2024-07-10
20240711	2024	7	11	Julio	Q3	S2	2024-07-11
20240712	2024	7	12	Julio	Q3	S2	2024-07-12
20240713	2024	7	13	Julio	Q3	S2	2024-07-13
20240714	2024	7	14	Julio	Q3	S2	2024-07-14
20240715	2024	7	15	Julio	Q3	S2	2024-07-15
20240716	2024	7	16	Julio	Q3	S2	2024-07-16
20240717	2024	7	17	Julio	Q3	S2	2024-07-17
20240718	2024	7	18	Julio	Q3	S2	2024-07-18
20240719	2024	7	19	Julio	Q3	S2	2024-07-19
20240720	2024	7	20	Julio	Q3	S2	2024-07-20
20240721	2024	7	21	Julio	Q3	S2	2024-07-21
20240722	2024	7	22	Julio	Q3	S2	2024-07-22
20240723	2024	7	23	Julio	Q3	S2	2024-07-23
20240724	2024	7	24	Julio	Q3	S2	2024-07-24
20240725	2024	7	25	Julio	Q3	S2	2024-07-25
20240726	2024	7	26	Julio	Q3	S2	2024-07-26
20240727	2024	7	27	Julio	Q3	S2	2024-07-27
20240728	2024	7	28	Julio	Q3	S2	2024-07-28
20240729	2024	7	29	Julio	Q3	S2	2024-07-29
20240730	2024	7	30	Julio	Q3	S2	2024-07-30
20240731	2024	7	31	Julio	Q3	S2	2024-07-31
20240801	2024	8	1	Agosto	Q3	S2	2024-08-01
20240802	2024	8	2	Agosto	Q3	S2	2024-08-02
20240803	2024	8	3	Agosto	Q3	S2	2024-08-03
20240804	2024	8	4	Agosto	Q3	S2	2024-08-04
20240805	2024	8	5	Agosto	Q3	S2	2024-08-05
20240806	2024	8	6	Agosto	Q3	S2	2024-08-06
20240807	2024	8	7	Agosto	Q3	S2	2024-08-07
20240808	2024	8	8	Agosto	Q3	S2	2024-08-08
20240809	2024	8	9	Agosto	Q3	S2	2024-08-09
20240810	2024	8	10	Agosto	Q3	S2	2024-08-10
20240811	2024	8	11	Agosto	Q3	S2	2024-08-11
20240812	2024	8	12	Agosto	Q3	S2	2024-08-12
20240813	2024	8	13	Agosto	Q3	S2	2024-08-13
20240814	2024	8	14	Agosto	Q3	S2	2024-08-14
20240815	2024	8	15	Agosto	Q3	S2	2024-08-15
20240816	2024	8	16	Agosto	Q3	S2	2024-08-16
20240817	2024	8	17	Agosto	Q3	S2	2024-08-17
20240818	2024	8	18	Agosto	Q3	S2	2024-08-18
20240819	2024	8	19	Agosto	Q3	S2	2024-08-19
20240820	2024	8	20	Agosto	Q3	S2	2024-08-20
20240821	2024	8	21	Agosto	Q3	S2	2024-08-21
20240822	2024	8	22	Agosto	Q3	S2	2024-08-22
20240823	2024	8	23	Agosto	Q3	S2	2024-08-23
20240824	2024	8	24	Agosto	Q3	S2	2024-08-24
20240825	2024	8	25	Agosto	Q3	S2	2024-08-25
20240826	2024	8	26	Agosto	Q3	S2	2024-08-26
20240827	2024	8	27	Agosto	Q3	S2	2024-08-27
20240828	2024	8	28	Agosto	Q3	S2	2024-08-28
20240829	2024	8	29	Agosto	Q3	S2	2024-08-29
20240830	2024	8	30	Agosto	Q3	S2	2024-08-30
20240831	2024	8	31	Agosto	Q3	S2	2024-08-31
20240901	2024	9	1	Septiembre	Q3	S2	2024-09-01
20240902	2024	9	2	Septiembre	Q3	S2	2024-09-02
20240903	2024	9	3	Septiembre	Q3	S2	2024-09-03
20240904	2024	9	4	Septiembre	Q3	S2	2024-09-04
20240905	2024	9	5	Septiembre	Q3	S2	2024-09-05
20240906	2024	9	6	Septiembre	Q3	S2	2024-09-06
20240907	2024	9	7	Septiembre	Q3	S2	2024-09-07
20240908	2024	9	8	Septiembre	Q3	S2	2024-09-08
20240909	2024	9	9	Septiembre	Q3	S2	2024-09-09
20240910	2024	9	10	Septiembre	Q3	S2	2024-09-10
20240911	2024	9	11	Septiembre	Q3	S2	2024-09-11
20240912	2024	9	12	Septiembre	Q3	S2	2024-09-12
20240913	2024	9	13	Septiembre	Q3	S2	2024-09-13
20240914	2024	9	14	Septiembre	Q3	S2	2024-09-14
20240915	2024	9	15	Septiembre	Q3	S2	2024-09-15
20240916	2024	9	16	Septiembre	Q3	S2	2024-09-16
20240917	2024	9	17	Septiembre	Q3	S2	2024-09-17
20240918	2024	9	18	Septiembre	Q3	S2	2024-09-18
20240919	2024	9	19	Septiembre	Q3	S2	2024-09-19
20240920	2024	9	20	Septiembre	Q3	S2	2024-09-20
20240921	2024	9	21	Septiembre	Q3	S2	2024-09-21
20240922	2024	9	22	Septiembre	Q3	S2	2024-09-22
20240923	2024	9	23	Septiembre	Q3	S2	2024-09-23
20240924	2024	9	24	Septiembre	Q3	S2	2024-09-24
20240925	2024	9	25	Septiembre	Q3	S2	2024-09-25
20240926	2024	9	26	Septiembre	Q3	S2	2024-09-26
20240927	2024	9	27	Septiembre	Q3	S2	2024-09-27
20240928	2024	9	28	Septiembre	Q3	S2	2024-09-28
20240929	2024	9	29	Septiembre	Q3	S2	2024-09-29
20240930	2024	9	30	Septiembre	Q3	S2	2024-09-30
20241001	2024	10	1	Octubre	Q4	S2	2024-10-01
20241002	2024	10	2	Octubre	Q4	S2	2024-10-02
20241003	2024	10	3	Octubre	Q4	S2	2024-10-03
20241004	2024	10	4	Octubre	Q4	S2	2024-10-04
20241005	2024	10	5	Octubre	Q4	S2	2024-10-05
20241006	2024	10	6	Octubre	Q4	S2	2024-10-06
20241007	2024	10	7	Octubre	Q4	S2	2024-10-07
20241008	2024	10	8	Octubre	Q4	S2	2024-10-08
20241009	2024	10	9	Octubre	Q4	S2	2024-10-09
20241010	2024	10	10	Octubre	Q4	S2	2024-10-10
20241011	2024	10	11	Octubre	Q4	S2	2024-10-11
20241012	2024	10	12	Octubre	Q4	S2	2024-10-12
20241013	2024	10	13	Octubre	Q4	S2	2024-10-13
20241014	2024	10	14	Octubre	Q4	S2	2024-10-14
20241015	2024	10	15	Octubre	Q4	S2	2024-10-15
20241016	2024	10	16	Octubre	Q4	S2	2024-10-16
20241017	2024	10	17	Octubre	Q4	S2	2024-10-17
20241018	2024	10	18	Octubre	Q4	S2	2024-10-18
20241019	2024	10	19	Octubre	Q4	S2	2024-10-19
20241020	2024	10	20	Octubre	Q4	S2	2024-10-20
20241021	2024	10	21	Octubre	Q4	S2	2024-10-21
20241022	2024	10	22	Octubre	Q4	S2	2024-10-22
20241023	2024	10	23	Octubre	Q4	S2	2024-10-23
20241024	2024	10	24	Octubre	Q4	S2	2024-10-24
20241025	2024	10	25	Octubre	Q4	S2	2024-10-25
20241026	2024	10	26	Octubre	Q4	S2	2024-10-26
20241027	2024	10	27	Octubre	Q4	S2	2024-10-27
20241028	2024	10	28	Octubre	Q4	S2	2024-10-28
20241029	2024	10	29	Octubre	Q4	S2	2024-10-29
20241030	2024	10	30	Octubre	Q4	S2	2024-10-30
20241031	2024	10	31	Octubre	Q4	S2	2024-10-31
20241101	2024	11	1	Noviembre	Q4	S2	2024-11-01
20241102	2024	11	2	Noviembre	Q4	S2	2024-11-02
20241103	2024	11	3	Noviembre	Q4	S2	2024-11-03
20241104	2024	11	4	Noviembre	Q4	S2	2024-11-04
20241105	2024	11	5	Noviembre	Q4	S2	2024-11-05
20241106	2024	11	6	Noviembre	Q4	S2	2024-11-06
20241107	2024	11	7	Noviembre	Q4	S2	2024-11-07
20241108	2024	11	8	Noviembre	Q4	S2	2024-11-08
20241109	2024	11	9	Noviembre	Q4	S2	2024-11-09
20241110	2024	11	10	Noviembre	Q4	S2	2024-11-10
20241111	2024	11	11	Noviembre	Q4	S2	2024-11-11
20241112	2024	11	12	Noviembre	Q4	S2	2024-11-12
20241113	2024	11	13	Noviembre	Q4	S2	2024-11-13
20241114	2024	11	14	Noviembre	Q4	S2	2024-11-14
20241115	2024	11	15	Noviembre	Q4	S2	2024-11-15
20241116	2024	11	16	Noviembre	Q4	S2	2024-11-16
20241117	2024	11	17	Noviembre	Q4	S2	2024-11-17
20241118	2024	11	18	Noviembre	Q4	S2	2024-11-18
20241119	2024	11	19	Noviembre	Q4	S2	2024-11-19
20241120	2024	11	20	Noviembre	Q4	S2	2024-11-20
20241121	2024	11	21	Noviembre	Q4	S2	2024-11-21
20241122	2024	11	22	Noviembre	Q4	S2	2024-11-22
20241123	2024	11	23	Noviembre	Q4	S2	2024-11-23
20241124	2024	11	24	Noviembre	Q4	S2	2024-11-24
20241125	2024	11	25	Noviembre	Q4	S2	2024-11-25
20241126	2024	11	26	Noviembre	Q4	S2	2024-11-26
20241127	2024	11	27	Noviembre	Q4	S2	2024-11-27
20241128	2024	11	28	Noviembre	Q4	S2	2024-11-28
20241129	2024	11	29	Noviembre	Q4	S2	2024-11-29
20241130	2024	11	30	Noviembre	Q4	S2	2024-11-30
20241201	2024	12	1	Diciembre	Q4	S2	2024-12-01
20241202	2024	12	2	Diciembre	Q4	S2	2024-12-02
20241203	2024	12	3	Diciembre	Q4	S2	2024-12-03
20241204	2024	12	4	Diciembre	Q4	S2	2024-12-04
20241205	2024	12	5	Diciembre	Q4	S2	2024-12-05
20241206	2024	12	6	Diciembre	Q4	S2	2024-12-06
20241207	2024	12	7	Diciembre	Q4	S2	2024-12-07
20241208	2024	12	8	Diciembre	Q4	S2	2024-12-08
20241209	2024	12	9	Diciembre	Q4	S2	2024-12-09
20241210	2024	12	10	Diciembre	Q4	S2	2024-12-10
20241211	2024	12	11	Diciembre	Q4	S2	2024-12-11
20241212	2024	12	12	Diciembre	Q4	S2	2024-12-12
20241213	2024	12	13	Diciembre	Q4	S2	2024-12-13
20241214	2024	12	14	Diciembre	Q4	S2	2024-12-14
20241215	2024	12	15	Diciembre	Q4	S2	2024-12-15
20241216	2024	12	16	Diciembre	Q4	S2	2024-12-16
20241217	2024	12	17	Diciembre	Q4	S2	2024-12-17
20241218	2024	12	18	Diciembre	Q4	S2	2024-12-18
20241219	2024	12	19	Diciembre	Q4	S2	2024-12-19
20241220	2024	12	20	Diciembre	Q4	S2	2024-12-20
20241221	2024	12	21	Diciembre	Q4	S2	2024-12-21
20241222	2024	12	22	Diciembre	Q4	S2	2024-12-22
20241223	2024	12	23	Diciembre	Q4	S2	2024-12-23
20241224	2024	12	24	Diciembre	Q4	S2	2024-12-24
20241225	2024	12	25	Diciembre	Q4	S2	2024-12-25
20241226	2024	12	26	Diciembre	Q4	S2	2024-12-26
20241227	2024	12	27	Diciembre	Q4	S2	2024-12-27
20241228	2024	12	28	Diciembre	Q4	S2	2024-12-28
20241229	2024	12	29	Diciembre	Q4	S2	2024-12-29
20241230	2024	12	30	Diciembre	Q4	S2	2024-12-30
20241231	2024	12	31	Diciembre	Q4	S2	2024-12-31
20250101	2025	1	1	Enero	Q1	S1	2025-01-01
20250102	2025	1	2	Enero	Q1	S1	2025-01-02
20250103	2025	1	3	Enero	Q1	S1	2025-01-03
20250104	2025	1	4	Enero	Q1	S1	2025-01-04
20250105	2025	1	5	Enero	Q1	S1	2025-01-05
20250106	2025	1	6	Enero	Q1	S1	2025-01-06
20250107	2025	1	7	Enero	Q1	S1	2025-01-07
20250108	2025	1	8	Enero	Q1	S1	2025-01-08
20250109	2025	1	9	Enero	Q1	S1	2025-01-09
20250110	2025	1	10	Enero	Q1	S1	2025-01-10
20250111	2025	1	11	Enero	Q1	S1	2025-01-11
20250112	2025	1	12	Enero	Q1	S1	2025-01-12
20250113	2025	1	13	Enero	Q1	S1	2025-01-13
20250114	2025	1	14	Enero	Q1	S1	2025-01-14
20250115	2025	1	15	Enero	Q1	S1	2025-01-15
20250116	2025	1	16	Enero	Q1	S1	2025-01-16
20250117	2025	1	17	Enero	Q1	S1	2025-01-17
20250118	2025	1	18	Enero	Q1	S1	2025-01-18
20250119	2025	1	19	Enero	Q1	S1	2025-01-19
20250120	2025	1	20	Enero	Q1	S1	2025-01-20
20250121	2025	1	21	Enero	Q1	S1	2025-01-21
20250122	2025	1	22	Enero	Q1	S1	2025-01-22
20250123	2025	1	23	Enero	Q1	S1	2025-01-23
20250124	2025	1	24	Enero	Q1	S1	2025-01-24
20250125	2025	1	25	Enero	Q1	S1	2025-01-25
20250126	2025	1	26	Enero	Q1	S1	2025-01-26
20250127	2025	1	27	Enero	Q1	S1	2025-01-27
20250128	2025	1	28	Enero	Q1	S1	2025-01-28
20250129	2025	1	29	Enero	Q1	S1	2025-01-29
20250130	2025	1	30	Enero	Q1	S1	2025-01-30
20250131	2025	1	31	Enero	Q1	S1	2025-01-31
20250201	2025	2	1	Febrero	Q1	S1	2025-02-01
20250202	2025	2	2	Febrero	Q1	S1	2025-02-02
20250203	2025	2	3	Febrero	Q1	S1	2025-02-03
20250204	2025	2	4	Febrero	Q1	S1	2025-02-04
20250205	2025	2	5	Febrero	Q1	S1	2025-02-05
20250206	2025	2	6	Febrero	Q1	S1	2025-02-06
20250207	2025	2	7	Febrero	Q1	S1	2025-02-07
20250208	2025	2	8	Febrero	Q1	S1	2025-02-08
20250209	2025	2	9	Febrero	Q1	S1	2025-02-09
20250210	2025	2	10	Febrero	Q1	S1	2025-02-10
20250211	2025	2	11	Febrero	Q1	S1	2025-02-11
20250212	2025	2	12	Febrero	Q1	S1	2025-02-12
20250213	2025	2	13	Febrero	Q1	S1	2025-02-13
20250214	2025	2	14	Febrero	Q1	S1	2025-02-14
20250215	2025	2	15	Febrero	Q1	S1	2025-02-15
20250216	2025	2	16	Febrero	Q1	S1	2025-02-16
20250217	2025	2	17	Febrero	Q1	S1	2025-02-17
20250218	2025	2	18	Febrero	Q1	S1	2025-02-18
20250219	2025	2	19	Febrero	Q1	S1	2025-02-19
20250220	2025	2	20	Febrero	Q1	S1	2025-02-20
20250221	2025	2	21	Febrero	Q1	S1	2025-02-21
20250222	2025	2	22	Febrero	Q1	S1	2025-02-22
20250223	2025	2	23	Febrero	Q1	S1	2025-02-23
20250224	2025	2	24	Febrero	Q1	S1	2025-02-24
20250225	2025	2	25	Febrero	Q1	S1	2025-02-25
20250226	2025	2	26	Febrero	Q1	S1	2025-02-26
20250227	2025	2	27	Febrero	Q1	S1	2025-02-27
20250228	2025	2	28	Febrero	Q1	S1	2025-02-28
20250301	2025	3	1	Marzo	Q1	S1	2025-03-01
20250302	2025	3	2	Marzo	Q1	S1	2025-03-02
20250303	2025	3	3	Marzo	Q1	S1	2025-03-03
20250304	2025	3	4	Marzo	Q1	S1	2025-03-04
20250305	2025	3	5	Marzo	Q1	S1	2025-03-05
20250306	2025	3	6	Marzo	Q1	S1	2025-03-06
20250307	2025	3	7	Marzo	Q1	S1	2025-03-07
20250308	2025	3	8	Marzo	Q1	S1	2025-03-08
20250309	2025	3	9	Marzo	Q1	S1	2025-03-09
20250310	2025	3	10	Marzo	Q1	S1	2025-03-10
20250311	2025	3	11	Marzo	Q1	S1	2025-03-11
20250312	2025	3	12	Marzo	Q1	S1	2025-03-12
20250313	2025	3	13	Marzo	Q1	S1	2025-03-13
20250314	2025	3	14	Marzo	Q1	S1	2025-03-14
20250315	2025	3	15	Marzo	Q1	S1	2025-03-15
20250316	2025	3	16	Marzo	Q1	S1	2025-03-16
20250317	2025	3	17	Marzo	Q1	S1	2025-03-17
20250318	2025	3	18	Marzo	Q1	S1	2025-03-18
20250319	2025	3	19	Marzo	Q1	S1	2025-03-19
20250320	2025	3	20	Marzo	Q1	S1	2025-03-20
20250321	2025	3	21	Marzo	Q1	S1	2025-03-21
20250322	2025	3	22	Marzo	Q1	S1	2025-03-22
20250323	2025	3	23	Marzo	Q1	S1	2025-03-23
20250324	2025	3	24	Marzo	Q1	S1	2025-03-24
20250325	2025	3	25	Marzo	Q1	S1	2025-03-25
20250326	2025	3	26	Marzo	Q1	S1	2025-03-26
20250327	2025	3	27	Marzo	Q1	S1	2025-03-27
20250328	2025	3	28	Marzo	Q1	S1	2025-03-28
20250329	2025	3	29	Marzo	Q1	S1	2025-03-29
20250330	2025	3	30	Marzo	Q1	S1	2025-03-30
20250331	2025	3	31	Marzo	Q1	S1	2025-03-31
20250401	2025	4	1	Abril	Q2	S1	2025-04-01
20250402	2025	4	2	Abril	Q2	S1	2025-04-02
20250403	2025	4	3	Abril	Q2	S1	2025-04-03
20250404	2025	4	4	Abril	Q2	S1	2025-04-04
20250405	2025	4	5	Abril	Q2	S1	2025-04-05
20250406	2025	4	6	Abril	Q2	S1	2025-04-06
20250407	2025	4	7	Abril	Q2	S1	2025-04-07
20250408	2025	4	8	Abril	Q2	S1	2025-04-08
20250409	2025	4	9	Abril	Q2	S1	2025-04-09
20250410	2025	4	10	Abril	Q2	S1	2025-04-10
20250411	2025	4	11	Abril	Q2	S1	2025-04-11
20250412	2025	4	12	Abril	Q2	S1	2025-04-12
20250413	2025	4	13	Abril	Q2	S1	2025-04-13
20250414	2025	4	14	Abril	Q2	S1	2025-04-14
20250415	2025	4	15	Abril	Q2	S1	2025-04-15
20250416	2025	4	16	Abril	Q2	S1	2025-04-16
20250417	2025	4	17	Abril	Q2	S1	2025-04-17
20250418	2025	4	18	Abril	Q2	S1	2025-04-18
20250419	2025	4	19	Abril	Q2	S1	2025-04-19
20250420	2025	4	20	Abril	Q2	S1	2025-04-20
20250421	2025	4	21	Abril	Q2	S1	2025-04-21
20250422	2025	4	22	Abril	Q2	S1	2025-04-22
20250423	2025	4	23	Abril	Q2	S1	2025-04-23
20250424	2025	4	24	Abril	Q2	S1	2025-04-24
20250425	2025	4	25	Abril	Q2	S1	2025-04-25
20250426	2025	4	26	Abril	Q2	S1	2025-04-26
20250427	2025	4	27	Abril	Q2	S1	2025-04-27
20250428	2025	4	28	Abril	Q2	S1	2025-04-28
20250429	2025	4	29	Abril	Q2	S1	2025-04-29
20250430	2025	4	30	Abril	Q2	S1	2025-04-30
20250501	2025	5	1	Mayo	Q2	S1	2025-05-01
20250502	2025	5	2	Mayo	Q2	S1	2025-05-02
20250503	2025	5	3	Mayo	Q2	S1	2025-05-03
20250504	2025	5	4	Mayo	Q2	S1	2025-05-04
20250505	2025	5	5	Mayo	Q2	S1	2025-05-05
20250506	2025	5	6	Mayo	Q2	S1	2025-05-06
20250507	2025	5	7	Mayo	Q2	S1	2025-05-07
20250508	2025	5	8	Mayo	Q2	S1	2025-05-08
20250509	2025	5	9	Mayo	Q2	S1	2025-05-09
20250510	2025	5	10	Mayo	Q2	S1	2025-05-10
20250511	2025	5	11	Mayo	Q2	S1	2025-05-11
20250512	2025	5	12	Mayo	Q2	S1	2025-05-12
20250513	2025	5	13	Mayo	Q2	S1	2025-05-13
20250514	2025	5	14	Mayo	Q2	S1	2025-05-14
20250515	2025	5	15	Mayo	Q2	S1	2025-05-15
20250516	2025	5	16	Mayo	Q2	S1	2025-05-16
20250517	2025	5	17	Mayo	Q2	S1	2025-05-17
20250518	2025	5	18	Mayo	Q2	S1	2025-05-18
20250519	2025	5	19	Mayo	Q2	S1	2025-05-19
20250520	2025	5	20	Mayo	Q2	S1	2025-05-20
20250521	2025	5	21	Mayo	Q2	S1	2025-05-21
20250522	2025	5	22	Mayo	Q2	S1	2025-05-22
20250523	2025	5	23	Mayo	Q2	S1	2025-05-23
20250524	2025	5	24	Mayo	Q2	S1	2025-05-24
20250525	2025	5	25	Mayo	Q2	S1	2025-05-25
20250526	2025	5	26	Mayo	Q2	S1	2025-05-26
20250527	2025	5	27	Mayo	Q2	S1	2025-05-27
20250528	2025	5	28	Mayo	Q2	S1	2025-05-28
20250529	2025	5	29	Mayo	Q2	S1	2025-05-29
20250530	2025	5	30	Mayo	Q2	S1	2025-05-30
20250531	2025	5	31	Mayo	Q2	S1	2025-05-31
20250601	2025	6	1	Junio	Q2	S1	2025-06-01
20250602	2025	6	2	Junio	Q2	S1	2025-06-02
20250603	2025	6	3	Junio	Q2	S1	2025-06-03
20250604	2025	6	4	Junio	Q2	S1	2025-06-04
20250605	2025	6	5	Junio	Q2	S1	2025-06-05
20250606	2025	6	6	Junio	Q2	S1	2025-06-06
20250607	2025	6	7	Junio	Q2	S1	2025-06-07
20250608	2025	6	8	Junio	Q2	S1	2025-06-08
20250609	2025	6	9	Junio	Q2	S1	2025-06-09
20250610	2025	6	10	Junio	Q2	S1	2025-06-10
20250611	2025	6	11	Junio	Q2	S1	2025-06-11
20250612	2025	6	12	Junio	Q2	S1	2025-06-12
20250613	2025	6	13	Junio	Q2	S1	2025-06-13
20250614	2025	6	14	Junio	Q2	S1	2025-06-14
20250615	2025	6	15	Junio	Q2	S1	2025-06-15
20250616	2025	6	16	Junio	Q2	S1	2025-06-16
20250617	2025	6	17	Junio	Q2	S1	2025-06-17
20250618	2025	6	18	Junio	Q2	S1	2025-06-18
20250619	2025	6	19	Junio	Q2	S1	2025-06-19
20250620	2025	6	20	Junio	Q2	S1	2025-06-20
20250621	2025	6	21	Junio	Q2	S1	2025-06-21
20250622	2025	6	22	Junio	Q2	S1	2025-06-22
20250623	2025	6	23	Junio	Q2	S1	2025-06-23
20250624	2025	6	24	Junio	Q2	S1	2025-06-24
20250625	2025	6	25	Junio	Q2	S1	2025-06-25
20250626	2025	6	26	Junio	Q2	S1	2025-06-26
20250627	2025	6	27	Junio	Q2	S1	2025-06-27
20250628	2025	6	28	Junio	Q2	S1	2025-06-28
20250629	2025	6	29	Junio	Q2	S1	2025-06-29
20250630	2025	6	30	Junio	Q2	S1	2025-06-30
20250701	2025	7	1	Julio	Q3	S2	2025-07-01
20250702	2025	7	2	Julio	Q3	S2	2025-07-02
20250703	2025	7	3	Julio	Q3	S2	2025-07-03
20250704	2025	7	4	Julio	Q3	S2	2025-07-04
20250705	2025	7	5	Julio	Q3	S2	2025-07-05
20250706	2025	7	6	Julio	Q3	S2	2025-07-06
20250707	2025	7	7	Julio	Q3	S2	2025-07-07
20250708	2025	7	8	Julio	Q3	S2	2025-07-08
20250709	2025	7	9	Julio	Q3	S2	2025-07-09
20250710	2025	7	10	Julio	Q3	S2	2025-07-10
20250711	2025	7	11	Julio	Q3	S2	2025-07-11
20250712	2025	7	12	Julio	Q3	S2	2025-07-12
20250713	2025	7	13	Julio	Q3	S2	2025-07-13
20250714	2025	7	14	Julio	Q3	S2	2025-07-14
20250715	2025	7	15	Julio	Q3	S2	2025-07-15
20250716	2025	7	16	Julio	Q3	S2	2025-07-16
20250717	2025	7	17	Julio	Q3	S2	2025-07-17
20250718	2025	7	18	Julio	Q3	S2	2025-07-18
20250719	2025	7	19	Julio	Q3	S2	2025-07-19
20250720	2025	7	20	Julio	Q3	S2	2025-07-20
20250721	2025	7	21	Julio	Q3	S2	2025-07-21
20250722	2025	7	22	Julio	Q3	S2	2025-07-22
20250723	2025	7	23	Julio	Q3	S2	2025-07-23
20250724	2025	7	24	Julio	Q3	S2	2025-07-24
20250725	2025	7	25	Julio	Q3	S2	2025-07-25
20250726	2025	7	26	Julio	Q3	S2	2025-07-26
20250727	2025	7	27	Julio	Q3	S2	2025-07-27
20250728	2025	7	28	Julio	Q3	S2	2025-07-28
20250729	2025	7	29	Julio	Q3	S2	2025-07-29
20250730	2025	7	30	Julio	Q3	S2	2025-07-30
20250731	2025	7	31	Julio	Q3	S2	2025-07-31
20250801	2025	8	1	Agosto	Q3	S2	2025-08-01
20250802	2025	8	2	Agosto	Q3	S2	2025-08-02
20250803	2025	8	3	Agosto	Q3	S2	2025-08-03
20250804	2025	8	4	Agosto	Q3	S2	2025-08-04
20250805	2025	8	5	Agosto	Q3	S2	2025-08-05
20250806	2025	8	6	Agosto	Q3	S2	2025-08-06
20250807	2025	8	7	Agosto	Q3	S2	2025-08-07
20250808	2025	8	8	Agosto	Q3	S2	2025-08-08
20250809	2025	8	9	Agosto	Q3	S2	2025-08-09
20250810	2025	8	10	Agosto	Q3	S2	2025-08-10
20250811	2025	8	11	Agosto	Q3	S2	2025-08-11
20250812	2025	8	12	Agosto	Q3	S2	2025-08-12
20250813	2025	8	13	Agosto	Q3	S2	2025-08-13
20250814	2025	8	14	Agosto	Q3	S2	2025-08-14
20250815	2025	8	15	Agosto	Q3	S2	2025-08-15
20250816	2025	8	16	Agosto	Q3	S2	2025-08-16
20250817	2025	8	17	Agosto	Q3	S2	2025-08-17
20250818	2025	8	18	Agosto	Q3	S2	2025-08-18
20250819	2025	8	19	Agosto	Q3	S2	2025-08-19
20250820	2025	8	20	Agosto	Q3	S2	2025-08-20
20250821	2025	8	21	Agosto	Q3	S2	2025-08-21
20250822	2025	8	22	Agosto	Q3	S2	2025-08-22
20250823	2025	8	23	Agosto	Q3	S2	2025-08-23
20250824	2025	8	24	Agosto	Q3	S2	2025-08-24
20250825	2025	8	25	Agosto	Q3	S2	2025-08-25
20250826	2025	8	26	Agosto	Q3	S2	2025-08-26
20250827	2025	8	27	Agosto	Q3	S2	2025-08-27
20250828	2025	8	28	Agosto	Q3	S2	2025-08-28
20250829	2025	8	29	Agosto	Q3	S2	2025-08-29
20250830	2025	8	30	Agosto	Q3	S2	2025-08-30
20250831	2025	8	31	Agosto	Q3	S2	2025-08-31
20250901	2025	9	1	Septiembre	Q3	S2	2025-09-01
20250902	2025	9	2	Septiembre	Q3	S2	2025-09-02
20250903	2025	9	3	Septiembre	Q3	S2	2025-09-03
20250904	2025	9	4	Septiembre	Q3	S2	2025-09-04
20250905	2025	9	5	Septiembre	Q3	S2	2025-09-05
20250906	2025	9	6	Septiembre	Q3	S2	2025-09-06
20250907	2025	9	7	Septiembre	Q3	S2	2025-09-07
20250908	2025	9	8	Septiembre	Q3	S2	2025-09-08
20250909	2025	9	9	Septiembre	Q3	S2	2025-09-09
20250910	2025	9	10	Septiembre	Q3	S2	2025-09-10
20250911	2025	9	11	Septiembre	Q3	S2	2025-09-11
20250912	2025	9	12	Septiembre	Q3	S2	2025-09-12
20250913	2025	9	13	Septiembre	Q3	S2	2025-09-13
20250914	2025	9	14	Septiembre	Q3	S2	2025-09-14
20250915	2025	9	15	Septiembre	Q3	S2	2025-09-15
20250916	2025	9	16	Septiembre	Q3	S2	2025-09-16
20250917	2025	9	17	Septiembre	Q3	S2	2025-09-17
20250918	2025	9	18	Septiembre	Q3	S2	2025-09-18
20250919	2025	9	19	Septiembre	Q3	S2	2025-09-19
20250920	2025	9	20	Septiembre	Q3	S2	2025-09-20
20250921	2025	9	21	Septiembre	Q3	S2	2025-09-21
20250922	2025	9	22	Septiembre	Q3	S2	2025-09-22
20250923	2025	9	23	Septiembre	Q3	S2	2025-09-23
20250924	2025	9	24	Septiembre	Q3	S2	2025-09-24
20250925	2025	9	25	Septiembre	Q3	S2	2025-09-25
20250926	2025	9	26	Septiembre	Q3	S2	2025-09-26
20250927	2025	9	27	Septiembre	Q3	S2	2025-09-27
20250928	2025	9	28	Septiembre	Q3	S2	2025-09-28
20250929	2025	9	29	Septiembre	Q3	S2	2025-09-29
20250930	2025	9	30	Septiembre	Q3	S2	2025-09-30
20251001	2025	10	1	Octubre	Q4	S2	2025-10-01
20251002	2025	10	2	Octubre	Q4	S2	2025-10-02
20251003	2025	10	3	Octubre	Q4	S2	2025-10-03
20251004	2025	10	4	Octubre	Q4	S2	2025-10-04
20251005	2025	10	5	Octubre	Q4	S2	2025-10-05
20251006	2025	10	6	Octubre	Q4	S2	2025-10-06
20251007	2025	10	7	Octubre	Q4	S2	2025-10-07
20251008	2025	10	8	Octubre	Q4	S2	2025-10-08
20251009	2025	10	9	Octubre	Q4	S2	2025-10-09
20251010	2025	10	10	Octubre	Q4	S2	2025-10-10
20251011	2025	10	11	Octubre	Q4	S2	2025-10-11
20251012	2025	10	12	Octubre	Q4	S2	2025-10-12
20251013	2025	10	13	Octubre	Q4	S2	2025-10-13
20251014	2025	10	14	Octubre	Q4	S2	2025-10-14
20251015	2025	10	15	Octubre	Q4	S2	2025-10-15
20251016	2025	10	16	Octubre	Q4	S2	2025-10-16
20251017	2025	10	17	Octubre	Q4	S2	2025-10-17
20251018	2025	10	18	Octubre	Q4	S2	2025-10-18
20251019	2025	10	19	Octubre	Q4	S2	2025-10-19
20251020	2025	10	20	Octubre	Q4	S2	2025-10-20
20251021	2025	10	21	Octubre	Q4	S2	2025-10-21
20251022	2025	10	22	Octubre	Q4	S2	2025-10-22
20251023	2025	10	23	Octubre	Q4	S2	2025-10-23
20251024	2025	10	24	Octubre	Q4	S2	2025-10-24
20251025	2025	10	25	Octubre	Q4	S2	2025-10-25
20251026	2025	10	26	Octubre	Q4	S2	2025-10-26
20251027	2025	10	27	Octubre	Q4	S2	2025-10-27
20251028	2025	10	28	Octubre	Q4	S2	2025-10-28
20251029	2025	10	29	Octubre	Q4	S2	2025-10-29
20251030	2025	10	30	Octubre	Q4	S2	2025-10-30
20251031	2025	10	31	Octubre	Q4	S2	2025-10-31
20251101	2025	11	1	Noviembre	Q4	S2	2025-11-01
20251102	2025	11	2	Noviembre	Q4	S2	2025-11-02
20251103	2025	11	3	Noviembre	Q4	S2	2025-11-03
20251104	2025	11	4	Noviembre	Q4	S2	2025-11-04
20251105	2025	11	5	Noviembre	Q4	S2	2025-11-05
20251106	2025	11	6	Noviembre	Q4	S2	2025-11-06
20251107	2025	11	7	Noviembre	Q4	S2	2025-11-07
20251108	2025	11	8	Noviembre	Q4	S2	2025-11-08
20251109	2025	11	9	Noviembre	Q4	S2	2025-11-09
20251110	2025	11	10	Noviembre	Q4	S2	2025-11-10
20251111	2025	11	11	Noviembre	Q4	S2	2025-11-11
20251112	2025	11	12	Noviembre	Q4	S2	2025-11-12
20251113	2025	11	13	Noviembre	Q4	S2	2025-11-13
20251114	2025	11	14	Noviembre	Q4	S2	2025-11-14
20251115	2025	11	15	Noviembre	Q4	S2	2025-11-15
20251116	2025	11	16	Noviembre	Q4	S2	2025-11-16
20251117	2025	11	17	Noviembre	Q4	S2	2025-11-17
20251118	2025	11	18	Noviembre	Q4	S2	2025-11-18
20251119	2025	11	19	Noviembre	Q4	S2	2025-11-19
20251120	2025	11	20	Noviembre	Q4	S2	2025-11-20
20251121	2025	11	21	Noviembre	Q4	S2	2025-11-21
20251122	2025	11	22	Noviembre	Q4	S2	2025-11-22
20251123	2025	11	23	Noviembre	Q4	S2	2025-11-23
20251124	2025	11	24	Noviembre	Q4	S2	2025-11-24
20251125	2025	11	25	Noviembre	Q4	S2	2025-11-25
20251126	2025	11	26	Noviembre	Q4	S2	2025-11-26
20251127	2025	11	27	Noviembre	Q4	S2	2025-11-27
20251128	2025	11	28	Noviembre	Q4	S2	2025-11-28
20251129	2025	11	29	Noviembre	Q4	S2	2025-11-29
20251130	2025	11	30	Noviembre	Q4	S2	2025-11-30
20251201	2025	12	1	Diciembre	Q4	S2	2025-12-01
20251202	2025	12	2	Diciembre	Q4	S2	2025-12-02
20251203	2025	12	3	Diciembre	Q4	S2	2025-12-03
20251204	2025	12	4	Diciembre	Q4	S2	2025-12-04
20251205	2025	12	5	Diciembre	Q4	S2	2025-12-05
20251206	2025	12	6	Diciembre	Q4	S2	2025-12-06
20251207	2025	12	7	Diciembre	Q4	S2	2025-12-07
20251208	2025	12	8	Diciembre	Q4	S2	2025-12-08
20251209	2025	12	9	Diciembre	Q4	S2	2025-12-09
20251210	2025	12	10	Diciembre	Q4	S2	2025-12-10
20251211	2025	12	11	Diciembre	Q4	S2	2025-12-11
20251212	2025	12	12	Diciembre	Q4	S2	2025-12-12
20251213	2025	12	13	Diciembre	Q4	S2	2025-12-13
20251214	2025	12	14	Diciembre	Q4	S2	2025-12-14
20251215	2025	12	15	Diciembre	Q4	S2	2025-12-15
20251216	2025	12	16	Diciembre	Q4	S2	2025-12-16
20251217	2025	12	17	Diciembre	Q4	S2	2025-12-17
20251218	2025	12	18	Diciembre	Q4	S2	2025-12-18
20251219	2025	12	19	Diciembre	Q4	S2	2025-12-19
20251220	2025	12	20	Diciembre	Q4	S2	2025-12-20
20251221	2025	12	21	Diciembre	Q4	S2	2025-12-21
20251222	2025	12	22	Diciembre	Q4	S2	2025-12-22
20251223	2025	12	23	Diciembre	Q4	S2	2025-12-23
20251224	2025	12	24	Diciembre	Q4	S2	2025-12-24
20251225	2025	12	25	Diciembre	Q4	S2	2025-12-25
20251226	2025	12	26	Diciembre	Q4	S2	2025-12-26
20251227	2025	12	27	Diciembre	Q4	S2	2025-12-27
20251228	2025	12	28	Diciembre	Q4	S2	2025-12-28
20251229	2025	12	29	Diciembre	Q4	S2	2025-12-29
20251230	2025	12	30	Diciembre	Q4	S2	2025-12-30
20251231	2025	12	31	Diciembre	Q4	S2	2025-12-31
20260101	2026	1	1	Enero	Q1	S1	2026-01-01
20260102	2026	1	2	Enero	Q1	S1	2026-01-02
20260103	2026	1	3	Enero	Q1	S1	2026-01-03
20260104	2026	1	4	Enero	Q1	S1	2026-01-04
20260105	2026	1	5	Enero	Q1	S1	2026-01-05
20260106	2026	1	6	Enero	Q1	S1	2026-01-06
20260107	2026	1	7	Enero	Q1	S1	2026-01-07
20260108	2026	1	8	Enero	Q1	S1	2026-01-08
20260109	2026	1	9	Enero	Q1	S1	2026-01-09
20260110	2026	1	10	Enero	Q1	S1	2026-01-10
20260111	2026	1	11	Enero	Q1	S1	2026-01-11
20260112	2026	1	12	Enero	Q1	S1	2026-01-12
20260113	2026	1	13	Enero	Q1	S1	2026-01-13
20260114	2026	1	14	Enero	Q1	S1	2026-01-14
20260115	2026	1	15	Enero	Q1	S1	2026-01-15
20260116	2026	1	16	Enero	Q1	S1	2026-01-16
20260117	2026	1	17	Enero	Q1	S1	2026-01-17
20260118	2026	1	18	Enero	Q1	S1	2026-01-18
20260119	2026	1	19	Enero	Q1	S1	2026-01-19
20260120	2026	1	20	Enero	Q1	S1	2026-01-20
20260121	2026	1	21	Enero	Q1	S1	2026-01-21
20260122	2026	1	22	Enero	Q1	S1	2026-01-22
20260123	2026	1	23	Enero	Q1	S1	2026-01-23
20260124	2026	1	24	Enero	Q1	S1	2026-01-24
20260125	2026	1	25	Enero	Q1	S1	2026-01-25
20260126	2026	1	26	Enero	Q1	S1	2026-01-26
20260127	2026	1	27	Enero	Q1	S1	2026-01-27
20260128	2026	1	28	Enero	Q1	S1	2026-01-28
20260129	2026	1	29	Enero	Q1	S1	2026-01-29
20260130	2026	1	30	Enero	Q1	S1	2026-01-30
20260131	2026	1	31	Enero	Q1	S1	2026-01-31
20260201	2026	2	1	Febrero	Q1	S1	2026-02-01
20260202	2026	2	2	Febrero	Q1	S1	2026-02-02
20260203	2026	2	3	Febrero	Q1	S1	2026-02-03
20260204	2026	2	4	Febrero	Q1	S1	2026-02-04
20260205	2026	2	5	Febrero	Q1	S1	2026-02-05
20260206	2026	2	6	Febrero	Q1	S1	2026-02-06
20260207	2026	2	7	Febrero	Q1	S1	2026-02-07
20260208	2026	2	8	Febrero	Q1	S1	2026-02-08
20260209	2026	2	9	Febrero	Q1	S1	2026-02-09
20260210	2026	2	10	Febrero	Q1	S1	2026-02-10
20260211	2026	2	11	Febrero	Q1	S1	2026-02-11
20260212	2026	2	12	Febrero	Q1	S1	2026-02-12
20260213	2026	2	13	Febrero	Q1	S1	2026-02-13
20260214	2026	2	14	Febrero	Q1	S1	2026-02-14
20260215	2026	2	15	Febrero	Q1	S1	2026-02-15
20260216	2026	2	16	Febrero	Q1	S1	2026-02-16
20260217	2026	2	17	Febrero	Q1	S1	2026-02-17
20260218	2026	2	18	Febrero	Q1	S1	2026-02-18
20260219	2026	2	19	Febrero	Q1	S1	2026-02-19
20260220	2026	2	20	Febrero	Q1	S1	2026-02-20
20260221	2026	2	21	Febrero	Q1	S1	2026-02-21
20260222	2026	2	22	Febrero	Q1	S1	2026-02-22
20260223	2026	2	23	Febrero	Q1	S1	2026-02-23
20260224	2026	2	24	Febrero	Q1	S1	2026-02-24
20260225	2026	2	25	Febrero	Q1	S1	2026-02-25
20260226	2026	2	26	Febrero	Q1	S1	2026-02-26
20260227	2026	2	27	Febrero	Q1	S1	2026-02-27
20260228	2026	2	28	Febrero	Q1	S1	2026-02-28
20260301	2026	3	1	Marzo	Q1	S1	2026-03-01
20260302	2026	3	2	Marzo	Q1	S1	2026-03-02
20260303	2026	3	3	Marzo	Q1	S1	2026-03-03
20260304	2026	3	4	Marzo	Q1	S1	2026-03-04
20260305	2026	3	5	Marzo	Q1	S1	2026-03-05
20260306	2026	3	6	Marzo	Q1	S1	2026-03-06
20260307	2026	3	7	Marzo	Q1	S1	2026-03-07
20260308	2026	3	8	Marzo	Q1	S1	2026-03-08
20260309	2026	3	9	Marzo	Q1	S1	2026-03-09
20260310	2026	3	10	Marzo	Q1	S1	2026-03-10
20260311	2026	3	11	Marzo	Q1	S1	2026-03-11
20260312	2026	3	12	Marzo	Q1	S1	2026-03-12
20260313	2026	3	13	Marzo	Q1	S1	2026-03-13
20260314	2026	3	14	Marzo	Q1	S1	2026-03-14
20260315	2026	3	15	Marzo	Q1	S1	2026-03-15
20260316	2026	3	16	Marzo	Q1	S1	2026-03-16
20260317	2026	3	17	Marzo	Q1	S1	2026-03-17
20260318	2026	3	18	Marzo	Q1	S1	2026-03-18
20260319	2026	3	19	Marzo	Q1	S1	2026-03-19
20260320	2026	3	20	Marzo	Q1	S1	2026-03-20
20260321	2026	3	21	Marzo	Q1	S1	2026-03-21
20260322	2026	3	22	Marzo	Q1	S1	2026-03-22
20260323	2026	3	23	Marzo	Q1	S1	2026-03-23
20260324	2026	3	24	Marzo	Q1	S1	2026-03-24
20260325	2026	3	25	Marzo	Q1	S1	2026-03-25
20260326	2026	3	26	Marzo	Q1	S1	2026-03-26
20260327	2026	3	27	Marzo	Q1	S1	2026-03-27
20260328	2026	3	28	Marzo	Q1	S1	2026-03-28
20260329	2026	3	29	Marzo	Q1	S1	2026-03-29
20260330	2026	3	30	Marzo	Q1	S1	2026-03-30
20260331	2026	3	31	Marzo	Q1	S1	2026-03-31
20260401	2026	4	1	Abril	Q2	S1	2026-04-01
20260402	2026	4	2	Abril	Q2	S1	2026-04-02
20260403	2026	4	3	Abril	Q2	S1	2026-04-03
20260404	2026	4	4	Abril	Q2	S1	2026-04-04
20260405	2026	4	5	Abril	Q2	S1	2026-04-05
20260406	2026	4	6	Abril	Q2	S1	2026-04-06
20260407	2026	4	7	Abril	Q2	S1	2026-04-07
20260408	2026	4	8	Abril	Q2	S1	2026-04-08
20260409	2026	4	9	Abril	Q2	S1	2026-04-09
20260410	2026	4	10	Abril	Q2	S1	2026-04-10
20260411	2026	4	11	Abril	Q2	S1	2026-04-11
20260412	2026	4	12	Abril	Q2	S1	2026-04-12
20260413	2026	4	13	Abril	Q2	S1	2026-04-13
20260414	2026	4	14	Abril	Q2	S1	2026-04-14
20260415	2026	4	15	Abril	Q2	S1	2026-04-15
20260416	2026	4	16	Abril	Q2	S1	2026-04-16
20260417	2026	4	17	Abril	Q2	S1	2026-04-17
20260418	2026	4	18	Abril	Q2	S1	2026-04-18
20260419	2026	4	19	Abril	Q2	S1	2026-04-19
20260420	2026	4	20	Abril	Q2	S1	2026-04-20
20260421	2026	4	21	Abril	Q2	S1	2026-04-21
20260422	2026	4	22	Abril	Q2	S1	2026-04-22
20260423	2026	4	23	Abril	Q2	S1	2026-04-23
20260424	2026	4	24	Abril	Q2	S1	2026-04-24
20260425	2026	4	25	Abril	Q2	S1	2026-04-25
20260426	2026	4	26	Abril	Q2	S1	2026-04-26
20260427	2026	4	27	Abril	Q2	S1	2026-04-27
20260428	2026	4	28	Abril	Q2	S1	2026-04-28
20260429	2026	4	29	Abril	Q2	S1	2026-04-29
20260430	2026	4	30	Abril	Q2	S1	2026-04-30
20260501	2026	5	1	Mayo	Q2	S1	2026-05-01
20260502	2026	5	2	Mayo	Q2	S1	2026-05-02
20260503	2026	5	3	Mayo	Q2	S1	2026-05-03
20260504	2026	5	4	Mayo	Q2	S1	2026-05-04
20260505	2026	5	5	Mayo	Q2	S1	2026-05-05
20260506	2026	5	6	Mayo	Q2	S1	2026-05-06
20260507	2026	5	7	Mayo	Q2	S1	2026-05-07
20260508	2026	5	8	Mayo	Q2	S1	2026-05-08
20260509	2026	5	9	Mayo	Q2	S1	2026-05-09
20260510	2026	5	10	Mayo	Q2	S1	2026-05-10
20260511	2026	5	11	Mayo	Q2	S1	2026-05-11
20260512	2026	5	12	Mayo	Q2	S1	2026-05-12
20260513	2026	5	13	Mayo	Q2	S1	2026-05-13
20260514	2026	5	14	Mayo	Q2	S1	2026-05-14
20260515	2026	5	15	Mayo	Q2	S1	2026-05-15
20260516	2026	5	16	Mayo	Q2	S1	2026-05-16
20260517	2026	5	17	Mayo	Q2	S1	2026-05-17
20260518	2026	5	18	Mayo	Q2	S1	2026-05-18
20260519	2026	5	19	Mayo	Q2	S1	2026-05-19
20260520	2026	5	20	Mayo	Q2	S1	2026-05-20
20260521	2026	5	21	Mayo	Q2	S1	2026-05-21
20260522	2026	5	22	Mayo	Q2	S1	2026-05-22
20260523	2026	5	23	Mayo	Q2	S1	2026-05-23
20260524	2026	5	24	Mayo	Q2	S1	2026-05-24
20260525	2026	5	25	Mayo	Q2	S1	2026-05-25
20260526	2026	5	26	Mayo	Q2	S1	2026-05-26
20260527	2026	5	27	Mayo	Q2	S1	2026-05-27
20260528	2026	5	28	Mayo	Q2	S1	2026-05-28
20260529	2026	5	29	Mayo	Q2	S1	2026-05-29
20260530	2026	5	30	Mayo	Q2	S1	2026-05-30
20260531	2026	5	31	Mayo	Q2	S1	2026-05-31
20260601	2026	6	1	Junio	Q2	S1	2026-06-01
20260602	2026	6	2	Junio	Q2	S1	2026-06-02
20260603	2026	6	3	Junio	Q2	S1	2026-06-03
20260604	2026	6	4	Junio	Q2	S1	2026-06-04
20260605	2026	6	5	Junio	Q2	S1	2026-06-05
20260606	2026	6	6	Junio	Q2	S1	2026-06-06
20260607	2026	6	7	Junio	Q2	S1	2026-06-07
20260608	2026	6	8	Junio	Q2	S1	2026-06-08
20260609	2026	6	9	Junio	Q2	S1	2026-06-09
20260610	2026	6	10	Junio	Q2	S1	2026-06-10
20260611	2026	6	11	Junio	Q2	S1	2026-06-11
20260612	2026	6	12	Junio	Q2	S1	2026-06-12
20260613	2026	6	13	Junio	Q2	S1	2026-06-13
20260614	2026	6	14	Junio	Q2	S1	2026-06-14
20260615	2026	6	15	Junio	Q2	S1	2026-06-15
20260616	2026	6	16	Junio	Q2	S1	2026-06-16
20260617	2026	6	17	Junio	Q2	S1	2026-06-17
20260618	2026	6	18	Junio	Q2	S1	2026-06-18
20260619	2026	6	19	Junio	Q2	S1	2026-06-19
20260620	2026	6	20	Junio	Q2	S1	2026-06-20
20260621	2026	6	21	Junio	Q2	S1	2026-06-21
20260622	2026	6	22	Junio	Q2	S1	2026-06-22
20260623	2026	6	23	Junio	Q2	S1	2026-06-23
20260624	2026	6	24	Junio	Q2	S1	2026-06-24
20260625	2026	6	25	Junio	Q2	S1	2026-06-25
20260626	2026	6	26	Junio	Q2	S1	2026-06-26
20260627	2026	6	27	Junio	Q2	S1	2026-06-27
20260628	2026	6	28	Junio	Q2	S1	2026-06-28
20260629	2026	6	29	Junio	Q2	S1	2026-06-29
20260630	2026	6	30	Junio	Q2	S1	2026-06-30
20260701	2026	7	1	Julio	Q3	S2	2026-07-01
20260702	2026	7	2	Julio	Q3	S2	2026-07-02
20260703	2026	7	3	Julio	Q3	S2	2026-07-03
20260704	2026	7	4	Julio	Q3	S2	2026-07-04
20260705	2026	7	5	Julio	Q3	S2	2026-07-05
20260706	2026	7	6	Julio	Q3	S2	2026-07-06
20260707	2026	7	7	Julio	Q3	S2	2026-07-07
20260708	2026	7	8	Julio	Q3	S2	2026-07-08
20260709	2026	7	9	Julio	Q3	S2	2026-07-09
20260710	2026	7	10	Julio	Q3	S2	2026-07-10
20260711	2026	7	11	Julio	Q3	S2	2026-07-11
20260712	2026	7	12	Julio	Q3	S2	2026-07-12
20260713	2026	7	13	Julio	Q3	S2	2026-07-13
20260714	2026	7	14	Julio	Q3	S2	2026-07-14
20260715	2026	7	15	Julio	Q3	S2	2026-07-15
20260716	2026	7	16	Julio	Q3	S2	2026-07-16
20260717	2026	7	17	Julio	Q3	S2	2026-07-17
20260718	2026	7	18	Julio	Q3	S2	2026-07-18
20260719	2026	7	19	Julio	Q3	S2	2026-07-19
20260720	2026	7	20	Julio	Q3	S2	2026-07-20
20260721	2026	7	21	Julio	Q3	S2	2026-07-21
20260722	2026	7	22	Julio	Q3	S2	2026-07-22
20260723	2026	7	23	Julio	Q3	S2	2026-07-23
20260724	2026	7	24	Julio	Q3	S2	2026-07-24
20260725	2026	7	25	Julio	Q3	S2	2026-07-25
20260726	2026	7	26	Julio	Q3	S2	2026-07-26
20260727	2026	7	27	Julio	Q3	S2	2026-07-27
20260728	2026	7	28	Julio	Q3	S2	2026-07-28
20260729	2026	7	29	Julio	Q3	S2	2026-07-29
20260730	2026	7	30	Julio	Q3	S2	2026-07-30
20260731	2026	7	31	Julio	Q3	S2	2026-07-31
20260801	2026	8	1	Agosto	Q3	S2	2026-08-01
20260802	2026	8	2	Agosto	Q3	S2	2026-08-02
20260803	2026	8	3	Agosto	Q3	S2	2026-08-03
20260804	2026	8	4	Agosto	Q3	S2	2026-08-04
20260805	2026	8	5	Agosto	Q3	S2	2026-08-05
20260806	2026	8	6	Agosto	Q3	S2	2026-08-06
20260807	2026	8	7	Agosto	Q3	S2	2026-08-07
20260808	2026	8	8	Agosto	Q3	S2	2026-08-08
20260809	2026	8	9	Agosto	Q3	S2	2026-08-09
20260810	2026	8	10	Agosto	Q3	S2	2026-08-10
20260811	2026	8	11	Agosto	Q3	S2	2026-08-11
20260812	2026	8	12	Agosto	Q3	S2	2026-08-12
20260813	2026	8	13	Agosto	Q3	S2	2026-08-13
20260814	2026	8	14	Agosto	Q3	S2	2026-08-14
20260815	2026	8	15	Agosto	Q3	S2	2026-08-15
20260816	2026	8	16	Agosto	Q3	S2	2026-08-16
20260817	2026	8	17	Agosto	Q3	S2	2026-08-17
20260818	2026	8	18	Agosto	Q3	S2	2026-08-18
20260819	2026	8	19	Agosto	Q3	S2	2026-08-19
20260820	2026	8	20	Agosto	Q3	S2	2026-08-20
20260821	2026	8	21	Agosto	Q3	S2	2026-08-21
20260822	2026	8	22	Agosto	Q3	S2	2026-08-22
20260823	2026	8	23	Agosto	Q3	S2	2026-08-23
20260824	2026	8	24	Agosto	Q3	S2	2026-08-24
20260825	2026	8	25	Agosto	Q3	S2	2026-08-25
20260826	2026	8	26	Agosto	Q3	S2	2026-08-26
20260827	2026	8	27	Agosto	Q3	S2	2026-08-27
20260828	2026	8	28	Agosto	Q3	S2	2026-08-28
20260829	2026	8	29	Agosto	Q3	S2	2026-08-29
20260830	2026	8	30	Agosto	Q3	S2	2026-08-30
20260831	2026	8	31	Agosto	Q3	S2	2026-08-31
20260901	2026	9	1	Septiembre	Q3	S2	2026-09-01
20260902	2026	9	2	Septiembre	Q3	S2	2026-09-02
20260903	2026	9	3	Septiembre	Q3	S2	2026-09-03
20260904	2026	9	4	Septiembre	Q3	S2	2026-09-04
20260905	2026	9	5	Septiembre	Q3	S2	2026-09-05
20260906	2026	9	6	Septiembre	Q3	S2	2026-09-06
20260907	2026	9	7	Septiembre	Q3	S2	2026-09-07
20260908	2026	9	8	Septiembre	Q3	S2	2026-09-08
20260909	2026	9	9	Septiembre	Q3	S2	2026-09-09
20260910	2026	9	10	Septiembre	Q3	S2	2026-09-10
20260911	2026	9	11	Septiembre	Q3	S2	2026-09-11
20260912	2026	9	12	Septiembre	Q3	S2	2026-09-12
20260913	2026	9	13	Septiembre	Q3	S2	2026-09-13
20260914	2026	9	14	Septiembre	Q3	S2	2026-09-14
20260915	2026	9	15	Septiembre	Q3	S2	2026-09-15
20260916	2026	9	16	Septiembre	Q3	S2	2026-09-16
20260917	2026	9	17	Septiembre	Q3	S2	2026-09-17
20260918	2026	9	18	Septiembre	Q3	S2	2026-09-18
20260919	2026	9	19	Septiembre	Q3	S2	2026-09-19
20260920	2026	9	20	Septiembre	Q3	S2	2026-09-20
20260921	2026	9	21	Septiembre	Q3	S2	2026-09-21
20260922	2026	9	22	Septiembre	Q3	S2	2026-09-22
20260923	2026	9	23	Septiembre	Q3	S2	2026-09-23
20260924	2026	9	24	Septiembre	Q3	S2	2026-09-24
20260925	2026	9	25	Septiembre	Q3	S2	2026-09-25
20260926	2026	9	26	Septiembre	Q3	S2	2026-09-26
20260927	2026	9	27	Septiembre	Q3	S2	2026-09-27
20260928	2026	9	28	Septiembre	Q3	S2	2026-09-28
20260929	2026	9	29	Septiembre	Q3	S2	2026-09-29
20260930	2026	9	30	Septiembre	Q3	S2	2026-09-30
20261001	2026	10	1	Octubre	Q4	S2	2026-10-01
20261002	2026	10	2	Octubre	Q4	S2	2026-10-02
20261003	2026	10	3	Octubre	Q4	S2	2026-10-03
20261004	2026	10	4	Octubre	Q4	S2	2026-10-04
20261005	2026	10	5	Octubre	Q4	S2	2026-10-05
20261006	2026	10	6	Octubre	Q4	S2	2026-10-06
20261007	2026	10	7	Octubre	Q4	S2	2026-10-07
20261008	2026	10	8	Octubre	Q4	S2	2026-10-08
20261009	2026	10	9	Octubre	Q4	S2	2026-10-09
20261010	2026	10	10	Octubre	Q4	S2	2026-10-10
20261011	2026	10	11	Octubre	Q4	S2	2026-10-11
20261012	2026	10	12	Octubre	Q4	S2	2026-10-12
20261013	2026	10	13	Octubre	Q4	S2	2026-10-13
20261014	2026	10	14	Octubre	Q4	S2	2026-10-14
20261015	2026	10	15	Octubre	Q4	S2	2026-10-15
20261016	2026	10	16	Octubre	Q4	S2	2026-10-16
20261017	2026	10	17	Octubre	Q4	S2	2026-10-17
20261018	2026	10	18	Octubre	Q4	S2	2026-10-18
20261019	2026	10	19	Octubre	Q4	S2	2026-10-19
20261020	2026	10	20	Octubre	Q4	S2	2026-10-20
20261021	2026	10	21	Octubre	Q4	S2	2026-10-21
20261022	2026	10	22	Octubre	Q4	S2	2026-10-22
20261023	2026	10	23	Octubre	Q4	S2	2026-10-23
20261024	2026	10	24	Octubre	Q4	S2	2026-10-24
20261025	2026	10	25	Octubre	Q4	S2	2026-10-25
20261026	2026	10	26	Octubre	Q4	S2	2026-10-26
20261027	2026	10	27	Octubre	Q4	S2	2026-10-27
20261028	2026	10	28	Octubre	Q4	S2	2026-10-28
20261029	2026	10	29	Octubre	Q4	S2	2026-10-29
20261030	2026	10	30	Octubre	Q4	S2	2026-10-30
20261031	2026	10	31	Octubre	Q4	S2	2026-10-31
20261101	2026	11	1	Noviembre	Q4	S2	2026-11-01
20261102	2026	11	2	Noviembre	Q4	S2	2026-11-02
20261103	2026	11	3	Noviembre	Q4	S2	2026-11-03
20261104	2026	11	4	Noviembre	Q4	S2	2026-11-04
20261105	2026	11	5	Noviembre	Q4	S2	2026-11-05
20261106	2026	11	6	Noviembre	Q4	S2	2026-11-06
20261107	2026	11	7	Noviembre	Q4	S2	2026-11-07
20261108	2026	11	8	Noviembre	Q4	S2	2026-11-08
20261109	2026	11	9	Noviembre	Q4	S2	2026-11-09
20261110	2026	11	10	Noviembre	Q4	S2	2026-11-10
20261111	2026	11	11	Noviembre	Q4	S2	2026-11-11
20261112	2026	11	12	Noviembre	Q4	S2	2026-11-12
20261113	2026	11	13	Noviembre	Q4	S2	2026-11-13
20261114	2026	11	14	Noviembre	Q4	S2	2026-11-14
20261115	2026	11	15	Noviembre	Q4	S2	2026-11-15
20261116	2026	11	16	Noviembre	Q4	S2	2026-11-16
20261117	2026	11	17	Noviembre	Q4	S2	2026-11-17
20261118	2026	11	18	Noviembre	Q4	S2	2026-11-18
20261119	2026	11	19	Noviembre	Q4	S2	2026-11-19
20261120	2026	11	20	Noviembre	Q4	S2	2026-11-20
20261121	2026	11	21	Noviembre	Q4	S2	2026-11-21
20261122	2026	11	22	Noviembre	Q4	S2	2026-11-22
20261123	2026	11	23	Noviembre	Q4	S2	2026-11-23
20261124	2026	11	24	Noviembre	Q4	S2	2026-11-24
20261125	2026	11	25	Noviembre	Q4	S2	2026-11-25
20261126	2026	11	26	Noviembre	Q4	S2	2026-11-26
20261127	2026	11	27	Noviembre	Q4	S2	2026-11-27
20261128	2026	11	28	Noviembre	Q4	S2	2026-11-28
20261129	2026	11	29	Noviembre	Q4	S2	2026-11-29
20261130	2026	11	30	Noviembre	Q4	S2	2026-11-30
20261201	2026	12	1	Diciembre	Q4	S2	2026-12-01
20261202	2026	12	2	Diciembre	Q4	S2	2026-12-02
20261203	2026	12	3	Diciembre	Q4	S2	2026-12-03
20261204	2026	12	4	Diciembre	Q4	S2	2026-12-04
20261205	2026	12	5	Diciembre	Q4	S2	2026-12-05
20261206	2026	12	6	Diciembre	Q4	S2	2026-12-06
20261207	2026	12	7	Diciembre	Q4	S2	2026-12-07
20261208	2026	12	8	Diciembre	Q4	S2	2026-12-08
20261209	2026	12	9	Diciembre	Q4	S2	2026-12-09
20261210	2026	12	10	Diciembre	Q4	S2	2026-12-10
20261211	2026	12	11	Diciembre	Q4	S2	2026-12-11
20261212	2026	12	12	Diciembre	Q4	S2	2026-12-12
20261213	2026	12	13	Diciembre	Q4	S2	2026-12-13
20261214	2026	12	14	Diciembre	Q4	S2	2026-12-14
20261215	2026	12	15	Diciembre	Q4	S2	2026-12-15
20261216	2026	12	16	Diciembre	Q4	S2	2026-12-16
20261217	2026	12	17	Diciembre	Q4	S2	2026-12-17
20261218	2026	12	18	Diciembre	Q4	S2	2026-12-18
20261219	2026	12	19	Diciembre	Q4	S2	2026-12-19
20261220	2026	12	20	Diciembre	Q4	S2	2026-12-20
20261221	2026	12	21	Diciembre	Q4	S2	2026-12-21
20261222	2026	12	22	Diciembre	Q4	S2	2026-12-22
20261223	2026	12	23	Diciembre	Q4	S2	2026-12-23
20261224	2026	12	24	Diciembre	Q4	S2	2026-12-24
20261225	2026	12	25	Diciembre	Q4	S2	2026-12-25
20261226	2026	12	26	Diciembre	Q4	S2	2026-12-26
20261227	2026	12	27	Diciembre	Q4	S2	2026-12-27
20261228	2026	12	28	Diciembre	Q4	S2	2026-12-28
20261229	2026	12	29	Diciembre	Q4	S2	2026-12-29
20261230	2026	12	30	Diciembre	Q4	S2	2026-12-30
20261231	2026	12	31	Diciembre	Q4	S2	2026-12-31
20270101	2027	1	1	Enero	Q1	S1	2027-01-01
20270102	2027	1	2	Enero	Q1	S1	2027-01-02
20270103	2027	1	3	Enero	Q1	S1	2027-01-03
20270104	2027	1	4	Enero	Q1	S1	2027-01-04
20270105	2027	1	5	Enero	Q1	S1	2027-01-05
20270106	2027	1	6	Enero	Q1	S1	2027-01-06
20270107	2027	1	7	Enero	Q1	S1	2027-01-07
20270108	2027	1	8	Enero	Q1	S1	2027-01-08
20270109	2027	1	9	Enero	Q1	S1	2027-01-09
20270110	2027	1	10	Enero	Q1	S1	2027-01-10
20270111	2027	1	11	Enero	Q1	S1	2027-01-11
20270112	2027	1	12	Enero	Q1	S1	2027-01-12
20270113	2027	1	13	Enero	Q1	S1	2027-01-13
20270114	2027	1	14	Enero	Q1	S1	2027-01-14
20270115	2027	1	15	Enero	Q1	S1	2027-01-15
20270116	2027	1	16	Enero	Q1	S1	2027-01-16
20270117	2027	1	17	Enero	Q1	S1	2027-01-17
20270118	2027	1	18	Enero	Q1	S1	2027-01-18
20270119	2027	1	19	Enero	Q1	S1	2027-01-19
20270120	2027	1	20	Enero	Q1	S1	2027-01-20
20270121	2027	1	21	Enero	Q1	S1	2027-01-21
20270122	2027	1	22	Enero	Q1	S1	2027-01-22
20270123	2027	1	23	Enero	Q1	S1	2027-01-23
20270124	2027	1	24	Enero	Q1	S1	2027-01-24
20270125	2027	1	25	Enero	Q1	S1	2027-01-25
20270126	2027	1	26	Enero	Q1	S1	2027-01-26
20270127	2027	1	27	Enero	Q1	S1	2027-01-27
20270128	2027	1	28	Enero	Q1	S1	2027-01-28
20270129	2027	1	29	Enero	Q1	S1	2027-01-29
20270130	2027	1	30	Enero	Q1	S1	2027-01-30
20270131	2027	1	31	Enero	Q1	S1	2027-01-31
20270201	2027	2	1	Febrero	Q1	S1	2027-02-01
20270202	2027	2	2	Febrero	Q1	S1	2027-02-02
20270203	2027	2	3	Febrero	Q1	S1	2027-02-03
20270204	2027	2	4	Febrero	Q1	S1	2027-02-04
20270205	2027	2	5	Febrero	Q1	S1	2027-02-05
20270206	2027	2	6	Febrero	Q1	S1	2027-02-06
20270207	2027	2	7	Febrero	Q1	S1	2027-02-07
20270208	2027	2	8	Febrero	Q1	S1	2027-02-08
20270209	2027	2	9	Febrero	Q1	S1	2027-02-09
20270210	2027	2	10	Febrero	Q1	S1	2027-02-10
20270211	2027	2	11	Febrero	Q1	S1	2027-02-11
20270212	2027	2	12	Febrero	Q1	S1	2027-02-12
20270213	2027	2	13	Febrero	Q1	S1	2027-02-13
20270214	2027	2	14	Febrero	Q1	S1	2027-02-14
20270215	2027	2	15	Febrero	Q1	S1	2027-02-15
20270216	2027	2	16	Febrero	Q1	S1	2027-02-16
20270217	2027	2	17	Febrero	Q1	S1	2027-02-17
20270218	2027	2	18	Febrero	Q1	S1	2027-02-18
20270219	2027	2	19	Febrero	Q1	S1	2027-02-19
20270220	2027	2	20	Febrero	Q1	S1	2027-02-20
20270221	2027	2	21	Febrero	Q1	S1	2027-02-21
20270222	2027	2	22	Febrero	Q1	S1	2027-02-22
20270223	2027	2	23	Febrero	Q1	S1	2027-02-23
20270224	2027	2	24	Febrero	Q1	S1	2027-02-24
20270225	2027	2	25	Febrero	Q1	S1	2027-02-25
20270226	2027	2	26	Febrero	Q1	S1	2027-02-26
20270227	2027	2	27	Febrero	Q1	S1	2027-02-27
20270228	2027	2	28	Febrero	Q1	S1	2027-02-28
20270301	2027	3	1	Marzo	Q1	S1	2027-03-01
20270302	2027	3	2	Marzo	Q1	S1	2027-03-02
20270303	2027	3	3	Marzo	Q1	S1	2027-03-03
20270304	2027	3	4	Marzo	Q1	S1	2027-03-04
20270305	2027	3	5	Marzo	Q1	S1	2027-03-05
20270306	2027	3	6	Marzo	Q1	S1	2027-03-06
20270307	2027	3	7	Marzo	Q1	S1	2027-03-07
20270308	2027	3	8	Marzo	Q1	S1	2027-03-08
20270309	2027	3	9	Marzo	Q1	S1	2027-03-09
20270310	2027	3	10	Marzo	Q1	S1	2027-03-10
20270311	2027	3	11	Marzo	Q1	S1	2027-03-11
20270312	2027	3	12	Marzo	Q1	S1	2027-03-12
20270313	2027	3	13	Marzo	Q1	S1	2027-03-13
20270314	2027	3	14	Marzo	Q1	S1	2027-03-14
20270315	2027	3	15	Marzo	Q1	S1	2027-03-15
20270316	2027	3	16	Marzo	Q1	S1	2027-03-16
20270317	2027	3	17	Marzo	Q1	S1	2027-03-17
20270318	2027	3	18	Marzo	Q1	S1	2027-03-18
20270319	2027	3	19	Marzo	Q1	S1	2027-03-19
20270320	2027	3	20	Marzo	Q1	S1	2027-03-20
20270321	2027	3	21	Marzo	Q1	S1	2027-03-21
20270322	2027	3	22	Marzo	Q1	S1	2027-03-22
20270323	2027	3	23	Marzo	Q1	S1	2027-03-23
20270324	2027	3	24	Marzo	Q1	S1	2027-03-24
20270325	2027	3	25	Marzo	Q1	S1	2027-03-25
20270326	2027	3	26	Marzo	Q1	S1	2027-03-26
20270327	2027	3	27	Marzo	Q1	S1	2027-03-27
20270328	2027	3	28	Marzo	Q1	S1	2027-03-28
20270329	2027	3	29	Marzo	Q1	S1	2027-03-29
20270330	2027	3	30	Marzo	Q1	S1	2027-03-30
20270331	2027	3	31	Marzo	Q1	S1	2027-03-31
20270401	2027	4	1	Abril	Q2	S1	2027-04-01
20270402	2027	4	2	Abril	Q2	S1	2027-04-02
20270403	2027	4	3	Abril	Q2	S1	2027-04-03
20270404	2027	4	4	Abril	Q2	S1	2027-04-04
20270405	2027	4	5	Abril	Q2	S1	2027-04-05
20270406	2027	4	6	Abril	Q2	S1	2027-04-06
20270407	2027	4	7	Abril	Q2	S1	2027-04-07
20270408	2027	4	8	Abril	Q2	S1	2027-04-08
20270409	2027	4	9	Abril	Q2	S1	2027-04-09
20270410	2027	4	10	Abril	Q2	S1	2027-04-10
20270411	2027	4	11	Abril	Q2	S1	2027-04-11
20270412	2027	4	12	Abril	Q2	S1	2027-04-12
20270413	2027	4	13	Abril	Q2	S1	2027-04-13
20270414	2027	4	14	Abril	Q2	S1	2027-04-14
20270415	2027	4	15	Abril	Q2	S1	2027-04-15
20270416	2027	4	16	Abril	Q2	S1	2027-04-16
20270417	2027	4	17	Abril	Q2	S1	2027-04-17
20270418	2027	4	18	Abril	Q2	S1	2027-04-18
20270419	2027	4	19	Abril	Q2	S1	2027-04-19
20270420	2027	4	20	Abril	Q2	S1	2027-04-20
20270421	2027	4	21	Abril	Q2	S1	2027-04-21
20270422	2027	4	22	Abril	Q2	S1	2027-04-22
20270423	2027	4	23	Abril	Q2	S1	2027-04-23
20270424	2027	4	24	Abril	Q2	S1	2027-04-24
20270425	2027	4	25	Abril	Q2	S1	2027-04-25
20270426	2027	4	26	Abril	Q2	S1	2027-04-26
20270427	2027	4	27	Abril	Q2	S1	2027-04-27
20270428	2027	4	28	Abril	Q2	S1	2027-04-28
20270429	2027	4	29	Abril	Q2	S1	2027-04-29
20270430	2027	4	30	Abril	Q2	S1	2027-04-30
20270501	2027	5	1	Mayo	Q2	S1	2027-05-01
20270502	2027	5	2	Mayo	Q2	S1	2027-05-02
20270503	2027	5	3	Mayo	Q2	S1	2027-05-03
20270504	2027	5	4	Mayo	Q2	S1	2027-05-04
20270505	2027	5	5	Mayo	Q2	S1	2027-05-05
20270506	2027	5	6	Mayo	Q2	S1	2027-05-06
20270507	2027	5	7	Mayo	Q2	S1	2027-05-07
20270508	2027	5	8	Mayo	Q2	S1	2027-05-08
20270509	2027	5	9	Mayo	Q2	S1	2027-05-09
20270510	2027	5	10	Mayo	Q2	S1	2027-05-10
20270511	2027	5	11	Mayo	Q2	S1	2027-05-11
20270512	2027	5	12	Mayo	Q2	S1	2027-05-12
20270513	2027	5	13	Mayo	Q2	S1	2027-05-13
20270514	2027	5	14	Mayo	Q2	S1	2027-05-14
20270515	2027	5	15	Mayo	Q2	S1	2027-05-15
20270516	2027	5	16	Mayo	Q2	S1	2027-05-16
20270517	2027	5	17	Mayo	Q2	S1	2027-05-17
20270518	2027	5	18	Mayo	Q2	S1	2027-05-18
20270519	2027	5	19	Mayo	Q2	S1	2027-05-19
20270520	2027	5	20	Mayo	Q2	S1	2027-05-20
20270521	2027	5	21	Mayo	Q2	S1	2027-05-21
20270522	2027	5	22	Mayo	Q2	S1	2027-05-22
20270523	2027	5	23	Mayo	Q2	S1	2027-05-23
20270524	2027	5	24	Mayo	Q2	S1	2027-05-24
20270525	2027	5	25	Mayo	Q2	S1	2027-05-25
20270526	2027	5	26	Mayo	Q2	S1	2027-05-26
20270527	2027	5	27	Mayo	Q2	S1	2027-05-27
20270528	2027	5	28	Mayo	Q2	S1	2027-05-28
20270529	2027	5	29	Mayo	Q2	S1	2027-05-29
20270530	2027	5	30	Mayo	Q2	S1	2027-05-30
20270531	2027	5	31	Mayo	Q2	S1	2027-05-31
20270601	2027	6	1	Junio	Q2	S1	2027-06-01
20270602	2027	6	2	Junio	Q2	S1	2027-06-02
20270603	2027	6	3	Junio	Q2	S1	2027-06-03
20270604	2027	6	4	Junio	Q2	S1	2027-06-04
20270605	2027	6	5	Junio	Q2	S1	2027-06-05
20270606	2027	6	6	Junio	Q2	S1	2027-06-06
20270607	2027	6	7	Junio	Q2	S1	2027-06-07
20270608	2027	6	8	Junio	Q2	S1	2027-06-08
20270609	2027	6	9	Junio	Q2	S1	2027-06-09
20270610	2027	6	10	Junio	Q2	S1	2027-06-10
20270611	2027	6	11	Junio	Q2	S1	2027-06-11
20270612	2027	6	12	Junio	Q2	S1	2027-06-12
20270613	2027	6	13	Junio	Q2	S1	2027-06-13
20270614	2027	6	14	Junio	Q2	S1	2027-06-14
20270615	2027	6	15	Junio	Q2	S1	2027-06-15
20270616	2027	6	16	Junio	Q2	S1	2027-06-16
20270617	2027	6	17	Junio	Q2	S1	2027-06-17
20270618	2027	6	18	Junio	Q2	S1	2027-06-18
20270619	2027	6	19	Junio	Q2	S1	2027-06-19
20270620	2027	6	20	Junio	Q2	S1	2027-06-20
20270621	2027	6	21	Junio	Q2	S1	2027-06-21
20270622	2027	6	22	Junio	Q2	S1	2027-06-22
20270623	2027	6	23	Junio	Q2	S1	2027-06-23
20270624	2027	6	24	Junio	Q2	S1	2027-06-24
20270625	2027	6	25	Junio	Q2	S1	2027-06-25
20270626	2027	6	26	Junio	Q2	S1	2027-06-26
20270627	2027	6	27	Junio	Q2	S1	2027-06-27
20270628	2027	6	28	Junio	Q2	S1	2027-06-28
20270629	2027	6	29	Junio	Q2	S1	2027-06-29
20270630	2027	6	30	Junio	Q2	S1	2027-06-30
20270701	2027	7	1	Julio	Q3	S2	2027-07-01
20270702	2027	7	2	Julio	Q3	S2	2027-07-02
20270703	2027	7	3	Julio	Q3	S2	2027-07-03
20270704	2027	7	4	Julio	Q3	S2	2027-07-04
20270705	2027	7	5	Julio	Q3	S2	2027-07-05
20270706	2027	7	6	Julio	Q3	S2	2027-07-06
20270707	2027	7	7	Julio	Q3	S2	2027-07-07
20270708	2027	7	8	Julio	Q3	S2	2027-07-08
20270709	2027	7	9	Julio	Q3	S2	2027-07-09
20270710	2027	7	10	Julio	Q3	S2	2027-07-10
20270711	2027	7	11	Julio	Q3	S2	2027-07-11
20270712	2027	7	12	Julio	Q3	S2	2027-07-12
20270713	2027	7	13	Julio	Q3	S2	2027-07-13
20270714	2027	7	14	Julio	Q3	S2	2027-07-14
20270715	2027	7	15	Julio	Q3	S2	2027-07-15
20270716	2027	7	16	Julio	Q3	S2	2027-07-16
20270717	2027	7	17	Julio	Q3	S2	2027-07-17
20270718	2027	7	18	Julio	Q3	S2	2027-07-18
20270719	2027	7	19	Julio	Q3	S2	2027-07-19
20270720	2027	7	20	Julio	Q3	S2	2027-07-20
20270721	2027	7	21	Julio	Q3	S2	2027-07-21
20270722	2027	7	22	Julio	Q3	S2	2027-07-22
20270723	2027	7	23	Julio	Q3	S2	2027-07-23
20270724	2027	7	24	Julio	Q3	S2	2027-07-24
20270725	2027	7	25	Julio	Q3	S2	2027-07-25
20270726	2027	7	26	Julio	Q3	S2	2027-07-26
20270727	2027	7	27	Julio	Q3	S2	2027-07-27
20270728	2027	7	28	Julio	Q3	S2	2027-07-28
20270729	2027	7	29	Julio	Q3	S2	2027-07-29
20270730	2027	7	30	Julio	Q3	S2	2027-07-30
20270731	2027	7	31	Julio	Q3	S2	2027-07-31
20270801	2027	8	1	Agosto	Q3	S2	2027-08-01
20270802	2027	8	2	Agosto	Q3	S2	2027-08-02
20270803	2027	8	3	Agosto	Q3	S2	2027-08-03
20270804	2027	8	4	Agosto	Q3	S2	2027-08-04
20270805	2027	8	5	Agosto	Q3	S2	2027-08-05
20270806	2027	8	6	Agosto	Q3	S2	2027-08-06
20270807	2027	8	7	Agosto	Q3	S2	2027-08-07
20270808	2027	8	8	Agosto	Q3	S2	2027-08-08
20270809	2027	8	9	Agosto	Q3	S2	2027-08-09
20270810	2027	8	10	Agosto	Q3	S2	2027-08-10
20270811	2027	8	11	Agosto	Q3	S2	2027-08-11
20270812	2027	8	12	Agosto	Q3	S2	2027-08-12
20270813	2027	8	13	Agosto	Q3	S2	2027-08-13
20270814	2027	8	14	Agosto	Q3	S2	2027-08-14
20270815	2027	8	15	Agosto	Q3	S2	2027-08-15
20270816	2027	8	16	Agosto	Q3	S2	2027-08-16
20270817	2027	8	17	Agosto	Q3	S2	2027-08-17
20270818	2027	8	18	Agosto	Q3	S2	2027-08-18
20270819	2027	8	19	Agosto	Q3	S2	2027-08-19
20270820	2027	8	20	Agosto	Q3	S2	2027-08-20
20270821	2027	8	21	Agosto	Q3	S2	2027-08-21
20270822	2027	8	22	Agosto	Q3	S2	2027-08-22
20270823	2027	8	23	Agosto	Q3	S2	2027-08-23
20270824	2027	8	24	Agosto	Q3	S2	2027-08-24
20270825	2027	8	25	Agosto	Q3	S2	2027-08-25
20270826	2027	8	26	Agosto	Q3	S2	2027-08-26
20270827	2027	8	27	Agosto	Q3	S2	2027-08-27
20270828	2027	8	28	Agosto	Q3	S2	2027-08-28
20270829	2027	8	29	Agosto	Q3	S2	2027-08-29
20270830	2027	8	30	Agosto	Q3	S2	2027-08-30
20270831	2027	8	31	Agosto	Q3	S2	2027-08-31
20270901	2027	9	1	Septiembre	Q3	S2	2027-09-01
20270902	2027	9	2	Septiembre	Q3	S2	2027-09-02
20270903	2027	9	3	Septiembre	Q3	S2	2027-09-03
20270904	2027	9	4	Septiembre	Q3	S2	2027-09-04
20270905	2027	9	5	Septiembre	Q3	S2	2027-09-05
20270906	2027	9	6	Septiembre	Q3	S2	2027-09-06
20270907	2027	9	7	Septiembre	Q3	S2	2027-09-07
20270908	2027	9	8	Septiembre	Q3	S2	2027-09-08
20270909	2027	9	9	Septiembre	Q3	S2	2027-09-09
20270910	2027	9	10	Septiembre	Q3	S2	2027-09-10
20270911	2027	9	11	Septiembre	Q3	S2	2027-09-11
20270912	2027	9	12	Septiembre	Q3	S2	2027-09-12
20270913	2027	9	13	Septiembre	Q3	S2	2027-09-13
20270914	2027	9	14	Septiembre	Q3	S2	2027-09-14
20270915	2027	9	15	Septiembre	Q3	S2	2027-09-15
20270916	2027	9	16	Septiembre	Q3	S2	2027-09-16
20270917	2027	9	17	Septiembre	Q3	S2	2027-09-17
20270918	2027	9	18	Septiembre	Q3	S2	2027-09-18
20270919	2027	9	19	Septiembre	Q3	S2	2027-09-19
20270920	2027	9	20	Septiembre	Q3	S2	2027-09-20
20270921	2027	9	21	Septiembre	Q3	S2	2027-09-21
20270922	2027	9	22	Septiembre	Q3	S2	2027-09-22
20270923	2027	9	23	Septiembre	Q3	S2	2027-09-23
20270924	2027	9	24	Septiembre	Q3	S2	2027-09-24
20270925	2027	9	25	Septiembre	Q3	S2	2027-09-25
20270926	2027	9	26	Septiembre	Q3	S2	2027-09-26
20270927	2027	9	27	Septiembre	Q3	S2	2027-09-27
20270928	2027	9	28	Septiembre	Q3	S2	2027-09-28
20270929	2027	9	29	Septiembre	Q3	S2	2027-09-29
20270930	2027	9	30	Septiembre	Q3	S2	2027-09-30
20271001	2027	10	1	Octubre	Q4	S2	2027-10-01
20271002	2027	10	2	Octubre	Q4	S2	2027-10-02
20271003	2027	10	3	Octubre	Q4	S2	2027-10-03
20271004	2027	10	4	Octubre	Q4	S2	2027-10-04
20271005	2027	10	5	Octubre	Q4	S2	2027-10-05
20271006	2027	10	6	Octubre	Q4	S2	2027-10-06
20271007	2027	10	7	Octubre	Q4	S2	2027-10-07
20271008	2027	10	8	Octubre	Q4	S2	2027-10-08
20271009	2027	10	9	Octubre	Q4	S2	2027-10-09
20271010	2027	10	10	Octubre	Q4	S2	2027-10-10
20271011	2027	10	11	Octubre	Q4	S2	2027-10-11
20271012	2027	10	12	Octubre	Q4	S2	2027-10-12
20271013	2027	10	13	Octubre	Q4	S2	2027-10-13
20271014	2027	10	14	Octubre	Q4	S2	2027-10-14
20271015	2027	10	15	Octubre	Q4	S2	2027-10-15
20271016	2027	10	16	Octubre	Q4	S2	2027-10-16
20271017	2027	10	17	Octubre	Q4	S2	2027-10-17
20271018	2027	10	18	Octubre	Q4	S2	2027-10-18
20271019	2027	10	19	Octubre	Q4	S2	2027-10-19
20271020	2027	10	20	Octubre	Q4	S2	2027-10-20
20271021	2027	10	21	Octubre	Q4	S2	2027-10-21
20271022	2027	10	22	Octubre	Q4	S2	2027-10-22
20271023	2027	10	23	Octubre	Q4	S2	2027-10-23
20271024	2027	10	24	Octubre	Q4	S2	2027-10-24
20271025	2027	10	25	Octubre	Q4	S2	2027-10-25
20271026	2027	10	26	Octubre	Q4	S2	2027-10-26
20271027	2027	10	27	Octubre	Q4	S2	2027-10-27
20271028	2027	10	28	Octubre	Q4	S2	2027-10-28
20271029	2027	10	29	Octubre	Q4	S2	2027-10-29
20271030	2027	10	30	Octubre	Q4	S2	2027-10-30
20271031	2027	10	31	Octubre	Q4	S2	2027-10-31
20271101	2027	11	1	Noviembre	Q4	S2	2027-11-01
20271102	2027	11	2	Noviembre	Q4	S2	2027-11-02
20271103	2027	11	3	Noviembre	Q4	S2	2027-11-03
20271104	2027	11	4	Noviembre	Q4	S2	2027-11-04
20271105	2027	11	5	Noviembre	Q4	S2	2027-11-05
20271106	2027	11	6	Noviembre	Q4	S2	2027-11-06
20271107	2027	11	7	Noviembre	Q4	S2	2027-11-07
20271108	2027	11	8	Noviembre	Q4	S2	2027-11-08
20271109	2027	11	9	Noviembre	Q4	S2	2027-11-09
20271110	2027	11	10	Noviembre	Q4	S2	2027-11-10
20271111	2027	11	11	Noviembre	Q4	S2	2027-11-11
20271112	2027	11	12	Noviembre	Q4	S2	2027-11-12
20271113	2027	11	13	Noviembre	Q4	S2	2027-11-13
20271114	2027	11	14	Noviembre	Q4	S2	2027-11-14
20271115	2027	11	15	Noviembre	Q4	S2	2027-11-15
20271116	2027	11	16	Noviembre	Q4	S2	2027-11-16
20271117	2027	11	17	Noviembre	Q4	S2	2027-11-17
20271118	2027	11	18	Noviembre	Q4	S2	2027-11-18
20271119	2027	11	19	Noviembre	Q4	S2	2027-11-19
20271120	2027	11	20	Noviembre	Q4	S2	2027-11-20
20271121	2027	11	21	Noviembre	Q4	S2	2027-11-21
20271122	2027	11	22	Noviembre	Q4	S2	2027-11-22
20271123	2027	11	23	Noviembre	Q4	S2	2027-11-23
20271124	2027	11	24	Noviembre	Q4	S2	2027-11-24
20271125	2027	11	25	Noviembre	Q4	S2	2027-11-25
20271126	2027	11	26	Noviembre	Q4	S2	2027-11-26
20271127	2027	11	27	Noviembre	Q4	S2	2027-11-27
20271128	2027	11	28	Noviembre	Q4	S2	2027-11-28
20271129	2027	11	29	Noviembre	Q4	S2	2027-11-29
20271130	2027	11	30	Noviembre	Q4	S2	2027-11-30
20271201	2027	12	1	Diciembre	Q4	S2	2027-12-01
20271202	2027	12	2	Diciembre	Q4	S2	2027-12-02
20271203	2027	12	3	Diciembre	Q4	S2	2027-12-03
20271204	2027	12	4	Diciembre	Q4	S2	2027-12-04
20271205	2027	12	5	Diciembre	Q4	S2	2027-12-05
20271206	2027	12	6	Diciembre	Q4	S2	2027-12-06
20271207	2027	12	7	Diciembre	Q4	S2	2027-12-07
20271208	2027	12	8	Diciembre	Q4	S2	2027-12-08
20271209	2027	12	9	Diciembre	Q4	S2	2027-12-09
20271210	2027	12	10	Diciembre	Q4	S2	2027-12-10
20271211	2027	12	11	Diciembre	Q4	S2	2027-12-11
20271212	2027	12	12	Diciembre	Q4	S2	2027-12-12
20271213	2027	12	13	Diciembre	Q4	S2	2027-12-13
20271214	2027	12	14	Diciembre	Q4	S2	2027-12-14
20271215	2027	12	15	Diciembre	Q4	S2	2027-12-15
20271216	2027	12	16	Diciembre	Q4	S2	2027-12-16
20271217	2027	12	17	Diciembre	Q4	S2	2027-12-17
20271218	2027	12	18	Diciembre	Q4	S2	2027-12-18
20271219	2027	12	19	Diciembre	Q4	S2	2027-12-19
20271220	2027	12	20	Diciembre	Q4	S2	2027-12-20
20271221	2027	12	21	Diciembre	Q4	S2	2027-12-21
20271222	2027	12	22	Diciembre	Q4	S2	2027-12-22
20271223	2027	12	23	Diciembre	Q4	S2	2027-12-23
20271224	2027	12	24	Diciembre	Q4	S2	2027-12-24
20271225	2027	12	25	Diciembre	Q4	S2	2027-12-25
20271226	2027	12	26	Diciembre	Q4	S2	2027-12-26
20271227	2027	12	27	Diciembre	Q4	S2	2027-12-27
20271228	2027	12	28	Diciembre	Q4	S2	2027-12-28
20271229	2027	12	29	Diciembre	Q4	S2	2027-12-29
20271230	2027	12	30	Diciembre	Q4	S2	2027-12-30
20271231	2027	12	31	Diciembre	Q4	S2	2027-12-31
\.


--
-- Data for Name: fact_evaluacion_servicio; Type: TABLE DATA; Schema: seguro_dw_g30124802; Owner: postgres
--

COPY seguro_dw_g30124802.fact_evaluacion_servicio (sk_dim_cliente, sk_dim_producto, sk_dim_evaluacion_servicio, sk_dim_tiempo, cantidad, recomienda_amigo) FROM stdin;
36	12	4	20240101	1	1
34	11	2	20240622	1	0
26	8	3	20250427	1	1
23	4	5	20240831	1	1
20	3	3	20250619	1	1
11	10	4	20241213	1	1
42	13	5	20240226	1	1
1	13	3	20251020	1	1
14	13	4	20251028	1	1
25	1	4	20250712	1	1
9	7	2	20251031	1	0
7	4	5	20241219	1	1
25	4	3	20240407	1	1
21	10	4	20260208	1	1
30	14	3	20260511	1	1
22	9	5	20251031	1	1
48	9	3	20260525	1	1
31	9	3	20240412	1	1
48	12	3	20240506	1	1
40	3	5	20240129	1	1
45	11	5	20241212	1	1
49	11	5	20260301	1	1
15	5	2	20260408	1	0
44	6	3	20250624	1	1
12	7	4	20260611	1	1
6	3	4	20230920	1	1
16	15	4	20250403	1	1
46	5	5	20231216	1	1
11	13	4	20240601	1	1
40	6	1	20260603	1	0
10	8	4	20240228	1	1
33	14	2	20240501	1	0
47	10	5	20250808	1	1
50	5	5	20240817	1	1
12	11	5	20250709	1	1
15	3	3	20240517	1	1
29	10	3	20260222	1	1
31	1	4	20240616	1	1
34	10	3	20260321	1	1
40	8	5	20230821	1	1
43	11	3	20250522	1	1
50	7	3	20251020	1	1
5	1	1	20240426	1	0
38	4	4	20250305	1	1
7	6	5	20241017	1	1
50	6	5	20240411	1	1
31	3	5	20230804	1	1
44	8	3	20231017	1	1
44	3	3	20250101	1	1
22	12	3	20241021	1	1
43	5	4	20231201	1	1
12	2	5	20230514	1	1
22	7	4	20240322	1	1
29	13	4	20260106	1	1
13	6	5	20260402	1	1
17	6	4	20260514	1	1
41	14	2	20251207	1	0
28	13	3	20230112	1	1
26	1	4	20250702	1	1
48	4	5	20230820	1	1
20	15	4	20250525	1	1
4	11	4	20250802	1	1
47	3	4	20260518	1	1
14	2	1	20250401	1	0
11	6	4	20250911	1	1
3	10	4	20240922	1	1
12	6	5	20230622	1	1
33	11	5	20240729	1	1
26	11	4	20240813	1	1
41	7	4	20230924	1	1
32	5	4	20260411	1	1
7	15	4	20250615	1	1
13	11	4	20240204	1	1
33	6	4	20250217	1	1
16	1	4	20241016	1	1
5	9	3	20240304	1	1
35	13	4	20241217	1	1
30	4	2	20241024	1	0
40	4	4	20251116	1	1
11	8	5	20250513	1	1
29	12	4	20240203	1	1
22	2	4	20250420	1	1
22	8	1	20251025	1	0
6	11	1	20250416	1	0
42	11	5	20240723	1	1
15	15	4	20250320	1	1
44	14	3	20230619	1	1
5	4	2	20230316	1	0
7	12	5	20260123	1	1
41	2	1	20240409	1	0
42	9	3	20240811	1	1
40	7	3	20240528	1	1
25	15	3	20230623	1	1
48	7	4	20230606	1	1
17	14	4	20250724	1	1
45	4	5	20230529	1	1
35	7	4	20250130	1	1
26	13	5	20260610	1	1
47	5	4	20240523	1	1
36	14	3	20230626	1	1
31	14	4	20260509	1	1
46	3	1	20240813	1	0
16	9	4	20230916	1	1
25	10	2	20250825	1	0
45	9	3	20230727	1	1
14	5	5	20231119	1	1
42	2	2	20241110	1	0
25	7	5	20240510	1	1
31	6	4	20250313	1	1
30	11	3	20230929	1	1
36	9	3	20250507	1	1
14	3	3	20230805	1	1
20	14	3	20250705	1	1
11	14	1	20240518	1	0
23	9	2	20250117	1	0
37	13	5	20240923	1	1
2	10	3	20231012	1	1
47	4	1	20240729	1	0
25	5	3	20240908	1	1
49	12	4	20250826	1	1
43	14	5	20231225	1	1
23	12	4	20230625	1	1
48	8	5	20250617	1	1
4	5	5	20240810	1	1
39	2	4	20251121	1	1
25	2	4	20250629	1	1
16	7	4	20241104	1	1
22	6	3	20240601	1	1
33	12	4	20250510	1	1
37	14	5	20250920	1	1
29	7	5	20241130	1	1
7	13	3	20241205	1	1
50	2	1	20250320	1	0
8	11	5	20251015	1	1
38	3	4	20230513	1	1
34	2	4	20240121	1	1
13	2	4	20241230	1	1
13	10	3	20230121	1	1
23	7	2	20260227	1	0
7	8	3	20250511	1	1
8	7	4	20250921	1	1
14	14	2	20241120	1	0
30	3	5	20250621	1	1
46	6	5	20230727	1	1
31	15	5	20250927	1	1
16	13	5	20230429	1	1
47	9	4	20240512	1	1
40	12	4	20230718	1	1
50	14	4	20240718	1	1
41	11	3	20260520	1	1
2	3	4	20240730	1	1
26	3	1	20241118	1	0
30	2	4	20250312	1	1
38	15	5	20230502	1	1
38	9	3	20260429	1	1
38	13	2	20231122	1	0
27	7	4	20250828	1	1
22	14	5	20230907	1	1
36	3	4	20240105	1	1
22	15	5	20231020	1	1
28	8	3	20251024	1	1
4	14	3	20240427	1	1
4	8	4	20241030	1	1
44	5	4	20241210	1	1
5	13	4	20240909	1	1
16	8	5	20230703	1	1
17	1	4	20230404	1	1
32	6	5	20260110	1	1
18	2	4	20231026	1	1
19	5	1	20241108	1	0
29	15	3	20230520	1	1
3	14	3	20251213	1	1
49	13	2	20241012	1	0
46	4	3	20250614	1	1
38	1	5	20251214	1	1
26	6	5	20241222	1	1
42	12	4	20240808	1	1
44	2	5	20240527	1	1
1	6	5	20240628	1	1
24	9	2	20250418	1	0
21	15	1	20250529	1	0
4	3	4	20230402	1	1
44	13	2	20240616	1	0
\.


--
-- Data for Name: fact_metas; Type: TABLE DATA; Schema: seguro_dw_g30124802; Owner: postgres
--

COPY seguro_dw_g30124802.fact_metas (sk_dim_fecha_inicio_meta, sk_dim_fecha_fin_meta, sk_dim_cliente, sk_dim_producto, sk_dim_contrato, monto_meta_ingreso, meta_renovacion, meta_asegurados) FROM stdin;
20220101	20221231	\N	1	\N	14354.11	11	6
20230101	20231231	\N	1	\N	12050.78	11	10
20240101	20241231	\N	1	\N	16235.9	10	14
20250101	20251231	\N	1	\N	11338.74	7	18
20220101	20221231	\N	2	\N	12139.77	5	8
20230101	20231231	\N	2	\N	17807.64	6	9
20240101	20241231	\N	2	\N	19396.99	3	7
20250101	20251231	\N	2	\N	18811.44	8	15
20220101	20221231	\N	3	\N	7925.57	12	8
20230101	20231231	\N	3	\N	8951.3	9	7
20240101	20241231	\N	3	\N	6622.55	3	10
20250101	20251231	\N	3	\N	11102.43	7	17
20220101	20221231	\N	4	\N	7323.65	9	8
20230101	20231231	\N	4	\N	9795.45	10	9
20240101	20241231	\N	4	\N	7655.06	7	11
20250101	20251231	\N	4	\N	5560.48	9	20
20220101	20221231	\N	5	\N	11152.84	11	15
20230101	20231231	\N	5	\N	13994.04	4	19
20240101	20241231	\N	5	\N	11078.11	12	19
20250101	20251231	\N	5	\N	9038.47	6	12
20220101	20221231	\N	6	\N	18694.32	5	16
20230101	20231231	\N	6	\N	7975.53	12	13
20240101	20241231	\N	6	\N	13075.34	9	16
20250101	20251231	\N	6	\N	14057	8	9
20220101	20221231	\N	7	\N	4111.08	9	9
20230101	20231231	\N	7	\N	6146.5	4	6
20240101	20241231	\N	7	\N	3281.55	12	19
20250101	20251231	\N	7	\N	5545.94	3	11
20220101	20221231	\N	8	\N	3064.96	7	18
20230101	20231231	\N	8	\N	5779.87	6	12
20240101	20241231	\N	8	\N	4923.37	5	12
20250101	20251231	\N	8	\N	2894.91	8	13
20220101	20221231	\N	9	\N	2205.26	6	7
20230101	20231231	\N	9	\N	2733.34	8	6
20240101	20241231	\N	9	\N	3701.6	11	6
20250101	20251231	\N	9	\N	3370.69	3	11
20220101	20221231	\N	10	\N	7914.81	9	7
20230101	20231231	\N	10	\N	8708.91	11	16
20240101	20241231	\N	10	\N	10469.3	12	14
20250101	20251231	\N	10	\N	8764.38	9	15
20220101	20221231	\N	11	\N	4743.15	8	12
20230101	20231231	\N	11	\N	4751.11	4	13
20240101	20241231	\N	11	\N	4518.72	8	5
20250101	20251231	\N	11	\N	4895.19	4	18
20220101	20221231	\N	12	\N	19644.59	9	8
20230101	20231231	\N	12	\N	15843.12	6	5
20240101	20241231	\N	12	\N	15701.82	3	6
20250101	20251231	\N	12	\N	20293.23	5	18
20220101	20221231	\N	13	\N	14348.89	9	7
20230101	20231231	\N	13	\N	13246.09	4	16
20240101	20241231	\N	13	\N	13836.43	10	11
20250101	20251231	\N	13	\N	12660.37	9	10
20220101	20221231	\N	14	\N	3231.19	12	7
20230101	20231231	\N	14	\N	2785.67	9	17
20240101	20241231	\N	14	\N	1648.15	9	7
20250101	20251231	\N	14	\N	1695.98	9	5
20220101	20221231	\N	15	\N	4361.34	4	11
20230101	20231231	\N	15	\N	2673.03	11	12
20240101	20241231	\N	15	\N	2970.16	10	6
20250101	20251231	\N	15	\N	3323.46	10	15
\.


--
-- Data for Name: fact_registro_contrato; Type: TABLE DATA; Schema: seguro_dw_g30124802; Owner: postgres
--

COPY seguro_dw_g30124802.fact_registro_contrato (sk_dim_tiempo_fecha_inicio, sk_dim_tiempo_fecha_fin, sk_dim_cliente, sk_dim_contrato, sk_dim_producto, sk_dim_estado_contrato, monto, cantidad, cantidad_cliente, cantidad_producto, cantidad_contrato) FROM stdin;
20221224	20231224	36	1	12	2	1365.02	1	1	1	1
20220108	20230108	34	2	11	2	425.29	1	1	1	1
20251209	20261209	22	3	1	1	882.76	1	1	1	1
20250221	20260221	43	4	1	2	732.94	1	1	1	1
20230604	20240603	34	5	11	2	281.49	1	1	1	1
20221004	20231004	26	6	8	3	362.94	1	1	1	1
20230814	20240813	23	7	4	3	614.21	1	1	1	1
20250127	20260127	35	8	10	2	514.89	1	1	1	1
20240611	20250611	20	9	3	2	543.56	1	1	1	1
20260529	20270529	1	10	10	1	830.33	1	1	1	1
20251019	20261019	44	11	14	1	209.83	1	1	1	1
20251028	20261028	11	12	6	1	1114.42	1	1	1	1
20221021	20231021	22	13	2	2	1324.36	1	1	1	1
20231213	20241212	11	14	10	2	663.89	1	1	1	1
20251105	20261105	13	15	2	1	1034.22	1	1	1	1
20220329	20230329	39	16	3	3	923.23	1	1	1	1
20230215	20240215	42	17	13	2	697.79	1	1	1	1
20241011	20251011	1	18	13	2	825.89	1	1	1	1
20241008	20251008	14	19	13	2	1015.14	1	1	1	1
20220804	20230804	11	20	14	2	203.4	1	1	1	1
20240702	20250702	25	21	1	2	949	1	1	1	1
20241025	20251025	9	22	7	2	435.2	1	1	1	1
20240317	20250317	7	23	4	3	726.2	1	1	1	1
20230405	20240404	25	24	4	2	513.42	1	1	1	1
20250127	20260127	21	25	10	2	557.1	1	1	1	1
20250506	20260506	15	26	8	2	296.19	1	1	1	1
20250511	20260511	30	27	14	2	248.99	1	1	1	1
20241016	20251016	22	28	9	2	384.81	1	1	1	1
20250517	20260517	48	29	9	2	325.5	1	1	1	1
20240105	20250104	31	30	9	3	371.07	1	1	1	1
20250808	20260808	10	31	9	1	353.89	1	1	1	1
20221014	20231014	48	32	12	2	900.29	1	1	1	1
20230121	20240121	40	33	3	2	863.18	1	1	1	1
20260609	20270609	35	34	15	1	326.23	1	1	1	1
20240323	20250323	31	35	4	2	657.38	1	1	1	1
20230723	20240722	41	36	5	2	585.84	1	1	1	1
20221030	20231030	45	37	11	2	344.78	1	1	1	1
20221020	20231020	28	38	5	2	735.58	1	1	1	1
20220417	20230417	43	39	1	2	1223.96	1	1	1	1
20230918	20240917	3	40	15	2	315.64	1	1	1	1
20230907	20240906	26	41	2	2	1608.17	1	1	1	1
20241008	20251008	49	42	11	2	259.77	1	1	1	1
20251221	20261221	9	43	14	1	237.73	1	1	1	1
20250328	20260328	15	44	5	2	1041.14	1	1	1	1
20240811	20250811	38	45	4	3	523.36	1	1	1	1
20240618	20250618	44	46	6	2	1185.15	1	1	1	1
20250323	20260323	12	47	7	2	611.91	1	1	1	1
20220907	20230907	6	48	3	2	652.21	1	1	1	1
20221120	20231120	12	49	10	2	715.18	1	1	1	1
20251201	20261201	50	50	15	1	177.85	1	1	1	1
20240402	20250402	48	51	12	2	1601.87	1	1	1	1
20250216	20260216	49	52	11	2	252.32	1	1	1	1
20240322	20250322	16	53	15	2	183.66	1	1	1	1
20230908	20240907	37	54	3	3	691.8	1	1	1	1
20250711	20260711	48	55	4	1	649.47	1	1	1	1
20221205	20231205	46	56	5	3	728.38	1	1	1	1
20230518	20240517	11	57	13	3	1180.54	1	1	1	1
20250522	20260522	40	58	6	3	1494.77	1	1	1	1
20230912	20240911	41	59	15	2	237.52	1	1	1	1
20230212	20240212	10	60	8	3	427.87	1	1	1	1
20230427	20240426	33	61	14	2	256.03	1	1	1	1
20240725	20250725	47	62	10	2	454.88	1	1	1	1
20260117	20270117	1	63	8	1	503.89	1	1	1	1
20221111	20231111	50	64	5	2	1073.29	1	1	1	1
20230213	20240213	12	65	11	2	381.96	1	1	1	1
20230513	20240512	15	66	3	2	541.04	1	1	1	1
20240823	20250823	37	67	6	3	899.97	1	1	1	1
20250217	20260217	29	68	10	2	776.49	1	1	1	1
20230605	20240604	31	69	1	2	813.23	1	1	1	1
20250311	20260311	34	70	10	3	476.6	1	1	1	1
20260514	20270514	28	71	2	1	1045.33	1	1	1	1
20220801	20230801	40	72	8	2	404.28	1	1	1	1
20241202	20251202	32	73	6	2	1517.84	1	1	1	1
20260406	20270406	46	74	2	1	1142.88	1	1	1	1
20240506	20250506	43	75	11	2	298.59	1	1	1	1
20241010	20251010	50	76	7	2	590.14	1	1	1	1
20250119	20260119	31	77	15	2	265.71	1	1	1	1
20230409	20240408	5	78	1	2	858.32	1	1	1	1
20240304	20250304	38	79	4	2	532.73	1	1	1	1
20220704	20230704	22	80	5	2	937.1	1	1	1	1
20250524	20260524	12	81	7	2	325.84	1	1	1	1
20231008	20241007	7	82	6	2	853.98	1	1	1	1
20240625	20250625	47	83	7	2	449.69	1	1	1	1
20260621	20270621	43	84	14	1	148.99	1	1	1	1
20251227	20261227	49	85	1	1	1200.39	1	1	1	1
20251115	20261115	19	86	2	1	1734.3	1	1	1	1
20230329	20240328	50	87	6	2	901.26	1	1	1	1
20251005	20261005	26	88	6	1	885.15	1	1	1	1
20220802	20230802	31	89	3	2	492.5	1	1	1	1
20240305	20250305	45	90	11	2	451.54	1	1	1	1
20221016	20231016	44	91	8	2	442.59	1	1	1	1
20260421	20270421	39	92	11	1	470.96	1	1	1	1
20260520	20270520	37	93	3	1	543.16	1	1	1	1
20260312	20270312	34	94	4	1	624.8	1	1	1	1
20231223	20241222	44	95	3	2	717.19	1	1	1	1
20220528	20230528	43	96	3	2	485	1	1	1	1
20250820	20260820	20	97	11	1	342.59	1	1	1	1
20240923	20250923	3	98	13	2	1243.92	1	1	1	1
20221116	20231116	22	99	12	2	1171.53	1	1	1	1
20250528	20260528	43	100	5	2	690.95	1	1	1	1
20260428	20270428	19	101	11	1	271.72	1	1	1	1
20231118	20241117	30	102	13	2	672.84	1	1	1	1
20230811	20240810	50	103	5	2	832.15	1	1	1	1
20221006	20231006	12	104	2	2	1859.64	1	1	1	1
20230726	20240725	1	105	5	2	1045.62	1	1	1	1
20230319	20240318	22	106	7	3	469.9	1	1	1	1
20250909	20260909	50	107	3	1	821.16	1	1	1	1
20250102	20260102	29	108	13	2	1003.97	1	1	1	1
20250401	20260401	13	109	6	2	1239.97	1	1	1	1
20251210	20261210	12	110	4	1	501.8	1	1	1	1
20230701	20240630	3	111	4	2	744.38	1	1	1	1
20240526	20250526	17	112	6	2	887.67	1	1	1	1
20220110	20230110	37	113	13	3	1176.01	1	1	1	1
20220517	20230517	26	114	4	3	793.57	1	1	1	1
20231031	20241030	41	115	14	2	162.99	1	1	1	1
20260604	20270604	32	116	11	1	415.74	1	1	1	1
20230325	20240324	15	117	3	2	915.44	1	1	1	1
20220112	20230112	28	118	13	3	1230.28	1	1	1	1
20240912	20250912	31	119	8	2	413.86	1	1	1	1
20240626	20250626	26	120	1	3	936.29	1	1	1	1
20220814	20230814	48	121	4	2	732.26	1	1	1	1
20240525	20250525	20	122	15	2	338.69	1	1	1	1
20240722	20250722	4	123	11	2	326.03	1	1	1	1
20250518	20260518	47	124	3	2	871.95	1	1	1	1
20260330	20270330	40	125	8	1	298.81	1	1	1	1
20260313	20270313	3	126	11	1	466.95	1	1	1	1
20250508	20260508	35	127	1	2	1143.73	1	1	1	1
20240321	20250321	14	128	2	2	1167.47	1	1	1	1
20251018	20261018	19	129	3	1	511.53	1	1	1	1
20240910	20250910	11	130	6	3	904.22	1	1	1	1
20230913	20240912	3	131	10	2	554.82	1	1	1	1
20250424	20260424	24	132	7	3	633.79	1	1	1	1
20241109	20251109	4	133	9	2	396.59	1	1	1	1
20220616	20230616	12	134	6	2	1117.91	1	1	1	1
20230726	20240725	33	135	11	2	331.24	1	1	1	1
20260529	20270529	33	136	14	1	193.39	1	1	1	1
20251210	20261210	16	137	12	1	957.99	1	1	1	1
20230803	20240802	26	138	11	2	388.82	1	1	1	1
20220914	20230914	41	139	7	2	375.04	1	1	1	1
20251224	20261224	40	140	6	1	804.08	1	1	1	1
20250328	20260328	32	141	5	3	1042.02	1	1	1	1
20240603	20250603	7	142	15	3	222.96	1	1	1	1
20220513	20230513	32	143	12	2	1290.17	1	1	1	1
20230128	20240128	13	144	11	2	376.38	1	1	1	1
20230301	20240229	20	145	14	3	249.45	1	1	1	1
20240129	20250128	33	146	6	2	1452.31	1	1	1	1
20250919	20260919	4	147	13	1	875.82	1	1	1	1
20250813	20260813	37	148	14	1	189.32	1	1	1	1
20230505	20240504	5	149	14	2	203.97	1	1	1	1
20260302	20270302	50	150	4	1	589.62	1	1	1	1
20230927	20240926	16	151	1	3	1199.51	1	1	1	1
20230926	20240925	5	152	9	3	258.76	1	1	1	1
20250704	20260704	20	153	1	2	1150.71	1	1	1	1
20240628	20250628	43	154	12	2	1635.29	1	1	1	1
20231129	20241128	35	155	13	2	806.36	1	1	1	1
20260513	20270513	26	156	2	1	1839.29	1	1	1	1
20221123	20231123	9	157	5	2	797.39	1	1	1	1
20231009	20241008	30	158	4	2	528.9	1	1	1	1
20221031	20231031	10	159	15	2	263.61	1	1	1	1
20260308	20270308	41	160	2	1	1417.75	1	1	1	1
20241109	20251109	40	161	4	2	511.64	1	1	1	1
20240510	20250510	11	162	8	2	497.06	1	1	1	1
20260405	20270405	1	163	8	1	456.59	1	1	1	1
20230217	20240217	17	164	9	2	346.32	1	1	1	1
20230129	20240129	29	165	12	2	1392.92	1	1	1	1
20251217	20261217	1	166	7	1	443.25	1	1	1	1
20250925	20260925	8	167	15	1	210.77	1	1	1	1
20260415	20270415	42	168	15	1	316.27	1	1	1	1
20260608	20270608	29	169	8	1	392.36	1	1	1	1
20240417	20250417	22	170	2	2	1290.87	1	1	1	1
20260624	20270624	10	171	13	1	767.63	1	1	1	1
20230213	20240213	22	172	8	2	367.26	1	1	1	1
20240416	20250416	6	173	11	3	272.88	1	1	1	1
20230623	20240622	46	174	4	2	634.95	1	1	1	1
20220323	20230323	46	175	3	3	646.39	1	1	1	1
20230316	20240315	12	176	6	2	1430.49	1	1	1	1
20241019	20251019	22	177	8	2	386.25	1	1	1	1
20260106	20270106	39	178	6	1	1225.29	1	1	1	1
20260116	20270116	16	179	1	1	1309.07	1	1	1	1
20240211	20250210	43	180	6	2	1121.59	1	1	1	1
20231019	20241018	22	181	12	2	1204.68	1	1	1	1
20260106	20270106	9	182	4	1	769.65	1	1	1	1
20250128	20260128	42	183	11	2	409.09	1	1	1	1
20240320	20250320	15	184	15	3	322.96	1	1	1	1
20220617	20230617	44	185	14	2	255.31	1	1	1	1
20220307	20230307	5	186	4	2	419.44	1	1	1	1
20230505	20240504	9	187	13	2	920.13	1	1	1	1
20231009	20241008	11	188	11	3	431.81	1	1	1	1
20231201	20241130	7	189	4	3	608.93	1	1	1	1
20250105	20260105	7	190	12	2	990.58	1	1	1	1
20240222	20250221	23	191	2	2	1775.65	1	1	1	1
20230323	20240322	41	192	2	2	1433.03	1	1	1	1
20230802	20240801	42	193	9	2	358.26	1	1	1	1
20230203	20240203	16	194	8	2	284.23	1	1	1	1
20230520	20240519	40	195	7	2	462.79	1	1	1	1
20220622	20230622	25	196	15	2	291.59	1	1	1	1
20220520	20230520	48	197	7	3	399.01	1	1	1	1
20230921	20240920	17	198	14	2	242.68	1	1	1	1
20260529	20270529	6	199	15	1	241.29	1	1	1	1
20220512	20230512	45	200	4	2	611.22	1	1	1	1
20240131	20250130	35	201	7	2	323.47	1	1	1	1
20240502	20250502	26	202	15	2	300.39	1	1	1	1
20250531	20260531	26	203	13	2	1092.51	1	1	1	1
20230507	20240506	47	204	5	3	1090.36	1	1	1	1
20240420	20250420	26	205	8	2	507.39	1	1	1	1
20260314	20270314	33	206	14	1	175.07	1	1	1	1
20241013	20251013	42	207	13	3	782.83	1	1	1	1
20220616	20230616	36	208	14	2	241.49	1	1	1	1
20230707	20240706	42	209	11	2	422.99	1	1	1	1
20260131	20270131	4	210	15	1	296.51	1	1	1	1
20250504	20260504	31	211	14	2	235.3	1	1	1	1
20230802	20240801	46	212	3	3	508.69	1	1	1	1
20250107	20260107	16	213	9	2	266.38	1	1	1	1
20220327	20230327	37	214	6	2	1280.27	1	1	1	1
20230427	20240426	48	215	12	2	905.39	1	1	1	1
20240816	20250816	25	216	10	2	821.13	1	1	1	1
20220710	20230710	45	217	9	2	274.3	1	1	1	1
20221114	20231114	14	218	5	3	753.93	1	1	1	1
20231029	20241028	42	219	2	2	1353.42	1	1	1	1
20260126	20270126	1	220	1	1	903.4	1	1	1	1
20250216	20260216	8	221	12	2	1738.89	1	1	1	1
20230912	20240911	2	222	10	3	810.59	1	1	1	1
20230505	20240504	25	223	7	3	398.38	1	1	1	1
20260307	20270307	36	224	2	1	1315.14	1	1	1	1
20250721	20260721	50	225	9	1	325.23	1	1	1	1
20240427	20250427	31	226	6	2	918.77	1	1	1	1
20220920	20230920	30	227	11	2	254.89	1	1	1	1
20240502	20250502	36	228	9	2	275.81	1	1	1	1
20230516	20240515	44	229	13	2	808.9	1	1	1	1
20221127	20231127	26	230	8	2	347.52	1	1	1	1
20220716	20230716	14	231	3	3	928.11	1	1	1	1
20231001	20240930	12	232	12	2	1108.57	1	1	1	1
20231104	20241103	20	233	14	2	155	1	1	1	1
20251204	20261204	31	234	13	1	942.61	1	1	1	1
20230504	20240503	11	235	14	2	153.82	1	1	1	1
20250702	20260702	24	236	4	3	563.98	1	1	1	1
20220730	20230730	42	237	5	2	950.18	1	1	1	1
20240110	20250109	23	238	9	2	338.38	1	1	1	1
20220915	20230915	37	239	13	2	769.93	1	1	1	1
20250428	20260428	28	240	1	2	1221.17	1	1	1	1
20221007	20231007	2	241	10	2	808.04	1	1	1	1
20230713	20240712	47	242	4	2	401.4	1	1	1	1
20230908	20240907	25	243	5	2	658.97	1	1	1	1
20260513	20270513	37	244	12	1	1282.56	1	1	1	1
20240810	20250810	31	245	15	2	212.7	1	1	1	1
20221023	20231023	15	246	5	3	904.09	1	1	1	1
20240715	20250715	17	247	14	3	205.09	1	1	1	1
20240807	20250807	49	248	12	2	1232	1	1	1	1
20221224	20231224	43	249	14	2	176.84	1	1	1	1
20241206	20251206	41	250	14	2	172.13	1	1	1	1
20250827	20260827	39	251	6	1	1281.47	1	1	1	1
20260206	20270206	23	252	9	1	245.63	1	1	1	1
20220614	20230614	23	253	12	2	1386.82	1	1	1	1
20231201	20241130	45	254	11	2	467.74	1	1	1	1
20250811	20260811	19	255	10	1	517.59	1	1	1	1
20240908	20250908	35	256	12	2	888.69	1	1	1	1
20251001	20261001	37	257	1	1	984.3	1	1	1	1
20240607	20250607	48	258	8	2	408.05	1	1	1	1
20220907	20230907	16	259	9	3	375.9	1	1	1	1
20251029	20261029	9	260	13	1	991.79	1	1	1	1
20230803	20240802	4	261	5	2	935.9	1	1	1	1
20251022	20261022	23	262	14	1	179.6	1	1	1	1
20260214	20270214	8	263	2	1	1643.74	1	1	1	1
20241118	20251118	39	264	2	2	1530.26	1	1	1	1
20221108	20231108	16	265	12	2	1128.11	1	1	1	1
20260313	20270313	32	266	9	1	388.4	1	1	1	1
20230225	20240225	5	267	9	3	307.16	1	1	1	1
20251227	20261227	23	268	6	1	916.63	1	1	1	1
20250103	20260103	28	269	9	2	334.56	1	1	1	1
20240114	20250113	25	270	3	3	769.4	1	1	1	1
20240622	20250622	25	271	2	2	1850.18	1	1	1	1
20240701	20250701	12	272	11	2	251.33	1	1	1	1
20250318	20260318	36	273	4	2	702.67	1	1	1	1
20231031	20241030	16	274	7	2	595.29	1	1	1	1
20251130	20261130	12	275	10	1	462.3	1	1	1	1
20250801	20260801	9	276	11	1	383.82	1	1	1	1
20260301	20270301	29	277	9	1	372.56	1	1	1	1
20230924	20240923	37	278	13	2	1202.56	1	1	1	1
20250924	20260924	46	279	15	1	198.47	1	1	1	1
20230513	20240512	22	280	6	2	893.01	1	1	1	1
20240424	20250424	33	281	12	2	1191.61	1	1	1	1
20240506	20250506	32	282	4	2	461.19	1	1	1	1
20240902	20250902	37	283	14	2	218.46	1	1	1	1
20231117	20241116	29	284	7	2	329.04	1	1	1	1
20240507	20250507	23	285	11	2	308.29	1	1	1	1
20220625	20230625	29	286	14	2	283.47	1	1	1	1
20231204	20241203	7	287	13	3	834.02	1	1	1	1
20260504	20270504	14	288	14	1	151.27	1	1	1	1
20240310	20250310	50	289	2	2	1585.5	1	1	1	1
20241012	20251012	8	290	11	2	405.65	1	1	1	1
20240629	20250629	20	291	14	2	249.97	1	1	1	1
20230606	20240605	48	292	2	2	1689.79	1	1	1	1
20220430	20230430	38	293	3	2	876.04	1	1	1	1
20221213	20231213	47	294	9	2	343.14	1	1	1	1
20230106	20240106	34	295	2	2	1073.72	1	1	1	1
20260222	20270222	22	296	15	1	309.21	1	1	1	1
20231221	20241220	13	297	2	2	1168.34	1	1	1	1
20220104	20230104	13	298	10	3	715.06	1	1	1	1
20220928	20230928	39	299	7	2	574.54	1	1	1	1
20250107	20260107	2	300	8	2	281.67	1	1	1	1
20250217	20260217	23	301	7	2	425.41	1	1	1	1
20240501	20250501	7	302	8	2	342.24	1	1	1	1
20260327	20270327	14	303	9	1	262	1	1	1	1
20230714	20240713	34	304	3	2	608.32	1	1	1	1
20240914	20250914	8	305	7	3	491.03	1	1	1	1
20251107	20261107	13	306	1	1	1081.28	1	1	1	1
20250218	20260218	23	307	2	3	1356.13	1	1	1	1
20231108	20241107	14	308	14	2	165.01	1	1	1	1
20250619	20260619	45	309	10	2	807.78	1	1	1	1
20240619	20250619	30	310	3	2	813.89	1	1	1	1
20240302	20250302	31	311	6	2	1007	1	1	1	1
20241017	20251017	25	312	15	2	309.72	1	1	1	1
20220207	20230207	5	313	7	2	344.7	1	1	1	1
20240228	20250227	9	314	12	2	991.65	1	1	1	1
20241116	20251116	46	315	6	2	1066.89	1	1	1	1
20260122	20270122	17	316	15	1	191.42	1	1	1	1
20240414	20250414	27	317	1	3	855.41	1	1	1	1
20221020	20231020	33	318	9	2	207.42	1	1	1	1
20240305	20250305	30	319	8	3	281.65	1	1	1	1
20220507	20230507	12	320	2	3	1414.77	1	1	1	1
20240927	20250927	31	321	15	3	313.02	1	1	1	1
20241106	20251106	20	322	5	2	849.44	1	1	1	1
20250528	20260528	24	323	1	3	811.98	1	1	1	1
20220409	20230409	16	324	13	2	1265.53	1	1	1	1
20230501	20240430	47	325	9	3	226.53	1	1	1	1
20251220	20261220	34	326	15	1	222.48	1	1	1	1
20250721	20260721	35	327	10	1	528.84	1	1	1	1
20250917	20260917	2	328	3	1	828.3	1	1	1	1
20220706	20230706	40	329	12	2	1163.11	1	1	1	1
20230712	20240711	50	330	14	3	159.4	1	1	1	1
20250510	20260510	41	331	11	2	377.34	1	1	1	1
20250904	20260904	12	332	7	1	395.66	1	1	1	1
20220717	20230717	2	333	3	2	730.71	1	1	1	1
20240922	20250922	26	334	15	2	198.26	1	1	1	1
20231104	20241103	26	335	3	2	538.06	1	1	1	1
20231121	20241120	36	336	3	2	915.43	1	1	1	1
20231220	20241219	44	337	13	2	682.04	1	1	1	1
20240303	20250303	30	338	2	2	1821.55	1	1	1	1
20220415	20230415	38	339	15	2	183.46	1	1	1	1
20241210	20251210	9	340	3	3	792.74	1	1	1	1
20250416	20260416	38	341	9	2	246.31	1	1	1	1
20221116	20231116	38	342	13	3	1099.11	1	1	1	1
20240809	20250809	27	343	7	2	542.29	1	1	1	1
20220901	20230901	22	344	14	3	164.68	1	1	1	1
20230104	20240104	36	345	3	2	805.91	1	1	1	1
20221001	20231001	22	346	15	2	295.05	1	1	1	1
20221130	20231130	43	347	5	3	758.4	1	1	1	1
20241021	20251021	28	348	8	2	449.16	1	1	1	1
20220810	20230810	50	349	4	2	491.44	1	1	1	1
20220710	20230710	46	350	6	2	807.67	1	1	1	1
20250602	20260602	49	351	10	2	800.48	1	1	1	1
20230411	20240410	4	352	14	2	197.29	1	1	1	1
20221019	20231019	24	353	11	2	419.24	1	1	1	1
20231019	20241018	4	354	8	2	282.13	1	1	1	1
20220218	20230218	4	355	15	2	190.49	1	1	1	1
20231207	20241206	44	356	5	2	779.56	1	1	1	1
20230905	20240904	5	357	13	2	1024.29	1	1	1	1
20260114	20270114	13	358	13	1	1146.96	1	1	1	1
20220703	20230703	16	359	8	2	390.85	1	1	1	1
20260603	20270603	27	360	4	1	538.73	1	1	1	1
20230120	20240120	17	361	1	2	898.72	1	1	1	1
20220517	20230517	18	362	1	2	1079.9	1	1	1	1
20220404	20230404	17	363	1	3	964.73	1	1	1	1
20251031	20261031	17	364	3	1	640.54	1	1	1	1
20241225	20251225	32	365	6	3	1120.09	1	1	1	1
20260505	20270505	14	366	8	1	327.18	1	1	1	1
20221017	20231017	18	367	2	2	1812.7	1	1	1	1
20230527	20240526	3	368	12	2	1586.2	1	1	1	1
20251008	20261008	21	369	1	1	954.14	1	1	1	1
20231106	20241105	19	370	5	2	806.18	1	1	1	1
20230727	20240726	27	371	8	3	491.19	1	1	1	1
20230723	20240722	2	372	3	2	634.06	1	1	1	1
20231205	20241204	40	373	15	3	187.18	1	1	1	1
20220510	20230510	29	374	15	2	177.78	1	1	1	1
20241123	20251123	3	375	14	3	249.23	1	1	1	1
20231002	20241001	49	376	13	2	1185.22	1	1	1	1
20240222	20250221	33	377	4	3	636.42	1	1	1	1
20230325	20240324	31	378	9	2	386.89	1	1	1	1
20250622	20260622	43	379	1	3	1240.64	1	1	1	1
20240611	20250611	46	380	4	2	673.39	1	1	1	1
20250512	20260512	17	381	6	2	797.97	1	1	1	1
20220925	20230925	4	382	6	2	818.65	1	1	1	1
20241204	20251204	38	383	1	2	1087.24	1	1	1	1
20240410	20250410	31	384	5	2	843.89	1	1	1	1
20231213	20241212	26	385	6	2	1176.86	1	1	1	1
20250227	20260227	33	386	9	2	226.44	1	1	1	1
20230805	20240804	42	387	12	3	1750.35	1	1	1	1
20230515	20240514	44	388	2	2	1467.33	1	1	1	1
20260221	20270221	46	389	6	1	1031.16	1	1	1	1
20250725	20260725	43	390	2	1	1233.19	1	1	1	1
20260603	20270603	29	391	10	1	543.63	1	1	1	1
20230621	20240620	38	392	8	2	506.81	1	1	1	1
20230612	20240611	1	393	6	2	1165.1	1	1	1	1
20250321	20260321	43	394	3	2	617.29	1	1	1	1
20240409	20250409	24	395	9	2	338.85	1	1	1	1
20240520	20250520	21	396	15	2	271.14	1	1	1	1
20220315	20230315	4	397	3	2	888.95	1	1	1	1
20260320	20270320	31	398	1	1	1002.57	1	1	1	1
20240730	20250730	25	399	15	2	262.43	1	1	1	1
20230610	20240609	44	400	13	2	1226.06	1	1	1	1
\.


--
-- Data for Name: fact_registro_siniestro; Type: TABLE DATA; Schema: seguro_dw_g30124802; Owner: postgres
--

COPY seguro_dw_g30124802.fact_registro_siniestro (sk_fecha_siniestro, sk_fecha_respuesta, sk_dim_cliente, sk_dim_contrato, sk_dim_sucursal, sk_dim_producto, sk_dim_siniestro, cantidad, monto_reconocido, monto_solicitado, id_rechazo) FROM stdin;
20230914	20231014	2	222	6	10	3	1	8456.51	12630.47	NO
20260610	20260613	14	288	4	14	3	1	4849.98	6365.66	NO
20220725	20220822	16	324	7	13	1	1	0	10280.47	SI
20250928	20251011	46	315	2	6	7	1	2068.08	2910.24	NO
20250130	20250306	23	285	5	11	4	1	8988.09	14397.43	NO
20240219	20240326	44	95	8	3	5	1	600.91	715.19	NO
20230911	20230921	29	165	1	12	3	1	6344.04	8337.86	NO
20230710	20230820	31	378	8	9	2	1	5902.48	7231.96	NO
20250917	20251028	49	42	5	11	6	1	5933.5	6685.6	NO
20221114	20221125	45	217	8	9	6	1	0	8013.71	SI
20250323	20250327	34	70	2	10	6	1	8717.32	8891.43	NO
20231122	20231210	30	158	7	4	2	1	426.43	523.74	NO
20250724	20250728	31	119	8	8	7	1	1748.43	2367.15	NO
20230518	20230530	15	66	5	3	6	1	8382.22	8475.22	NO
20260105	20260112	23	301	5	7	4	1	9492.37	12051.75	NO
20250819	20251002	31	77	8	15	5	1	0	9584.3	SI
20260602	20260705	33	206	4	14	1	1	1456.52	1928.23	NO
20260219	20260301	43	390	8	2	1	1	8665.98	14300.08	NO
20250121	20250211	43	75	8	11	6	1	4096.52	6092.66	NO
20260425	20260608	12	110	8	4	7	1	10438.48	11595.75	NO
20221210	20221216	42	237	6	5	4	1	0	2528.83	SI
20240522	20240527	26	41	5	2	3	1	2511.94	4172.57	NO
20250819	20250920	10	31	7	9	2	1	0	11678.86	SI
20240907	20241007	37	54	1	3	5	1	3913.93	6253.37	NO
20260518	20260521	37	257	1	1	3	1	10693.23	11482.85	NO
20240508	20240521	38	79	1	4	5	1	9301.59	13964.3	NO
20250112	20250126	8	290	5	11	4	1	6093.69	10072.93	NO
20260526	20260616	40	140	4	6	4	1	0	9250.74	SI
20260113	20260122	31	77	8	15	1	1	0	6186.53	SI
20240603	20240618	31	311	8	6	4	1	5982.93	6718.68	NO
20260308	20260326	17	316	8	15	1	1	7867.46	9102.96	NO
20230715	20230819	3	368	3	12	7	1	3912.5	5693.01	NO
20230123	20230219	9	157	4	5	2	1	8443.01	9834.95	NO
20240522	20240527	37	54	1	3	1	1	432.58	693.14	NO
20260406	20260412	21	369	2	1	4	1	5132.23	5225.04	NO
20221022	20221028	41	139	1	7	3	1	10380.01	13587.65	NO
20240424	20240530	40	195	4	7	1	1	5743.56	7965.76	NO
20230929	20231023	5	152	3	9	5	1	7102.96	8828.47	NO
20240416	20240501	25	223	2	7	7	1	2383.36	2585.06	NO
20230310	20230324	16	265	7	12	5	1	7187.15	11838.39	NO
20240521	20240604	48	292	1	2	5	1	0	9515.76	SI
20240630	20240810	50	103	2	5	2	1	7047.47	8312.25	NO
20240309	20240411	3	40	3	15	1	1	11806.53	14097.45	NO
20250824	20250925	24	323	5	1	1	1	7370.28	11931.98	NO
20230803	20230821	48	215	1	12	3	1	8862.19	11287.48	NO
20250102	20250115	48	258	1	8	1	1	7474.41	12432.11	NO
20260223	20260330	12	110	8	4	3	1	1851.84	2133.05	NO
20260521	20260612	41	160	1	2	6	1	8082.53	11128.4	NO
20240611	20240614	47	242	3	4	4	1	0	2519.75	SI
20250701	20250711	23	301	5	7	4	1	0	3252.55	SI
20260519	20260627	4	210	3	15	7	1	2847.74	3556.69	NO
20230310	20230405	17	363	8	1	2	1	3087.51	4908.39	NO
20251023	20251102	36	273	4	4	3	1	10422.12	13012.34	NO
20250817	20250821	26	334	5	15	7	1	580.09	695.52	NO
20230806	20230902	18	367	6	2	2	1	6486.89	10289.21	NO
20240922	20240930	50	289	2	2	1	1	6368.59	10361.27	NO
20240803	20240811	26	202	5	15	7	1	4326.45	5514.92	NO
20231026	20231124	44	400	8	13	2	1	3606.92	5000.78	NO
20260404	20260506	14	303	4	9	1	1	0	3801.58	SI
20230322	20230422	39	16	3	3	6	1	8427.69	10807.45	NO
20220715	20220817	12	320	8	2	6	1	1343.64	2169.12	NO
20230724	20230818	34	5	2	11	5	1	8681.16	11053.08	NO
20230412	20230502	2	333	6	3	6	1	0	13336.83	SI
20240708	20240727	44	46	8	6	6	1	4194.5	4731.69	NO
20230413	20230417	45	217	8	9	2	1	6293.1	8936.76	NO
20240920	20241006	30	338	7	2	4	1	5361.76	5777.73	NO
20240515	20240527	23	238	5	9	2	1	0	1782.33	SI
20240118	20240228	5	152	3	9	4	1	3628.36	4129.29	NO
20250713	20250728	15	26	5	8	1	1	0	12752.83	SI
20250511	20250608	49	52	5	11	7	1	12899	14822.24	NO
20260515	20260629	43	100	8	5	6	1	8112.33	11993.95	NO
20220916	20221015	43	96	8	3	1	1	7884.51	10497.2	NO
20250812	20250815	12	47	8	7	7	1	11518.38	11734.96	NO
20230907	20231006	42	17	6	13	1	1	10329.78	10593.22	NO
20230920	20231031	12	176	8	6	4	1	0	6409.41	SI
20251122	20251221	43	4	8	1	3	1	5863.79	8264.79	NO
20230412	20230424	4	382	3	6	3	1	0	3530.4	SI
20241010	20241104	29	284	1	7	6	1	3055.01	4573.21	NO
20240623	20240715	41	115	1	14	4	1	6476.85	8732.42	NO
20250329	20250504	20	9	4	3	4	1	0	2887.24	SI
20230421	20230517	6	48	7	3	5	1	9140.73	12775	NO
20260501	20260605	34	326	2	15	2	1	2273.09	2283.73	NO
20260530	20260711	14	366	4	8	2	1	0	7292.81	SI
20250511	20250528	36	273	4	4	6	1	7661.72	7887.33	NO
20240711	20240820	26	205	5	8	1	1	2088.7	2192.27	NO
20250908	20250918	39	264	3	2	5	1	5348.66	7802.16	NO
20260312	20260326	43	390	8	2	6	1	5610.17	7787.72	NO
20260506	20260514	29	277	1	9	4	1	7536.5	10133.84	NO
20231003	20231110	3	368	3	12	6	1	5109.58	7839.04	NO
20230220	20230225	38	339	1	15	2	1	1552.71	1626.75	NO
20260516	20260520	50	107	2	3	1	1	7933.01	11623.5	NO
20221027	20221104	13	298	4	10	2	1	6802.35	11282.12	NO
20260625	20260710	6	199	7	15	3	1	0	2464.31	SI
20230705	20230802	44	400	8	13	6	1	10190.08	11771.57	NO
20230527	20230710	48	121	1	4	6	1	13181.83	14968.59	NO
20241020	20241117	25	399	2	15	1	1	0	6582.74	SI
20240822	20240912	16	151	7	1	4	1	8142.58	8391.17	NO
20250202	20250319	7	190	2	12	3	1	0	6313.42	SI
20240728	20240807	20	122	4	15	1	1	8047.02	10131.47	NO
20240707	20240722	41	115	1	14	2	1	0	10424.46	SI
20251230	20260202	35	327	2	10	5	1	775.89	903.95	NO
20260326	20260417	9	43	4	14	2	1	1993.9	2200.35	NO
20231112	20231211	49	376	5	13	5	1	7832.81	11981.59	NO
20250514	20250620	25	399	2	15	1	1	601.5	841.22	NO
20231219	20240202	12	65	8	11	1	1	12546.8	13239.54	NO
20251120	20251215	31	77	8	15	5	1	4030.1	4648.97	NO
20231221	20240118	34	304	2	3	6	1	3274.76	4067.3	NO
20260407	20260428	40	125	4	8	7	1	1283.44	1592.78	NO
20221126	20221227	4	397	3	3	4	1	5095.17	5838.88	NO
20260512	20260521	37	257	1	1	4	1	0	11091.82	SI
20230329	20230412	16	259	7	9	4	1	8631.03	14313.79	NO
20241128	20241224	22	177	2	8	4	1	2815.96	3432.65	NO
20260610	20260712	17	316	8	15	4	1	8813.14	9153.89	NO
20250220	20250331	20	291	4	14	7	1	7193.33	8165.48	NO
20230408	20230508	50	64	2	5	5	1	9444.78	9689.14	NO
20250611	20250614	22	177	2	8	7	1	9729.97	14793.81	NO
20250111	20250202	30	338	7	2	1	1	0	952.23	SI
20231005	20231119	16	151	7	1	6	1	0	13796.75	SI
20240530	20240609	30	158	7	4	2	1	0	8504.53	SI
20240511	20240602	2	372	6	3	3	1	2759.96	4388.56	NO
20220614	20220620	17	363	8	1	3	1	8632.32	11205.99	NO
20231212	20240113	1	393	2	6	7	1	2074.16	2077.67	NO
20260115	20260127	22	3	2	1	7	1	3050.62	3950.13	NO
20230227	20230305	40	33	4	3	6	1	0	2960.04	SI
20260425	20260603	31	398	8	1	5	1	0	10421.62	SI
20241204	20241209	43	154	8	12	1	1	2319.8	3686.5	NO
20240814	20240918	31	30	8	9	4	1	739.1	1060.31	NO
20250602	20250716	8	290	5	11	3	1	4839.25	4964.8	NO
20230403	20230504	4	382	3	6	7	1	0	7403.99	SI
20230110	20230129	48	197	1	7	3	1	0	8445.08	SI
20230816	20230929	31	378	8	9	1	1	2501	4083.69	NO
20230425	20230515	15	246	5	5	3	1	7366.15	10407.73	NO
20260509	20260614	36	224	4	2	5	1	0	13726.92	SI
20260323	20260504	46	389	2	6	3	1	9130.08	13709.46	NO
20250713	20250824	36	273	4	4	2	1	0	12892.12	SI
20240409	20240522	44	229	8	13	4	1	8376.07	12279.7	NO
20250727	20250825	2	300	6	8	3	1	9925.01	11656.86	NO
20241122	20241217	15	184	5	15	2	1	4313.82	4541.57	NO
20250410	20250520	42	207	6	13	6	1	806.39	914.91	NO
20221216	20230121	22	344	2	14	4	1	9129.07	11674.64	NO
20231130	20240101	31	378	8	9	6	1	8043.03	8692.35	NO
20260427	20260508	40	58	4	6	6	1	14512.61	14635.86	NO
20260402	20260409	21	369	2	1	2	1	9136.37	14036.25	NO
20230901	20231014	2	241	6	10	3	1	2796.01	4249.28	NO
20260616	20260722	32	266	2	9	5	1	8693.31	10265.64	NO
20240330	20240418	3	131	3	10	3	1	2700.01	3764.43	NO
20260130	20260215	46	279	2	15	1	1	9253.65	14608.71	NO
20240405	20240516	34	304	2	3	2	1	11625.37	13265.25	NO
20221229	20230210	26	114	5	4	2	1	0	12233.17	SI
20260606	20260617	19	101	4	11	1	1	8708.36	13768.51	NO
\.


--
-- Name: dim_cliente dim_cliente_pkey; Type: CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.dim_cliente
    ADD CONSTRAINT dim_cliente_pkey PRIMARY KEY (sk_dim_cliente);


--
-- Name: dim_contrato dim_contrato_pkey; Type: CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.dim_contrato
    ADD CONSTRAINT dim_contrato_pkey PRIMARY KEY (sk_dim_contrato);


--
-- Name: dim_estado_contrato dim_estado_contrato_pkey; Type: CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.dim_estado_contrato
    ADD CONSTRAINT dim_estado_contrato_pkey PRIMARY KEY (sk_dim_estado);


--
-- Name: dim_evaluacion_servicio dim_evaluacion_servicio_pkey; Type: CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.dim_evaluacion_servicio
    ADD CONSTRAINT dim_evaluacion_servicio_pkey PRIMARY KEY (sk_dim_evaluacion);


--
-- Name: dim_producto dim_producto_pkey; Type: CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.dim_producto
    ADD CONSTRAINT dim_producto_pkey PRIMARY KEY (sk_dim_producto);


--
-- Name: dim_siniestro dim_siniestro_pkey; Type: CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.dim_siniestro
    ADD CONSTRAINT dim_siniestro_pkey PRIMARY KEY (sk_dim_siniestro);


--
-- Name: dim_sucursal dim_sucursal_pkey; Type: CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.dim_sucursal
    ADD CONSTRAINT dim_sucursal_pkey PRIMARY KEY (sk_dim_sucursal);


--
-- Name: dim_tiempo dim_tiempo_pkey; Type: CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.dim_tiempo
    ADD CONSTRAINT dim_tiempo_pkey PRIMARY KEY (sk_dim_tiempo);


--
-- Name: idx_fes_prod; Type: INDEX; Schema: seguro_dw_g30124802; Owner: postgres
--

CREATE INDEX idx_fes_prod ON seguro_dw_g30124802.fact_evaluacion_servicio USING btree (sk_dim_producto);


--
-- Name: idx_fm_prod; Type: INDEX; Schema: seguro_dw_g30124802; Owner: postgres
--

CREATE INDEX idx_fm_prod ON seguro_dw_g30124802.fact_metas USING btree (sk_dim_producto);


--
-- Name: idx_frc_ini; Type: INDEX; Schema: seguro_dw_g30124802; Owner: postgres
--

CREATE INDEX idx_frc_ini ON seguro_dw_g30124802.fact_registro_contrato USING btree (sk_dim_tiempo_fecha_inicio);


--
-- Name: idx_frc_prod; Type: INDEX; Schema: seguro_dw_g30124802; Owner: postgres
--

CREATE INDEX idx_frc_prod ON seguro_dw_g30124802.fact_registro_contrato USING btree (sk_dim_producto);


--
-- Name: idx_frs_tipo; Type: INDEX; Schema: seguro_dw_g30124802; Owner: postgres
--

CREATE INDEX idx_frs_tipo ON seguro_dw_g30124802.fact_registro_siniestro USING btree (sk_dim_siniestro);


--
-- Name: fact_evaluacion_servicio fact_evaluacion_servicio_sk_dim_cliente_fkey; Type: FK CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.fact_evaluacion_servicio
    ADD CONSTRAINT fact_evaluacion_servicio_sk_dim_cliente_fkey FOREIGN KEY (sk_dim_cliente) REFERENCES seguro_dw_g30124802.dim_cliente(sk_dim_cliente);


--
-- Name: fact_evaluacion_servicio fact_evaluacion_servicio_sk_dim_evaluacion_servicio_fkey; Type: FK CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.fact_evaluacion_servicio
    ADD CONSTRAINT fact_evaluacion_servicio_sk_dim_evaluacion_servicio_fkey FOREIGN KEY (sk_dim_evaluacion_servicio) REFERENCES seguro_dw_g30124802.dim_evaluacion_servicio(sk_dim_evaluacion);


--
-- Name: fact_evaluacion_servicio fact_evaluacion_servicio_sk_dim_producto_fkey; Type: FK CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.fact_evaluacion_servicio
    ADD CONSTRAINT fact_evaluacion_servicio_sk_dim_producto_fkey FOREIGN KEY (sk_dim_producto) REFERENCES seguro_dw_g30124802.dim_producto(sk_dim_producto);


--
-- Name: fact_evaluacion_servicio fact_evaluacion_servicio_sk_dim_tiempo_fkey; Type: FK CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.fact_evaluacion_servicio
    ADD CONSTRAINT fact_evaluacion_servicio_sk_dim_tiempo_fkey FOREIGN KEY (sk_dim_tiempo) REFERENCES seguro_dw_g30124802.dim_tiempo(sk_dim_tiempo);


--
-- Name: fact_metas fact_metas_sk_dim_cliente_fkey; Type: FK CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.fact_metas
    ADD CONSTRAINT fact_metas_sk_dim_cliente_fkey FOREIGN KEY (sk_dim_cliente) REFERENCES seguro_dw_g30124802.dim_cliente(sk_dim_cliente);


--
-- Name: fact_metas fact_metas_sk_dim_contrato_fkey; Type: FK CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.fact_metas
    ADD CONSTRAINT fact_metas_sk_dim_contrato_fkey FOREIGN KEY (sk_dim_contrato) REFERENCES seguro_dw_g30124802.dim_contrato(sk_dim_contrato);


--
-- Name: fact_metas fact_metas_sk_dim_fecha_fin_meta_fkey; Type: FK CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.fact_metas
    ADD CONSTRAINT fact_metas_sk_dim_fecha_fin_meta_fkey FOREIGN KEY (sk_dim_fecha_fin_meta) REFERENCES seguro_dw_g30124802.dim_tiempo(sk_dim_tiempo);


--
-- Name: fact_metas fact_metas_sk_dim_fecha_inicio_meta_fkey; Type: FK CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.fact_metas
    ADD CONSTRAINT fact_metas_sk_dim_fecha_inicio_meta_fkey FOREIGN KEY (sk_dim_fecha_inicio_meta) REFERENCES seguro_dw_g30124802.dim_tiempo(sk_dim_tiempo);


--
-- Name: fact_metas fact_metas_sk_dim_producto_fkey; Type: FK CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.fact_metas
    ADD CONSTRAINT fact_metas_sk_dim_producto_fkey FOREIGN KEY (sk_dim_producto) REFERENCES seguro_dw_g30124802.dim_producto(sk_dim_producto);


--
-- Name: fact_registro_contrato fact_registro_contrato_sk_dim_cliente_fkey; Type: FK CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.fact_registro_contrato
    ADD CONSTRAINT fact_registro_contrato_sk_dim_cliente_fkey FOREIGN KEY (sk_dim_cliente) REFERENCES seguro_dw_g30124802.dim_cliente(sk_dim_cliente);


--
-- Name: fact_registro_contrato fact_registro_contrato_sk_dim_contrato_fkey; Type: FK CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.fact_registro_contrato
    ADD CONSTRAINT fact_registro_contrato_sk_dim_contrato_fkey FOREIGN KEY (sk_dim_contrato) REFERENCES seguro_dw_g30124802.dim_contrato(sk_dim_contrato);


--
-- Name: fact_registro_contrato fact_registro_contrato_sk_dim_estado_contrato_fkey; Type: FK CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.fact_registro_contrato
    ADD CONSTRAINT fact_registro_contrato_sk_dim_estado_contrato_fkey FOREIGN KEY (sk_dim_estado_contrato) REFERENCES seguro_dw_g30124802.dim_estado_contrato(sk_dim_estado);


--
-- Name: fact_registro_contrato fact_registro_contrato_sk_dim_producto_fkey; Type: FK CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.fact_registro_contrato
    ADD CONSTRAINT fact_registro_contrato_sk_dim_producto_fkey FOREIGN KEY (sk_dim_producto) REFERENCES seguro_dw_g30124802.dim_producto(sk_dim_producto);


--
-- Name: fact_registro_contrato fact_registro_contrato_sk_dim_tiempo_fecha_fin_fkey; Type: FK CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.fact_registro_contrato
    ADD CONSTRAINT fact_registro_contrato_sk_dim_tiempo_fecha_fin_fkey FOREIGN KEY (sk_dim_tiempo_fecha_fin) REFERENCES seguro_dw_g30124802.dim_tiempo(sk_dim_tiempo);


--
-- Name: fact_registro_contrato fact_registro_contrato_sk_dim_tiempo_fecha_inicio_fkey; Type: FK CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.fact_registro_contrato
    ADD CONSTRAINT fact_registro_contrato_sk_dim_tiempo_fecha_inicio_fkey FOREIGN KEY (sk_dim_tiempo_fecha_inicio) REFERENCES seguro_dw_g30124802.dim_tiempo(sk_dim_tiempo);


--
-- Name: fact_registro_siniestro fact_registro_siniestro_sk_dim_cliente_fkey; Type: FK CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.fact_registro_siniestro
    ADD CONSTRAINT fact_registro_siniestro_sk_dim_cliente_fkey FOREIGN KEY (sk_dim_cliente) REFERENCES seguro_dw_g30124802.dim_cliente(sk_dim_cliente);


--
-- Name: fact_registro_siniestro fact_registro_siniestro_sk_dim_contrato_fkey; Type: FK CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.fact_registro_siniestro
    ADD CONSTRAINT fact_registro_siniestro_sk_dim_contrato_fkey FOREIGN KEY (sk_dim_contrato) REFERENCES seguro_dw_g30124802.dim_contrato(sk_dim_contrato);


--
-- Name: fact_registro_siniestro fact_registro_siniestro_sk_dim_producto_fkey; Type: FK CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.fact_registro_siniestro
    ADD CONSTRAINT fact_registro_siniestro_sk_dim_producto_fkey FOREIGN KEY (sk_dim_producto) REFERENCES seguro_dw_g30124802.dim_producto(sk_dim_producto);


--
-- Name: fact_registro_siniestro fact_registro_siniestro_sk_dim_siniestro_fkey; Type: FK CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.fact_registro_siniestro
    ADD CONSTRAINT fact_registro_siniestro_sk_dim_siniestro_fkey FOREIGN KEY (sk_dim_siniestro) REFERENCES seguro_dw_g30124802.dim_siniestro(sk_dim_siniestro);


--
-- Name: fact_registro_siniestro fact_registro_siniestro_sk_dim_sucursal_fkey; Type: FK CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.fact_registro_siniestro
    ADD CONSTRAINT fact_registro_siniestro_sk_dim_sucursal_fkey FOREIGN KEY (sk_dim_sucursal) REFERENCES seguro_dw_g30124802.dim_sucursal(sk_dim_sucursal);


--
-- Name: fact_registro_siniestro fact_registro_siniestro_sk_fecha_respuesta_fkey; Type: FK CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.fact_registro_siniestro
    ADD CONSTRAINT fact_registro_siniestro_sk_fecha_respuesta_fkey FOREIGN KEY (sk_fecha_respuesta) REFERENCES seguro_dw_g30124802.dim_tiempo(sk_dim_tiempo);


--
-- Name: fact_registro_siniestro fact_registro_siniestro_sk_fecha_siniestro_fkey; Type: FK CONSTRAINT; Schema: seguro_dw_g30124802; Owner: postgres
--

ALTER TABLE ONLY seguro_dw_g30124802.fact_registro_siniestro
    ADD CONSTRAINT fact_registro_siniestro_sk_fecha_siniestro_fkey FOREIGN KEY (sk_fecha_siniestro) REFERENCES seguro_dw_g30124802.dim_tiempo(sk_dim_tiempo);


--
-- PostgreSQL database dump complete
--

\unrestrict IE8emTFjsBnhfUVtr9z7TDu3zIcNxQUWPsazeYoTNONHR5LqxHVQdidMCGxp4GA

