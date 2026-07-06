--
-- PostgreSQL database dump
--

\restrict 53D1dm925CNXA8eKtMfxUqz1WuaQIB77W1OJmrhbQ8EQoUAGdc0fYBuudkjZLBi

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
51	C051	Desiderio Piña Valentín	87517194	+34 820 601 162	Cañada Carlos Pedrosa 864, Toledo, 06742	M	sebastian06@example.com
52	C052	Venceslás Berrocal Vallejo	84605359	+34 844 04 97 76	Avenida Bernabé Sáez 577, Granada, 19027	M	haydeevelazquez@example.com
53	C053	María Dolores Ferrera Bernad	48326639	+34 879044832	Plaza Federico Bou 38 Piso 4 , Lugo, 30543	F	bescobar@example.net
54	C054	Toni Almagro Cortina	22966094	+34 985 067 234	Alameda Dionisio Reyes 4 Puerta 2 , Ávila, 15783	M	blas65@example.com
55	C055	Guillermo Díez Solé	87753979	+34806072289	Rambla Serafina Reina 67, Burgos, 26020	M	geraldotome@example.net
56	C056	Francisco Álvaro Cañellas Puga	99935736	+34887256789	Via Lupita Mulet 2, León, 50215	M	hernandezgerardo@example.org
57	C057	Flora Mulet Estrada	58812815	+34 844150075	Calle de Valeria Alvarez 6, Huelva, 26694	F	beltrannatividad@example.com
58	C058	José Luis Jose Antonio Falcó Zaragoza	42397959	+34972162563	Glorieta Modesto Camino 55 Apt. 19 , Ourense, 18232	M	arroyosilvio@example.net
59	C059	Yaiza Jover	32922461	+34 923 758 737	Vial Susanita Toledo 40 Puerta 6 , Guadalajara, 04226	F	scanellas@example.com
60	C060	Isabela Sandoval Macias	91162298	+34948743902	Calle de Estrella Nuñez 8 Apt. 02 , Alicante, 34847	F	reyes36@example.net
61	C061	Cleto Piña-Catalá	74423064	+34 986383097	Calle de Hernando Laguna 19, Albacete, 31605	M	marquezeladio@example.org
62	C062	Herminio Arnal Vélez	90380477	+34699746879	Paseo de Eusebio Herrera 98 Puerta 2 , Segovia, 48449	M	tere13@example.net
63	C063	Elvira Múñiz Nevado	57886675	+34 823487932	Acceso José Ángel Tovar 5 Puerta 2 , Guipúzcoa, 02114	F	calixta66@example.org
64	C064	Esther Rodríguez Otero	91214643	+34 806204970	Pasaje de Amor Moliner 341, Barcelona, 25659	F	vicente36@example.org
65	C065	Anna Ballester Martí	91028743	+34821 24 58 52	Glorieta de José Ángel Palomo 2, Asturias, 15447	F	yroldan@example.org
66	C066	Gerónimo Salvà-Palomares	20295376	+34902 52 25 25	Glorieta de Calixto Pintor 453 Puerta 6 , Badajoz, 18065	M	edelmira76@example.net
67	C067	Pastor Batalla-Acedo	34412018	+34928 167 152	Rambla Gala Rojas 82 Apt. 36 , Lleida, 26521	M	marisol50@example.org
68	C068	Mamen Santamaría Novoa	86726904	+34871056467	Cuesta Vera Rodriguez 45 Apt. 71 , Málaga, 10561	F	csotelo@example.net
69	C069	Vinicio Roldán Feliu	42023627	+34 947 234 686	Callejón de Araceli Perelló 89 Puerta 9 , Albacete, 20738	M	dolores89@example.net
70	C070	Marcial Diez Ballester	29438943	+34 703778089	Acceso Ibán Escrivá 52, Ceuta, 13036	M	marcoslorenzo@example.com
71	C071	Gala Exposito	78812478	+34 923 394 237	Cañada de Jose Antonio Morera 34, Palencia, 30681	F	antonmariana@example.com
72	C072	Carmen Solano Mur	38694036	+34 821 361 811	Plaza de Jimena Bermúdez 8 Apt. 05 , Córdoba, 43603	F	reigdaniel@example.org
73	C073	Fátima Alemán Saura	88097178	+34723 83 78 47	Ronda Goyo Mateu 9, Barcelona, 34666	F	climacomarin@example.org
74	C074	Noé Gisbert Quirós	46312641	+34807 12 41 11	Cañada Arcelia Tormo 46 Puerta 5 , Santa Cruz de Tenerife, 02058	M	andresbarbero@example.org
75	C075	Luis Roca-Bárcena	35912336	+34 872 880 820	Plaza Isabel Villar 88, Pontevedra, 03518	M	albert66@example.net
76	C076	Lucho Carbonell Aparicio	44229237	+34985 57 63 13	C. de Hector Torrecilla 76, Lleida, 50563	M	dominguezalexandra@example.com
77	C077	Jesús del Priego	65006253	+34 988 113 185	Alameda de Evaristo Morán 85, Córdoba, 24977	M	qanton@example.net
78	C078	Eduardo Sotelo Arias	62237063	+34 800328187	Pasaje Nieves Estevez 47, Cantabria, 36363	M	psandoval@example.org
79	C079	Rogelio de Rosales	61951557	+34824 25 02 00	Glorieta de Andrés Parejo 85 Apt. 13 , Burgos, 14871	M	wprado@example.org
80	C080	Lourdes de Abella	98164384	+34 949 128 411	Camino Remedios Porras 129, Burgos, 22944	F	brunildamascaro@example.com
81	C081	Quique Mercader Hernando	10408755	+34 876 304 168	Via de Alberto Grande 480 Apt. 53 , Valladolid, 25493	M	ragustin@example.net
82	C082	María Cristina Ruperta Higueras Corral	50733856	+34901649549	Rambla Loreto Espada 12 Piso 0 , Melilla, 49102	F	eva-mariaferrandiz@example.com
83	C083	Eva Mesa Vergara	80299053	+34 803 41 28 41	Rambla Teo Cañizares 69, Álava, 44977	F	aureaaguilera@example.org
84	C084	Jacobo Buendía Galan	14425523	+34849 95 43 62	Glorieta Fanny Giralt 21, Guipúzcoa, 45961	M	cristiansarabia@example.net
85	C085	Adalberto de Peralta	26855302	+34 714 425 163	Cañada Edelmira Girona 809 Piso 0 , Navarra, 46585	M	ymelendez@example.com
86	C086	Isaura Marquez Castro	11920949	+34988490570	Pasaje de Íñigo Marco 38, Málaga, 15058	F	porterorosalinda@example.org
87	C087	Sarita Martinez Canet	92477030	+34921 554 645	Paseo de Josué Gonzalez 6 Piso 3 , Valladolid, 46902	F	colompalmira@example.com
88	C088	Eli Roda Lucas	30915231	+34925172703	Callejón Valeria Berenguer 3, La Coruña, 23877	F	miriamamoros@example.net
89	C089	Ileana Hernandez Valentín	42972727	+34 986 89 09 80	Pasadizo de Silvio Boada 38 Apt. 18 , Alicante, 10617	F	campilloprimitiva@example.com
90	C090	Cloe Cecilia Tolosa Rico	11601326	+34980 69 78 50	Alameda Guiomar Murillo 63 Apt. 38 , Guipúzcoa, 17645	F	calixto76@example.org
91	C091	Ruben Guerrero Toledo	58961263	+34946151698	Via de Olimpia Ródenas 141 Apt. 34 , Toledo, 43430	M	arranzagustina@example.org
92	C092	Leoncio Balaguer Alonso	86606854	+34 971 33 14 67	C. de Lorenzo Lerma 794, Madrid, 17876	M	lunariquelme@example.org
93	C093	Fidel Gámez Sierra	41924262	+34 976 13 15 70	Cañada de Jenny Amigó 350 Piso 4 , Valencia, 47894	M	corneliopulido@example.com
94	C094	Lupita Leonor Fonseca Solé	18178201	+34 744993508	Via Ignacio Chico 58 Puerta 5 , Girona, 37424	F	candelasfigueroa@example.net
95	C095	Matías Losada	17175613	+34928 279 729	Via Rosalva Alegria 65 Puerta 7 , Huelva, 14960	M	jeronimo80@example.net
96	C096	Maite Doménech Beltrán	95821923	+34982 278 467	Calle Teresa Rosselló 76, Jaén, 41723	F	marcelino30@example.net
97	C097	Águeda Antón Jaén	59218957	+34842 609 259	Glorieta Consuelo Boada 71, Badajoz, 19816	F	nicolas85@example.com
98	C098	Nacio Castell Mateo	66557317	+34 985313856	Avenida de Rosa Peñalver 20, Almería, 03036	M	otiliapalomares@example.net
99	C099	Augusto Martínez Rosell	10609402	+34 953026589	C. de Efraín Quiroga 73 Apt. 19 , Sevilla, 18984	M	ovidiolloret@example.net
100	C100	Ligia Aznar-Barrera	69925839	+34980 218 090	Cañada Calixta Bernal 60 Puerta 3 , Álava, 31426	F	ceferinosola@example.com
101	C101	Estela Roda	43314371	+34 843782200	Avenida de Julia Iborra 930, Castellón, 16131	F	sanmartineduardo@example.net
102	C102	Ruy Castejón Alarcón	30073238	+34885988691	Ronda de Áurea Company 97, Santa Cruz de Tenerife, 32112	M	fabregatclimaco@example.net
103	C103	Aristides Benavente	65012355	+34827260102	Alameda de Gerardo Garcés 367, Córdoba, 51983	M	vianaenrique@example.com
104	C104	Ligia Arranz Isern	70045714	+34695 00 77 31	C. Aroa Barón 888, Cantabria, 13670	F	ezequiel22@example.org
105	C105	Ariel Dalmau Comas	81746297	+34852 44 05 64	Vial de Yaiza Cal 16, Pontevedra, 12973	M	evaristoespana@example.com
106	C106	Gregorio Escalona Heras	39792887	+34741 857 553	Paseo de Reina Alvarado 3, Málaga, 03161	M	barrenamarisa@example.org
107	C107	Vito Barberá Carpio	53736793	+34 836410096	Pasadizo de María Pilar Mate 114 Piso 5 , Ourense, 49435	M	azucenarovira@example.net
108	C108	Candelario Giralt Cobo	29598049	+34 984 323 850	Cuesta Gabino Vilaplana 631 Piso 6 , Badajoz, 42310	M	adeliagarzon@example.com
109	C109	Amada Berenguer Riquelme	35848788	+34 881 80 73 48	Urbanización de Pacífica Bernad 1, Girona, 34180	F	daniel06@example.com
110	C110	Marina Martín Moles	89189038	+34976 026 941	Ronda de Cloe Pacheco 638 Piso 4 , Lugo, 09521	F	ccano@example.com
111	C111	Lidia Núñez Almeida	20798121	+34 820029964	Camino Rodrigo Bueno 190, La Coruña, 12914	F	moraledamatilde@example.com
112	C112	Aurora del Rebollo	47936417	+34902 42 91 73	Pasaje Raimundo Molina 39, Castellón, 17731	F	sanzatilio@example.net
113	C113	Ariel Olivera Lucas	46133065	+34 981 719 848	Callejón José Mari Frutos 72, Toledo, 36470	F	barcovenceslas@example.net
114	C114	Eladio Goicoechea-Pozuelo	38683746	+34 928 177 321	C. Miguel Ángel Ibáñez 17 Apt. 31 , Badajoz, 51758	M	rosendonogueira@example.net
115	C115	Silvia Ferrero Castellanos	14819337	+34826 30 23 61	Plaza de Cipriano Lobo 6 Apt. 30 , La Rioja, 47429	F	acostaoctavio@example.com
116	C116	Viviana Sofía Ramón Cordero	76639885	+34 708646884	Via Hugo Ocaña 557 Puerta 2 , Vizcaya, 31277	F	horacio89@example.com
117	C117	Abigaíl Roldan Alemany	86410928	+34985226175	Via de Vasco Molins 16 Piso 1 , Murcia, 07986	F	jennyvergara@example.org
118	C118	Candelaria Caro	99878996	+34950891888	Cañada Encarna Valverde 94 Puerta 1 , Madrid, 44542	F	perla74@example.net
119	C119	Imelda Velasco Llorente	27385381	+34 922 90 01 92	Cuesta Fortunata Miró 21 Piso 4 , Salamanca, 09731	F	mros@example.net
120	C120	Álvaro Pareja Ayuso	64228239	+34 987 353 875	Ronda de Noemí Alcaraz 34, Murcia, 06773	M	dpelayo@example.net
\.


--
-- Data for Name: dim_contrato; Type: TABLE DATA; Schema: seguro_dw_g30124802; Owner: postgres
--

COPY seguro_dw_g30124802.dim_contrato (sk_dim_contrato, nro_contrato, descrip_contrato) FROM stdin;
1	CT00001	Contrato de automovil
2	CT00002	Contrato de salud
3	CT00003	Contrato de equipos electronicos
4	CT00004	Contrato de mascotas
5	CT00005	Contrato de hogar
6	CT00006	Contrato de automovil
7	CT00007	Contrato de equipos electronicos
8	CT00008	Contrato de vida
9	CT00009	Contrato de salud
10	CT00010	Contrato de vida
11	CT00011	Contrato de fianzas
12	CT00012	Contrato de transporte de carga
13	CT00013	Contrato de equipos electronicos
14	CT00014	Contrato de asistencia educativa
15	CT00015	Contrato de vida
16	CT00016	Contrato de hogar
17	CT00017	Contrato de incendios
18	CT00018	Contrato de fianzas
19	CT00019	Contrato de credito y caucion
20	CT00020	Contrato de asistencia educativa
21	CT00021	Contrato de accidentes personales
22	CT00022	Contrato de mascotas
23	CT00023	Contrato de responsabilidad civil
24	CT00024	Contrato de accidentes personales
25	CT00025	Contrato de incendios
26	CT00026	Contrato de vida
27	CT00027	Contrato de vida
28	CT00028	Contrato de vida
29	CT00029	Contrato de mascotas
30	CT00030	Contrato de viaje
31	CT00031	Contrato de accidentes personales
32	CT00032	Contrato de salud
33	CT00033	Contrato de mascotas
34	CT00034	Contrato de responsabilidad civil
35	CT00035	Contrato de accidentes personales
36	CT00036	Contrato de transporte de carga
37	CT00037	Contrato de incendios
38	CT00038	Contrato de hogar
39	CT00039	Contrato de mascotas
40	CT00040	Contrato de viaje
41	CT00041	Contrato de hogar
42	CT00042	Contrato de robo
43	CT00043	Contrato de salud
44	CT00044	Contrato de vida
45	CT00045	Contrato de salud
46	CT00046	Contrato de transporte de carga
47	CT00047	Contrato de equipos electronicos
48	CT00048	Contrato de fianzas
49	CT00049	Contrato de transporte de carga
50	CT00050	Contrato de viaje
51	CT00051	Contrato de mascotas
52	CT00052	Contrato de accidentes personales
53	CT00053	Contrato de transporte de carga
54	CT00054	Contrato de automovil
55	CT00055	Contrato de responsabilidad civil
56	CT00056	Contrato de responsabilidad civil
57	CT00057	Contrato de hogar
58	CT00058	Contrato de vida
59	CT00059	Contrato de vida
60	CT00060	Contrato de equipos electronicos
61	CT00061	Contrato de automovil
62	CT00062	Contrato de incendios
63	CT00063	Contrato de equipos electronicos
64	CT00064	Contrato de responsabilidad civil
65	CT00065	Contrato de fianzas
66	CT00066	Contrato de fianzas
67	CT00067	Contrato de asistencia educativa
68	CT00068	Contrato de accidentes personales
69	CT00069	Contrato de transporte de carga
70	CT00070	Contrato de hogar
71	CT00071	Contrato de equipos electronicos
72	CT00072	Contrato de viaje
73	CT00073	Contrato de responsabilidad civil
74	CT00074	Contrato de vida
75	CT00075	Contrato de incendios
76	CT00076	Contrato de responsabilidad civil
77	CT00077	Contrato de transporte de carga
78	CT00078	Contrato de equipos electronicos
79	CT00079	Contrato de equipos electronicos
80	CT00080	Contrato de vida
81	CT00081	Contrato de fianzas
82	CT00082	Contrato de accidentes personales
83	CT00083	Contrato de robo
84	CT00084	Contrato de transporte de carga
85	CT00085	Contrato de incendios
86	CT00086	Contrato de equipos electronicos
87	CT00087	Contrato de vida
88	CT00088	Contrato de accidentes personales
89	CT00089	Contrato de equipos electronicos
90	CT00090	Contrato de automovil
91	CT00091	Contrato de salud
92	CT00092	Contrato de incendios
93	CT00093	Contrato de credito y caucion
94	CT00094	Contrato de responsabilidad civil
95	CT00095	Contrato de robo
96	CT00096	Contrato de viaje
97	CT00097	Contrato de credito y caucion
98	CT00098	Contrato de viaje
99	CT00099	Contrato de credito y caucion
100	CT00100	Contrato de transporte de carga
101	CT00101	Contrato de equipos electronicos
102	CT00102	Contrato de robo
103	CT00103	Contrato de credito y caucion
104	CT00104	Contrato de incendios
105	CT00105	Contrato de asistencia educativa
106	CT00106	Contrato de transporte de carga
107	CT00107	Contrato de equipos electronicos
108	CT00108	Contrato de mascotas
109	CT00109	Contrato de credito y caucion
110	CT00110	Contrato de fianzas
111	CT00111	Contrato de mascotas
112	CT00112	Contrato de mascotas
113	CT00113	Contrato de hogar
114	CT00114	Contrato de automovil
115	CT00115	Contrato de viaje
116	CT00116	Contrato de automovil
117	CT00117	Contrato de transporte de carga
118	CT00118	Contrato de fianzas
119	CT00119	Contrato de salud
120	CT00120	Contrato de incendios
121	CT00121	Contrato de hogar
122	CT00122	Contrato de asistencia educativa
123	CT00123	Contrato de salud
124	CT00124	Contrato de responsabilidad civil
125	CT00125	Contrato de vida
126	CT00126	Contrato de automovil
127	CT00127	Contrato de hogar
128	CT00128	Contrato de accidentes personales
129	CT00129	Contrato de incendios
130	CT00130	Contrato de robo
131	CT00131	Contrato de salud
132	CT00132	Contrato de equipos electronicos
133	CT00133	Contrato de salud
134	CT00134	Contrato de vida
135	CT00135	Contrato de credito y caucion
136	CT00136	Contrato de equipos electronicos
137	CT00137	Contrato de mascotas
138	CT00138	Contrato de responsabilidad civil
139	CT00139	Contrato de credito y caucion
140	CT00140	Contrato de asistencia educativa
141	CT00141	Contrato de accidentes personales
142	CT00142	Contrato de credito y caucion
143	CT00143	Contrato de automovil
144	CT00144	Contrato de credito y caucion
145	CT00145	Contrato de credito y caucion
146	CT00146	Contrato de automovil
147	CT00147	Contrato de equipos electronicos
148	CT00148	Contrato de asistencia educativa
149	CT00149	Contrato de mascotas
150	CT00150	Contrato de hogar
151	CT00151	Contrato de fianzas
152	CT00152	Contrato de equipos electronicos
153	CT00153	Contrato de hogar
154	CT00154	Contrato de transporte de carga
155	CT00155	Contrato de salud
156	CT00156	Contrato de salud
157	CT00157	Contrato de viaje
158	CT00158	Contrato de accidentes personales
159	CT00159	Contrato de robo
160	CT00160	Contrato de asistencia educativa
161	CT00161	Contrato de robo
162	CT00162	Contrato de mascotas
163	CT00163	Contrato de salud
164	CT00164	Contrato de hogar
165	CT00165	Contrato de robo
166	CT00166	Contrato de mascotas
167	CT00167	Contrato de viaje
168	CT00168	Contrato de credito y caucion
169	CT00169	Contrato de asistencia educativa
170	CT00170	Contrato de fianzas
171	CT00171	Contrato de hogar
172	CT00172	Contrato de hogar
173	CT00173	Contrato de salud
174	CT00174	Contrato de equipos electronicos
175	CT00175	Contrato de viaje
176	CT00176	Contrato de accidentes personales
177	CT00177	Contrato de vida
178	CT00178	Contrato de viaje
179	CT00179	Contrato de responsabilidad civil
180	CT00180	Contrato de transporte de carga
181	CT00181	Contrato de responsabilidad civil
182	CT00182	Contrato de mascotas
183	CT00183	Contrato de viaje
184	CT00184	Contrato de incendios
185	CT00185	Contrato de salud
186	CT00186	Contrato de automovil
187	CT00187	Contrato de transporte de carga
188	CT00188	Contrato de responsabilidad civil
189	CT00189	Contrato de robo
190	CT00190	Contrato de salud
191	CT00191	Contrato de viaje
192	CT00192	Contrato de credito y caucion
193	CT00193	Contrato de equipos electronicos
194	CT00194	Contrato de viaje
195	CT00195	Contrato de equipos electronicos
196	CT00196	Contrato de accidentes personales
197	CT00197	Contrato de vida
198	CT00198	Contrato de transporte de carga
199	CT00199	Contrato de mascotas
200	CT00200	Contrato de fianzas
201	CT00201	Contrato de mascotas
202	CT00202	Contrato de hogar
203	CT00203	Contrato de incendios
204	CT00204	Contrato de viaje
205	CT00205	Contrato de fianzas
206	CT00206	Contrato de automovil
207	CT00207	Contrato de responsabilidad civil
208	CT00208	Contrato de transporte de carga
209	CT00209	Contrato de robo
210	CT00210	Contrato de responsabilidad civil
211	CT00211	Contrato de accidentes personales
212	CT00212	Contrato de hogar
213	CT00213	Contrato de fianzas
214	CT00214	Contrato de responsabilidad civil
215	CT00215	Contrato de incendios
216	CT00216	Contrato de fianzas
217	CT00217	Contrato de robo
218	CT00218	Contrato de hogar
219	CT00219	Contrato de credito y caucion
220	CT00220	Contrato de incendios
221	CT00221	Contrato de salud
222	CT00222	Contrato de robo
223	CT00223	Contrato de accidentes personales
224	CT00224	Contrato de accidentes personales
225	CT00225	Contrato de viaje
226	CT00226	Contrato de fianzas
227	CT00227	Contrato de incendios
228	CT00228	Contrato de credito y caucion
229	CT00229	Contrato de salud
230	CT00230	Contrato de salud
231	CT00231	Contrato de transporte de carga
232	CT00232	Contrato de viaje
233	CT00233	Contrato de viaje
234	CT00234	Contrato de credito y caucion
235	CT00235	Contrato de viaje
236	CT00236	Contrato de vida
237	CT00237	Contrato de salud
238	CT00238	Contrato de equipos electronicos
239	CT00239	Contrato de hogar
240	CT00240	Contrato de robo
241	CT00241	Contrato de responsabilidad civil
242	CT00242	Contrato de equipos electronicos
243	CT00243	Contrato de viaje
244	CT00244	Contrato de fianzas
245	CT00245	Contrato de asistencia educativa
246	CT00246	Contrato de credito y caucion
247	CT00247	Contrato de viaje
248	CT00248	Contrato de responsabilidad civil
249	CT00249	Contrato de fianzas
250	CT00250	Contrato de viaje
251	CT00251	Contrato de robo
252	CT00252	Contrato de equipos electronicos
253	CT00253	Contrato de mascotas
254	CT00254	Contrato de fianzas
255	CT00255	Contrato de asistencia educativa
256	CT00256	Contrato de salud
257	CT00257	Contrato de equipos electronicos
258	CT00258	Contrato de mascotas
259	CT00259	Contrato de salud
260	CT00260	Contrato de vida
261	CT00261	Contrato de viaje
262	CT00262	Contrato de salud
263	CT00263	Contrato de asistencia educativa
264	CT00264	Contrato de salud
265	CT00265	Contrato de responsabilidad civil
266	CT00266	Contrato de robo
267	CT00267	Contrato de accidentes personales
268	CT00268	Contrato de credito y caucion
269	CT00269	Contrato de salud
270	CT00270	Contrato de hogar
271	CT00271	Contrato de incendios
272	CT00272	Contrato de accidentes personales
273	CT00273	Contrato de equipos electronicos
274	CT00274	Contrato de robo
275	CT00275	Contrato de credito y caucion
276	CT00276	Contrato de responsabilidad civil
277	CT00277	Contrato de vida
278	CT00278	Contrato de credito y caucion
279	CT00279	Contrato de asistencia educativa
280	CT00280	Contrato de robo
281	CT00281	Contrato de transporte de carga
282	CT00282	Contrato de credito y caucion
283	CT00283	Contrato de asistencia educativa
284	CT00284	Contrato de automovil
285	CT00285	Contrato de viaje
286	CT00286	Contrato de accidentes personales
287	CT00287	Contrato de salud
288	CT00288	Contrato de asistencia educativa
289	CT00289	Contrato de incendios
290	CT00290	Contrato de credito y caucion
291	CT00291	Contrato de hogar
292	CT00292	Contrato de incendios
293	CT00293	Contrato de hogar
294	CT00294	Contrato de asistencia educativa
295	CT00295	Contrato de responsabilidad civil
296	CT00296	Contrato de vida
297	CT00297	Contrato de transporte de carga
298	CT00298	Contrato de mascotas
299	CT00299	Contrato de equipos electronicos
300	CT00300	Contrato de robo
301	CT00301	Contrato de vida
302	CT00302	Contrato de asistencia educativa
303	CT00303	Contrato de vida
304	CT00304	Contrato de vida
305	CT00305	Contrato de fianzas
306	CT00306	Contrato de salud
307	CT00307	Contrato de asistencia educativa
308	CT00308	Contrato de vida
309	CT00309	Contrato de viaje
310	CT00310	Contrato de fianzas
311	CT00311	Contrato de robo
312	CT00312	Contrato de credito y caucion
313	CT00313	Contrato de vida
314	CT00314	Contrato de asistencia educativa
315	CT00315	Contrato de incendios
316	CT00316	Contrato de accidentes personales
317	CT00317	Contrato de hogar
318	CT00318	Contrato de credito y caucion
319	CT00319	Contrato de responsabilidad civil
320	CT00320	Contrato de mascotas
321	CT00321	Contrato de equipos electronicos
322	CT00322	Contrato de accidentes personales
323	CT00323	Contrato de asistencia educativa
324	CT00324	Contrato de incendios
325	CT00325	Contrato de fianzas
326	CT00326	Contrato de fianzas
327	CT00327	Contrato de hogar
328	CT00328	Contrato de robo
329	CT00329	Contrato de hogar
330	CT00330	Contrato de salud
331	CT00331	Contrato de automovil
332	CT00332	Contrato de asistencia educativa
333	CT00333	Contrato de credito y caucion
334	CT00334	Contrato de accidentes personales
335	CT00335	Contrato de salud
336	CT00336	Contrato de automovil
337	CT00337	Contrato de robo
338	CT00338	Contrato de incendios
339	CT00339	Contrato de robo
340	CT00340	Contrato de automovil
341	CT00341	Contrato de responsabilidad civil
342	CT00342	Contrato de asistencia educativa
343	CT00343	Contrato de mascotas
344	CT00344	Contrato de fianzas
345	CT00345	Contrato de hogar
346	CT00346	Contrato de accidentes personales
347	CT00347	Contrato de asistencia educativa
348	CT00348	Contrato de accidentes personales
349	CT00349	Contrato de automovil
350	CT00350	Contrato de automovil
351	CT00351	Contrato de hogar
352	CT00352	Contrato de responsabilidad civil
353	CT00353	Contrato de fianzas
354	CT00354	Contrato de hogar
355	CT00355	Contrato de fianzas
356	CT00356	Contrato de equipos electronicos
357	CT00357	Contrato de transporte de carga
358	CT00358	Contrato de equipos electronicos
359	CT00359	Contrato de asistencia educativa
360	CT00360	Contrato de accidentes personales
361	CT00361	Contrato de credito y caucion
362	CT00362	Contrato de vida
363	CT00363	Contrato de viaje
364	CT00364	Contrato de asistencia educativa
365	CT00365	Contrato de automovil
366	CT00366	Contrato de accidentes personales
367	CT00367	Contrato de accidentes personales
368	CT00368	Contrato de incendios
369	CT00369	Contrato de incendios
370	CT00370	Contrato de salud
371	CT00371	Contrato de asistencia educativa
372	CT00372	Contrato de transporte de carga
373	CT00373	Contrato de mascotas
374	CT00374	Contrato de salud
375	CT00375	Contrato de accidentes personales
376	CT00376	Contrato de mascotas
377	CT00377	Contrato de accidentes personales
378	CT00378	Contrato de credito y caucion
379	CT00379	Contrato de equipos electronicos
380	CT00380	Contrato de credito y caucion
381	CT00381	Contrato de automovil
382	CT00382	Contrato de credito y caucion
383	CT00383	Contrato de incendios
384	CT00384	Contrato de viaje
385	CT00385	Contrato de automovil
386	CT00386	Contrato de salud
387	CT00387	Contrato de vida
388	CT00388	Contrato de vida
389	CT00389	Contrato de asistencia educativa
390	CT00390	Contrato de fianzas
391	CT00391	Contrato de vida
392	CT00392	Contrato de transporte de carga
393	CT00393	Contrato de asistencia educativa
394	CT00394	Contrato de incendios
395	CT00395	Contrato de credito y caucion
396	CT00396	Contrato de hogar
397	CT00397	Contrato de accidentes personales
398	CT00398	Contrato de accidentes personales
399	CT00399	Contrato de robo
400	CT00400	Contrato de transporte de carga
401	CT00401	Contrato de credito y caucion
402	CT00402	Contrato de fianzas
403	CT00403	Contrato de automovil
404	CT00404	Contrato de responsabilidad civil
405	CT00405	Contrato de automovil
406	CT00406	Contrato de accidentes personales
407	CT00407	Contrato de salud
408	CT00408	Contrato de vida
409	CT00409	Contrato de hogar
410	CT00410	Contrato de robo
411	CT00411	Contrato de credito y caucion
412	CT00412	Contrato de accidentes personales
413	CT00413	Contrato de viaje
414	CT00414	Contrato de hogar
415	CT00415	Contrato de incendios
416	CT00416	Contrato de incendios
417	CT00417	Contrato de salud
418	CT00418	Contrato de asistencia educativa
419	CT00419	Contrato de hogar
420	CT00420	Contrato de asistencia educativa
421	CT00421	Contrato de accidentes personales
422	CT00422	Contrato de automovil
423	CT00423	Contrato de transporte de carga
424	CT00424	Contrato de credito y caucion
425	CT00425	Contrato de asistencia educativa
426	CT00426	Contrato de vida
427	CT00427	Contrato de accidentes personales
428	CT00428	Contrato de hogar
429	CT00429	Contrato de responsabilidad civil
430	CT00430	Contrato de fianzas
431	CT00431	Contrato de hogar
432	CT00432	Contrato de hogar
433	CT00433	Contrato de salud
434	CT00434	Contrato de salud
435	CT00435	Contrato de salud
436	CT00436	Contrato de equipos electronicos
437	CT00437	Contrato de mascotas
438	CT00438	Contrato de automovil
439	CT00439	Contrato de hogar
440	CT00440	Contrato de hogar
441	CT00441	Contrato de mascotas
442	CT00442	Contrato de equipos electronicos
443	CT00443	Contrato de accidentes personales
444	CT00444	Contrato de fianzas
445	CT00445	Contrato de responsabilidad civil
446	CT00446	Contrato de credito y caucion
447	CT00447	Contrato de salud
448	CT00448	Contrato de asistencia educativa
449	CT00449	Contrato de transporte de carga
450	CT00450	Contrato de robo
451	CT00451	Contrato de salud
452	CT00452	Contrato de asistencia educativa
453	CT00453	Contrato de fianzas
454	CT00454	Contrato de fianzas
455	CT00455	Contrato de fianzas
456	CT00456	Contrato de vida
457	CT00457	Contrato de asistencia educativa
458	CT00458	Contrato de equipos electronicos
459	CT00459	Contrato de automovil
460	CT00460	Contrato de transporte de carga
461	CT00461	Contrato de transporte de carga
462	CT00462	Contrato de salud
463	CT00463	Contrato de responsabilidad civil
464	CT00464	Contrato de salud
465	CT00465	Contrato de responsabilidad civil
466	CT00466	Contrato de accidentes personales
467	CT00467	Contrato de viaje
468	CT00468	Contrato de mascotas
469	CT00469	Contrato de robo
470	CT00470	Contrato de automovil
471	CT00471	Contrato de mascotas
472	CT00472	Contrato de transporte de carga
473	CT00473	Contrato de vida
474	CT00474	Contrato de salud
475	CT00475	Contrato de equipos electronicos
476	CT00476	Contrato de incendios
477	CT00477	Contrato de vida
478	CT00478	Contrato de automovil
479	CT00479	Contrato de robo
480	CT00480	Contrato de vida
481	CT00481	Contrato de salud
482	CT00482	Contrato de automovil
483	CT00483	Contrato de robo
484	CT00484	Contrato de viaje
485	CT00485	Contrato de accidentes personales
486	CT00486	Contrato de hogar
487	CT00487	Contrato de credito y caucion
488	CT00488	Contrato de equipos electronicos
489	CT00489	Contrato de vida
490	CT00490	Contrato de transporte de carga
491	CT00491	Contrato de credito y caucion
492	CT00492	Contrato de credito y caucion
493	CT00493	Contrato de fianzas
494	CT00494	Contrato de robo
495	CT00495	Contrato de equipos electronicos
496	CT00496	Contrato de credito y caucion
497	CT00497	Contrato de fianzas
498	CT00498	Contrato de vida
499	CT00499	Contrato de vida
500	CT00500	Contrato de transporte de carga
501	CT00501	Contrato de hogar
502	CT00502	Contrato de mascotas
503	CT00503	Contrato de credito y caucion
504	CT00504	Contrato de vida
505	CT00505	Contrato de automovil
506	CT00506	Contrato de salud
507	CT00507	Contrato de accidentes personales
508	CT00508	Contrato de credito y caucion
509	CT00509	Contrato de vida
510	CT00510	Contrato de salud
511	CT00511	Contrato de vida
512	CT00512	Contrato de automovil
513	CT00513	Contrato de transporte de carga
514	CT00514	Contrato de accidentes personales
515	CT00515	Contrato de automovil
516	CT00516	Contrato de incendios
517	CT00517	Contrato de automovil
518	CT00518	Contrato de accidentes personales
519	CT00519	Contrato de transporte de carga
520	CT00520	Contrato de mascotas
521	CT00521	Contrato de mascotas
522	CT00522	Contrato de fianzas
523	CT00523	Contrato de incendios
524	CT00524	Contrato de robo
525	CT00525	Contrato de credito y caucion
526	CT00526	Contrato de asistencia educativa
527	CT00527	Contrato de mascotas
528	CT00528	Contrato de vida
529	CT00529	Contrato de asistencia educativa
530	CT00530	Contrato de hogar
531	CT00531	Contrato de salud
532	CT00532	Contrato de credito y caucion
533	CT00533	Contrato de asistencia educativa
534	CT00534	Contrato de equipos electronicos
535	CT00535	Contrato de viaje
536	CT00536	Contrato de mascotas
537	CT00537	Contrato de credito y caucion
538	CT00538	Contrato de responsabilidad civil
539	CT00539	Contrato de vida
540	CT00540	Contrato de responsabilidad civil
541	CT00541	Contrato de accidentes personales
542	CT00542	Contrato de fianzas
543	CT00543	Contrato de viaje
544	CT00544	Contrato de credito y caucion
545	CT00545	Contrato de mascotas
546	CT00546	Contrato de incendios
547	CT00547	Contrato de salud
548	CT00548	Contrato de asistencia educativa
549	CT00549	Contrato de credito y caucion
550	CT00550	Contrato de salud
551	CT00551	Contrato de mascotas
552	CT00552	Contrato de automovil
553	CT00553	Contrato de automovil
554	CT00554	Contrato de automovil
555	CT00555	Contrato de automovil
556	CT00556	Contrato de accidentes personales
557	CT00557	Contrato de fianzas
558	CT00558	Contrato de robo
559	CT00559	Contrato de robo
560	CT00560	Contrato de robo
561	CT00561	Contrato de hogar
562	CT00562	Contrato de credito y caucion
563	CT00563	Contrato de robo
564	CT00564	Contrato de transporte de carga
565	CT00565	Contrato de asistencia educativa
566	CT00566	Contrato de credito y caucion
567	CT00567	Contrato de transporte de carga
568	CT00568	Contrato de asistencia educativa
569	CT00569	Contrato de equipos electronicos
570	CT00570	Contrato de credito y caucion
571	CT00571	Contrato de transporte de carga
572	CT00572	Contrato de vida
573	CT00573	Contrato de incendios
574	CT00574	Contrato de fianzas
575	CT00575	Contrato de credito y caucion
576	CT00576	Contrato de responsabilidad civil
577	CT00577	Contrato de transporte de carga
578	CT00578	Contrato de responsabilidad civil
579	CT00579	Contrato de credito y caucion
580	CT00580	Contrato de viaje
581	CT00581	Contrato de vida
582	CT00582	Contrato de mascotas
583	CT00583	Contrato de equipos electronicos
584	CT00584	Contrato de viaje
585	CT00585	Contrato de fianzas
586	CT00586	Contrato de automovil
587	CT00587	Contrato de equipos electronicos
588	CT00588	Contrato de credito y caucion
589	CT00589	Contrato de responsabilidad civil
590	CT00590	Contrato de fianzas
591	CT00591	Contrato de equipos electronicos
592	CT00592	Contrato de mascotas
593	CT00593	Contrato de asistencia educativa
594	CT00594	Contrato de incendios
595	CT00595	Contrato de robo
596	CT00596	Contrato de viaje
597	CT00597	Contrato de viaje
598	CT00598	Contrato de salud
599	CT00599	Contrato de mascotas
600	CT00600	Contrato de automovil
601	CT00601	Contrato de vida
602	CT00602	Contrato de transporte de carga
603	CT00603	Contrato de vida
604	CT00604	Contrato de credito y caucion
605	CT00605	Contrato de equipos electronicos
606	CT00606	Contrato de responsabilidad civil
607	CT00607	Contrato de incendios
608	CT00608	Contrato de asistencia educativa
609	CT00609	Contrato de automovil
610	CT00610	Contrato de automovil
611	CT00611	Contrato de credito y caucion
612	CT00612	Contrato de robo
613	CT00613	Contrato de automovil
614	CT00614	Contrato de equipos electronicos
615	CT00615	Contrato de mascotas
616	CT00616	Contrato de hogar
617	CT00617	Contrato de vida
618	CT00618	Contrato de vida
619	CT00619	Contrato de transporte de carga
620	CT00620	Contrato de automovil
621	CT00621	Contrato de transporte de carga
622	CT00622	Contrato de automovil
623	CT00623	Contrato de transporte de carga
624	CT00624	Contrato de responsabilidad civil
625	CT00625	Contrato de asistencia educativa
626	CT00626	Contrato de fianzas
627	CT00627	Contrato de salud
628	CT00628	Contrato de fianzas
629	CT00629	Contrato de automovil
630	CT00630	Contrato de incendios
631	CT00631	Contrato de equipos electronicos
632	CT00632	Contrato de fianzas
633	CT00633	Contrato de asistencia educativa
634	CT00634	Contrato de viaje
635	CT00635	Contrato de automovil
636	CT00636	Contrato de credito y caucion
637	CT00637	Contrato de equipos electronicos
638	CT00638	Contrato de robo
639	CT00639	Contrato de viaje
640	CT00640	Contrato de fianzas
641	CT00641	Contrato de asistencia educativa
642	CT00642	Contrato de vida
643	CT00643	Contrato de robo
644	CT00644	Contrato de equipos electronicos
645	CT00645	Contrato de robo
646	CT00646	Contrato de vida
647	CT00647	Contrato de responsabilidad civil
648	CT00648	Contrato de responsabilidad civil
649	CT00649	Contrato de transporte de carga
650	CT00650	Contrato de credito y caucion
651	CT00651	Contrato de transporte de carga
652	CT00652	Contrato de equipos electronicos
653	CT00653	Contrato de responsabilidad civil
654	CT00654	Contrato de transporte de carga
655	CT00655	Contrato de fianzas
656	CT00656	Contrato de equipos electronicos
657	CT00657	Contrato de viaje
658	CT00658	Contrato de salud
659	CT00659	Contrato de transporte de carga
660	CT00660	Contrato de equipos electronicos
661	CT00661	Contrato de mascotas
662	CT00662	Contrato de credito y caucion
663	CT00663	Contrato de mascotas
664	CT00664	Contrato de hogar
665	CT00665	Contrato de viaje
666	CT00666	Contrato de accidentes personales
667	CT00667	Contrato de salud
668	CT00668	Contrato de incendios
669	CT00669	Contrato de salud
670	CT00670	Contrato de automovil
671	CT00671	Contrato de credito y caucion
672	CT00672	Contrato de hogar
673	CT00673	Contrato de equipos electronicos
674	CT00674	Contrato de incendios
675	CT00675	Contrato de credito y caucion
676	CT00676	Contrato de equipos electronicos
677	CT00677	Contrato de responsabilidad civil
678	CT00678	Contrato de accidentes personales
679	CT00679	Contrato de hogar
680	CT00680	Contrato de mascotas
681	CT00681	Contrato de asistencia educativa
682	CT00682	Contrato de viaje
683	CT00683	Contrato de viaje
684	CT00684	Contrato de automovil
685	CT00685	Contrato de mascotas
686	CT00686	Contrato de incendios
687	CT00687	Contrato de hogar
688	CT00688	Contrato de automovil
689	CT00689	Contrato de vida
690	CT00690	Contrato de salud
691	CT00691	Contrato de mascotas
692	CT00692	Contrato de transporte de carga
693	CT00693	Contrato de hogar
694	CT00694	Contrato de fianzas
695	CT00695	Contrato de equipos electronicos
696	CT00696	Contrato de accidentes personales
697	CT00697	Contrato de incendios
698	CT00698	Contrato de equipos electronicos
699	CT00699	Contrato de hogar
700	CT00700	Contrato de asistencia educativa
701	CT00701	Contrato de robo
702	CT00702	Contrato de equipos electronicos
703	CT00703	Contrato de transporte de carga
704	CT00704	Contrato de credito y caucion
705	CT00705	Contrato de hogar
706	CT00706	Contrato de incendios
707	CT00707	Contrato de transporte de carga
708	CT00708	Contrato de salud
709	CT00709	Contrato de vida
710	CT00710	Contrato de hogar
711	CT00711	Contrato de automovil
712	CT00712	Contrato de equipos electronicos
713	CT00713	Contrato de viaje
714	CT00714	Contrato de asistencia educativa
715	CT00715	Contrato de fianzas
716	CT00716	Contrato de robo
717	CT00717	Contrato de automovil
718	CT00718	Contrato de vida
719	CT00719	Contrato de robo
720	CT00720	Contrato de robo
721	CT00721	Contrato de viaje
722	CT00722	Contrato de incendios
723	CT00723	Contrato de fianzas
724	CT00724	Contrato de credito y caucion
725	CT00725	Contrato de vida
726	CT00726	Contrato de credito y caucion
727	CT00727	Contrato de viaje
728	CT00728	Contrato de robo
729	CT00729	Contrato de robo
730	CT00730	Contrato de viaje
731	CT00731	Contrato de automovil
732	CT00732	Contrato de transporte de carga
733	CT00733	Contrato de robo
734	CT00734	Contrato de viaje
735	CT00735	Contrato de fianzas
736	CT00736	Contrato de responsabilidad civil
737	CT00737	Contrato de viaje
738	CT00738	Contrato de automovil
739	CT00739	Contrato de transporte de carga
740	CT00740	Contrato de vida
741	CT00741	Contrato de responsabilidad civil
742	CT00742	Contrato de equipos electronicos
743	CT00743	Contrato de equipos electronicos
744	CT00744	Contrato de salud
745	CT00745	Contrato de responsabilidad civil
746	CT00746	Contrato de robo
747	CT00747	Contrato de credito y caucion
748	CT00748	Contrato de hogar
749	CT00749	Contrato de asistencia educativa
750	CT00750	Contrato de asistencia educativa
751	CT00751	Contrato de transporte de carga
752	CT00752	Contrato de fianzas
753	CT00753	Contrato de incendios
754	CT00754	Contrato de viaje
755	CT00755	Contrato de mascotas
756	CT00756	Contrato de incendios
757	CT00757	Contrato de equipos electronicos
758	CT00758	Contrato de mascotas
759	CT00759	Contrato de hogar
760	CT00760	Contrato de vida
761	CT00761	Contrato de accidentes personales
762	CT00762	Contrato de responsabilidad civil
763	CT00763	Contrato de salud
764	CT00764	Contrato de salud
765	CT00765	Contrato de accidentes personales
766	CT00766	Contrato de asistencia educativa
767	CT00767	Contrato de equipos electronicos
768	CT00768	Contrato de asistencia educativa
769	CT00769	Contrato de transporte de carga
770	CT00770	Contrato de viaje
771	CT00771	Contrato de hogar
772	CT00772	Contrato de salud
773	CT00773	Contrato de mascotas
774	CT00774	Contrato de vida
775	CT00775	Contrato de viaje
776	CT00776	Contrato de robo
777	CT00777	Contrato de automovil
778	CT00778	Contrato de hogar
779	CT00779	Contrato de accidentes personales
780	CT00780	Contrato de accidentes personales
781	CT00781	Contrato de robo
782	CT00782	Contrato de salud
783	CT00783	Contrato de asistencia educativa
784	CT00784	Contrato de automovil
785	CT00785	Contrato de fianzas
786	CT00786	Contrato de salud
787	CT00787	Contrato de mascotas
788	CT00788	Contrato de asistencia educativa
789	CT00789	Contrato de vida
790	CT00790	Contrato de vida
791	CT00791	Contrato de mascotas
792	CT00792	Contrato de robo
793	CT00793	Contrato de incendios
794	CT00794	Contrato de automovil
795	CT00795	Contrato de robo
796	CT00796	Contrato de transporte de carga
797	CT00797	Contrato de fianzas
798	CT00798	Contrato de viaje
799	CT00799	Contrato de automovil
800	CT00800	Contrato de viaje
801	CT00801	Contrato de accidentes personales
802	CT00802	Contrato de responsabilidad civil
803	CT00803	Contrato de incendios
804	CT00804	Contrato de incendios
805	CT00805	Contrato de viaje
806	CT00806	Contrato de accidentes personales
807	CT00807	Contrato de robo
808	CT00808	Contrato de viaje
809	CT00809	Contrato de responsabilidad civil
810	CT00810	Contrato de hogar
811	CT00811	Contrato de transporte de carga
812	CT00812	Contrato de responsabilidad civil
813	CT00813	Contrato de accidentes personales
814	CT00814	Contrato de fianzas
815	CT00815	Contrato de robo
816	CT00816	Contrato de transporte de carga
817	CT00817	Contrato de credito y caucion
818	CT00818	Contrato de mascotas
819	CT00819	Contrato de vida
820	CT00820	Contrato de hogar
821	CT00821	Contrato de equipos electronicos
822	CT00822	Contrato de responsabilidad civil
823	CT00823	Contrato de mascotas
824	CT00824	Contrato de hogar
825	CT00825	Contrato de transporte de carga
826	CT00826	Contrato de transporte de carga
827	CT00827	Contrato de equipos electronicos
828	CT00828	Contrato de vida
829	CT00829	Contrato de responsabilidad civil
830	CT00830	Contrato de incendios
831	CT00831	Contrato de vida
832	CT00832	Contrato de viaje
833	CT00833	Contrato de salud
834	CT00834	Contrato de asistencia educativa
835	CT00835	Contrato de accidentes personales
836	CT00836	Contrato de viaje
837	CT00837	Contrato de asistencia educativa
838	CT00838	Contrato de viaje
839	CT00839	Contrato de viaje
840	CT00840	Contrato de asistencia educativa
841	CT00841	Contrato de vida
842	CT00842	Contrato de responsabilidad civil
843	CT00843	Contrato de viaje
844	CT00844	Contrato de credito y caucion
845	CT00845	Contrato de responsabilidad civil
846	CT00846	Contrato de automovil
847	CT00847	Contrato de fianzas
848	CT00848	Contrato de fianzas
849	CT00849	Contrato de incendios
850	CT00850	Contrato de equipos electronicos
851	CT00851	Contrato de credito y caucion
852	CT00852	Contrato de responsabilidad civil
853	CT00853	Contrato de hogar
854	CT00854	Contrato de equipos electronicos
855	CT00855	Contrato de credito y caucion
856	CT00856	Contrato de robo
857	CT00857	Contrato de automovil
858	CT00858	Contrato de automovil
859	CT00859	Contrato de salud
860	CT00860	Contrato de viaje
861	CT00861	Contrato de salud
862	CT00862	Contrato de transporte de carga
863	CT00863	Contrato de credito y caucion
864	CT00864	Contrato de robo
865	CT00865	Contrato de equipos electronicos
866	CT00866	Contrato de vida
867	CT00867	Contrato de robo
868	CT00868	Contrato de fianzas
869	CT00869	Contrato de asistencia educativa
870	CT00870	Contrato de equipos electronicos
871	CT00871	Contrato de robo
872	CT00872	Contrato de transporte de carga
873	CT00873	Contrato de mascotas
874	CT00874	Contrato de asistencia educativa
875	CT00875	Contrato de salud
876	CT00876	Contrato de transporte de carga
877	CT00877	Contrato de vida
878	CT00878	Contrato de fianzas
879	CT00879	Contrato de responsabilidad civil
880	CT00880	Contrato de robo
881	CT00881	Contrato de credito y caucion
882	CT00882	Contrato de accidentes personales
883	CT00883	Contrato de transporte de carga
884	CT00884	Contrato de mascotas
885	CT00885	Contrato de incendios
886	CT00886	Contrato de salud
887	CT00887	Contrato de equipos electronicos
888	CT00888	Contrato de accidentes personales
889	CT00889	Contrato de transporte de carga
890	CT00890	Contrato de accidentes personales
891	CT00891	Contrato de viaje
892	CT00892	Contrato de automovil
893	CT00893	Contrato de credito y caucion
894	CT00894	Contrato de incendios
895	CT00895	Contrato de transporte de carga
896	CT00896	Contrato de asistencia educativa
897	CT00897	Contrato de accidentes personales
898	CT00898	Contrato de automovil
899	CT00899	Contrato de credito y caucion
900	CT00900	Contrato de equipos electronicos
901	CT00901	Contrato de viaje
902	CT00902	Contrato de transporte de carga
903	CT00903	Contrato de automovil
904	CT00904	Contrato de salud
905	CT00905	Contrato de vida
906	CT00906	Contrato de credito y caucion
907	CT00907	Contrato de credito y caucion
908	CT00908	Contrato de credito y caucion
909	CT00909	Contrato de viaje
910	CT00910	Contrato de asistencia educativa
911	CT00911	Contrato de incendios
912	CT00912	Contrato de transporte de carga
913	CT00913	Contrato de transporte de carga
914	CT00914	Contrato de transporte de carga
915	CT00915	Contrato de robo
916	CT00916	Contrato de viaje
917	CT00917	Contrato de viaje
918	CT00918	Contrato de automovil
919	CT00919	Contrato de salud
920	CT00920	Contrato de fianzas
921	CT00921	Contrato de asistencia educativa
922	CT00922	Contrato de robo
923	CT00923	Contrato de hogar
924	CT00924	Contrato de incendios
925	CT00925	Contrato de responsabilidad civil
926	CT00926	Contrato de fianzas
927	CT00927	Contrato de credito y caucion
928	CT00928	Contrato de credito y caucion
929	CT00929	Contrato de asistencia educativa
930	CT00930	Contrato de vida
931	CT00931	Contrato de accidentes personales
932	CT00932	Contrato de mascotas
933	CT00933	Contrato de automovil
934	CT00934	Contrato de robo
935	CT00935	Contrato de credito y caucion
936	CT00936	Contrato de viaje
937	CT00937	Contrato de viaje
938	CT00938	Contrato de responsabilidad civil
939	CT00939	Contrato de responsabilidad civil
940	CT00940	Contrato de transporte de carga
941	CT00941	Contrato de fianzas
942	CT00942	Contrato de transporte de carga
943	CT00943	Contrato de vida
944	CT00944	Contrato de transporte de carga
945	CT00945	Contrato de hogar
946	CT00946	Contrato de credito y caucion
947	CT00947	Contrato de credito y caucion
948	CT00948	Contrato de accidentes personales
949	CT00949	Contrato de credito y caucion
950	CT00950	Contrato de hogar
951	CT00951	Contrato de robo
952	CT00952	Contrato de hogar
953	CT00953	Contrato de equipos electronicos
954	CT00954	Contrato de viaje
955	CT00955	Contrato de accidentes personales
956	CT00956	Contrato de incendios
957	CT00957	Contrato de mascotas
958	CT00958	Contrato de asistencia educativa
959	CT00959	Contrato de incendios
960	CT00960	Contrato de credito y caucion
961	CT00961	Contrato de hogar
962	CT00962	Contrato de viaje
963	CT00963	Contrato de salud
964	CT00964	Contrato de credito y caucion
965	CT00965	Contrato de viaje
966	CT00966	Contrato de asistencia educativa
967	CT00967	Contrato de mascotas
968	CT00968	Contrato de robo
969	CT00969	Contrato de asistencia educativa
970	CT00970	Contrato de accidentes personales
971	CT00971	Contrato de viaje
972	CT00972	Contrato de vida
973	CT00973	Contrato de equipos electronicos
974	CT00974	Contrato de vida
975	CT00975	Contrato de credito y caucion
976	CT00976	Contrato de credito y caucion
977	CT00977	Contrato de accidentes personales
978	CT00978	Contrato de transporte de carga
979	CT00979	Contrato de hogar
980	CT00980	Contrato de credito y caucion
981	CT00981	Contrato de vida
982	CT00982	Contrato de incendios
983	CT00983	Contrato de automovil
984	CT00984	Contrato de robo
985	CT00985	Contrato de credito y caucion
986	CT00986	Contrato de incendios
987	CT00987	Contrato de asistencia educativa
988	CT00988	Contrato de credito y caucion
989	CT00989	Contrato de automovil
990	CT00990	Contrato de credito y caucion
991	CT00991	Contrato de equipos electronicos
992	CT00992	Contrato de asistencia educativa
993	CT00993	Contrato de viaje
994	CT00994	Contrato de robo
995	CT00995	Contrato de fianzas
996	CT00996	Contrato de incendios
997	CT00997	Contrato de mascotas
998	CT00998	Contrato de fianzas
999	CT00999	Contrato de equipos electronicos
1000	CT01000	Contrato de incendios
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
34	1	1	20230424	1	0
106	4	4	20240830	1	1
76	1	1	20260419	1	0
10	11	3	20250130	1	1
45	2	4	20231024	1	1
93	3	4	20260530	1	1
73	3	5	20240920	1	1
21	13	4	20240518	1	1
66	14	4	20251109	1	1
93	10	2	20250806	1	0
100	5	2	20231125	1	0
32	3	3	20250308	1	1
82	8	3	20230308	1	1
109	14	2	20250502	1	0
107	10	2	20250828	1	0
96	8	5	20250620	1	1
54	4	2	20240622	1	0
120	9	2	20251110	1	0
7	4	3	20240624	1	1
108	3	2	20250329	1	0
62	2	3	20250212	1	1
15	12	5	20260217	1	1
103	13	3	20230129	1	1
107	1	4	20231126	1	1
19	10	2	20240617	1	0
99	10	2	20260312	1	0
87	3	4	20250105	1	1
91	5	3	20240417	1	1
47	10	5	20250914	1	1
59	13	5	20241128	1	1
85	8	4	20230210	1	1
22	10	4	20241110	1	1
108	12	5	20251102	1	1
29	11	4	20241030	1	1
29	3	3	20240330	1	1
55	13	4	20230127	1	1
62	8	5	20250925	1	1
103	7	3	20230228	1	1
102	12	4	20240413	1	1
1	5	2	20250606	1	0
7	11	5	20250803	1	1
69	1	5	20240320	1	1
27	2	4	20250406	1	1
120	5	5	20240115	1	1
21	6	2	20250915	1	0
6	10	5	20240930	1	1
7	9	4	20230604	1	1
24	6	5	20230621	1	1
11	6	4	20230915	1	1
13	15	4	20250609	1	1
65	6	4	20230223	1	1
9	14	4	20240516	1	1
31	1	5	20241015	1	1
10	9	3	20240930	1	1
85	12	2	20250703	1	0
70	13	4	20241216	1	1
18	5	2	20240712	1	0
59	4	3	20241016	1	1
19	15	4	20231110	1	1
106	10	5	20240518	1	1
90	3	4	20250708	1	1
15	1	5	20251010	1	1
91	7	4	20250605	1	1
43	2	3	20250504	1	1
85	11	3	20260214	1	1
34	10	2	20240520	1	0
6	6	1	20230610	1	0
44	8	5	20251022	1	1
64	1	4	20231014	1	1
30	15	4	20250327	1	1
87	14	2	20230628	1	0
17	13	4	20240514	1	1
22	11	4	20241016	1	1
13	4	5	20241208	1	1
46	2	4	20250302	1	1
90	4	5	20230512	1	1
113	14	4	20250316	1	1
11	9	4	20250331	1	1
86	15	5	20230826	1	1
53	13	3	20240207	1	1
75	8	5	20240622	1	1
92	3	4	20240819	1	1
109	10	3	20250210	1	1
89	9	3	20230714	1	1
49	7	5	20240516	1	1
61	6	5	20250322	1	1
60	11	4	20230925	1	1
120	11	2	20240602	1	0
27	3	4	20230724	1	1
23	12	2	20241007	1	0
40	14	1	20241123	1	0
21	14	5	20240514	1	1
48	4	4	20250416	1	1
45	9	3	20250122	1	1
4	10	3	20231011	1	1
109	12	4	20240331	1	1
29	7	3	20240731	1	1
105	4	3	20240611	1	1
55	10	4	20260414	1	1
25	5	1	20240513	1	0
52	13	3	20230311	1	1
88	4	4	20241223	1	1
119	5	3	20240601	1	1
7	2	4	20240211	1	1
23	7	4	20260121	1	1
31	9	2	20230917	1	0
7	5	5	20240802	1	1
77	2	3	20251118	1	1
32	12	3	20231114	1	1
107	6	2	20241103	1	0
56	9	4	20250815	1	1
49	3	4	20250115	1	1
24	11	4	20250714	1	1
71	4	5	20260312	1	1
31	7	3	20231228	1	1
44	6	4	20240529	1	1
83	10	3	20230228	1	1
46	11	5	20250526	1	1
57	14	3	20230626	1	1
119	15	3	20240328	1	1
99	2	4	20250312	1	1
16	11	4	20251019	1	1
96	2	5	20240607	1	1
75	3	4	20230515	1	1
67	2	5	20240107	1	1
26	2	4	20250107	1	1
25	10	5	20230111	1	1
78	7	4	20231012	1	1
4	8	5	20250121	1	1
87	2	3	20251006	1	1
87	4	3	20240209	1	1
55	8	5	20260114	1	1
59	3	4	20250630	1	1
9	7	5	20230222	1	1
91	6	2	20251202	1	0
53	1	1	20250421	1	0
65	9	3	20231021	1	1
60	8	4	20250312	1	1
24	2	4	20230515	1	1
61	15	5	20251002	1	1
72	4	4	20231009	1	1
82	11	2	20260510	1	0
3	3	4	20230720	1	1
52	15	3	20251007	1	1
51	3	5	20230703	1	1
72	3	5	20241130	1	1
87	13	4	20250104	1	1
75	15	4	20230217	1	1
17	3	3	20251227	1	1
76	13	3	20231121	1	1
99	6	5	20250829	1	1
44	15	4	20231005	1	1
86	5	1	20231222	1	0
92	6	3	20230715	1	1
7	14	5	20240427	1	1
47	11	5	20231031	1	1
7	8	4	20241022	1	1
87	5	5	20241223	1	1
43	7	1	20230717	1	0
5	2	5	20260428	1	1
116	15	4	20240623	1	1
63	6	2	20251228	1	0
35	2	4	20231102	1	1
93	7	3	20230913	1	1
74	1	4	20231211	1	1
6	14	4	20240126	1	1
110	8	3	20240216	1	1
106	8	5	20250609	1	1
79	1	5	20240304	1	1
40	1	4	20250831	1	1
1	10	5	20260516	1	1
19	4	3	20250421	1	1
115	11	4	20230525	1	1
43	12	4	20241130	1	1
2	6	4	20250919	1	1
47	9	1	20250414	1	0
41	15	3	20250525	1	1
104	1	1	20231203	1	0
103	5	4	20230901	1	1
104	5	3	20250630	1	1
28	2	5	20230429	1	1
39	15	3	20260601	1	1
32	14	5	20250417	1	1
79	6	1	20230510	1	0
13	5	4	20241104	1	1
91	1	4	20240128	1	1
109	2	2	20260421	1	0
112	15	4	20240417	1	1
33	13	1	20241018	1	0
56	12	3	20260506	1	1
51	1	4	20240918	1	1
100	8	5	20251028	1	1
69	2	3	20240417	1	1
55	7	4	20260619	1	1
102	6	2	20240322	1	0
113	9	3	20230720	1	1
98	5	5	20260506	1	1
23	15	5	20260315	1	1
43	4	4	20230608	1	1
15	3	2	20241023	1	0
3	8	1	20260408	1	0
110	4	3	20231111	1	1
65	10	4	20251208	1	1
55	4	3	20231010	1	1
38	2	3	20250225	1	1
15	2	1	20241230	1	0
66	11	3	20230609	1	1
46	14	5	20251110	1	1
119	1	5	20231206	1	1
8	4	2	20240903	1	0
104	4	5	20260105	1	1
2	14	4	20250115	1	1
71	8	4	20230116	1	1
108	6	5	20260106	1	1
57	12	5	20240605	1	1
105	13	4	20250331	1	1
104	13	4	20230614	1	1
70	3	4	20260412	1	1
55	1	4	20240703	1	1
33	12	4	20260627	1	1
61	10	5	20251104	1	1
118	10	5	20230130	1	1
45	8	2	20260423	1	0
70	7	3	20250306	1	1
63	14	3	20241221	1	1
66	5	4	20230804	1	1
81	1	4	20230303	1	1
90	8	2	20230808	1	0
119	4	4	20260112	1	1
9	6	5	20240331	1	1
2	11	4	20250611	1	1
116	6	4	20260512	1	1
37	13	3	20240109	1	1
113	7	4	20230202	1	1
26	6	1	20241012	1	0
11	3	2	20240106	1	0
55	3	5	20240925	1	1
70	12	4	20231231	1	1
1	4	5	20230510	1	1
78	6	4	20240922	1	1
112	3	4	20240827	1	1
2	1	1	20240124	1	0
61	3	4	20240907	1	1
71	12	4	20250301	1	1
70	5	4	20260310	1	1
106	1	3	20250311	1	1
30	8	4	20250816	1	1
19	12	3	20250129	1	1
42	13	3	20241116	1	1
116	5	4	20250430	1	1
41	7	3	20240725	1	1
7	6	3	20230403	1	1
19	14	4	20250106	1	1
36	3	4	20241221	1	1
18	15	4	20250806	1	1
51	6	2	20251207	1	0
55	11	4	20240512	1	1
54	10	2	20240310	1	0
2	8	3	20250618	1	1
77	13	2	20250823	1	0
23	9	4	20241013	1	1
70	6	5	20250619	1	1
74	14	4	20241104	1	1
44	5	5	20241014	1	1
74	15	4	20250928	1	1
13	6	5	20230727	1	1
16	14	2	20250703	1	0
11	1	3	20251018	1	1
52	7	4	20240819	1	1
94	7	3	20240213	1	1
14	6	2	20251102	1	0
40	12	3	20230923	1	1
89	15	4	20250212	1	1
8	11	1	20230322	1	0
31	6	4	20230327	1	1
106	12	4	20230908	1	1
19	3	5	20260102	1	1
24	5	5	20260218	1	1
82	13	5	20250423	1	1
97	3	5	20230611	1	1
109	13	1	20251031	1	0
7	10	4	20240129	1	1
34	13	3	20230726	1	1
11	11	4	20260611	1	1
47	5	5	20231007	1	1
89	7	3	20251210	1	1
119	9	1	20230217	1	0
115	3	3	20250106	1	1
5	3	3	20250526	1	1
72	15	3	20251220	1	1
7	1	5	20260220	1	1
68	1	2	20260527	1	0
73	6	3	20250624	1	1
11	7	3	20250501	1	1
12	12	3	20240602	1	1
17	12	2	20241230	1	0
17	1	1	20231106	1	0
10	10	3	20250328	1	1
54	15	4	20241004	1	1
10	13	5	20250421	1	1
111	1	4	20230806	1	1
108	5	1	20231119	1	0
99	11	5	20240318	1	1
110	7	5	20230625	1	1
80	9	4	20251101	1	1
97	13	5	20250113	1	1
11	15	1	20230707	1	0
78	11	4	20250522	1	1
30	7	5	20230112	1	1
111	10	5	20240102	1	1
5	12	3	20250110	1	1
59	6	4	20241128	1	1
3	11	3	20240203	1	1
86	9	3	20260304	1	1
75	2	1	20240910	1	0
74	12	4	20251128	1	1
107	11	3	20240226	1	1
88	14	4	20231220	1	1
117	2	4	20250508	1	1
108	11	5	20230129	1	1
52	10	5	20240625	1	1
95	8	5	20250504	1	1
83	1	1	20230630	1	0
39	12	4	20231222	1	1
111	4	3	20250715	1	1
15	8	3	20230424	1	1
45	5	5	20240717	1	1
75	11	5	20251219	1	1
6	15	4	20240701	1	1
70	11	3	20230209	1	1
34	12	4	20240404	1	1
104	6	1	20230719	1	0
62	12	2	20250806	1	0
108	2	1	20251124	1	0
37	7	4	20260101	1	1
96	7	5	20231031	1	1
29	13	2	20250815	1	0
54	6	3	20260305	1	1
98	3	5	20231213	1	1
92	7	4	20260705	1	1
40	10	3	20251104	1	1
85	10	5	20230410	1	1
114	11	3	20231205	1	1
47	12	2	20250430	1	0
51	9	3	20230705	1	1
48	14	4	20230505	1	1
83	11	3	20260505	1	1
41	8	4	20241219	1	1
60	10	3	20230630	1	1
37	11	4	20230518	1	1
32	2	4	20240812	1	1
58	3	3	20241228	1	1
117	1	5	20251015	1	1
70	8	3	20250323	1	1
10	8	5	20260328	1	1
74	7	3	20251231	1	1
113	2	4	20230309	1	1
104	15	4	20241005	1	1
71	3	2	20231029	1	0
9	3	4	20240723	1	1
91	14	5	20231015	1	1
10	12	4	20230519	1	1
29	1	5	20230610	1	1
65	8	3	20260306	1	1
106	5	5	20250922	1	1
83	9	5	20230128	1	1
22	12	2	20241227	1	0
93	13	5	20250909	1	1
46	6	2	20250120	1	0
38	3	4	20230312	1	1
59	11	4	20250906	1	1
24	10	3	20230505	1	1
14	4	4	20250419	1	1
66	3	4	20241219	1	1
33	3	4	20250808	1	1
34	9	5	20240618	1	1
21	2	2	20230713	1	0
79	15	2	20230823	1	0
87	9	2	20230406	1	0
99	9	5	20260618	1	1
21	15	3	20250701	1	1
15	10	4	20240416	1	1
42	6	2	20250618	1	0
14	10	2	20251207	1	0
36	13	4	20250404	1	1
45	13	3	20250828	1	1
84	10	5	20250711	1	1
5	11	3	20260519	1	1
2	7	5	20231127	1	1
91	2	5	20240406	1	1
34	2	3	20250312	1	1
59	7	1	20230213	1	0
12	11	4	20230219	1	1
118	3	3	20260627	1	1
53	7	4	20241207	1	1
72	13	2	20240504	1	0
76	11	5	20241209	1	1
69	12	3	20240309	1	1
27	6	2	20241018	1	0
41	12	4	20250415	1	1
80	5	4	20231007	1	1
92	8	3	20250526	1	1
39	6	5	20260621	1	1
57	5	5	20230819	1	1
58	1	4	20230220	1	1
64	9	3	20250905	1	1
95	12	4	20260113	1	1
115	12	4	20251002	1	1
97	12	5	20240713	1	1
109	7	4	20240722	1	1
78	2	3	20230721	1	1
63	13	3	20260116	1	1
119	7	4	20250503	1	1
65	4	5	20230812	1	1
112	10	4	20230630	1	1
101	6	4	20230902	1	1
31	15	3	20240305	1	1
85	3	4	20230701	1	1
54	9	2	20251208	1	0
54	13	1	20230306	1	0
25	3	3	20241104	1	1
58	8	5	20231231	1	1
33	6	3	20240915	1	1
118	4	2	20230419	1	0
9	8	5	20250527	1	1
120	6	5	20240709	1	1
77	9	5	20230828	1	1
111	3	5	20240414	1	1
117	6	3	20240404	1	1
108	8	4	20260517	1	1
90	12	5	20260205	1	1
114	5	4	20260115	1	1
28	6	5	20251224	1	1
95	1	3	20250321	1	1
72	6	4	20250515	1	1
13	9	2	20240726	1	0
12	7	5	20250509	1	1
68	5	4	20250706	1	1
4	14	4	20250215	1	1
\.


--
-- Data for Name: fact_metas; Type: TABLE DATA; Schema: seguro_dw_g30124802; Owner: postgres
--

COPY seguro_dw_g30124802.fact_metas (sk_dim_fecha_inicio_meta, sk_dim_fecha_fin_meta, sk_dim_cliente, sk_dim_producto, sk_dim_contrato, monto_meta_ingreso, meta_renovacion, meta_asegurados) FROM stdin;
20220101	20221231	\N	1	\N	14269.03	5	19
20230101	20231231	\N	1	\N	13865.04	10	5
20240101	20241231	\N	1	\N	14328.36	3	15
20250101	20251231	\N	1	\N	12073.68	10	7
20220101	20221231	\N	2	\N	19842.63	10	8
20230101	20231231	\N	2	\N	16424.65	6	6
20240101	20241231	\N	2	\N	18768.37	7	12
20250101	20251231	\N	2	\N	21760.35	3	12
20220101	20221231	\N	3	\N	6825.36	12	8
20230101	20231231	\N	3	\N	6395.98	7	5
20240101	20241231	\N	3	\N	9022.38	3	18
20250101	20251231	\N	3	\N	8527.51	11	15
20220101	20221231	\N	4	\N	4164.66	6	8
20230101	20231231	\N	4	\N	9907.04	12	15
20240101	20241231	\N	4	\N	7312.95	4	14
20250101	20251231	\N	4	\N	8843.18	9	18
20220101	20221231	\N	5	\N	10822.75	11	11
20230101	20231231	\N	5	\N	9247.09	10	11
20240101	20241231	\N	5	\N	5608.23	3	8
20250101	20251231	\N	5	\N	10088.13	9	16
20220101	20221231	\N	6	\N	17395.09	6	17
20230101	20231231	\N	6	\N	8967.6	5	16
20240101	20241231	\N	6	\N	18795.21	4	9
20250101	20251231	\N	6	\N	13716.62	6	7
20220101	20221231	\N	7	\N	5331.78	12	18
20230101	20231231	\N	7	\N	7795.21	10	12
20240101	20241231	\N	7	\N	4814.7	10	20
20250101	20251231	\N	7	\N	7890.38	11	7
20220101	20221231	\N	8	\N	5377.87	3	6
20230101	20231231	\N	8	\N	6525.73	10	19
20240101	20241231	\N	8	\N	5918.6	7	6
20250101	20251231	\N	8	\N	3791.74	3	15
20220101	20221231	\N	9	\N	2578.13	7	7
20230101	20231231	\N	9	\N	4766.3	4	12
20240101	20241231	\N	9	\N	3461.78	9	7
20250101	20251231	\N	9	\N	4206.67	10	15
20220101	20221231	\N	10	\N	9052.43	9	8
20230101	20231231	\N	10	\N	9392.64	6	7
20240101	20241231	\N	10	\N	8568.61	12	17
20250101	20251231	\N	10	\N	6344.54	4	14
20220101	20221231	\N	11	\N	3384.91	6	10
20230101	20231231	\N	11	\N	4706.38	11	19
20240101	20241231	\N	11	\N	4784.78	12	19
20250101	20251231	\N	11	\N	3865.43	11	8
20220101	20221231	\N	12	\N	13295.18	3	15
20230101	20231231	\N	12	\N	12630.46	5	11
20240101	20241231	\N	12	\N	13718.84	10	6
20250101	20251231	\N	12	\N	19299.9	11	18
20220101	20221231	\N	13	\N	9224.67	6	11
20230101	20231231	\N	13	\N	15317.65	5	6
20240101	20241231	\N	13	\N	13983.96	4	15
20250101	20251231	\N	13	\N	9878.37	6	6
20220101	20221231	\N	14	\N	2964.68	5	18
20230101	20231231	\N	14	\N	3214.66	12	10
20240101	20241231	\N	14	\N	1509.57	4	9
20250101	20251231	\N	14	\N	3530.75	8	6
20220101	20221231	\N	15	\N	3203.96	6	19
20230101	20231231	\N	15	\N	2001.89	11	15
20240101	20241231	\N	15	\N	2112.39	4	20
20250101	20251231	\N	15	\N	2574.08	10	8
\.


--
-- Data for Name: fact_registro_contrato; Type: TABLE DATA; Schema: seguro_dw_g30124802; Owner: postgres
--

COPY seguro_dw_g30124802.fact_registro_contrato (sk_dim_tiempo_fecha_inicio, sk_dim_tiempo_fecha_fin, sk_dim_cliente, sk_dim_contrato, sk_dim_producto, sk_dim_estado_contrato, monto, cantidad, cantidad_cliente, cantidad_producto, cantidad_contrato) FROM stdin;
20230918	20240917	34	1	1	2	1219.53	1	1	1	1
20230907	20240906	52	2	2	2	1608.17	1	1	1	1
20241008	20251008	98	3	11	2	259.77	1	1	1	1
20251221	20261221	17	4	14	1	237.73	1	1	1	1
20230814	20240813	106	5	4	3	739.04	1	1	1	1
20250409	20260409	76	6	1	2	831.97	1	1	1	1
20240129	20250128	10	7	11	2	345.42	1	1	1	1
20240315	20250315	7	8	3	3	756.08	1	1	1	1
20221004	20231004	45	9	2	2	1076.82	1	1	1	1
20250429	20260429	93	10	3	3	555.72	1	1	1	1
20251201	20261201	71	11	13	1	646.73	1	1	1	1
20240402	20250402	96	12	12	2	1601.87	1	1	1	1
20250216	20260216	97	13	11	2	252.32	1	1	1	1
20240322	20250322	32	14	15	2	183.66	1	1	1	1
20230908	20240907	73	15	3	3	691.8	1	1	1	1
20250711	20260711	95	16	4	1	649.47	1	1	1	1
20221205	20231205	92	17	5	3	728.38	1	1	1	1
20230518	20240517	21	18	13	3	1180.54	1	1	1	1
20250522	20260522	80	19	6	3	1494.77	1	1	1	1
20230912	20240911	82	20	15	2	237.52	1	1	1	1
20230212	20240212	20	21	8	3	427.87	1	1	1	1
20230427	20240426	66	22	14	2	256.03	1	1	1	1
20240725	20250725	93	23	10	2	454.88	1	1	1	1
20260117	20270117	2	24	8	1	503.89	1	1	1	1
20221111	20231111	100	25	5	2	1073.29	1	1	1	1
20251106	20261106	105	26	3	1	575.67	1	1	1	1
20260206	20270206	90	27	3	1	589.87	1	1	1	1
20240217	20250216	32	28	3	2	506.36	1	1	1	1
20260327	20270327	24	29	14	1	266.25	1	1	1	1
20260416	20270416	78	30	9	1	306.14	1	1	1	1
20220227	20230227	82	31	8	2	507.49	1	1	1	1
20241218	20251218	67	32	2	2	1860.23	1	1	1	1
20220912	20230912	109	33	14	2	205.63	1	1	1	1
20240827	20250827	107	34	10	2	485.62	1	1	1	1
20231026	20241025	96	35	8	3	511.56	1	1	1	1
20260105	20270105	44	36	12	1	955.93	1	1	1	1
20260611	20270611	25	37	5	1	929.48	1	1	1	1
20230621	20240620	54	38	4	2	656.81	1	1	1	1
20221005	20231005	64	39	14	3	167.33	1	1	1	1
20241109	20251109	120	40	9	2	213	1	1	1	1
20230622	20240621	7	41	4	2	434.82	1	1	1	1
20231111	20241110	32	42	7	3	590.26	1	1	1	1
20251011	20261011	37	43	2	1	1062.43	1	1	1	1
20240311	20250311	108	44	3	2	770.42	1	1	1	1
20240128	20250127	62	45	2	2	1262.36	1	1	1	1
20240518	20250518	15	46	12	2	1269.39	1	1	1	1
20260621	20270621	80	47	11	1	248.31	1	1	1	1
20220119	20230119	103	48	13	2	1095.24	1	1	1	1
20260428	20270428	9	49	12	1	1183.36	1	1	1	1
20260530	20270530	24	50	9	1	392.03	1	1	1	1
20251005	20261005	44	51	14	1	167.71	1	1	1	1
20221027	20231027	105	52	8	2	309.12	1	1	1	1
20250714	20260714	68	53	12	1	1221.28	1	1	1	1
20221118	20231118	107	54	1	2	1263.92	1	1	1	1
20230605	20240604	19	55	10	2	774.3	1	1	1	1
20250302	20260302	99	56	10	2	517.14	1	1	1	1
20260312	20270312	67	57	4	1	624.8	1	1	1	1
20231223	20241222	87	58	3	2	717.19	1	1	1	1
20220528	20230528	85	59	3	2	485	1	1	1	1
20250820	20260820	39	60	11	1	342.59	1	1	1	1
20260614	20270614	113	61	1	1	1010.9	1	1	1	1
20230403	20240402	91	62	5	2	750.88	1	1	1	1
20230924	20240923	13	63	11	2	399.21	1	1	1	1
20230819	20240818	47	64	10	2	725.67	1	1	1	1
20231118	20241117	59	65	13	2	672.84	1	1	1	1
20230811	20240810	111	66	13	2	823.52	1	1	1	1
20230113	20240113	20	67	15	3	192.14	1	1	1	1
20220126	20230126	85	68	8	3	365.3	1	1	1	1
20260525	20270525	21	69	12	1	1723.63	1	1	1	1
20240817	20250817	55	70	4	3	573.31	1	1	1	1
20251226	20261226	24	71	11	1	367.82	1	1	1	1
20250310	20260310	97	72	9	2	236.46	1	1	1	1
20250717	20260717	46	73	10	1	534.17	1	1	1	1
20230406	20240405	29	74	3	2	817.32	1	1	1	1
20240604	20250604	32	75	5	2	649.41	1	1	1	1
20220604	20230604	22	76	10	2	791.33	1	1	1	1
20240403	20250403	108	77	12	3	1071.57	1	1	1	1
20231031	20241030	29	78	11	2	271.66	1	1	1	1
20260604	20270604	63	79	11	1	415.74	1	1	1	1
20230325	20240324	29	80	3	2	915.44	1	1	1	1
20220112	20230112	55	81	13	3	1230.28	1	1	1	1
20240912	20250912	62	82	8	2	413.86	1	1	1	1
20220212	20230212	103	83	7	2	461.77	1	1	1	1
20230330	20240329	102	84	12	2	976.72	1	1	1	1
20240525	20250525	1	85	5	2	1077.65	1	1	1	1
20240722	20250722	7	86	11	2	326.03	1	1	1	1
20250518	20260518	93	87	3	2	871.95	1	1	1	1
20260330	20270330	79	88	8	1	298.81	1	1	1	1
20260313	20270313	6	89	11	1	466.95	1	1	1	1
20250508	20260508	69	90	1	2	1143.73	1	1	1	1
20240321	20250321	27	91	2	2	1167.47	1	1	1	1
20221228	20231228	120	92	5	2	1024.16	1	1	1	1
20240910	20250910	21	93	6	3	904.22	1	1	1	1
20230913	20240912	6	94	10	2	554.82	1	1	1	1
20250424	20260424	47	95	7	3	633.79	1	1	1	1
20241109	20251109	7	96	9	2	396.59	1	1	1	1
20220616	20230616	24	97	6	2	1117.91	1	1	1	1
20251107	20261107	111	98	9	1	255.8	1	1	1	1
20250427	20260427	11	99	6	2	1146.82	1	1	1	1
20251210	20261210	32	100	12	1	957.99	1	1	1	1
20230803	20240802	52	101	11	2	388.82	1	1	1	1
20220914	20230914	81	102	7	2	375.04	1	1	1	1
20251224	20261224	80	103	6	1	804.08	1	1	1	1
20250328	20260328	64	104	5	3	1042.02	1	1	1	1
20240603	20250603	13	105	15	3	222.96	1	1	1	1
20220513	20230513	63	106	12	2	1290.17	1	1	1	1
20230128	20240128	25	107	11	2	376.38	1	1	1	1
20230301	20240229	39	108	14	3	249.45	1	1	1	1
20240129	20250128	65	109	6	2	1452.31	1	1	1	1
20250919	20260919	8	110	13	1	875.82	1	1	1	1
20250813	20260813	73	111	14	1	189.32	1	1	1	1
20230505	20240504	9	112	14	2	203.97	1	1	1	1
20260302	20270302	100	113	4	1	589.62	1	1	1	1
20230927	20240926	31	114	1	3	1199.51	1	1	1	1
20230926	20240925	10	115	9	3	258.76	1	1	1	1
20250704	20260704	39	116	1	2	1150.71	1	1	1	1
20240628	20250628	85	117	12	2	1635.29	1	1	1	1
20231129	20241128	70	118	13	2	806.36	1	1	1	1
20260513	20270513	52	119	2	1	1839.29	1	1	1	1
20221123	20231123	18	120	5	2	797.39	1	1	1	1
20231009	20241008	59	121	4	2	528.9	1	1	1	1
20221031	20231031	19	122	15	2	263.61	1	1	1	1
20260308	20270308	81	123	2	1	1417.75	1	1	1	1
20230501	20240430	106	124	10	2	664.29	1	1	1	1
20240624	20250624	90	125	3	2	681.59	1	1	1	1
20240924	20250924	15	126	1	2	1196.52	1	1	1	1
20260207	20270207	70	127	4	1	483.11	1	1	1	1
20260221	20270221	108	128	8	1	333.83	1	1	1	1
20260419	20270419	98	129	5	1	564.43	1	1	1	1
20240531	20250531	91	130	7	3	357.64	1	1	1	1
20250815	20260815	26	131	2	1	1800.55	1	1	1	1
20240629	20250629	103	132	11	2	346.06	1	1	1	1
20240417	20250417	43	133	2	2	1290.87	1	1	1	1
20260425	20270425	120	134	3	1	863.28	1	1	1	1
20240725	20250725	30	135	6	2	1480.03	1	1	1	1
20220613	20230613	85	136	11	2	397.43	1	1	1	1
20260108	20270108	104	137	14	1	177.09	1	1	1	1
20230509	20240508	34	138	10	2	663.71	1	1	1	1
20231004	20241003	6	139	6	2	1401.11	1	1	1	1
20251222	20261222	28	140	15	1	278.41	1	1	1	1
20241019	20251019	44	141	8	2	386.25	1	1	1	1
20260106	20270106	78	142	6	1	1225.29	1	1	1	1
20260116	20270116	31	143	1	1	1309.07	1	1	1	1
20240211	20250210	85	144	6	2	1121.59	1	1	1	1
20251202	20261202	103	145	6	1	1003.7	1	1	1	1
20221002	20231002	64	146	1	3	817.68	1	1	1	1
20250128	20260128	84	147	11	2	409.09	1	1	1	1
20240320	20250320	30	148	15	3	322.96	1	1	1	1
20220617	20230617	87	149	14	2	255.31	1	1	1	1
20220307	20230307	9	150	4	2	419.44	1	1	1	1
20230505	20240504	17	151	13	2	920.13	1	1	1	1
20231009	20241008	22	152	11	3	431.81	1	1	1	1
20231201	20241130	13	153	4	3	608.93	1	1	1	1
20250105	20260105	13	154	12	2	990.58	1	1	1	1
20240222	20250221	46	155	2	2	1775.65	1	1	1	1
20230323	20240322	82	156	2	2	1433.03	1	1	1	1
20230802	20240801	84	157	9	2	358.26	1	1	1	1
20230203	20240203	31	158	8	2	284.23	1	1	1	1
20230520	20240519	80	159	7	2	462.79	1	1	1	1
20220622	20230622	49	160	15	2	291.59	1	1	1	1
20220520	20230520	95	161	7	3	399.01	1	1	1	1
20230921	20240920	33	162	14	2	242.68	1	1	1	1
20260529	20270529	110	163	2	1	1316.11	1	1	1	1
20220512	20230512	90	164	4	2	611.22	1	1	1	1
20240131	20250130	70	165	7	2	323.47	1	1	1	1
20240316	20250316	113	166	14	2	275.74	1	1	1	1
20240313	20250313	11	167	9	2	356.29	1	1	1	1
20260122	20270122	19	168	6	1	983.72	1	1	1	1
20220823	20230823	86	169	15	2	346.77	1	1	1	1
20230119	20240119	53	170	13	2	640.47	1	1	1	1
20260520	20270520	96	171	4	1	658.53	1	1	1	1
20230201	20240201	64	172	4	3	620.94	1	1	1	1
20251018	20261018	115	173	2	1	1293.71	1	1	1	1
20250812	20260812	39	174	11	1	304.69	1	1	1	1
20230301	20240229	36	175	9	2	209.84	1	1	1	1
20250504	20260504	75	176	8	2	457.53	1	1	1	1
20230802	20240801	92	177	3	3	508.69	1	1	1	1
20250107	20260107	31	178	9	2	266.38	1	1	1	1
20240203	20250202	109	179	10	2	458.44	1	1	1	1
20260314	20270314	40	180	12	1	1086.98	1	1	1	1
20260510	20270510	76	181	10	1	607.59	1	1	1	1
20260109	20270109	60	182	14	1	238.41	1	1	1	1
20220710	20230710	89	183	9	2	274.3	1	1	1	1
20221114	20231114	27	184	5	3	753.93	1	1	1	1
20231029	20241028	84	185	2	2	1353.42	1	1	1	1
20260126	20270126	2	186	1	1	903.4	1	1	1	1
20250216	20260216	15	187	12	2	1738.89	1	1	1	1
20230912	20240911	4	188	10	3	810.59	1	1	1	1
20230505	20240504	49	189	7	3	398.38	1	1	1	1
20260307	20270307	71	190	2	1	1315.14	1	1	1	1
20250721	20260721	99	191	9	1	325.23	1	1	1	1
20240427	20250427	61	192	6	2	918.77	1	1	1	1
20220920	20230920	60	193	11	2	254.89	1	1	1	1
20240502	20250502	72	194	9	2	275.81	1	1	1	1
20230516	20240515	120	195	11	2	303.34	1	1	1	1
20221127	20231127	52	196	8	2	347.52	1	1	1	1
20220716	20230716	27	197	3	3	928.11	1	1	1	1
20231001	20240930	23	198	12	2	1108.57	1	1	1	1
20231104	20241103	40	199	14	2	155	1	1	1	1
20251204	20261204	62	200	13	1	942.61	1	1	1	1
20230504	20240503	21	201	14	2	153.82	1	1	1	1
20250702	20260702	48	202	4	3	563.98	1	1	1	1
20220730	20230730	84	203	5	2	950.18	1	1	1	1
20240110	20250109	45	204	9	2	338.38	1	1	1	1
20220915	20230915	74	205	13	2	769.93	1	1	1	1
20250428	20260428	55	206	1	2	1221.17	1	1	1	1
20221007	20231007	4	207	10	2	808.04	1	1	1	1
20230327	20240326	109	208	12	3	1119.9	1	1	1	1
20230723	20240722	29	209	7	2	416.17	1	1	1	1
20260124	20270124	43	210	10	1	782.41	1	1	1	1
20240810	20250810	43	211	8	2	338.39	1	1	1	1
20230605	20240604	105	212	4	2	457.69	1	1	1	1
20230603	20240602	104	213	13	3	1182.31	1	1	1	1
20250331	20260331	55	214	10	2	772.19	1	1	1	1
20230430	20240429	25	215	5	2	930.43	1	1	1	1
20220304	20230304	52	216	13	2	1042.96	1	1	1	1
20220316	20230316	113	217	7	3	513.93	1	1	1	1
20231215	20241214	88	218	4	2	621.17	1	1	1	1
20260209	20270209	20	219	6	1	821.21	1	1	1	1
20230518	20240517	119	220	5	2	947.78	1	1	1	1
20230129	20240129	7	221	2	2	1746.85	1	1	1	1
20250115	20260115	23	222	7	2	554.62	1	1	1	1
20250301	20260301	91	223	8	2	284.58	1	1	1	1
20240607	20250607	96	224	8	2	408.05	1	1	1	1
20220907	20230907	31	225	9	3	375.9	1	1	1	1
20251029	20261029	18	226	13	1	991.79	1	1	1	1
20230803	20240802	7	227	5	2	935.9	1	1	1	1
20251022	20261022	102	228	6	1	947.86	1	1	1	1
20260214	20270214	15	229	2	1	1643.74	1	1	1	1
20241118	20251118	77	230	2	2	1530.26	1	1	1	1
20221108	20231108	32	231	12	2	1128.11	1	1	1	1
20260313	20270313	63	232	9	1	388.4	1	1	1	1
20230225	20240225	10	233	9	3	307.16	1	1	1	1
20231030	20241029	107	234	6	2	1454.27	1	1	1	1
20250103	20260103	56	235	9	2	334.56	1	1	1	1
20240114	20250113	49	236	3	3	769.4	1	1	1	1
20240622	20250622	50	237	2	2	1850.18	1	1	1	1
20240701	20250701	24	238	11	2	251.33	1	1	1	1
20250318	20260318	71	239	4	2	702.67	1	1	1	1
20231031	20241030	31	240	7	2	595.29	1	1	1	1
20251130	20261130	24	241	10	1	462.3	1	1	1	1
20250801	20260801	18	242	11	1	383.82	1	1	1	1
20260301	20270301	58	243	9	1	372.56	1	1	1	1
20230924	20240923	74	244	13	2	1202.56	1	1	1	1
20250924	20260924	92	245	15	1	198.47	1	1	1	1
20230513	20240512	44	246	6	2	893.01	1	1	1	1
20251210	20261210	118	247	9	1	282.43	1	1	1	1
20220226	20230226	83	248	10	2	655.94	1	1	1	1
20260617	20270617	69	249	13	1	1003.43	1	1	1	1
20250716	20260716	61	250	9	1	216.24	1	1	1	1
20231117	20241116	58	251	7	2	329.04	1	1	1	1
20240507	20250507	46	252	11	2	308.29	1	1	1	1
20220625	20230625	57	253	14	2	283.47	1	1	1	1
20220730	20230730	110	254	13	2	1142.99	1	1	1	1
20230318	20240317	119	255	15	2	325.33	1	1	1	1
20240310	20250310	99	256	2	2	1585.5	1	1	1	1
20241012	20251012	16	257	11	2	405.65	1	1	1	1
20240629	20250629	39	258	14	2	249.97	1	1	1	1
20230606	20240605	96	259	2	2	1689.79	1	1	1	1
20220430	20230430	75	260	3	2	876.04	1	1	1	1
20221213	20231213	94	261	9	2	343.14	1	1	1	1
20230106	20240106	67	262	2	2	1073.72	1	1	1	1
20260222	20270222	44	263	15	1	309.21	1	1	1	1
20231221	20241220	26	264	2	2	1168.34	1	1	1	1
20220104	20230104	25	265	10	3	715.06	1	1	1	1
20220928	20230928	78	266	7	2	574.54	1	1	1	1
20250107	20260107	4	267	8	2	281.67	1	1	1	1
20240508	20250508	104	268	6	3	1184.2	1	1	1	1
20241003	20251003	87	269	2	2	1359.17	1	1	1	1
20241121	20251121	87	270	4	2	701.99	1	1	1	1
20230702	20240701	22	271	5	2	890.63	1	1	1	1
20241230	20251230	55	272	8	2	465.5	1	1	1	1
20250423	20260423	2	273	11	3	364.4	1	1	1	1
20220108	20230108	72	274	7	2	583.8	1	1	1	1
20221026	20231026	112	275	6	2	1261.35	1	1	1	1
20250619	20260619	90	276	10	2	807.78	1	1	1	1
20240619	20250619	59	277	3	2	813.89	1	1	1	1
20240302	20250302	61	278	6	2	1007	1	1	1	1
20241017	20251017	49	279	15	2	309.72	1	1	1	1
20220207	20230207	9	280	7	2	344.7	1	1	1	1
20240228	20250227	17	281	12	2	991.65	1	1	1	1
20241116	20251116	91	282	6	2	1066.89	1	1	1	1
20260122	20270122	33	283	15	1	191.42	1	1	1	1
20240414	20250414	53	284	1	3	855.41	1	1	1	1
20221020	20231020	65	285	9	2	207.42	1	1	1	1
20240305	20250305	60	286	8	3	281.65	1	1	1	1
20220507	20230507	24	287	2	3	1414.77	1	1	1	1
20240927	20250927	61	288	15	3	313.02	1	1	1	1
20230718	20240717	110	289	5	2	844.55	1	1	1	1
20220216	20230216	65	290	6	2	1221.54	1	1	1	1
20260412	20270412	37	291	4	1	732.71	1	1	1	1
20251031	20261031	7	292	5	1	704.48	1	1	1	1
20220929	20230929	72	293	4	2	759.62	1	1	1	1
20251220	20261220	68	294	15	1	222.48	1	1	1	1
20250721	20260721	69	295	10	1	528.84	1	1	1	1
20250917	20260917	4	296	3	1	828.3	1	1	1	1
20220706	20230706	79	297	12	2	1163.11	1	1	1	1
20230712	20240711	99	298	14	3	159.4	1	1	1	1
20250510	20260510	82	299	11	2	377.34	1	1	1	1
20250904	20260904	23	300	7	1	395.66	1	1	1	1
20220717	20230717	3	301	3	2	730.71	1	1	1	1
20240922	20250922	52	302	15	2	198.26	1	1	1	1
20231104	20241103	51	303	3	2	538.06	1	1	1	1
20231121	20241120	72	304	3	2	915.43	1	1	1	1
20231220	20241219	87	305	13	2	682.04	1	1	1	1
20240303	20250303	60	306	2	2	1821.55	1	1	1	1
20220415	20230415	75	307	15	2	183.46	1	1	1	1
20241210	20251210	17	308	3	3	792.74	1	1	1	1
20250416	20260416	75	309	9	2	246.31	1	1	1	1
20221116	20231116	76	310	13	3	1099.11	1	1	1	1
20240308	20250308	113	311	7	3	468.74	1	1	1	1
20220901	20230901	99	312	6	3	869.14	1	1	1	1
20230104	20240104	71	313	3	2	805.91	1	1	1	1
20221001	20231001	44	314	15	2	295.05	1	1	1	1
20221130	20231130	86	315	5	3	758.4	1	1	1	1
20241021	20251021	55	316	8	2	449.16	1	1	1	1
20220810	20230810	100	317	4	2	491.44	1	1	1	1
20220710	20230710	92	318	6	2	807.67	1	1	1	1
20250602	20260602	97	319	10	2	800.48	1	1	1	1
20230411	20240410	7	320	14	2	197.29	1	1	1	1
20221019	20231019	47	321	11	2	419.24	1	1	1	1
20231019	20241018	7	322	8	2	282.13	1	1	1	1
20220218	20230218	7	323	15	2	190.49	1	1	1	1
20231207	20241206	87	324	5	2	779.56	1	1	1	1
20230905	20240904	10	325	13	2	1024.29	1	1	1	1
20260114	20270114	25	326	13	1	1146.96	1	1	1	1
20240710	20250710	106	327	4	3	435.81	1	1	1	1
20230209	20240209	43	328	7	2	572.34	1	1	1	1
20231021	20241020	4	329	4	2	442.49	1	1	1	1
20250419	20260419	5	330	2	2	1686.31	1	1	1	1
20220404	20230404	34	331	1	3	964.73	1	1	1	1
20230616	20240615	116	332	15	2	206.06	1	1	1	1
20241225	20251225	63	333	6	3	1120.09	1	1	1	1
20260505	20270505	27	334	8	1	327.18	1	1	1	1
20221017	20231017	35	335	2	2	1812.7	1	1	1	1
20251223	20261223	108	336	1	1	849.89	1	1	1	1
20240120	20250119	93	337	7	2	420.27	1	1	1	1
20230628	20240627	18	338	5	2	744.32	1	1	1	1
20240908	20250908	78	339	7	2	409.53	1	1	1	1
20221125	20231125	74	340	1	2	868.83	1	1	1	1
20231205	20241204	7	341	10	3	467.95	1	1	1	1
20220510	20230510	58	342	15	2	177.78	1	1	1	1
20241123	20251123	6	343	14	3	249.23	1	1	1	1
20231002	20241001	97	344	13	2	1185.22	1	1	1	1
20240222	20250221	66	345	4	3	636.42	1	1	1	1
20241218	20251218	110	346	8	3	341.27	1	1	1	1
20250924	20260924	30	347	15	1	181.59	1	1	1	1
20231129	20241128	106	348	8	2	477.33	1	1	1	1
20230224	20240224	79	349	1	2	859.54	1	1	1	1
20240814	20250814	40	350	1	2	718.39	1	1	1	1
20240413	20250413	93	351	4	2	633.55	1	1	1	1
20250514	20260514	1	352	10	2	648.7	1	1	1	1
20250314	20260314	59	353	13	2	895.25	1	1	1	1
20240411	20250411	19	354	4	2	602.2	1	1	1	1
20220908	20230908	97	355	13	2	1055.54	1	1	1	1
20220510	20230510	115	356	11	2	298.48	1	1	1	1
20231125	20241124	43	357	12	3	1529.98	1	1	1	1
20230806	20240805	11	358	11	2	374.63	1	1	1	1
20260603	20270603	79	359	15	1	217.45	1	1	1	1
20230621	20240620	75	360	8	2	506.81	1	1	1	1
20230612	20240611	2	361	6	2	1165.1	1	1	1	1
20250321	20260321	86	362	3	2	617.29	1	1	1	1
20240409	20250409	47	363	9	2	338.85	1	1	1	1
20240520	20250520	41	364	15	2	271.14	1	1	1	1
20221121	20231121	104	365	1	2	704.5	1	1	1	1
20220407	20230407	87	366	8	2	490.44	1	1	1	1
20241002	20251002	114	367	8	2	368.6	1	1	1	1
20220813	20230813	103	368	5	2	630.36	1	1	1	1
20240627	20250627	104	369	5	2	678.38	1	1	1	1
20220422	20230422	28	370	2	3	1838.42	1	1	1	1
20250521	20260521	39	371	15	2	189.39	1	1	1	1
20231208	20241207	70	372	12	2	1044.09	1	1	1	1
20240403	20250403	32	373	14	2	172.94	1	1	1	1
20250625	20260625	102	374	2	2	1057.97	1	1	1	1
20240524	20250524	106	375	8	2	499.19	1	1	1	1
20260518	20270518	48	376	14	1	271.82	1	1	1	1
20240107	20250106	78	377	8	2	530.17	1	1	1	1
20220921	20230921	40	378	6	2	885.05	1	1	1	1
20251118	20261118	85	379	11	1	463.01	1	1	1	1
20230104	20240104	89	380	6	2	1291.34	1	1	1	1
20240809	20250809	84	381	1	2	946.96	1	1	1	1
20230422	20240421	79	382	6	2	942.8	1	1	1	1
20231022	20241021	13	383	5	3	894.49	1	1	1	1
20251213	20261213	69	384	9	1	315.28	1	1	1	1
20230108	20240108	91	385	1	2	929.43	1	1	1	1
20231014	20241013	109	386	2	2	1091.53	1	1	1	1
20250906	20260906	26	387	3	1	815.91	1	1	1	1
20251225	20261225	32	388	3	1	707.18	1	1	1	1
20230407	20240406	112	389	15	2	251.37	1	1	1	1
20231011	20241010	33	390	13	3	1236.22	1	1	1	1
20220113	20230113	99	391	3	3	744.83	1	1	1	1
20231204	20241203	58	392	12	3	1705.43	1	1	1	1
20260406	20270406	94	393	15	1	178.61	1	1	1	1
20251006	20261006	49	394	5	1	776.34	1	1	1	1
20220606	20230606	6	395	6	2	1124.81	1	1	1	1
20231007	20241006	55	396	4	2	491.26	1	1	1	1
20241109	20251109	119	397	8	2	320.85	1	1	1	1
20250131	20260131	107	398	8	2	367.26	1	1	1	1
20221224	20231224	31	399	7	2	392.45	1	1	1	1
20230223	20240223	56	400	12	2	1186.64	1	1	1	1
20260531	20270531	105	401	6	1	1044.7	1	1	1	1
20241012	20251012	112	402	13	2	996.47	1	1	1	1
20230909	20240908	51	403	1	2	1286.13	1	1	1	1
20260129	20270129	65	404	10	1	498.51	1	1	1	1
20221024	20231024	22	405	1	3	684.89	1	1	1	1
20241028	20251028	100	406	8	2	294.28	1	1	1	1
20230410	20240409	69	407	2	3	1197.48	1	1	1	1
20230904	20240903	28	408	3	2	796.11	1	1	1	1
20230112	20240112	116	409	4	2	462.57	1	1	1	1
20250607	20260607	55	410	7	2	596.81	1	1	1	1
20230320	20240319	102	411	6	2	1192.81	1	1	1	1
20250711	20260711	26	412	8	1	525.89	1	1	1	1
20250219	20260219	113	413	9	3	376.25	1	1	1	1
20260617	20270617	68	414	4	1	609.16	1	1	1	1
20230511	20240510	117	415	5	2	1053.04	1	1	1	1
20250424	20260424	98	416	5	2	632.96	1	1	1	1
20220307	20230307	58	417	2	2	1677.57	1	1	1	1
20250305	20260305	23	418	15	2	295.84	1	1	1	1
20220526	20230526	43	419	4	3	650.86	1	1	1	1
20220520	20230520	53	420	15	2	270.26	1	1	1	1
20260615	20270615	80	421	8	1	553.29	1	1	1	1
20251120	20261120	58	422	1	1	733.6	1	1	1	1
20260330	20270330	10	423	12	1	1303.93	1	1	1	1
20250908	20260908	8	424	6	1	878.87	1	1	1	1
20250824	20260824	33	425	15	1	188.44	1	1	1	1
20231008	20241007	15	426	3	3	663.79	1	1	1	1
20250406	20260406	3	427	8	2	490.27	1	1	1	1
20240701	20250701	110	428	4	2	757.58	1	1	1	1
20241201	20251201	65	429	10	2	796.26	1	1	1	1
20250929	20260929	87	430	13	1	797.94	1	1	1	1
20230915	20240914	55	431	4	2	445.62	1	1	1	1
20220924	20230924	116	432	4	2	605.48	1	1	1	1
20221012	20231012	38	433	2	2	1613.36	1	1	1	1
20221206	20231206	8	434	2	2	1246.45	1	1	1	1
20231215	20241214	15	435	2	3	1395.41	1	1	1	1
20240919	20250919	66	436	11	2	307.07	1	1	1	1
20241108	20251108	46	437	14	2	254.15	1	1	1	1
20221124	20231124	119	438	1	2	703.35	1	1	1	1
20241106	20251106	8	439	4	2	631.18	1	1	1	1
20241226	20251226	104	440	4	2	614.76	1	1	1	1
20240111	20250110	2	441	14	2	218.89	1	1	1	1
20250502	20260502	2	442	11	3	364.2	1	1	1	1
20220108	20230108	71	443	8	3	514.26	1	1	1	1
20240129	20250128	73	444	13	2	648.14	1	1	1	1
20220822	20230822	27	445	10	2	454.51	1	1	1	1
20240623	20250623	108	446	6	2	1286	1	1	1	1
20260429	20270429	27	447	2	1	1828.34	1	1	1	1
20230505	20240504	101	448	15	3	292.89	1	1	1	1
20240220	20250219	57	449	12	2	1054.08	1	1	1	1
20251230	20261230	74	450	7	1	426.54	1	1	1	1
20251228	20261228	97	451	2	1	1122.66	1	1	1	1
20240720	20250720	57	452	15	2	257.53	1	1	1	1
20240321	20250321	105	453	13	3	902.29	1	1	1	1
20251015	20261015	9	454	13	1	791.67	1	1	1	1
20220530	20230530	104	455	13	3	978.02	1	1	1	1
20250402	20260402	70	456	3	2	566.94	1	1	1	1
20251127	20261127	42	457	15	1	228.31	1	1	1	1
20240803	20250803	92	458	11	2	353.38	1	1	1	1
20230616	20240615	55	459	1	3	1150.11	1	1	1	1
20250609	20260609	33	460	12	2	1294.32	1	1	1	1
20260307	20270307	5	461	12	1	1069.04	1	1	1	1
20260311	20270311	65	462	2	1	1465.62	1	1	1	1
20241101	20251101	61	463	10	2	536.99	1	1	1	1
20251011	20261011	65	464	2	1	1601.59	1	1	1	1
20220120	20230120	118	465	10	2	642.65	1	1	1	1
20250410	20260410	45	466	8	2	347.09	1	1	1	1
20251125	20261125	105	467	9	1	294.27	1	1	1	1
20220809	20230809	31	468	14	2	208.82	1	1	1	1
20240303	20250303	70	469	7	2	350	1	1	1	1
20220311	20230311	23	470	1	2	885.42	1	1	1	1
20231207	20241206	63	471	14	2	253.2	1	1	1	1
20231006	20241005	64	472	12	2	1295.33	1	1	1	1
20230310	20240309	35	473	3	2	940.55	1	1	1	1
20240624	20250624	113	474	2	3	1460.7	1	1	1	1
20250128	20260128	85	475	11	2	341.42	1	1	1	1
20220716	20230716	66	476	5	2	1035.07	1	1	1	1
20250712	20260712	113	477	3	1	776.75	1	1	1	1
20220303	20230303	81	478	1	3	1172.99	1	1	1	1
20241102	20251102	100	479	7	2	364.18	1	1	1	1
20231117	20241116	51	480	3	2	572.32	1	1	1	1
20260209	20270209	40	481	2	1	1619.6	1	1	1	1
20230321	20240320	31	482	1	2	824.4	1	1	1	1
20251103	20261103	16	483	7	1	606.86	1	1	1	1
20230302	20240301	81	484	9	2	398.86	1	1	1	1
20220721	20230721	90	485	8	3	284.06	1	1	1	1
20241225	20251225	119	486	4	2	612.02	1	1	1	1
20230312	20240311	9	487	6	2	1013.41	1	1	1	1
20250106	20260106	2	488	11	2	392.95	1	1	1	1
20260419	20270419	32	489	3	1	625.68	1	1	1	1
20230913	20240912	95	490	12	2	1756.81	1	1	1	1
20230613	20240612	116	491	6	2	1203.43	1	1	1	1
20260606	20270606	101	492	6	1	901.2	1	1	1	1
20230108	20240108	37	493	13	2	1109.4	1	1	1	1
20220125	20230125	113	494	7	2	387.16	1	1	1	1
20260327	20270327	20	495	11	1	287.19	1	1	1	1
20231001	20240930	26	496	6	2	1147.28	1	1	1	1
20221111	20231111	11	497	13	2	1074.89	1	1	1	1
20221230	20231230	11	498	3	2	909.76	1	1	1	1
20230916	20240915	55	499	3	2	754.07	1	1	1	1
20221211	20231211	70	500	12	2	887.16	1	1	1	1
20220503	20230503	1	501	4	2	579.24	1	1	1	1
20250815	20260815	5	502	14	1	235.86	1	1	1	1
20230920	20240919	78	503	6	2	922.88	1	1	1	1
20230819	20240818	112	504	3	2	893.11	1	1	1	1
20230124	20240124	2	505	1	2	1112.82	1	1	1	1
20230315	20240314	15	506	2	2	1282.84	1	1	1	1
20250613	20260613	99	507	8	2	480.61	1	1	1	1
20220915	20230915	11	508	6	2	1317.31	1	1	1	1
20260501	20270501	34	509	3	1	651.79	1	1	1	1
20240602	20250602	89	510	2	2	1164.75	1	1	1	1
20230824	20240823	61	511	3	2	766.77	1	1	1	1
20250623	20260623	72	512	1	2	1008.57	1	1	1	1
20240217	20250216	71	513	12	2	1541.85	1	1	1	1
20260623	20270623	28	514	8	1	362.67	1	1	1	1
20260529	20270529	17	515	1	1	1242.79	1	1	1	1
20250307	20260307	70	516	5	3	1113.18	1	1	1	1
20240101	20241231	106	517	1	2	999.6	1	1	1	1
20240806	20250806	30	518	8	2	409.28	1	1	1	1
20240126	20250125	19	519	12	2	1328.78	1	1	1	1
20230219	20240219	50	520	14	3	163.69	1	1	1	1
20250112	20260112	39	521	14	2	159.85	1	1	1	1
20231108	20241107	42	522	13	2	1255.85	1	1	1	1
20240418	20250418	116	523	5	2	734.92	1	1	1	1
20250108	20260108	41	524	7	2	400.1	1	1	1	1
20240414	20250414	7	525	6	2	917.16	1	1	1	1
20251205	20261205	105	526	15	1	193.24	1	1	1	1
20240102	20250101	19	527	14	2	195.43	1	1	1	1
20231219	20241218	36	528	3	2	518.56	1	1	1	1
20240717	20250717	18	529	15	2	177.65	1	1	1	1
20230612	20240611	7	530	4	3	760.93	1	1	1	1
20221125	20231125	10	531	2	2	1577.3	1	1	1	1
20241201	20251201	51	532	6	2	1337.6	1	1	1	1
20260407	20270407	4	533	15	1	297.11	1	1	1	1
20230508	20240507	55	534	11	2	369.53	1	1	1	1
20251015	20261015	83	535	9	1	323.52	1	1	1	1
20250220	20260220	75	536	14	2	144.52	1	1	1	1
20241116	20251116	110	537	6	2	1078.2	1	1	1	1
20230111	20240111	65	538	10	2	548.98	1	1	1	1
20220205	20230205	5	539	3	3	740.35	1	1	1	1
20230310	20240309	54	540	10	2	523.05	1	1	1	1
20240613	20250613	2	541	8	2	481.2	1	1	1	1
20240822	20250822	77	542	13	2	970.5	1	1	1	1
20231008	20241007	23	543	9	2	315.55	1	1	1	1
20240605	20250605	70	544	6	2	1268.03	1	1	1	1
20231103	20241102	74	545	14	2	163.24	1	1	1	1
20231006	20241005	44	546	5	3	600.25	1	1	1	1
20221220	20231220	97	547	2	2	1712.13	1	1	1	1
20240914	20250914	74	548	15	2	240.2	1	1	1	1
20220716	20230716	13	549	6	2	1048.78	1	1	1	1
20241113	20251113	113	550	2	2	1259.67	1	1	1	1
20240617	20250617	16	551	14	3	271.24	1	1	1	1
20230307	20240306	9	552	1	3	1272.77	1	1	1	1
20260206	20270206	92	553	1	1	1120.25	1	1	1	1
20240825	20250825	11	554	1	2	838.53	1	1	1	1
20251023	20261023	7	555	1	1	1068.12	1	1	1	1
20230401	20240331	98	556	8	2	462.78	1	1	1	1
20240219	20250218	40	557	13	3	922.34	1	1	1	1
20230803	20240802	52	558	7	2	406.35	1	1	1	1
20240512	20250512	35	559	7	2	627.84	1	1	1	1
20220613	20230613	94	560	7	2	413.13	1	1	1	1
20240823	20250823	100	561	4	3	425.96	1	1	1	1
20241013	20251013	14	562	6	3	787.53	1	1	1	1
20240905	20250905	106	563	7	3	568.28	1	1	1	1
20250130	20260130	40	564	12	2	1358.83	1	1	1	1
20240202	20250201	89	565	15	2	185.52	1	1	1	1
20260316	20270316	96	566	6	1	1303.82	1	1	1	1
20240329	20250329	13	567	12	2	1114.38	1	1	1	1
20230215	20240215	64	568	15	2	310.61	1	1	1	1
20220305	20230305	8	569	11	2	306.51	1	1	1	1
20220319	20230319	31	570	6	2	1162.32	1	1	1	1
20220820	20230820	106	571	12	3	1068.06	1	1	1	1
20241228	20251228	19	572	3	2	883.6	1	1	1	1
20250212	20260212	24	573	5	3	665.34	1	1	1	1
20240409	20250409	82	574	13	3	1040.23	1	1	1	1
20221115	20231115	7	575	6	2	1137.96	1	1	1	1
20231022	20241021	22	576	10	2	732.44	1	1	1	1
20220204	20230204	111	577	12	2	1695.68	1	1	1	1
20240909	20250909	47	578	10	2	770.39	1	1	1	1
20230418	20240417	109	579	6	2	1176.36	1	1	1	1
20251114	20261114	13	580	9	1	336.21	1	1	1	1
20220531	20230531	97	581	3	3	786.92	1	1	1	1
20250930	20260930	60	582	14	1	284.81	1	1	1	1
20230806	20240805	82	583	11	3	339.9	1	1	1	1
20220706	20230706	113	584	9	2	224.41	1	1	1	1
20250611	20260611	109	585	13	2	917.46	1	1	1	1
20240227	20250226	106	586	1	2	1102.55	1	1	1	1
20230129	20240129	8	587	11	2	461.02	1	1	1	1
20220928	20230928	117	588	6	2	1295.95	1	1	1	1
20230117	20240117	7	589	10	2	585.35	1	1	1	1
20220721	20230721	34	590	13	2	792.13	1	1	1	1
20230314	20240313	11	591	11	2	406.42	1	1	1	1
20220723	20230723	43	592	14	2	268.47	1	1	1	1
20260311	20270311	44	593	15	1	308.63	1	1	1	1
20220930	20230930	47	594	5	2	927.05	1	1	1	1
20241206	20251206	89	595	7	2	583.58	1	1	1	1
20240101	20241231	32	596	9	2	396.49	1	1	1	1
20220202	20230202	119	597	9	2	361.88	1	1	1	1
20240210	20250209	38	598	2	2	1865.76	1	1	1	1
20220624	20230624	1	599	14	2	277.34	1	1	1	1
20260105	20270105	8	600	1	1	1319.41	1	1	1	1
20240107	20250106	115	601	3	2	786.52	1	1	1	1
20220110	20230110	56	602	12	2	1257.37	1	1	1	1
20240518	20250518	5	603	3	2	634.86	1	1	1	1
20240912	20250912	2	604	6	2	1067.44	1	1	1	1
20230305	20240304	37	605	11	2	336.61	1	1	1	1
20260520	20270520	14	606	10	1	712.02	1	1	1	1
20221207	20231207	86	607	5	3	754.39	1	1	1	1
20241208	20251208	72	608	15	2	264.86	1	1	1	1
20240703	20250703	7	609	1	2	1017.33	1	1	1	1
20250511	20260511	68	610	1	2	690.09	1	1	1	1
20240619	20250619	73	611	6	2	854.54	1	1	1	1
20220102	20230102	11	612	7	2	431.17	1	1	1	1
20240808	20250808	60	613	1	2	1222.7	1	1	1	1
20250527	20260527	11	614	11	2	351.66	1	1	1	1
20251112	20261112	93	615	14	1	284.53	1	1	1	1
20221007	20231007	55	616	4	2	784.88	1	1	1	1
20220219	20230219	82	617	3	2	950.65	1	1	1	1
20250925	20260925	75	618	3	1	830.09	1	1	1	1
20230527	20240526	12	619	12	2	1358.48	1	1	1	1
20230320	20240319	69	620	1	2	837	1	1	1	1
20231211	20241210	17	621	12	3	1576.65	1	1	1	1
20221103	20231103	17	622	1	2	866.09	1	1	1	1
20250418	20260418	56	623	12	3	1709.41	1	1	1	1
20240314	20250314	10	624	10	2	790.54	1	1	1	1
20221102	20231102	54	625	15	2	249.16	1	1	1	1
20241211	20251211	81	626	13	2	897.4	1	1	1	1
20260304	20270304	25	627	2	1	1332.88	1	1	1	1
20240419	20250419	10	628	13	2	710.32	1	1	1	1
20220803	20230803	111	629	1	2	690.83	1	1	1	1
20221117	20231117	108	630	5	2	894.27	1	1	1	1
20230313	20240312	112	631	11	2	367.66	1	1	1	1
20241019	20251019	109	632	13	3	1120.32	1	1	1	1
20260513	20270513	34	633	15	1	349.99	1	1	1	1
20221014	20231014	113	634	9	3	384.61	1	1	1	1
20250409	20260409	65	635	1	2	1125.92	1	1	1	1
20220504	20230504	79	636	6	3	777.03	1	1	1	1
20230308	20240307	99	637	11	2	477.54	1	1	1	1
20220605	20230605	110	638	7	2	370.96	1	1	1	1
20241024	20251024	80	639	9	2	289.47	1	1	1	1
20240104	20250103	97	640	13	2	737.81	1	1	1	1
20220619	20230619	11	641	15	2	205.08	1	1	1	1
20230827	20240826	24	642	3	2	816.06	1	1	1	1
20230711	20240710	41	643	7	3	511.46	1	1	1	1
20240510	20250510	78	644	11	2	275.93	1	1	1	1
20220108	20230108	30	645	7	2	324.6	1	1	1	1
20240528	20250528	20	646	3	2	859.41	1	1	1	1
20230101	20240101	111	647	10	2	830.11	1	1	1	1
20250915	20260915	76	648	10	1	815.51	1	1	1	1
20220718	20230718	5	649	12	2	1734.25	1	1	1	1
20231119	20241118	59	650	6	2	925.77	1	1	1	1
20220904	20230904	40	651	12	3	1217.94	1	1	1	1
20220101	20230101	3	652	11	2	283.72	1	1	1	1
20220128	20230128	5	653	10	2	736.44	1	1	1	1
20231225	20241224	5	654	12	2	1675.52	1	1	1	1
20220901	20230901	42	655	13	2	909.38	1	1	1	1
20250413	20260413	2	656	11	2	338.36	1	1	1	1
20241127	20251127	86	657	9	2	269.73	1	1	1	1
20230829	20240828	75	658	2	2	965.84	1	1	1	1
20241113	20251113	74	659	12	3	1032.96	1	1	1	1
20230218	20240218	107	660	11	2	275.58	1	1	1	1
20241123	20251123	104	661	14	2	178.56	1	1	1	1
20220206	20230206	101	662	6	3	1153.14	1	1	1	1
20221220	20231220	88	663	14	2	256.41	1	1	1	1
20250721	20260721	65	664	4	1	640.14	1	1	1	1
20241118	20251118	23	665	9	2	323.92	1	1	1	1
20240606	20250606	44	666	8	2	422.46	1	1	1	1
20250714	20260714	25	667	2	1	1126.38	1	1	1	1
20260603	20270603	28	668	5	1	604.25	1	1	1	1
20240507	20250507	117	669	2	2	1144.88	1	1	1	1
20240805	20250805	96	670	1	2	820.82	1	1	1	1
20230328	20240327	21	671	6	2	1385.41	1	1	1	1
20230825	20240824	8	672	4	3	602.52	1	1	1	1
20240609	20250609	2	673	11	2	470.26	1	1	1	1
20260312	20270312	99	674	5	1	929.03	1	1	1	1
20250423	20260423	116	675	6	3	1267.36	1	1	1	1
20220116	20230116	108	676	11	2	461.2	1	1	1	1
20230621	20240620	52	677	10	2	489.86	1	1	1	1
20240416	20250416	95	678	8	2	398.54	1	1	1	1
20260316	20270316	79	679	4	1	600.67	1	1	1	1
20251219	20261219	97	680	14	1	239.7	1	1	1	1
20230915	20240914	54	681	15	2	280.45	1	1	1	1
20240527	20250527	111	682	9	2	222.12	1	1	1	1
20260608	20270608	42	683	9	1	268.81	1	1	1	1
20220614	20230614	83	684	1	2	724.9	1	1	1	1
20260106	20270106	114	685	14	1	226.45	1	1	1	1
20251014	20261014	50	686	5	1	635.69	1	1	1	1
20250228	20260228	71	687	4	2	553.65	1	1	1	1
20220317	20230317	88	688	1	2	1189.82	1	1	1	1
20220703	20230703	51	689	3	2	635.08	1	1	1	1
20260330	20270330	60	690	2	1	1709.52	1	1	1	1
20240417	20250417	109	691	14	2	249.25	1	1	1	1
20221220	20231220	39	692	12	2	1399.95	1	1	1	1
20240630	20250630	111	693	4	2	409.83	1	1	1	1
20251226	20261226	48	694	13	1	842.35	1	1	1	1
20250703	20260703	115	695	11	2	272.41	1	1	1	1
20220410	20230410	15	696	8	2	527.82	1	1	1	1
20230706	20240705	45	697	5	2	967.57	1	1	1	1
20241212	20251212	75	698	11	3	435.5	1	1	1	1
20250904	20260904	114	699	4	1	435.64	1	1	1	1
20230616	20240615	6	700	15	2	220.9	1	1	1	1
20260216	20270216	92	701	7	1	455.19	1	1	1	1
20220202	20230202	70	702	11	2	253.92	1	1	1	1
20230404	20240403	34	703	12	2	1459.73	1	1	1	1
20220714	20230714	104	704	6	2	1383.21	1	1	1	1
20221024	20231024	110	705	4	2	766.17	1	1	1	1
20230405	20240404	22	706	5	2	899.2	1	1	1	1
20240726	20250726	62	707	12	2	923.76	1	1	1	1
20241108	20251108	108	708	2	3	979.94	1	1	1	1
20240311	20250311	114	709	3	3	832.34	1	1	1	1
20230204	20240204	87	710	4	2	691.27	1	1	1	1
20260612	20270612	17	711	1	1	751.56	1	1	1	1
20230117	20240117	3	712	11	2	426.86	1	1	1	1
20251113	20261113	13	713	9	1	251.79	1	1	1	1
20220105	20230105	46	714	15	2	191.83	1	1	1	1
20230324	20240323	8	715	13	2	1250.47	1	1	1	1
20240511	20250511	109	716	7	2	546.7	1	1	1	1
20231203	20241202	71	717	1	3	929.81	1	1	1	1
20241013	20251013	53	718	3	2	898.77	1	1	1	1
20250101	20260101	37	719	7	2	492.27	1	1	1	1
20221021	20231021	96	720	7	2	569.53	1	1	1	1
20250807	20260807	45	721	9	1	270.03	1	1	1	1
20250427	20260427	118	722	5	2	655.23	1	1	1	1
20240804	20250804	29	723	13	2	839.62	1	1	1	1
20220103	20230103	54	724	6	2	1084.12	1	1	1	1
20221204	20231204	98	725	3	2	856.88	1	1	1	1
20241221	20251221	108	726	6	2	1294.51	1	1	1	1
20250727	20260727	101	727	9	1	303.7	1	1	1	1
20220909	20230909	52	728	7	2	461.41	1	1	1	1
20250624	20260624	92	729	7	2	628.14	1	1	1	1
20220807	20230807	18	730	9	2	246.03	1	1	1	1
20250928	20260928	119	731	1	1	1246.34	1	1	1	1
20250415	20260415	21	732	12	2	1481.93	1	1	1	1
20220122	20230122	113	733	7	3	484.92	1	1	1	1
20241103	20251103	15	734	9	2	300.72	1	1	1	1
20251019	20261019	70	735	13	1	928.35	1	1	1	1
20241026	20251026	40	736	10	2	555.34	1	1	1	1
20260509	20270509	70	737	9	1	366.43	1	1	1	1
20241011	20251011	11	738	1	2	1131.79	1	1	1	1
20230603	20240602	57	739	12	2	1368.38	1	1	1	1
20231109	20241108	36	740	3	2	834.52	1	1	1	1
20220328	20230328	85	741	10	2	449.15	1	1	1	1
20221124	20231124	114	742	11	2	289.99	1	1	1	1
20260421	20270421	64	743	11	1	315.63	1	1	1	1
20250405	20260405	109	744	2	2	1515.54	1	1	1	1
20220116	20230116	96	745	10	2	712.14	1	1	1	1
20230207	20240207	94	746	7	2	636.08	1	1	1	1
20260519	20270519	118	747	6	1	798.54	1	1	1	1
20260512	20270512	69	748	4	1	738.06	1	1	1	1
20250914	20260914	47	749	15	1	217.27	1	1	1	1
20250820	20260820	105	750	15	1	262.13	1	1	1	1
20240427	20250427	47	751	12	2	1499.94	1	1	1	1
20240509	20250509	52	752	13	3	1156.8	1	1	1	1
20250814	20260814	113	753	5	1	720.23	1	1	1	1
20220630	20230630	51	754	9	3	385.19	1	1	1	1
20220423	20230423	48	755	14	2	240.42	1	1	1	1
20230430	20240429	110	756	5	2	630.49	1	1	1	1
20250103	20260103	83	757	11	2	356.56	1	1	1	1
20260522	20270522	29	758	14	1	283.31	1	1	1	1
20260612	20270612	63	759	4	1	614.6	1	1	1	1
20250730	20260730	110	760	3	1	822.68	1	1	1	1
20231130	20241129	41	761	8	2	365.73	1	1	1	1
20220620	20230620	60	762	10	2	603.28	1	1	1	1
20260417	20270417	56	763	2	1	1709.89	1	1	1	1
20240505	20250505	94	764	2	2	1133.3	1	1	1	1
20250319	20260319	18	765	8	3	497.95	1	1	1	1
20250117	20260117	73	766	15	2	283.45	1	1	1	1
20220512	20230512	37	767	11	2	270.1	1	1	1	1
20250308	20260308	103	768	15	3	185.09	1	1	1	1
20231225	20241224	77	769	12	2	957.76	1	1	1	1
20250226	20260226	86	770	9	2	318.49	1	1	1	1
20240422	20250422	28	771	4	2	605.14	1	1	1	1
20230804	20240803	32	772	2	2	1629.07	1	1	1	1
20260415	20270415	66	773	14	1	255.49	1	1	1	1
20231210	20241209	58	774	3	2	656.74	1	1	1	1
20240613	20250613	51	775	9	2	219.85	1	1	1	1
20241101	20251101	26	776	7	2	447.47	1	1	1	1
20241001	20251001	117	777	1	2	913.86	1	1	1	1
20250202	20260202	88	778	4	2	680.15	1	1	1	1
20240314	20250314	70	779	8	2	467.29	1	1	1	1
20250308	20260308	10	780	8	3	557.73	1	1	1	1
20241218	20251218	74	781	7	2	572.98	1	1	1	1
20230817	20240816	114	782	2	3	1371.81	1	1	1	1
20230513	20240512	78	783	15	2	276.69	1	1	1	1
20221213	20231213	90	784	1	2	1141.74	1	1	1	1
20250913	20260913	49	785	13	1	1033.46	1	1	1	1
20220305	20230305	113	786	2	2	1059.1	1	1	1	1
20240811	20250811	85	787	14	3	276.05	1	1	1	1
20230923	20240922	104	788	15	3	256.68	1	1	1	1
20221023	20231023	71	789	3	3	828.04	1	1	1	1
20230704	20240703	9	790	3	2	921.59	1	1	1	1
20221015	20231015	91	791	14	2	152.14	1	1	1	1
20220830	20230830	93	792	7	2	413.77	1	1	1	1
20220523	20230523	59	793	5	3	620.93	1	1	1	1
20221026	20231026	107	794	1	3	776.84	1	1	1	1
20251113	20261113	8	795	7	1	573.53	1	1	1	1
20220508	20230508	10	796	12	2	1738.47	1	1	1	1
20230811	20240810	85	797	13	2	1004.89	1	1	1	1
20230905	20240904	97	798	9	2	262.31	1	1	1	1
20220530	20230530	29	799	1	2	1162.53	1	1	1	1
20240804	20250804	56	800	9	2	250.39	1	1	1	1
20250305	20260305	65	801	8	2	407.83	1	1	1	1
20231101	20241031	40	802	10	2	768.22	1	1	1	1
20240902	20250902	106	803	5	2	862.84	1	1	1	1
20250127	20260127	59	804	5	2	1065.78	1	1	1	1
20220128	20230128	83	805	9	2	249.43	1	1	1	1
20240108	20250107	4	806	8	2	484.9	1	1	1	1
20230706	20240705	88	807	7	2	387.14	1	1	1	1
20260420	20270420	103	808	9	1	293.26	1	1	1	1
20260402	20270402	27	809	10	1	492.84	1	1	1	1
20260203	20270203	80	810	4	1	764.4	1	1	1	1
20231218	20241217	22	811	12	2	1348.88	1	1	1	1
20251015	20261015	30	812	10	1	816.04	1	1	1	1
20250810	20260810	19	813	8	1	458	1	1	1	1
20240825	20250825	93	814	13	2	771.37	1	1	1	1
20260215	20270215	75	815	7	1	562.12	1	1	1	1
20260425	20270425	53	816	12	1	890.98	1	1	1	1
20240105	20250104	46	817	6	2	1127.47	1	1	1	1
20231211	20241210	36	818	14	2	169.75	1	1	1	1
20220228	20230228	38	819	3	2	612.34	1	1	1	1
20241124	20251124	86	820	4	2	634	1	1	1	1
20240902	20250902	59	821	11	2	416.84	1	1	1	1
20220419	20230419	24	822	10	2	797.83	1	1	1	1
20250925	20260925	109	823	14	1	287.31	1	1	1	1
20240414	20250414	14	824	4	2	791.58	1	1	1	1
20250628	20260628	116	825	12	2	1558.8	1	1	1	1
20230625	20240624	32	826	12	2	992.01	1	1	1	1
20251205	20261205	83	827	11	1	465.75	1	1	1	1
20231205	20241204	66	828	3	3	885.61	1	1	1	1
20251011	20261011	67	829	10	1	520.48	1	1	1	1
20260310	20270310	70	830	5	1	964.85	1	1	1	1
20240728	20250728	33	831	3	2	588.06	1	1	1	1
20230530	20240529	34	832	9	2	243.35	1	1	1	1
20220704	20230704	21	833	2	2	1528.95	1	1	1	1
20220817	20230817	79	834	15	2	297.61	1	1	1	1
20250719	20260719	29	835	8	1	516.42	1	1	1	1
20230211	20240211	104	836	9	2	239.28	1	1	1	1
20220129	20230129	75	837	15	2	190.29	1	1	1	1
20220331	20230331	87	838	9	3	302.96	1	1	1	1
20250604	20260604	99	839	9	3	367.46	1	1	1	1
20240627	20250627	21	840	15	2	226.75	1	1	1	1
20260510	20270510	54	841	3	1	560.73	1	1	1	1
20230404	20240403	15	842	10	2	734.86	1	1	1	1
20220602	20230602	7	843	9	3	327.94	1	1	1	1
20240608	20250608	42	844	6	2	1321.1	1	1	1	1
20241207	20251207	14	845	10	2	716.11	1	1	1	1
20221224	20231224	42	846	1	3	1275.23	1	1	1	1
20240402	20250402	36	847	13	2	994.52	1	1	1	1
20240812	20250812	45	848	13	3	728.44	1	1	1	1
20250927	20260927	28	849	5	1	800.69	1	1	1	1
20250904	20260904	86	850	11	1	356.35	1	1	1	1
20260102	20270102	70	851	6	1	822	1	1	1	1
20240706	20250706	84	852	10	3	620.11	1	1	1	1
20220126	20230126	27	853	4	2	662.2	1	1	1	1
20250430	20260430	5	854	11	3	301.6	1	1	1	1
20250305	20260305	119	855	6	2	1447.06	1	1	1	1
20221115	20231115	2	856	7	2	516.43	1	1	1	1
20250206	20260206	8	857	1	2	1358.19	1	1	1	1
20230306	20240305	110	858	1	2	722.9	1	1	1	1
20230327	20240326	91	859	2	2	1525.26	1	1	1	1
20230520	20240519	22	860	9	2	204.52	1	1	1	1
20240303	20250303	34	861	2	3	1692.52	1	1	1	1
20250907	20260907	26	862	12	1	936.16	1	1	1	1
20220429	20230429	29	863	6	2	1191.07	1	1	1	1
20220207	20230207	59	864	7	3	382.51	1	1	1	1
20220219	20230219	12	865	11	2	434.61	1	1	1	1
20250617	20260617	118	866	3	2	740.01	1	1	1	1
20231120	20241119	53	867	7	2	528.28	1	1	1	1
20230427	20240426	72	868	13	3	1057.97	1	1	1	1
20250803	20260803	87	869	15	1	193.02	1	1	1	1
20231204	20241203	76	870	11	2	474.46	1	1	1	1
20240414	20250414	11	871	7	3	579.8	1	1	1	1
20230226	20240226	69	872	12	2	894.68	1	1	1	1
20230119	20240119	6	873	14	2	204.66	1	1	1	1
20251213	20261213	89	874	15	1	286.45	1	1	1	1
20260211	20270211	92	875	2	1	1293.87	1	1	1	1
20241019	20251019	108	876	12	2	1635.55	1	1	1	1
20220624	20230624	51	877	3	2	773.19	1	1	1	1
20260614	20270614	54	878	13	1	985.32	1	1	1	1
20240515	20250515	13	879	10	2	846.09	1	1	1	1
20220103	20230103	84	880	7	2	635.31	1	1	1	1
20231005	20241004	27	881	6	2	1504.95	1	1	1	1
20220315	20230315	95	882	8	2	445.82	1	1	1	1
20240613	20250613	41	883	12	2	1641.11	1	1	1	1
20241028	20251028	66	884	14	2	235.18	1	1	1	1
20220925	20230925	80	885	5	2	806.92	1	1	1	1
20241009	20251009	53	886	2	2	1637.67	1	1	1	1
20220602	20230602	66	887	11	2	387.19	1	1	1	1
20240526	20250526	92	888	8	2	411.61	1	1	1	1
20260430	20270430	113	889	12	1	1732.93	1	1	1	1
20241001	20251001	19	890	8	2	539.47	1	1	1	1
20260206	20270206	66	891	9	1	381.09	1	1	1	1
20251111	20261111	104	892	1	1	1219.64	1	1	1	1
20250601	20260601	39	893	6	2	1011.57	1	1	1	1
20220801	20230801	57	894	5	2	734.38	1	1	1	1
20260422	20270422	42	895	12	1	1351.83	1	1	1	1
20260603	20270603	58	896	15	1	270.58	1	1	1	1
20230131	20240131	110	897	8	2	455.12	1	1	1	1
20220212	20230212	58	898	1	2	750.78	1	1	1	1
20230127	20240127	55	899	6	2	886.94	1	1	1	1
20250501	20260501	83	900	11	2	339.82	1	1	1	1
20240905	20250905	64	901	9	3	212.5	1	1	1	1
20250102	20260102	95	902	12	3	1690.1	1	1	1	1
20220823	20230823	103	903	1	2	722.82	1	1	1	1
20260306	20270306	13	904	2	1	1094.85	1	1	1	1
20240814	20250814	104	905	3	2	556.57	1	1	1	1
20260327	20270327	96	906	6	1	1358.25	1	1	1	1
20240606	20250606	32	907	6	2	1465.28	1	1	1	1
20220709	20230709	33	908	6	2	1306.03	1	1	1	1
20230526	20240525	12	909	9	2	311.59	1	1	1	1
20250528	20260528	114	910	15	2	323.53	1	1	1	1
20251123	20261123	58	911	5	1	593.06	1	1	1	1
20240922	20250922	115	912	12	2	1718.14	1	1	1	1
20230627	20240626	97	913	12	2	1140.63	1	1	1	1
20260313	20270313	15	914	12	1	1481.37	1	1	1	1
20230704	20240703	109	915	7	3	618.73	1	1	1	1
20241112	20251112	64	916	9	2	291.4	1	1	1	1
20260521	20270521	104	917	9	1	257.31	1	1	1	1
20240815	20250815	109	918	1	2	1344.84	1	1	1	1
20220708	20230708	78	919	2	2	1564.92	1	1	1	1
20241229	20251229	63	920	13	2	1258.72	1	1	1	1
20250924	20260924	103	921	15	1	288.49	1	1	1	1
20240424	20250424	119	922	7	2	495.29	1	1	1	1
20220810	20230810	65	923	4	2	662.63	1	1	1	1
20251104	20261104	92	924	5	1	1061.49	1	1	1	1
20220628	20230628	112	925	10	3	516.75	1	1	1	1
20250812	20260812	89	926	13	1	841.1	1	1	1	1
20220814	20230814	101	927	6	2	1354.76	1	1	1	1
20240410	20250410	104	928	6	3	1175.5	1	1	1	1
20230214	20240214	31	929	15	3	316.82	1	1	1	1
20220629	20230629	85	930	3	2	931.21	1	1	1	1
20260302	20270302	54	931	8	1	391.65	1	1	1	1
20251228	20261228	42	932	14	1	235.67	1	1	1	1
20250204	20260204	7	933	1	2	1093.42	1	1	1	1
20260321	20270321	94	934	7	1	476.9	1	1	1	1
20260621	20270621	46	935	6	1	1306.87	1	1	1	1
20241128	20251128	54	936	9	2	317.04	1	1	1	1
20230917	20240916	73	937	9	2	285.6	1	1	1	1
20251231	20261231	67	938	10	1	578.5	1	1	1	1
20220917	20230917	5	939	10	2	725.12	1	1	1	1
20220323	20230323	4	940	12	2	1506.38	1	1	1	1
20220217	20230217	54	941	13	2	824.64	1	1	1	1
20231105	20241104	14	942	12	2	1295.82	1	1	1	1
20231018	20241017	25	943	3	2	831.45	1	1	1	1
20240326	20250326	41	944	12	3	1018.03	1	1	1	1
20251112	20261112	65	945	4	1	688.72	1	1	1	1
20240829	20250829	99	946	6	2	1150.85	1	1	1	1
20250222	20260222	54	947	6	2	845.8	1	1	1	1
20221226	20231226	58	948	8	3	340.13	1	1	1	1
20230829	20240828	33	949	6	2	853.24	1	1	1	1
20240401	20250401	48	950	4	2	422.98	1	1	1	1
20220706	20230706	43	951	7	2	474.25	1	1	1	1
20220407	20230407	118	952	4	2	408.58	1	1	1	1
20260314	20270314	115	953	11	1	447.03	1	1	1	1
20250819	20260819	49	954	9	1	338.24	1	1	1	1
20240516	20250516	9	955	8	2	312.55	1	1	1	1
20250916	20260916	90	956	5	1	1036.9	1	1	1	1
20260621	20270621	28	957	14	1	281.14	1	1	1	1
20240825	20250825	24	958	15	2	282.3	1	1	1	1
20260307	20270307	109	959	5	1	838.08	1	1	1	1
20220327	20230327	7	960	6	2	1063.14	1	1	1	1
20230426	20240425	35	961	4	2	581.53	1	1	1	1
20220417	20230417	3	962	9	2	280.45	1	1	1	1
20230623	20240622	34	963	2	2	1719.83	1	1	1	1
20230622	20240621	120	964	6	2	1013.54	1	1	1	1
20220814	20230814	77	965	9	2	303.99	1	1	1	1
20220620	20230620	102	966	15	2	330.3	1	1	1	1
20240610	20250610	101	967	14	2	257.2	1	1	1	1
20260517	20270517	21	968	7	1	547.98	1	1	1	1
20220511	20230511	54	969	15	2	239.12	1	1	1	1
20241109	20251109	85	970	8	2	475.44	1	1	1	1
20220810	20230810	101	971	9	2	362.91	1	1	1	1
20250712	20260712	50	972	3	1	619.65	1	1	1	1
20250626	20260626	70	973	11	2	388.87	1	1	1	1
20230331	20240330	111	974	3	3	559.96	1	1	1	1
20260330	20270330	106	975	6	1	1472.18	1	1	1	1
20230325	20240324	117	976	6	2	1278.99	1	1	1	1
20250429	20260429	108	977	8	3	292.49	1	1	1	1
20250116	20260116	90	978	12	2	1009.2	1	1	1	1
20241008	20251008	94	979	4	2	734.28	1	1	1	1
20220508	20230508	90	980	6	2	1173.32	1	1	1	1
20220113	20230113	112	981	3	3	508.82	1	1	1	1
20250813	20260813	20	982	5	1	999.54	1	1	1	1
20220511	20230511	118	983	1	2	897.97	1	1	1	1
20231017	20241016	99	984	7	2	383.62	1	1	1	1
20221210	20231210	4	985	6	2	1035.92	1	1	1	1
20250101	20260101	114	986	5	2	1004.53	1	1	1	1
20241111	20251111	97	987	15	2	242.15	1	1	1	1
20241215	20251215	28	988	6	2	1179.67	1	1	1	1
20240305	20250305	95	989	1	2	841.93	1	1	1	1
20240510	20250510	72	990	6	2	1009.94	1	1	1	1
20240328	20250328	42	991	11	2	278.01	1	1	1	1
20240311	20250311	35	992	15	2	223.34	1	1	1	1
20230718	20240717	13	993	9	2	397.11	1	1	1	1
20240427	20250427	12	994	7	3	455.19	1	1	1	1
20220417	20230417	120	995	13	3	790.8	1	1	1	1
20240620	20250620	68	996	5	2	1066.24	1	1	1	1
20240213	20250212	4	997	14	2	210.51	1	1	1	1
20220722	20230722	104	998	13	2	1023.11	1	1	1	1
20251106	20261106	74	999	11	1	294.73	1	1	1	1
20241116	20251116	74	1000	5	3	990.09	1	1	1	1
\.


--
-- Data for Name: fact_registro_siniestro; Type: TABLE DATA; Schema: seguro_dw_g30124802; Owner: postgres
--

COPY seguro_dw_g30124802.fact_registro_siniestro (sk_fecha_siniestro, sk_fecha_respuesta, sk_dim_cliente, sk_dim_contrato, sk_dim_sucursal, sk_dim_producto, sk_dim_siniestro, cantidad, monto_reconocido, monto_solicitado, id_rechazo) FROM stdin;
20230112	20230219	51	689	4	3	4	1	0	8505.6	SI
20251025	20251123	24	573	5	5	2	1	9105.81	9975.12	NO
20260625	20260707	46	73	2	10	1	1	1740.63	1934.79	NO
20231024	20231124	8	587	5	11	4	1	0	2195.85	SI
20230710	20230816	53	170	6	13	5	1	0	9946.8	SI
20250224	20250310	15	187	5	12	6	1	1853.11	2259.58	NO
20250621	20250626	87	270	1	4	1	1	10281.55	11171.46	NO
20231212	20231224	31	114	8	1	4	1	2126.54	3314.5	NO
20230701	20230713	110	756	4	5	4	1	7761.2	11262.61	NO
20231121	20231214	31	114	8	1	1	1	7987.73	12119.09	NO
20221024	20221122	95	882	5	8	6	1	7722.97	10638.08	NO
20260519	20260526	97	680	5	14	2	1	0	8058.24	SI
20230810	20230820	78	266	7	7	3	1	5596.02	6929.65	NO
20221003	20221020	27	445	8	10	6	1	4471.39	6769.74	NO
20230119	20230210	103	83	8	7	3	1	10315.34	13531.8	NO
20240824	20240912	34	861	2	2	5	1	8535.37	11396.63	NO
20231130	20231228	107	660	6	11	4	1	13402.54	13516.35	NO
20250412	20250504	16	551	7	14	5	1	7417.98	7938.37	NO
20230922	20231005	90	784	6	1	1	1	9030.96	9887.24	NO
20220606	20220621	8	569	5	11	1	1	11579.25	13177.14	NO
20241017	20241112	22	576	2	10	2	1	0	14792.93	SI
20250201	20250315	106	327	1	4	3	1	520.9	614.92	NO
20250921	20250925	115	695	8	11	1	1	0	7680.8	SI
20250124	20250227	14	562	4	6	2	1	10232.39	10902.02	NO
20230414	20230528	31	482	8	1	7	1	7894.8	9080.93	NO
20220919	20221005	11	508	5	6	6	1	10522.21	13236.14	NO
20250127	20250215	104	661	1	14	6	1	5352.5	5725.67	NO
20241004	20241025	57	452	5	15	4	1	1341.76	1417.51	NO
20230210	20230225	96	720	5	7	5	1	5688.58	5957.22	NO
20250609	20250721	47	95	3	7	3	1	7624.05	10780.1	NO
20230926	20231026	105	212	7	4	5	1	0	10972.4	SI
20260414	20260520	114	685	3	14	4	1	0	8142.44	SI
20250810	20250923	108	876	4	12	5	1	0	7939.26	SI
20260326	20260503	94	934	4	7	3	1	0	5164.56	SI
20260621	20260704	46	935	2	6	2	1	7036.48	7598.98	NO
20260603	20260618	52	119	1	2	1	1	8239.44	8814.11	NO
20240825	20240920	82	574	4	13	5	1	6374.94	7890.79	NO
20220112	20220217	25	265	2	10	5	1	0	14634.14	SI
20240828	20240912	34	1	2	1	4	1	1438.36	1628.95	NO
20250105	20250202	19	572	4	3	3	1	1778.52	2416.18	NO
20250928	20251026	19	813	4	8	2	1	0	9793.34	SI
20230416	20230422	86	315	5	5	7	1	0	4622.75	SI
20251022	20251102	33	425	4	15	5	1	13228.97	13973.87	NO
20260415	20260517	32	388	2	3	7	1	9808	9889.96	NO
20260219	20260404	32	388	2	3	5	1	0	13682.47	SI
20260325	20260413	69	295	6	10	4	1	6728.66	9936.72	NO
20260321	20260406	25	326	2	13	6	1	8985.24	13086.9	NO
20230509	20230618	51	877	4	3	7	1	10640.67	10949.13	NO
20231028	20231128	74	340	1	1	1	1	1654.7	2151.74	NO
20260528	20260708	103	808	8	9	2	1	4022.54	4497.52	NO
20260129	20260311	104	892	1	1	2	1	0	10724.29	SI
20230523	20230601	44	246	8	6	4	1	4824.5	5140.57	NO
20241011	20241114	28	771	3	4	3	1	1380.98	1968.36	NO
20240302	20240412	91	62	4	5	2	1	8724.53	10892.23	NO
20251217	20251221	119	731	1	1	3	1	4688.31	5139.83	NO
20241101	20241107	106	586	1	1	4	1	4592.9	7127.02	NO
20260424	20260602	95	16	5	4	7	1	3734.13	4957.33	NO
20230329	20230410	110	705	4	4	3	1	8077.83	11469	NO
20240213	20240220	99	298	2	14	2	1	0	4797.51	SI
20250918	20251030	87	270	1	4	3	1	0	2697.21	SI
20241214	20241217	55	316	1	8	5	1	10156.59	13521.35	NO
20220713	20220807	102	966	5	15	1	1	6003.74	7511.64	NO
20230309	20230415	20	67	4	15	1	1	0	10682.92	SI
20221029	20221109	117	588	3	6	7	1	4959.84	5528.44	NO
20231024	20231207	22	405	2	1	7	1	10072.98	13879.65	NO
20231013	20231125	34	1	2	1	3	1	5568.93	8331.79	NO
20230630	20230715	57	739	5	12	5	1	7287.92	11638.09	NO
20260522	20260625	54	931	5	8	5	1	8616.83	11761.06	NO
20230511	20230624	37	605	1	11	6	1	7477.91	10309.75	NO
20250728	20250731	72	512	3	1	5	1	0	12948.23	SI
20241021	20241025	35	992	2	15	7	1	5890.18	6324.4	NO
20241019	20241024	87	324	1	5	4	1	8295.42	12294.85	NO
20221104	20221107	45	9	8	2	1	1	8597.78	13522.24	NO
20230311	20230330	111	629	4	1	7	1	1048.91	1654.49	NO
20241205	20241229	44	666	8	8	2	1	1206.03	1234.19	NO
20250512	20250518	7	933	2	1	3	1	0	10774.93	SI
20260315	20260319	93	87	7	3	3	1	0	11851.75	SI
20260510	20260617	25	627	2	2	5	1	5048.39	5641.68	NO
20250226	20250315	27	91	8	2	1	1	0	11663.33	SI
20251208	20251221	114	986	3	5	2	1	6242.66	9582.83	NO
20231106	20231124	33	949	4	6	4	1	5772.69	7320.9	NO
20240422	20240430	106	517	1	1	1	1	7553.09	8832.16	NO
20221004	20221101	5	649	3	12	1	1	7165.91	11664.76	NO
20240814	20240820	106	375	1	8	5	1	6025.82	6140.07	NO
20260623	20260807	5	502	3	14	3	1	7843.89	9350.99	NO
20230908	20230925	112	504	5	3	6	1	6652	8477.1	NO
20260419	20260504	32	388	2	3	3	1	0	6799.25	SI
20230901	20230908	35	473	2	3	2	1	1210.96	1705.89	NO
20221207	20221223	119	438	1	1	1	1	0	13193.23	SI
20240918	20241004	11	871	5	7	6	1	4999.34	5959	NO
20250522	20250606	83	900	5	11	5	1	11121.4	12559.04	NO
20250514	20250531	41	364	1	15	7	1	0	3383.5	SI
20260609	20260708	28	668	3	5	7	1	8918.94	10837.25	NO
20231216	20240117	34	1	2	1	4	1	4879.05	5626.93	NO
20250308	20250330	108	726	4	6	4	1	2538.99	3442.04	NO
20251017	20251106	65	464	4	2	6	1	2552.74	3869.73	NO
20230119	20230125	47	321	3	11	2	1	10519.2	11927.97	NO
20241202	20241214	40	557	4	13	1	1	6448.73	10385.05	NO
20240418	20240531	33	949	4	6	1	1	10678.37	12948.07	NO
20231207	20231220	97	547	5	2	3	1	8984.82	13087.75	NO
20250617	20250713	82	299	4	11	1	1	6390.63	8447.4	NO
20250831	20251010	67	32	3	2	3	1	5905.64	7840.36	NO
20260611	20260718	8	110	5	13	3	1	0	5292.55	SI
20241109	20241206	108	77	4	12	1	1	12806.12	13112.83	NO
20231221	20240104	41	643	1	7	2	1	0	14211.14	SI
20251103	20251124	5	502	3	14	4	1	10238.33	14800.84	NO
20230128	20230218	8	569	5	11	6	1	5015.48	8043.32	NO
20260113	20260211	80	103	4	6	4	1	4349.03	4413.11	NO
20230810	20230826	94	746	4	7	6	1	3224.2	4754.47	NO
20221202	20221218	45	9	8	2	5	1	4802.21	6042.19	NO
20231020	20231110	119	255	1	15	7	1	1216.66	1833.45	NO
20240109	20240126	99	298	2	14	6	1	4958.86	6477.24	NO
20251108	20251218	4	296	3	3	1	1	1238.21	1933.36	NO
20250304	20250329	108	44	4	3	2	1	556.33	753.36	NO
20260505	20260607	87	869	1	15	5	1	0	9262.42	SI
20230219	20230303	113	786	1	2	6	1	0	9769.1	SI
20250322	20250430	97	987	5	15	2	1	4167.47	5576.72	NO
20250515	20250624	7	609	2	1	2	1	6103.36	6234.83	NO
20230107	20230126	86	607	5	5	4	1	10312.39	13581	NO
20230709	20230814	110	705	4	4	4	1	5337.9	6567.27	NO
20250728	20250911	73	766	4	15	7	1	5409	7038.14	NO
20230517	20230622	31	929	8	15	3	1	1664.14	2572.35	NO
20240205	20240222	66	828	8	3	6	1	2188.01	2777	NO
20231011	20231106	117	415	3	5	7	1	1560.66	2324.37	NO
20240905	20240911	35	992	2	15	4	1	0	14737.54	SI
20220504	20220525	30	645	7	7	4	1	0	7247.54	SI
20221114	20221201	100	25	7	5	7	1	0	1328.11	SI
20260123	20260216	74	999	1	11	6	1	0	8752.9	SI
20240731	20240908	106	517	1	1	1	1	415.15	510.49	NO
20240518	20240616	78	503	7	6	5	1	0	5788.37	SI
20220929	20221019	9	150	4	4	1	1	0	11527.55	SI
20250203	20250226	56	800	6	9	3	1	0	11780.59	SI
20231130	20240112	33	162	4	14	1	1	2939.94	3134.84	NO
20260510	20260607	92	701	2	7	2	1	0	1699.67	SI
20220727	20220802	70	702	3	11	7	1	4690.53	4941.56	NO
20260420	20260509	33	460	4	12	1	1	8676.67	9060.2	NO
20240429	20240520	73	15	4	3	5	1	9643.82	12805.73	NO
20241231	20250213	65	429	4	10	1	1	9301.06	11543.24	NO
20220725	20220902	113	584	1	9	7	1	0	14196.39	SI
20250815	20250929	40	736	4	10	4	1	6140.2	6555.07	NO
20250405	20250416	44	666	8	8	4	1	533.39	720.66	NO
20231220	20240102	63	471	3	14	6	1	14456.16	14804.97	NO
20260616	20260715	90	27	6	3	1	1	3653.01	4323.48	NO
20240914	20240926	32	42	2	7	6	1	1679.76	2226.98	NO
20240730	20240805	21	840	2	15	4	1	11141.03	13348.17	NO
20230710	20230718	92	17	2	5	4	1	10024.9	10613.36	NO
20250222	20250305	106	375	1	8	4	1	8351.87	13243.58	NO
20250602	20250608	112	402	5	13	1	1	8893.29	14573.75	NO
20221104	20221125	72	293	3	4	2	1	0	4754.35	SI
20250704	20250807	92	729	2	7	6	1	5395.96	7684.81	NO
20230428	20230501	102	411	5	6	3	1	6076.25	7042	NO
20260517	20260603	54	841	5	3	5	1	1211.43	1386.1	NO
20231224	20240118	102	411	5	6	6	1	0	5314.76	SI
20250204	20250215	93	23	7	10	3	1	0	14114.79	SI
20231107	20231203	116	491	7	6	2	1	8059.7	9242.35	NO
20250201	20250315	95	989	5	1	4	1	0	3136.24	SI
20230430	20230515	72	293	3	4	6	1	8599.01	9414.34	NO
20241003	20241013	21	93	2	6	3	1	1127.93	1358.23	NO
20260320	20260424	67	938	3	10	3	1	4586.89	5186.43	NO
20250927	20251025	23	665	5	9	3	1	6654.56	10357.72	NO
20230320	20230426	105	52	7	8	3	1	4284.8	5053.48	NO
20260623	20260715	63	759	3	4	4	1	0	11870.52	SI
20240703	20240721	13	567	4	12	6	1	0	10914.42	SI
20260131	20260216	90	276	6	10	5	1	12299.19	14356.19	NO
20240208	20240226	53	867	6	7	3	1	0	13100.14	SI
20230401	20230418	82	156	4	2	6	1	3275.08	3393.2	NO
20230605	20230613	94	261	4	9	1	1	6492.35	9305.41	NO
20260628	20260812	15	229	5	2	1	1	0	13966.7	SI
20230203	20230320	91	791	4	14	6	1	0	8468.52	SI
20231102	20231112	85	797	7	13	7	1	2751.09	3161.03	NO
20230620	20230730	69	872	6	12	2	1	0	9077.44	SI
20260605	20260717	100	113	7	4	6	1	7626.01	10003.35	NO
20260313	20260323	40	481	4	2	6	1	8058.22	10149.11	NO
20250428	20250516	89	510	3	2	3	1	8663.16	9317.71	NO
20230826	20230915	41	643	1	7	4	1	11190.19	13833.77	NO
20260627	20260809	70	127	3	4	7	1	2679.58	3795.84	NO
20250630	20250714	3	427	3	8	4	1	1490.62	2449.02	NO
20230804	20230905	10	233	7	9	2	1	2079.15	2728.37	NO
20250121	20250129	60	613	6	1	3	1	0	12434.16	SI
20260508	20260615	103	921	8	15	1	1	0	2992.63	SI
20260314	20260407	40	180	4	12	7	1	0	7230.25	SI
20230120	20230222	87	366	1	8	2	1	9314.57	9329.13	NO
20241106	20241210	46	817	2	6	7	1	1594.03	1871.61	NO
20230403	20230510	107	660	6	11	3	1	6524.33	7804.33	NO
20240426	20240606	106	517	1	1	7	1	0	11546.38	SI
20240506	20240617	117	415	3	5	5	1	9229.57	13349.62	NO
20260417	20260513	66	773	8	14	5	1	11886.62	13860.13	NO
20250326	20250503	20	646	4	3	4	1	3833.05	4747.89	NO
20230921	20231101	7	575	2	6	4	1	11350.85	11633.29	NO
20240505	20240518	105	212	7	4	2	1	0	12233.97	SI
20240808	20240903	73	15	4	3	6	1	4325.87	6501.01	NO
20241021	20241028	87	324	1	5	7	1	7192.42	7433.48	NO
20231203	20240112	59	650	3	6	4	1	6935.06	10069.38	NO
20250910	20251011	89	926	3	13	1	1	14593.64	14927.89	NO
20260623	20260707	48	694	1	13	1	1	0	14283.92	SI
20250730	20250906	76	6	2	1	2	1	9201.49	14204.23	NO
20251007	20251016	19	572	4	3	7	1	2983.42	3771.48	NO
20230428	20230527	104	365	1	1	7	1	8933.38	10796.95	NO
20251021	20251030	15	734	5	9	2	1	13991.36	14309.78	NO
20240804	20240825	13	383	4	5	1	1	0	4572.06	SI
20240907	20241017	19	354	4	4	6	1	4551.19	5786.12	NO
20240320	20240430	54	681	5	15	7	1	6237.62	7728.5	NO
20260420	20260423	68	294	8	15	6	1	0	2382.87	SI
20260630	20260805	24	50	5	9	6	1	2367.9	2449.66	NO
20250428	20250529	70	544	3	6	7	1	3345.25	4753.33	NO
20221118	20221125	59	864	3	7	3	1	6261.74	9638.7	NO
20250826	20250904	1	352	2	10	4	1	5099.45	5432.58	NO
20240621	20240729	55	396	1	4	3	1	2969.18	4467.97	NO
20251027	20251129	118	722	2	5	6	1	2611.73	4117.25	NO
20230105	20230128	92	17	2	5	2	1	7174.6	11028.55	NO
20260427	20260503	79	88	2	8	2	1	0	5885.14	SI
20230418	20230515	101	971	8	9	2	1	7078.52	11387.32	NO
20250409	20250507	55	316	1	8	7	1	0	5916.76	SI
20250309	20250324	64	901	3	9	5	1	1824.24	2077.07	NO
20250126	20250307	103	132	8	11	3	1	11956.51	12867.27	NO
20221203	20230115	31	570	8	6	4	1	6554.36	7830.2	NO
20260407	20260522	21	732	2	12	4	1	3722.02	5406.19	NO
20241211	20241231	17	281	8	12	5	1	11955.83	12076.29	NO
20240818	20240906	42	844	6	6	3	1	0	10543.47	SI
20240330	20240511	29	209	1	7	2	1	0	2652.77	SI
20230415	20230526	117	588	3	6	6	1	4468.59	6034.34	NO
20260621	20260714	70	737	3	9	1	1	4387.03	6155.07	NO
20251029	20251201	87	430	1	13	7	1	5465.95	6751.29	NO
20221126	20221212	85	930	7	3	3	1	2455.48	3385.5	NO
20241007	20241025	104	268	1	6	7	1	1376.55	1800.48	NO
20260614	20260723	15	914	5	12	3	1	8547.44	9317.25	NO
20230813	20230831	101	927	8	6	2	1	0	9570.16	SI
20260604	20260714	17	515	8	1	5	1	0	13750.86	SI
20230718	20230723	98	556	8	8	6	1	3717.61	4721.15	NO
20221120	20221212	113	733	1	7	7	1	8172.25	9829.03	NO
20260326	20260504	37	43	1	2	6	1	8362.14	9844.76	NO
20240921	20241029	104	369	1	5	2	1	7624.24	11082.34	NO
20240822	20240827	2	441	6	14	4	1	0	6891.07	SI
20260117	20260201	75	536	2	14	6	1	8190.41	13114.83	NO
20240417	20240508	109	179	4	10	1	1	5347.44	5732.37	NO
20240731	20240905	82	20	4	15	3	1	7623.74	9065.3	NO
20220728	20220801	5	649	3	12	6	1	0	9077.73	SI
20241115	20241211	58	392	7	12	1	1	4433.39	4553.07	NO
20240814	20240912	96	224	5	8	2	1	0	11212.98	SI
20251007	20251030	108	977	4	8	2	1	9129.17	12004.37	NO
20251119	20251221	82	299	4	11	4	1	9080.64	9106.88	NO
20260128	20260204	97	451	5	2	4	1	4455.54	5163.52	NO
20260427	20260521	64	743	3	11	5	1	1256.22	1483.67	NO
20230306	20230318	102	966	5	15	2	1	1585.26	2196.93	NO
20231011	20231104	20	21	4	8	4	1	0	3668.67	SI
20250725	20250813	118	722	2	5	3	1	0	14190.1	SI
20250410	20250507	119	855	1	6	6	1	0	13079.73	SI
20260614	20260619	63	232	3	9	2	1	6450.47	10410.65	NO
20260517	20260609	100	113	7	4	3	1	0	597.04	SI
20260625	20260718	79	88	2	8	4	1	0	10007.15	SI
20230220	20230302	31	158	8	8	7	1	0	12567.37	SI
20250711	20250814	82	299	4	11	2	1	8774.88	10632.55	NO
20240903	20240923	60	613	6	1	1	1	5968.58	8926.47	NO
20230403	20230411	78	919	7	2	5	1	6407.86	7705.81	NO
20250101	20250107	89	565	3	15	5	1	7335.55	8037.39	NO
20241219	20241223	10	624	7	10	4	1	8842.99	9043.4	NO
20240126	20240219	102	84	5	12	5	1	5722.74	6161.57	NO
20230703	20230707	104	704	1	6	7	1	8533.64	10502.48	NO
20230705	20230717	97	355	5	13	4	1	459.35	718.62	NO
20251031	20251205	28	849	3	5	3	1	5915.86	6772.43	NO
20221015	20221029	27	445	8	10	6	1	7629.1	12016.86	NO
20250425	20250510	83	757	5	11	1	1	7551.41	12486.91	NO
20230501	20230529	20	21	4	8	6	1	0	4652.24	SI
20251224	20260118	26	131	5	2	6	1	3605.39	3662.8	NO
20251210	20251222	56	623	6	12	2	1	0	13034.11	SI
20250119	20250127	15	126	5	1	2	1	1112.77	1554.56	NO
20241003	20241026	60	286	6	8	1	1	0	7651.1	SI
20260414	20260521	99	507	2	8	7	1	10299.09	14196.06	NO
20221102	20221204	77	965	1	9	3	1	1244.26	1630.65	NO
20250114	20250221	24	958	5	15	7	1	10641.46	11914.98	NO
20240722	20240815	32	907	2	6	2	1	11162.42	14064.72	NO
20240925	20241015	71	717	5	1	7	1	0	13522.41	SI
20260216	20260303	40	481	4	2	6	1	5440.54	8841.43	NO
20251231	20260107	89	926	3	13	4	1	8252.93	12521.66	NO
20250227	20250401	37	719	1	7	3	1	13193.91	13380	NO
20240306	20240320	117	976	3	6	3	1	0	8170.57	SI
20230525	20230605	86	315	5	5	2	1	1068.32	1768.16	NO
20250414	20250510	51	532	4	6	2	1	0	12047.12	SI
20240912	20240924	30	148	7	15	3	1	695.49	1144.05	NO
20240110	20240211	53	867	6	7	6	1	9176.25	10393.31	NO
20250709	20250810	100	406	7	8	1	1	5171.65	5176.42	NO
20240515	20240617	10	624	7	10	7	1	4739.94	4995.63	NO
20240228	20240405	40	802	4	10	5	1	0	2675.65	SI
20240826	20241001	111	693	4	4	4	1	3299.25	3800.68	NO
20230613	20230719	86	315	5	5	1	1	12306.16	14274.26	NO
20220430	20220516	52	216	1	13	2	1	10244.7	11944.99	NO
20240628	20240807	51	775	4	9	4	1	0	2523.17	SI
20260115	20260206	25	326	2	13	5	1	4485.29	6870.37	NO
20240111	20240122	11	358	5	11	2	1	10235.53	11075.07	NO
20260704	20260728	46	935	2	6	2	1	6004.89	9778.19	NO
20240714	20240802	88	218	7	4	7	1	5631.74	8474.34	NO
20240109	20240118	34	832	2	9	2	1	9622.1	10074	NO
20260109	20260115	39	371	3	15	4	1	4736.2	6294.35	NO
20230930	20231020	117	976	3	6	3	1	467.83	622.73	NO
20260704	20260727	4	533	3	15	2	1	2995.44	4684.28	NO
20240824	20240930	19	519	4	12	7	1	7659.06	12356.07	NO
20240118	20240129	35	473	2	3	7	1	4609.23	4978.54	NO
20260430	20260530	42	895	6	12	4	1	10395.21	12041.6	NO
20231216	20231225	51	480	4	3	3	1	0	7071.72	SI
20250828	20250925	17	308	8	3	5	1	10357.6	14013.35	NO
20260529	20260713	89	874	3	15	5	1	0	10609.46	SI
20220425	20220531	70	702	3	11	3	1	0	12626.82	SI
20221004	20221010	15	696	5	8	7	1	5296.22	5794.16	NO
20260428	20260513	66	891	8	9	4	1	1815.06	2301.59	NO
20251101	20251208	1	352	2	10	5	1	979.35	1103.18	NO
20260404	20260505	118	247	2	9	3	1	4891.63	6367.54	NO
20230121	20230227	4	985	3	6	7	1	1090.35	1763.85	NO
20230206	20230224	10	531	7	2	7	1	0	6920.64	SI
20260512	20260516	108	128	4	8	7	1	0	14319.58	SI
20231201	20231226	34	963	2	2	4	1	0	12998.47	SI
20240715	20240723	113	474	1	2	6	1	7145.13	10699.25	NO
20260626	20260703	34	633	2	15	4	1	0	9681.32	SI
20260331	20260406	92	553	2	1	3	1	8875.64	11656.82	NO
20220831	20220924	34	331	2	1	7	1	8222.18	8683.37	NO
20230313	20230422	7	575	2	6	2	1	546.59	555.04	NO
20260604	20260619	98	129	8	5	1	1	9795.22	12380.55	NO
20260705	20260806	54	841	5	3	3	1	6984.32	7344.62	NO
20260413	20260421	106	975	1	6	4	1	3000.23	4562.78	NO
20240830	20241001	32	907	2	6	1	1	9188.27	14005.12	NO
20260319	20260425	50	686	2	5	4	1	8061.52	12928.3	NO
20260123	20260201	69	295	6	10	5	1	13135.22	13506.77	NO
20241029	20241213	93	351	7	4	1	1	0	12803.87	SI
20241013	20241102	53	867	6	7	1	1	6406.47	10452.41	NO
20241218	20250110	8	439	5	4	2	1	2218.94	3431.42	NO
20260215	20260309	8	110	5	13	5	1	6734.53	10552.54	NO
20240713	20240720	48	950	1	4	1	1	0	1349.44	SI
20250905	20251020	19	572	4	3	3	1	14562.93	14692.4	NO
20250805	20250813	28	988	3	6	1	1	7986.19	10487.67	NO
20250206	20250305	94	979	4	4	1	1	8148.42	12997.19	NO
20250909	20250926	86	362	5	3	5	1	0	3233.61	SI
20220806	20220810	38	819	1	3	3	1	0	12428.2	SI
20260116	20260220	109	585	4	13	3	1	1571.04	2115.18	NO
20220814	20220818	66	887	8	11	4	1	2744.15	4396.62	NO
20230405	20230504	54	625	5	15	7	1	0	692.94	SI
20250703	20250808	89	595	3	7	7	1	3674.75	3917.76	NO
20230327	20230418	2	505	6	1	2	1	1856.68	2172.49	NO
20230723	20230809	120	195	3	11	1	1	7617.12	9023.65	NO
20260512	20260517	18	226	6	13	4	1	13076.79	13593.93	NO
20230920	20230930	25	215	2	5	1	1	991.08	1538.62	NO
20240307	20240404	13	63	4	11	5	1	11581.4	13031.74	NO
20250302	20250315	56	235	6	9	2	1	0	5651.78	SI
20250511	20250608	21	840	2	15	4	1	0	13870.83	SI
20260523	20260601	21	968	2	7	4	1	12057.58	14483.23	NO
20250325	20250417	90	125	6	3	4	1	10796.76	13631.85	NO
20250501	20250613	114	367	3	8	1	1	5450.26	6276.15	NO
20260531	20260620	115	173	8	2	2	1	6600.78	7791.61	NO
20260526	20260531	44	593	8	15	7	1	4255	5064	NO
20240925	20241004	70	165	3	7	2	1	0	7341.22	SI
20250707	20250716	7	96	2	9	4	1	4751	6345.7	NO
20240404	20240421	74	545	1	14	7	1	7479.52	7575.07	NO
20260619	20260707	96	906	5	6	2	1	5570.67	7082.25	NO
20260605	20260615	90	276	6	10	6	1	8293.61	9470.51	NO
20240120	20240305	91	859	4	2	3	1	1102	1200.93	NO
20240201	20240227	7	530	2	4	1	1	5672.84	7650.5	NO
20260612	20260621	56	763	6	2	1	1	5858.91	8000.28	NO
20220525	20220624	63	106	3	12	2	1	10719.51	11309.52	NO
20251020	20251119	11	99	5	6	2	1	6316.27	9581.67	NO
20230409	20230514	77	965	1	9	6	1	10148.5	10554.27	NO
20260104	20260121	110	760	4	3	6	1	0	5394.95	SI
20250915	20251022	7	933	2	1	4	1	9896.02	12872.44	NO
20220417	20220511	8	569	5	11	4	1	0	8710.57	SI
20241103	20241212	57	449	5	12	6	1	10604.1	12610.81	NO
20250308	20250416	86	820	5	4	2	1	5366.63	7588.02	NO
20260315	20260407	42	932	6	14	3	1	5412.83	7672.69	NO
20250413	20250522	4	267	3	8	4	1	407.38	567.42	NO
20260612	20260616	109	823	4	14	3	1	0	7326.75	SI
20230318	20230422	104	365	1	1	2	1	0	4817.06	SI
20250922	20251101	73	111	4	14	4	1	7936.5	8372.96	NO
20241103	20241130	36	528	4	3	7	1	3249.97	3351.86	NO
20221116	20221220	75	307	2	15	3	1	2896.26	3693.6	NO
20240429	20240531	113	311	1	7	4	1	954.63	1571.53	NO
20260623	20260707	102	374	5	2	5	1	0	6815.42	SI
20240527	20240629	4	997	3	14	3	1	13309.89	14496.1	NO
20230621	20230804	11	591	5	11	3	1	11967.97	14999.54	NO
20230428	20230527	29	799	1	1	4	1	2389.58	2987.09	NO
20230921	20230930	54	540	5	10	7	1	0	4775.28	SI
20250613	20250703	65	429	4	10	3	1	0	12035.32	SI
20240618	20240704	46	155	2	2	7	1	8628.21	9550.98	NO
20221219	20221222	83	684	5	1	1	1	590.25	897.61	NO
20241007	20241014	93	351	7	4	5	1	4353.83	4597.46	NO
20250709	20250802	118	866	2	3	6	1	6341.97	10146.7	NO
20241206	20241228	73	444	4	13	4	1	4795.15	7102.24	NO
20260407	20260515	102	228	5	6	4	1	6539.04	7063.38	NO
20250831	20251001	115	912	8	12	6	1	9571.93	14797.58	NO
20260301	20260312	80	103	4	6	7	1	12528.17	13909.77	NO
20241019	20241127	59	821	3	11	3	1	6132.26	8142.79	NO
20250304	20250317	90	125	6	3	4	1	2143.41	3155.95	NO
20250616	20250627	71	687	5	4	6	1	2755.1	4291.24	NO
20220504	20220613	56	602	6	12	5	1	9160.54	10577.99	NO
20251030	20251119	102	374	5	2	2	1	6746.33	7041.6	NO
20251008	20251105	61	250	5	9	4	1	0	1456.27	SI
20240626	20240802	107	234	6	6	3	1	852.6	1047.59	NO
20260415	20260514	23	300	5	7	4	1	0	7875.08	SI
20260228	20260324	65	801	4	8	2	1	2533.9	3322.05	NO
20241109	20241211	72	304	3	3	2	1	0	2018.06	SI
20250615	20250714	54	947	5	6	2	1	3681.99	4581.7	NO
20260425	20260603	11	99	5	6	7	1	6725.91	9373.19	NO
20240423	20240516	85	797	7	13	2	1	6300.31	8393.19	NO
20260606	20260717	2	24	6	8	1	1	9000.97	10510.85	NO
20260413	20260417	27	809	8	10	2	1	1121.34	1706.54	NO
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

\unrestrict 53D1dm925CNXA8eKtMfxUqz1WuaQIB77W1OJmrhbQ8EQoUAGdc0fYBuudkjZLBi

