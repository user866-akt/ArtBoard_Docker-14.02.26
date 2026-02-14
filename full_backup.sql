--
-- PostgreSQL database dump
--

-- Dumped from database version 17.5
-- Dumped by pg_dump version 17.5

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: boards; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.boards (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    description text,
    user_id integer,
    is_private boolean DEFAULT false,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.boards OWNER TO postgres;

--
-- Name: boards_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.boards_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.boards_id_seq OWNER TO postgres;

--
-- Name: boards_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.boards_id_seq OWNED BY public.boards.id;


--
-- Name: comment_board; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.comment_board (
    id bigint NOT NULL,
    comment_id bigint NOT NULL,
    board_id bigint NOT NULL
);


ALTER TABLE public.comment_board OWNER TO postgres;

--
-- Name: comment_board_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.comment_board_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.comment_board_id_seq OWNER TO postgres;

--
-- Name: comment_board_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.comment_board_id_seq OWNED BY public.comment_board.id;


--
-- Name: comments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.comments (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    comment_text text NOT NULL,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.comments OWNER TO postgres;

--
-- Name: comments_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.comments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.comments_id_seq OWNER TO postgres;

--
-- Name: comments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.comments_id_seq OWNED BY public.comments.id;


--
-- Name: pin_board; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pin_board (
    id bigint NOT NULL,
    pin_id integer,
    board_id integer
);


ALTER TABLE public.pin_board OWNER TO postgres;

--
-- Name: pin_board_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.pin_board_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pin_board_id_seq OWNER TO postgres;

--
-- Name: pin_board_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.pin_board_id_seq OWNED BY public.pin_board.id;


--
-- Name: pins; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pins (
    id bigint NOT NULL,
    title character varying(127),
    description text,
    image_url character varying NOT NULL,
    user_id integer,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    category character varying(63),
    artwork_author character varying
);


ALTER TABLE public.pins OWNER TO postgres;

--
-- Name: pins_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.pins_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pins_id_seq OWNER TO postgres;

--
-- Name: pins_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.pins_id_seq OWNED BY public.pins.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    email character varying(31) NOT NULL,
    password_hash character varying NOT NULL,
    username character varying(31) NOT NULL
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: boards id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.boards ALTER COLUMN id SET DEFAULT nextval('public.boards_id_seq'::regclass);


--
-- Name: comment_board id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comment_board ALTER COLUMN id SET DEFAULT nextval('public.comment_board_id_seq'::regclass);


--
-- Name: comments id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comments ALTER COLUMN id SET DEFAULT nextval('public.comments_id_seq'::regclass);


--
-- Name: pin_board id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pin_board ALTER COLUMN id SET DEFAULT nextval('public.pin_board_id_seq'::regclass);


--
-- Name: pins id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pins ALTER COLUMN id SET DEFAULT nextval('public.pins_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: boards; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.boards (id, name, description, user_id, is_private, created_at) FROM stdin;
9	Русский пейзаж	Картины русских художников в стиле "пейзаж"	10	f	2025-10-28 12:44:42.756143
10	Эпоха возрождения	Произведения эпохи возрождения	10	f	2025-10-28 12:46:38.632191
11	Европейский пейзаж		10	f	2025-10-28 12:47:11.883725
12	доска	efew	13	f	2025-11-01 08:41:53.563036
\.


--
-- Data for Name: comment_board; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.comment_board (id, comment_id, board_id) FROM stdin;
11	11	9
14	14	10
\.


--
-- Data for Name: comments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.comments (id, user_id, comment_text, created_at) FROM stdin;
11	11	Комментарий	2025-10-28 12:48:44.178684
14	11	1	2025-10-31 18:02:06.460007
\.


--
-- Data for Name: pin_board; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pin_board (id, pin_id, board_id) FROM stdin;
105	26	9
106	28	9
107	29	9
108	30	9
109	25	9
110	24	9
111	27	9
112	23	9
113	17	10
114	18	10
115	33	11
116	31	11
117	32	11
119	31	12
\.


--
-- Data for Name: pins; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pins (id, title, description, image_url, user_id, created_at, category, artwork_author) FROM stdin;
19	Наполеон на перевале Сен-Бернар	Произведение было создано в период, когда Наполеон был первым консулом Французской республики, поэтому портрет генерала сильно идеализирован, а композиция предельно театрализована. Иными словами, картина эта создавалась не как изображение конкретного эпизода военного похода, а в качестве портрета романтического героя.\r\n\r\nРомантическую приподнятость придаёт полотну, композиция которого смело развёрнута по диагонали, природный фон: конь вздыблен (по образу и подобию «Медного всадника»[3][4]), кругом крутые горные обрывы, снега, дует сильный ветер и царит непогода. Внизу, если приглядеться, можно увидеть высеченные на камнях имена трёх великих полководцев, которые проходили этой дорогой, — это Ганнибал, Карл Великий и сам Бонапарт.\r\n\r\nНа конном портрете «Бонапарт на перевале Сен-Бернар» первый консул Франции представлен как вождь, бросающий вызов природе. В мае 1800 года генерал Бонапарт возглавил переход Итальянской армии через перевал Сен-Бернар высоко в Альпах. В этой картине академический метод с тщательной проработкой деталей, светотеневой моделировкой формы, «гладкой манерой» живописи и тонкостью цветовых отношений впервые во французском искусстве органично соединяется с романтическим содержанием. Давид выступает здесь в качестве родоначальника нового художественного направления: романтизма.	https://res.cloudinary.com/donqkiapi/image/upload/v1761642924/artboard/pins/artboard/1761642894871_Jacques_Louis_David_-_Bonaparte_franchissant_le_Grand_Saint-Bernard%2C_20_mai_1800_-_Google_Art_Project.jpg.jpg	10	2025-10-28 12:15:27.843419	История	Жак Луи Давид
20	Клятва Горациев	«Клятва Горациев» (фр. Le Serment des Horaces) — картина французского живописца Жака Луи Давида, написанная им в 1784 году в Риме. В следующем году картина была выставлена в Париже и принесла небывалый успех художнику. «Клятва Горациев» стала одним из ярких проявлений формировавшейся в то время школы французского антикизирующего неоклассицизма. Она была написана за несколько лет до начала французской революции, но отразила патриотические настроения того времени в классицистических формах, связанных с республиканской историей Древнего Рима.\r\n\r\nКартина является частью собрания Людовика XVI и в настоящее время находится в 75-м зале на 1-м этаже галереи Денон в Лувре.	https://res.cloudinary.com/donqkiapi/image/upload/v1761643291/artboard/pins/artboard/1761643292425_Le_Serment_des_Horaces_-_Jacques-Louis_David_-_Mus%C3%A9e_du_Louvre_Peintures_INV_3692_%3B_MR_1432.jpg.jpg	10	2025-10-28 12:21:33.818574	История	Жак Луи Давид
18	Мона Лиза	Дата создания: 1506-1517 годы\r\n\r\nРазмеры: 77 х 53 сантиметра\r\n\r\nМесто нахождения: Музей Лувр (Париж, Франция)\r\n\r\n«Мону Лизу» можно смело назвать самой известной картиной на планете Земля. Завораживающая улыбка этой женщины очаровывала людей с тех самых пор, как Леонардо да Винчи в 1517 году перестал работать над ней. Как предполагается, он так и не закончил сие замечательное произведение искусства.\r\n\r\nНаиболее распространённая теория заключается в том, что на ней изображена итальянская дворянка Лиза Герардини, хотя да Винчи так и не сумел доставить работу этой женщине. После того, как в XVI веке её приобрёл король Франции – Франциск I – картина переехала на территорию Франции. А начиная с 1797 года она выставляется в парижском Музее Лувр, конечно же, за вычетом того периода, когда в начале XX столетия она была украдена, но впоследствии всё же благополучно возвращена музею. Возрождение	https://res.cloudinary.com/donqkiapi/image/upload/v1761641748/artboard/pins/artboard/1761641748104_scale_1200%20%281%29.jpg.jpg	10	2025-10-28 11:55:50.352492	Портрет	Леонардо да Винчи
33	Вид Делфта	Один из первых именно "городских" пейзажей в мире, написанных непосредственно с натуры. Впоследствии этот поджанр будет очень популярным (особенно когда изобретут почтовые открытки), но в те годы это было новаторством: никаких нимф на первом плане, ни даже шествий королей. Любопытный нюанс, как смогли точно датировать картину: в церкви отсутствуют колокола, а по источникам точно известно, в какие годы жизни Вермеера это происходило.	https://res.cloudinary.com/donqkiapi/image/upload/v1761644434/artboard/pins/artboard/1761644434213_scale_1200%20%286%29.jpg.jpg	10	2025-10-28 12:40:37.467798	Пейзаж	Ян Вермеер
30	Грачи прилетели	Саврасова по праву можно считать основоположником русского пейзажа. Ну а "Грачи", конечно, самая знаменитая его работа.	https://res.cloudinary.com/donqkiapi/image/upload/v1761644209/artboard/pins/artboard/1761644197556_scale_1200%20%287%29.png.png	10	2025-10-28 12:36:51.627573	Пейзаж	Алексей Саврасов
21	Аллегория Живописи	Дата создания: 1666-1668 годы\r\nРазмеры: 120 х 100 сантиметров\r\nМесто нахождения: Музей Истории Искусств (Вена, Австрия)\r\n«Искусство Живописи» – одна из самых интригующих картин в творчестве Яна Вермеера (годы жизни 1632-1675) – голландского художника Золотого Века, который в основе своей писал домашние сцены, находясь в собственном же доме. Эта картина ничем таким не отличается от других подобных, но имеет важный поворот.\r\n\r\nКогда мы смотрим за ширму посреди комнаты, мы видим спину Вермеера, который в этот момент рисует одну из своих моделей, вероятнее всего – родную дочь. Из-за этой неоднозначной обстановки работу также иногда называют «Аллегорией Живописи». Барокко	https://res.cloudinary.com/donqkiapi/image/upload/v1761643456/artboard/pins/artboard/1761643456604_scale_1200%20%282%29.jpg.jpg	10	2025-10-28 12:24:20.224176	Пейзаж	Ян Вермеер
17	Афинская школа	Дата создания: 1509-1511 годы\r\n\r\nРазмеры: 500 х 770 сантиметров\r\n\r\nМесто нахождения: Апостольский Дворец в Музеях Ватикана (Ватикан, Рим, Италия)\r\n\r\n«Афинскую Школу» можно с лёгкостью назвать одной из самых определяющих картин эпохи Возрождения в истории. Это одна из огромных фресок, украшающих залы Апостольского дворца в Ватикане, в настоящее время являющегося частью Музеев Ватикана.\r\n\r\nКартина представляет собой философию и была написана влиятельным художником эпохи Возрождения – Рафаэлем – в рамках гораздо более крупного заказа. Комнаты в Музеях Ватикана теперь называются «Станце ди Рафаэлло», что в переводе на русский язык означает «Комнаты Рафаэля», это одни из самых известных работ в творчестве живописца. Помимо того, что он включил в данную работу самых разных своих коллег, он также незаметно написал в ней и самого себя, вы сумеете разглядеть Рафаэля, посмотрев в правый нижний угол картины. Возрождение	https://res.cloudinary.com/donqkiapi/image/upload/v1761641662/artboard/pins/artboard/1761641657110_scale_1200.jpg.jpg	10	2025-10-28 11:54:24.288992	Пейзаж	Рафаэль Санти
22	Ночной дозор	Дата создания: 1642 год\r\nРазмеры: 363 х 437 сантиметров\r\nМесто нахождения: Рейксмузей (Амстердам, Нидерланды)\r\n«Ночной Дозор» – это аналог картины «Менины» в творчестве Рембрандта ван Рейна (годы жизни 1606-1669) – известного голландского художника, жившего во времена Золотого Века Нидерландов. Это монументальное произведение искусства изображает на себе местных ополченцев Амстердама – столицы Нидерландов – собирающихся патрулировать территорию.\r\n\r\nТо, что кажется сценой посреди ночи, на самом деле является моментом, запечатлённым в середине дня. Замечательное использование света и тени, известное как тенебризм, и густой слой, из-за которого он кажется ещё темнее, дают картине очень даже ошибочное название. Барокко	https://res.cloudinary.com/donqkiapi/image/upload/v1761643655/artboard/pins/artboard/1761643654899_scale_1200%20%283%29.jpg.jpg	10	2025-10-28 12:27:38.053951	Портрет	Рембрандт ван Рейн
23	Девятый вал		https://res.cloudinary.com/donqkiapi/image/upload/v1761643739/artboard/pins/artboard/1761643733813_scale_1200.png.png	10	2025-10-28 12:29:02.132645	Пейзаж	Иван Айвазовский
24	Над вечным покоем		https://res.cloudinary.com/donqkiapi/image/upload/v1761643805/artboard/pins/artboard/1761643794653_scale_1200%20%281%29.png.png	10	2025-10-28 12:30:07.86508	Пейзаж	Исаак Левитан
25	Рожь	Засеянное поле, просёлок, деревья - типичный пейзаж в моих родных степных краях. Да и Шишкин писал эту картину неподалёку: в окрестностях Елабуги.	https://res.cloudinary.com/donqkiapi/image/upload/v1761643859/artboard/pins/artboard/1761643835051_scale_1200%20%282%29.png.png	10	2025-10-28 12:31:02.112981	Пейзаж	Иван Шишкин
26	Золотая осень	Эта картина написана почти в импрессионистической манере, и, судя по всему, Левитан не подсмотрел её у французов, а пришёл к ней сам.	https://res.cloudinary.com/donqkiapi/image/upload/v1761643926/artboard/pins/artboard/1761643906169_scale_1200%20%283%29.png.png	10	2025-10-28 12:32:08.910278	Пейзаж	Исаак Левитан
27	Московский дворик	Уютный камерный пейзажик - трудно представить, что это место теперь в центре столицы (Церковь Преображения на Песках в арбатских переулках)	https://res.cloudinary.com/donqkiapi/image/upload/v1761644008/artboard/pins/artboard/1761643967443_scale_1200%20%284%29.png.png	10	2025-10-28 12:33:31.37903	Пейзаж	Василий Поленов
28	Вечерний звон		https://res.cloudinary.com/donqkiapi/image/upload/v1761644064/artboard/pins/artboard/1761644049147_scale_1200%20%285%29.png.png	10	2025-10-28 12:34:27.040098	Пейзаж	Исаак Левитан
29	Утро в сосновом лесу	Мишек на картине Шишкина рисовал Савицкий. Говорят, изначально авторство картины указывалось двойным, но потом Третьяков по какой-то причине оставил на табличке только имя Шишкина.	https://res.cloudinary.com/donqkiapi/image/upload/v1761644153/artboard/pins/artboard/1761644136494_scale_1200%20%286%29.png.png	10	2025-10-28 12:35:56.178256	Пейзаж	Иван Шишкин
31	Порт с высадкой царицы Савской	Эта картина -- эталон пейзажа классицизма, в котором даже сюжет из Ветхого Завета обязан разворачиваться в античных декорациях. Может выглядеть сегодня немного скучновато, зато ценность того, как Лоррен написал оттенки солнца и неба -- несомненна.	https://res.cloudinary.com/donqkiapi/image/upload/v1761644296/artboard/pins/artboard/1761644293932_scale_1200%20%284%29.jpg.jpg	10	2025-10-28 12:38:19.047142	Пейзаж	Клод Лоррен
32	Виды Венеции	Если мы попытаемся выбрать из 18 века какой-нибудь пейзаж, символизирующий целое столетие, то сделать это будет достаточно трудно. Остановиться, видимо, стоит на венецианце Каналетто, но не на его конкретном произведении, а на том образе Венеции, сладкой и благодатной, которой он создал своими произведениями.	https://res.cloudinary.com/donqkiapi/image/upload/v1761644381/artboard/pins/artboard/1761644381346_scale_1200%20%285%29.jpg.jpg	10	2025-10-28 12:39:43.419833	Пейзаж	Каналетто
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, email, password_hash, username) FROM stdin;
10	firstuser@gmail.com	96E79218965EB72C92A549DD5A330112	firstuser
11	seconduser@mail.com	96E79218965EB72C92A549DD5A330112	seconduser
13	newuser@ya.ru	96E79218965EB72C92A549DD5A330112	new
14	testemail@test.com	96E79218965EB72C92A549DD5A330112	testuser
15	controluser@gmail.com	1FD0C3E29AFEF098F78A062BFE3203EE	controluser
\.


--
-- Name: boards_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.boards_id_seq', 12, true);


--
-- Name: comment_board_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.comment_board_id_seq', 17, true);


--
-- Name: comments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.comments_id_seq', 17, true);


--
-- Name: pin_board_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pin_board_id_seq', 119, true);


--
-- Name: pins_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pins_id_seq', 36, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 15, true);


--
-- Name: boards boards_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.boards
    ADD CONSTRAINT boards_pkey PRIMARY KEY (id);


--
-- Name: comment_board comment_board_comment_id_board_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comment_board
    ADD CONSTRAINT comment_board_comment_id_board_id_key UNIQUE (comment_id, board_id);


--
-- Name: comment_board comment_board_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comment_board
    ADD CONSTRAINT comment_board_pkey PRIMARY KEY (id);


--
-- Name: comments comments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comments
    ADD CONSTRAINT comments_pkey PRIMARY KEY (id);


--
-- Name: pin_board pin_board_pin_id_board_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pin_board
    ADD CONSTRAINT pin_board_pin_id_board_id_key UNIQUE (pin_id, board_id);


--
-- Name: pin_board pin_board_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pin_board
    ADD CONSTRAINT pin_board_pkey PRIMARY KEY (id);


--
-- Name: pins pins_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pins
    ADD CONSTRAINT pins_pkey PRIMARY KEY (id);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: boards boards_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.boards
    ADD CONSTRAINT boards_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: comment_board comment_board_board_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comment_board
    ADD CONSTRAINT comment_board_board_id_fkey FOREIGN KEY (board_id) REFERENCES public.boards(id);


--
-- Name: comment_board comment_board_comment_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comment_board
    ADD CONSTRAINT comment_board_comment_id_fkey FOREIGN KEY (comment_id) REFERENCES public.comments(id);


--
-- Name: comments comments_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.comments
    ADD CONSTRAINT comments_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: pin_board pin_board_board_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pin_board
    ADD CONSTRAINT pin_board_board_id_fkey FOREIGN KEY (board_id) REFERENCES public.boards(id) ON DELETE CASCADE;


--
-- Name: pin_board pin_board_pin_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pin_board
    ADD CONSTRAINT pin_board_pin_id_fkey FOREIGN KEY (pin_id) REFERENCES public.pins(id) ON DELETE CASCADE;


--
-- Name: pins pins_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pins
    ADD CONSTRAINT pins_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

