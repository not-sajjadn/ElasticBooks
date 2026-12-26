--
-- PostgreSQL database dump
--

\restrict YfInRTXMxUhPaExas8BRY9fP0LU8TVVYxh3Ln0ch5j4zbU44gI0o3CzgbaqgRrU

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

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
-- Name: BookFiles; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public."BookFiles" (
    "Id" uuid NOT NULL,
    "BookId" uuid NOT NULL,
    "Format" character varying(10) NOT NULL,
    "OriginalFileName" character varying(225) NOT NULL,
    "StorageKey" character varying(500) NOT NULL,
    "FileSizeInBytes" bigint NOT NULL,
    "UploadedAt" timestamp with time zone NOT NULL
);


ALTER TABLE public."BookFiles" OWNER TO admin;

--
-- Name: Books; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public."Books" (
    "Id" uuid NOT NULL,
    "Title" character varying(300) NOT NULL,
    "Author" character varying(50),
    "Category" text,
    "Description" character varying(4000),
    "ISBN" character varying(20),
    "PublishedOn" date,
    "CreatedAt" timestamp with time zone NOT NULL
);


ALTER TABLE public."Books" OWNER TO admin;

--
-- Name: __EFMigrationsHistory; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public."__EFMigrationsHistory" (
    "MigrationId" character varying(150) NOT NULL,
    "ProductVersion" character varying(32) NOT NULL
);


ALTER TABLE public."__EFMigrationsHistory" OWNER TO admin;

--
-- Data for Name: BookFiles; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public."BookFiles" ("Id", "BookId", "Format", "OriginalFileName", "StorageKey", "FileSizeInBytes", "UploadedAt") FROM stdin;
\.


--
-- Data for Name: Books; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public."Books" ("Id", "Title", "Author", "Category", "Description", "ISBN", "PublishedOn", "CreatedAt") FROM stdin;
077f0adf-57d3-44cf-86ad-af598ba8eb07	The Summer I Turned Pretty Trilogy	Jenny Han	Fiction	A fiction book by Jenny Han, first published in 2009.	9781665928014	2009-01-01	2026-12-25 18:16:02.01471+00
31e38ab6-fffa-4f62-9520-3d28dfc57252	The Silent Patient	Alex Michaelides	Fiction	A fiction book by Alex Michaelides, first published in 2018.	9789949681136	2018-01-01	2026-12-25 18:16:06.422498+00
fb90931a-ae9a-49e4-bfa8-2747b8267a99	Shatter Me	Tahereh Mafi	Fiction	A fiction book by Tahereh Mafi, first published in 2011.	9781742378206	2011-01-01	2026-12-25 18:16:07.311441+00
b8ecac04-1dc4-4b7e-983a-4600d397db90	The Picture of Dorian Gray	Oscar Wilde	Fiction	A fiction book by Oscar Wilde, first published in 1890.	9781936690657	1890-01-01	2026-12-25 18:16:09.489379+00
0327a239-c4ed-48c0-a42e-94013c4da0d5	Frankenstein; or, The Modern Prometheus	Mary Shelley	Fiction	A fiction book by Mary Shelley, first published in 1818.	142509595X	1818-01-01	2026-12-25 18:16:11.030011+00
bb9311bc-24df-4db9-85af-21a9aa9c0c6c	The Cruel Prince	Holly Black	Fiction	A fiction book by Holly Black, first published in 2018.	9022589579	2018-01-01	2026-12-25 18:16:13.167595+00
ca70634a-1fc6-4589-84b3-3f32fa85afc3	It Ends With Us	Colleen Hoover	Fiction	A fiction book by Colleen Hoover, first published in 2012.	9898800984	2012-01-01	2026-12-25 18:16:15.23616+00
dc479525-8665-4be9-bc56-50f127b6773e	Powerless	Lauren Roberts	Fiction	A fiction book by Lauren Roberts, first published in 2023.	9781665954891	2023-01-01	2026-12-25 18:16:17.692091+00
91be5733-007e-49a0-839c-01d9ab474aa4	Harry Potter and the Philosopher's Stone	J. K. Rowling	Fiction	A fiction book by J. K. Rowling, first published in 1997.	9789722365543	1997-01-01	2026-12-25 18:16:18.775994+00
083f656f-f6f9-4c99-86c8-20c836745403	Carmilla	Sheridan Le Fanu	Fiction	A fiction book by Sheridan Le Fanu, first published in 1871.	9781691835522	1871-01-01	2026-12-25 18:16:19.904607+00
e364b7d3-39da-4fb1-b18a-51a689e36a01	Diary of a Wimpy Kid	Jeff Kinney	Fiction	A fiction book by Jeff Kinney, first published in 2007.	1436109817	2007-01-01	2026-12-25 18:16:21.059306+00
a73d2498-4999-48bb-9879-34a2d93a7e89	The Time Machine	H. G. Wells	Fiction	A fiction book by H. G. Wells, first published in 1895.	9789507531293	1895-01-01	2026-12-25 18:16:22.440993+00
5e79fee9-fbde-4ef1-8b66-ffcd4667a7b1	The Summer I Turned Pretty	Jenny Han	Fiction	A fiction book by Jenny Han, first published in 2000.	1440729972	2000-01-01	2026-12-25 18:16:31.096951+00
9dc607ca-0eaa-41b9-9e31-c3ea43281d0a	Wuthering Heights	Emily BronteÌ	Fiction	A fiction book by Emily BronteÌ, first published in 1846.	9781907439025	1846-01-01	2026-12-25 18:16:35.589034+00
ec76f604-87f4-488f-9be1-43c35ef12a0e	The Blade Itself	Joe Abercrombie	Fantasy	A fantasy book by Joe Abercrombie, first published in 2001.	159102594X	2001-01-01	2026-12-25 18:16:39.030474+00
0ec628e5-c1ad-463b-9582-8dbcfd59e396	The Hero of Ages	Brandon Sanderson	Fantasy	A fantasy book by Brandon Sanderson, first published in 2008.	0575089946	2008-01-01	2026-12-25 18:16:41.465439+00
069cc7ad-f5ef-4266-a04f-fe4416e2b3d1	The Lies of Locke Lamora	Scott Lynch	Fantasy	A fantasy book by Scott Lynch, first published in 2001.	5170402791	2001-01-01	2026-12-25 18:16:42.834068+00
ffaa8766-140e-4fc7-9fbf-af3715afddad	The Assassinâs Blade	Sarah J. Maas	Fantasy	A fantasy book by Sarah J. Maas, first published in 2014.	1639731083	2014-01-01	2026-12-25 18:16:43.837252+00
818405e1-b849-47a0-aab8-838b3f4a8c9b	Wizard's First Rule	Terry Goodkind	Fantasy	A fantasy book by Terry Goodkind, first published in 1994.	1857984722	1994-01-01	2026-12-25 18:16:45.493201+00
eaaa1cd3-22f0-4fa4-aae6-b827c65c787f	Krew elfoÌw	Andrzej Sapkowski	Fantasy	A fantasy book by Andrzej Sapkowski, first published in 1994.	837054150X	1994-01-01	2026-12-25 18:16:46.530749+00
8a29ce4d-8c20-45b1-9a57-f362a100aca8	The Poppy War	R. F. Kuang	Fantasy	A fantasy book by R. F. Kuang, first published in 2018.	9788804729747	2018-01-01	2026-12-25 18:16:47.639673+00
97b17e77-8931-4ac1-9736-2764bbae8ef7	The Eye of the World	Robert Jordan	Fantasy	A fantasy book by Robert Jordan, first published in 1990.	1250832373	1990-01-01	2026-12-25 18:16:49.719103+00
f113c6d2-91e6-47ea-8331-7ccf9605f8b7	The Princess Bride	William Goldman	Fantasy	A fantasy book by William Goldman, first published in 1973.	0151730857	1973-01-01	2026-12-25 18:16:51.612498+00
88c3e4e8-4019-4888-90f5-37c191e7fc91	The Alloy of Law	Brandon Sanderson	Fantasy	A fantasy book by Brandon Sanderson, first published in 2001.	9788498728767	2001-01-01	2026-12-25 18:16:53.406018+00
87f257b9-f9a9-4453-8c5b-d6496a6f85e2	Lord of Chaos	Robert Jordan	Fantasy	A fantasy book by Robert Jordan, first published in 1994.	9780356503875	1994-01-01	2026-12-25 18:16:54.587355+00
b285d720-215e-44e5-8e93-66d9acac279e	The Silmarillion	J.R.R. Tolkien	Fantasy	A fantasy book by J.R.R. Tolkien, first published in 1977.	9780345272553	1977-01-01	2026-12-25 18:16:55.598541+00
8cc0bb35-4373-4d22-9bd4-d177590f1e42	Phantastes	George MacDonald	Fantasy	A fantasy book by George MacDonald, first published in 1850.	1540821994	1850-01-01	2026-12-25 18:16:56.853173+00
b3c4e35a-f971-4520-b223-044b685bcc9d	Small Gods	Terry Pratchett	Fantasy	A fantasy book by Terry Pratchett, first published in 1992.	1407034839	1992-01-01	2026-12-25 18:16:58.154495+00
cc5010e4-d110-42b0-84dd-8c17aecd51c2	The Way of Kings	Brandon Sanderson	Fantasy	A fantasy book by Brandon Sanderson, first published in 2010.	1473211514	2010-01-01	2026-12-25 18:16:59.550721+00
45244612-6c9c-48c2-84a0-dc53dc9568e1	Twisted Love	Ana Huang	Romance	A romance book by Ana Huang, first published in 2021.	9781728274867	2021-01-01	2026-12-25 18:17:04.294953+00
3c1c5a14-4264-43ff-a2ce-3ccc249aee11	Twisted Games	Ana Huang	Romance	A romance book by Ana Huang, first published in 2021.	6070798147	2021-01-01	2026-12-25 18:17:06.512658+00
71a9f9a4-5b91-420f-b155-59e7b0efe14e	Married at first sight	Gu Lingfei	Romance	A romance book by Gu Lingfei, first published in 2015.	\N	2015-01-01	2026-12-25 18:17:07.938948+00
c0c6f044-8235-4459-9f35-581c4ba7aa34	The Deal	Elle Kennedy	Romance	A romance book by Elle Kennedy, first published in 2000.	3492308570	2000-01-01	2026-12-25 18:17:09.092121+00
1367db36-ddbf-4932-86a8-282962c56a0a	Corrupt	Penelope Douglas	Romance	A romance book by Penelope Douglas, first published in 2015.	9786073911207	2015-01-01	2026-12-25 18:17:10.216418+00
1b0b48bb-a52a-47a6-a157-81d6269814cc	Punk 57	Penelope Douglas	Romance	A romance book by Penelope Douglas, first published in 2016.	1543644546	2016-01-01	2026-12-25 18:17:11.803989+00
b42768b3-316c-4247-862d-deaf238d1913	The Sweetest Oblivion	Danielle Lori	Romance	A romance book by Danielle Lori, first published in 2018.	9788381783620	2018-01-01	2026-12-25 18:17:13.262521+00
c297516f-ffcd-403b-94ca-b06c265174b2	Twisted Hate	Ana Huang	Romance	A romance book by Ana Huang, first published in 2022.	0349434336	2022-01-01	2026-12-25 18:17:14.306926+00
653aee3e-d63e-419d-80a3-fe98402fcbe4	Heated Rivalry	Rachel Reid	Romance	A romance book by Rachel Reid, first published in 2019.	1335004041	2019-01-01	2026-12-25 18:17:15.546094+00
06cded85-5a5e-4ddd-9b18-e086c58a7b18	The Fine Print	Lauren Asher	Romance	A romance book by Lauren Asher, first published in 2021.	9780349433448	2021-01-01	2026-12-25 18:17:17.218258+00
832e4cc6-8ebc-46e3-8219-b0d2aba09e00	It Starts with Us	Colleen Hoover	Romance	A romance book by Colleen Hoover, first published in 2022.	6070796748	2022-01-01	2026-12-25 18:17:18.282119+00
1f28f509-1db0-4d17-990d-0b3a0465643c	Haunting Adeline	H. D. Carlton	Romance	A romance book by H. D. Carlton, first published in 2021.	9781638932918	2021-01-01	2026-12-25 18:17:19.686157+00
eb08cc1f-d278-4670-8f2c-78222f774d51	It Ends With Us	Colleen Hoover	Romance	A romance book by Colleen Hoover, first published in 2012.	9898800984	2012-01-01	2026-12-25 18:17:20.716754+00
ee4ba465-e40a-4d6a-a47c-58dcdb9b7d40	Devil and the Deep Sea	Sara Craven	Romance	A romance book by Sara Craven, first published in 1988.	9780263760224	1988-01-01	2026-12-25 18:17:21.730807+00
7ba6cb80-3047-4a8c-ac43-8bbb46b42b12	Breaking Point	Emma Darcy	Romance	A romance book by Emma Darcy, first published in 1992.	0263134180	1992-01-01	2026-12-25 18:17:22.84957+00
e231f610-3dbc-48e8-9765-85c1f9e852bb	Misery	Stephen King	Horror	A horror book by Stephen King, first published in 1978.	8401499976	1978-01-01	2026-12-25 18:17:27.152533+00
1db2e599-8f85-4aef-b965-5d3526466d8a	The Shining	Stephen King	Horror	A horror book by Stephen King, first published in 1977.	0452267226	1977-01-01	2026-12-25 18:17:28.228345+00
2ebc9824-dbae-4fbe-a33b-607452a5e5b4	The Exorcist	William Peter Blatty	Horror	A horror book by William Peter Blatty, first published in 1971.	2221087720	1971-01-01	2026-12-25 18:17:29.294581+00
3c2e8b1a-2665-43c3-a238-8e3d54e38af8	Cujo	Stephen King	Horror	A horror book by Stephen King, first published in 1981.	110113786X	1981-01-01	2026-12-25 18:17:30.306356+00
c1ff52cf-82e2-42cf-a06c-c14d2521b5cd	House of Leaves	Mark Z. Danielewski	Horror	A horror book by Mark Z. Danielewski, first published in 1998.	0375420525	1998-01-01	2026-12-25 18:17:32.024653+00
40cd8e6f-2ae8-4d21-a829-36f13518fd1b	The Long Walk	Stephen King	Horror	A horror book by Stephen King, first published in 1979.	0451135393	1979-01-01	2026-12-25 18:17:33.724197+00
17f43fc1-890b-4496-b781-9b0db4c3cfbc	It	Stephen King	Horror	A horror book by Stephen King, first published in 1986.	4163128506	1986-01-01	2026-12-25 18:17:34.735136+00
cac3ae31-9e66-456d-b9a2-5c1eca8743cf	Christine	Stephen King	Horror	A horror book by Stephen King, first published in 1983.	8868361515	1983-01-01	2026-12-25 18:17:36.139016+00
2a7bfcf1-aed4-439f-aed8-118b04196adc	The Hellbound Heart	Clive Barker	Horror	A horror book by Clive Barker, first published in 1991.	9780061760877	1991-01-01	2026-12-25 18:17:37.610286+00
4b319d55-6e09-4f1b-b107-17f1a5873376	Four Past Midnight	Stephen King	Horror	A horror book by Stephen King, first published in 1990.	8440622813	1990-01-01	2026-12-25 18:17:40.894303+00
308cc53a-77be-4989-baaa-0b9bfd374c8b	Fear Street - The Knife	Robert Lawrence Stine	Horror	A horror book by Robert Lawrence Stine, first published in 1991.	9780671853716	1991-01-01	2026-12-25 18:17:42.801866+00
9dbfe80e-5c99-4d16-b3eb-3a6f15279086	The Great God Pan	Arthur Machen	Horror	A horror book by Arthur Machen, first published in 1894.	1981268650	1894-01-01	2026-12-25 18:17:43.889589+00
7e09fed6-8cd9-4c58-b887-c7f2e97ec3bb	Phantoms	Dean Koontz	Horror	A horror book by Dean Koontz, first published in 1983.	2266080156	1983-01-01	2026-12-25 18:17:44.900606+00
c3448032-989e-40d7-99c8-6f9531740daf	Thinner	Stephen King	Horror	A horror book by Stephen King, first published in 1984.	8378857581	1984-01-01	2026-12-25 18:17:45.91694+00
d64da8b1-de13-4a7f-81e5-9952a7555d3a	The Stepford Wives	Ira Levin	Horror	A horror book by Ira Levin, first published in 1972.	2226001069	1972-01-01	2026-12-25 18:17:47.107276+00
3c659f5e-1d2e-490d-9514-f16c3fb47f0c	Misery	Stephen King	History	A history book by Stephen King, first published in 1978.	8401499976	1978-01-01	2026-12-25 18:18:12.445488+00
785055c0-e769-49af-93b1-e1ddbc41af50	The Shining	Stephen King	History	A history book by Stephen King, first published in 1977.	0452267226	1977-01-01	2026-12-25 18:18:13.519682+00
04c0f586-e03c-4d6f-8a10-2958e9a34cbe	The Exorcist	William Peter Blatty	History	A history book by William Peter Blatty, first published in 1971.	2221087720	1971-01-01	2026-12-25 18:18:14.5293+00
e1712c54-da45-4f14-8b0c-c02a271c1192	Cujo	Stephen King	History	A history book by Stephen King, first published in 1981.	110113786X	1981-01-01	2026-12-25 18:18:15.545012+00
d40e2ad7-5ec4-4ed7-adc0-bad715d0e519	House of Leaves	Mark Z. Danielewski	History	A history book by Mark Z. Danielewski, first published in 1998.	0375420525	1998-01-01	2026-12-25 18:18:16.594372+00
d03f7b37-14fe-4931-90d0-4e2ad97d518f	The Long Walk	Stephen King	History	A history book by Stephen King, first published in 1979.	0451135393	1979-01-01	2026-12-25 18:18:17.669727+00
c383750f-9b6c-4ea7-8397-aa21cc560705	It	Stephen King	History	A history book by Stephen King, first published in 1986.	4163128506	1986-01-01	2026-12-25 18:18:18.68498+00
1c91787b-07c9-487d-a061-6443e7b104a6	Christine	Stephen King	History	A history book by Stephen King, first published in 1983.	8868361515	1983-01-01	2026-12-25 18:18:19.694741+00
d22a2cf0-4860-4f71-8ff0-2941dbd5a403	The Hellbound Heart	Clive Barker	History	A history book by Clive Barker, first published in 1991.	9780061760877	1991-01-01	2026-12-25 18:18:20.704772+00
f48ceb53-67d2-4abd-905a-b7febc799af4	Four Past Midnight	Stephen King	History	A history book by Stephen King, first published in 1990.	8440622813	1990-01-01	2026-12-25 18:18:21.715495+00
52bc88c7-5498-44eb-967c-209a7118e799	Fear Street - The Knife	Robert Lawrence Stine	History	A history book by Robert Lawrence Stine, first published in 1991.	9780671853716	1991-01-01	2026-12-25 18:18:22.726975+00
73fd1e18-c79f-47e3-88b0-9dde3d122c5b	The Great God Pan	Arthur Machen	History	A history book by Arthur Machen, first published in 1894.	1981268650	1894-01-01	2026-12-25 18:18:23.774834+00
c7aa434f-68ff-4cdc-9c61-2847825e7856	Phantoms	Dean Koontz	History	A history book by Dean Koontz, first published in 1983.	2266080156	1983-01-01	2026-12-25 18:18:24.785261+00
b0fd127d-3a2d-432e-b78e-ba5060a3ce1a	Thinner	Stephen King	History	A history book by Stephen King, first published in 1984.	8378857581	1984-01-01	2026-12-25 18:18:25.794775+00
ccca91cc-4317-4127-a5f6-d4cd67c4777e	The Stepford Wives	Ira Levin	History	A history book by Ira Levin, first published in 1972.	2226001069	1972-01-01	2026-12-25 18:18:26.805289+00
bb02c7e1-f811-4f3a-9ce5-d892615d0fc1	Jenseits von Gut und BoÌse	Friedrich Nietzsche	Philosophy	A philosophy book by Friedrich Nietzsche, first published in 1885.	9781546806905	1885-01-01	2026-12-25 18:18:35.532843+00
674ce47d-0d74-401d-93c9-d4dcaaccd9cb	The Story of Philosophy	Will Durant	Philosophy	A philosophy book by Will Durant, first published in 1926.	9781572704190	1926-01-01	2026-12-25 18:18:36.034456+00
902a827d-7a3f-4cc1-91ba-a2c8f188019b	Meditations	Marcus Aurelius	Philosophy	A philosophy book by Marcus Aurelius, first published in 1626.	1534691197	1626-01-01	2026-12-25 18:18:36.881112+00
a734ef8c-3e1f-467e-bec8-09e9d8a44ece	Le mythe de Sisyphe	Albert Camus	Philosophy	A philosophy book by Albert Camus, first published in 1941.	9788501067258	1941-01-01	2026-12-25 18:18:38.901645+00
00af1bc2-dd25-47b8-9f31-7c17884f7514	The Myth of Sisyphus and Other Essays	Albert Camus	Philosophy	A philosophy book by Albert Camus, first published in 1955.	1664477411	1955-01-01	2026-12-25 18:18:39.912406+00
48cf549b-7437-465e-9424-2b3a8969bd3d	The great conversation	Norman Melchert	Philosophy	A philosophy book by Norman Melchert, first published in 1991.	9780195175103	1991-01-01	2026-12-25 18:18:41.932005+00
5b11212e-5fa0-4232-8e36-3d31b0c12986	The Wisdom of Insecurity	Alan Watts	Philosophy	A philosophy book by Alan Watts, first published in 1951.	0307741206	1951-01-01	2026-12-25 18:18:42.989396+00
a7c8db3c-3bab-40f7-8279-5adf21f71688	Ringkasan sejarat filsafat	K. Bertens	Philosophy	A philosophy book by K. Bertens, first published in 1975.	9794130834	1975-01-01	2026-12-25 18:18:44.248306+00
63950b16-1cca-4ad2-b37c-634ca64f6bc7	Meditations	Marcus Aurelius	Philosophy	A philosophy book by Marcus Aurelius, first published in 2003.	9798845960122	2003-01-01	2026-12-25 18:18:44.969021+00
0aadfb6f-1cb2-426d-8f34-3ff07ce3ba37	The Problems of Philosophy	Bertrand Russell	Philosophy	A philosophy book by Bertrand Russell, first published in 1900.	9781717162342	1900-01-01	2026-12-25 18:18:47.041141+00
c87d9926-9b72-4782-8dd8-2bd35ecf05d6	A History of Western Philosophy	Bertrand Russell	Philosophy	A philosophy book by Bertrand Russell, first published in 1945.	9780415325059	1945-01-01	2026-12-25 18:18:48.053564+00
ba797e8c-49d2-4082-a6a5-b26eaefd2d63	Why I am an atheist	Bhagat Singh	Philosophy	A philosophy book by Bhagat Singh, first published in 2008.	2291066846	2008-01-01	2026-12-25 18:18:49.252384+00
6f129f5a-45ff-4165-8e56-ff6ecd2a2603	Atomic Habits	James Clear	Psychology	A psychology book by James Clear, first published in 2016.	6020667200	2016-01-01	2026-12-25 18:18:54.818941+00
a02f33b9-7f9a-48d5-9799-0ee19322b7a2	The Power of Your Subconscious Mind	Joseph Murphy	Psychology	A psychology book by Joseph Murphy, first published in 1963.	9789354407536	1963-01-01	2026-12-25 18:18:56.124349+00
3fe16272-e395-4718-a637-42add38d5c98	Mindset	Carol S. Dweck	Psychology	A psychology book by Carol S. Dweck, first published in 2006.	1588365239	2006-01-01	2026-12-25 18:18:57.146196+00
94f68455-6a37-46a4-9400-7f239a609fa9	Good Vibes, Good Life	Vex King	Psychology	A psychology book by Vex King, first published in 2015.	1788174763	2015-01-01	2026-12-25 18:18:58.533717+00
20b5785c-d1b0-40be-a2f9-82b9bc2dffe8	The Laws of Human Nature	Robert Greene	Psychology	A psychology book by Robert Greene, first published in 2018.	6555353686	2018-01-01	2026-12-25 18:18:59.220277+00
b8edd067-35b7-4f05-a450-c379d8ceadb3	The psychology of money	Henry Clay Lindgren	Psychology	A psychology book by Henry Clay Lindgren, first published in 1991.	9780894643996	1991-01-01	2026-12-25 18:19:00.3999+00
99554284-fe7b-4a6b-8532-7f57250db60d	12 Rules for Life	Jordan B. Peterson	Psychology	A psychology book by Jordan B. Peterson, first published in 2015.	9780735278516	2015-01-01	2026-12-25 18:19:01.925129+00
a1d4ad68-ecc4-4589-b1b0-9e1fe6cf00d0	Attached	Amir Levine	Psychology	A psychology book by Amir Levine, first published in 2010.	9781529032178	2010-01-01	2026-12-25 18:19:02.945128+00
ecaedc71-473b-4ac2-9cdd-d80d78b1899d	Emotional Intelligence	Daniel Goleman	Psychology	A psychology book by Daniel Goleman, first published in 1995.	9780747526322	1995-01-01	2026-12-25 18:19:04.332331+00
2aa3acbd-6da6-433c-bee2-3c022342f411	A Macat Analysis of Daniel Kahneman's Thinking, Fast and Slow	Jacqueline Allan	Psychology	A psychology book by Jacqueline Allan, first published in 2018.	9781912453993	2018-01-01	2026-12-25 18:19:05.335594+00
cfd79f73-51cc-4f3c-9309-7ce0be7659f1	Dark Psychology and Manipulation	William Cooper	Psychology	A psychology book by William Cooper, first published in 2020.	9798737886295	2020-01-01	2026-12-25 18:19:06.343721+00
878f5129-6e16-41b3-baba-85639b07db82	Psycho-cybernetics	Maxwell Maltz	Psychology	A psychology book by Maxwell Maltz, first published in 1960.	9780671652449	1960-01-01	2026-12-25 18:19:07.451286+00
3ae75c14-737b-4e55-8fe9-e2196623e457	The 7 Habits of Highly Effective People	Stephen R. Covey	Psychology	A psychology book by Stephen R. Covey, first published in 1989.	9785961410297	1989-01-01	2026-12-25 18:19:08.502991+00
d2c393c1-d8ed-4b1c-9b81-d5c5860ecd84	Who Moved My Cheese?	Spencer Johnson	Psychology	A psychology book by Spencer Johnson, first published in 1998.	9780399240164	1998-01-01	2026-12-25 18:19:10.281382+00
a6ef08f0-f143-4cf2-a2cc-039fe40f7dc5	Engineering Mechanics, Statics & Dynamics	R. C. Hibbeler	Engineering	A engineering book by R. C. Hibbeler, first published in 1974.	9780130910196	1974-01-01	2026-12-25 18:19:13.621937+00
66b961fa-8c88-470d-8205-cd90cda5e896	My inventions	Nikola Tesla	Engineering	A engineering book by Nikola Tesla, first published in 1977.	1602060576	1977-01-01	2026-12-25 18:19:16.408369+00
e4311f6e-2e01-4257-a3b2-ee6b8fce5a55	Structural analysis	R. C. Hibbeler	Engineering	A engineering book by R. C. Hibbeler, first published in 1985.	1292089482	1985-01-01	2026-12-25 18:19:17.417457+00
3f69db58-b4c5-4ddd-8ecb-d2b9072ab378	Watchers	Dean Koontz	Engineering	A engineering book by Dean Koontz, first published in 1987.	1472240235	1987-01-01	2026-12-25 18:19:18.426764+00
fc6c6f23-36ac-4f74-b03a-e6ec607f002f	Transactions on Engineering Technologies	Sio-Iong Ao	Engineering	A engineering book by Sio-Iong Ao, first published in 2013.	9789401795890	2013-01-01	2026-12-25 18:19:19.45345+00
31db10ec-ddca-4234-82b3-ebe31448f9b3	Engineering Mechanics, Statics	R. C. Hibbeler	Engineering	A engineering book by R. C. Hibbeler, first published in 1920.	9780133537079	1920-01-01	2026-12-25 18:19:20.46276+00
183c743b-fffb-4a89-b62d-d03f585e5770	Electrical engineering fundamentals	Vincent Del Toro	Engineering	A engineering book by Vincent Del Toro, first published in 1972.	013247056X	1972-01-01	2026-12-25 18:19:21.473041+00
1fc5c9bf-f776-4ac5-a4a8-5d65d413c9c9	Electrical engineering	Allan R. Hambley	Engineering	A engineering book by Allan R. Hambley, first published in 2001.	9780133129250	2001-01-01	2026-12-25 18:19:22.487994+00
6ecad328-d45a-4cbc-93f4-cf1cde01ecae	To engineer is human	Henry Petroski	Engineering	A engineering book by Henry Petroski, first published in 1982.	9781566195027	1982-01-01	2026-12-25 18:19:23.512888+00
de8ac79d-46c6-48d8-8988-d958479daf5c	How to Build a Car	Adrian Newey	Engineering	A engineering book by Adrian Newey, first published in 2017.	0008196818	2017-01-01	2026-12-25 18:19:24.59986+00
9dfabbee-24aa-4edb-bea8-b66bc87b7ac8	The Book	Hungry Minds	Engineering	A engineering book by Hungry Minds, first published in 2022.	0578377454	2022-01-01	2026-12-25 18:19:25.609893+00
aecde751-33ec-4527-9374-bbbca31e5bcc	Red Mars	Kim Stanley Robinson	Engineering	A engineering book by Kim Stanley Robinson, first published in 1992.	000224053X	1992-01-01	2026-12-25 18:19:26.618741+00
0f2655ca-4f0f-4651-ad8b-cd6956a13376	Fundamentals of engineering electromagnetics	David K. Cheng	Engineering	A engineering book by David K. Cheng, first published in 1993.	0201566117	1993-01-01	2026-12-25 18:19:27.628956+00
35c3bfb0-fd20-4192-b5a2-3d2a8999647a	Fundamentals of electrical engineering	Leonard S. Bobrow	Engineering	A engineering book by Leonard S. Bobrow, first published in 1985.	4833702703	1985-01-01	2026-12-25 18:19:28.713183+00
78a2205b-25df-47c9-8a9b-0a4334c786d4	The Difference Engine	William Gibson	Engineering	A engineering book by William Gibson, first published in 1990.	9784047911918	1990-01-01	2026-12-25 18:19:29.648042+00
c7dd1658-fd5e-4dbb-abfb-23722e4f8638	Ways of Seeing	John Berger	Art	A art book by John Berger, first published in 1972.	9780141917986	1972-01-01	2026-12-25 18:19:36.841631+00
adff2cbb-7134-41e7-8743-a3a2da3c88e2	Picasso	Pablo Picasso	Art	A art book by Pablo Picasso, first published in 1926.	8470754149	1926-01-01	2026-12-25 18:19:39.753271+00
9ae01e9c-f9b3-4edc-944c-54a0b3d036ac	Vincent van Gogh	Vincent van Gogh	Art	A art book by Vincent van Gogh, first published in 1914.	0312836740	1914-01-01	2026-12-25 18:19:41.26355+00
428049e0-b357-4e12-8718-ed5f5a34eef3	Paul Klee	Paul Klee	Art	A art book by Paul Klee, first published in 1930.	9783770152360	1930-01-01	2026-12-25 18:19:42.728134+00
5e396ac3-f5ab-4da1-bcc4-74416b9c566f	Chto takoe iskusstvo? / What is art?	Leo Tolstoy	Art	A art book by Leo Tolstoy, first published in 1898.	9780760765814	1898-01-01	2026-12-25 18:19:44.072843+00
c5a81a80-ceae-4aed-840c-dc4668d50ad9	Homeport	Nora Roberts	Art	A art book by Nora Roberts, first published in 1998.	8324579389	1998-01-01	2026-12-25 18:19:44.841306+00
3bcb1ef3-9cc1-4a4b-92fe-53f01cc7cb37	Public Speaking and Influencing Men in Business	Dale Carnegie	Art	A art book by Dale Carnegie, first published in 1926.	0832910333	1926-01-01	2026-12-25 18:19:45.855515+00
fc0ff52b-9ac4-4c0b-9ec4-3588d87f1f30	Henry Moore	David Sylvester	Art	A art book by David Sylvester, first published in 1934.	9780853313922	1934-01-01	2026-12-25 18:19:46.86461+00
53f8672b-dde7-4e19-9a44-474f9394fcda	Leonardo	Leonardo da Vinci	Art	A art book by Leonardo da Vinci, first published in 1946.	9788809212183	1946-01-01	2026-12-25 18:19:48.453324+00
6138596c-e5c0-4812-a05d-825439cc44f4	Van Gogh	Federico Zeri	Art	A art book by Federico Zeri, first published in 1937.	0902875752	1937-01-01	2026-12-25 18:19:49.932222+00
4fdec5dc-dd21-4204-a24d-096d10562277	Andy Warhol	Andy Warhol	Art	A art book by Andy Warhol, first published in 1967.	9781576870907	1967-01-01	2026-12-25 18:19:52.107819+00
7d8245dd-6991-46f0-9dea-531cf8851917	Art history	Marilyn Stokstad	Art	A art book by Marilyn Stokstad, first published in 1995.	0810919605	1995-01-01	2026-12-25 18:19:52.965889+00
1973d140-79cc-4fc6-8dba-375f4038fbb9	Gorin no sho	Miyamoto Musashi	Art	A art book by Miyamoto Musashi, first published in 1963.	1501221469	1963-01-01	2026-12-25 18:19:54.037287+00
590379ef-9d42-4ecd-80f8-73271d39b3d8	Art & fear	David Bayles	Art	A art book by David Bayles, first published in 1993.	1800815972	1993-01-01	2026-12-25 18:19:55.411267+00
156ba3f9-b30a-494c-b189-f625e04365fb	Biology	Neil Alexander Campbell	Science	A science book by Neil Alexander Campbell, first published in 1987.	0536631239	1987-01-01	2026-12-25 18:20:06.481227+00
57224ff6-0fba-4b8f-a898-838d766f6c2d	The Foundation Trilogy	Isaac Asimov	Science	A science book by Isaac Asimov, first published in 1950.	3404283228	1950-01-01	2026-12-25 18:20:09.172518+00
4daee1ac-b9ca-4100-85f3-6a6767249743	The Fall of Hyperion	Dan Simmons	Science	A science book by Dan Simmons, first published in 1990.	074720344X	1990-01-01	2026-12-25 18:20:10.188738+00
99a013c6-f06f-427d-8b76-f8a2c8b76862	The Caves of Steel	Isaac Asimov	Science	A science book by Isaac Asimov, first published in 1953.	3453127676	1953-01-01	2026-12-25 18:20:11.24639+00
4bdb3c67-880a-40bb-ac39-7d03bc5d6114	Nightfall	Isaac Asimov	Science	A science book by Isaac Asimov, first published in 1969.	9783453116894	1969-01-01	2026-12-25 18:20:12.20716+00
780e0eb3-577b-4389-b67e-64259c09d065	The Dark Forest (The Three-Body Problem Series Book 2)	åææ¬£	Science	A science book by åææ¬£, first published in 2008.	7536693966	2008-01-01	2026-12-25 18:20:13.357089+00
32364d87-2958-44ab-99fd-72e7ab99ab25	The Naked Sun	Isaac Asimov	Science	A science book by Isaac Asimov, first published in 1954.	9788381885539	1954-01-01	2026-12-25 18:20:14.226662+00
75bb1126-ef2f-4825-bea6-8e9336c5db47	I Have No Mouth and I Must Scream	Harlan Ellison	Science	A science book by Harlan Ellison, first published in 1972.	9780441363957	1972-01-01	2026-12-25 18:20:15.235444+00
4e8e32d1-6c75-403a-b66f-14547c80ff3b	A short history of nearly everything	Bill Bryson	Science	A science book by Bill Bryson, first published in 2003.	9046705188	2003-01-01	2026-12-25 18:20:16.245152+00
ff6ca14a-5504-47a8-aea5-2167b89ab1c2	Project Hail Mary	Andy Weir	Science	A science book by Andy Weir, first published in 2021.	9780593135204	2021-01-01	2026-12-25 18:20:17.413867+00
d253e971-7bdd-44c6-aac2-97388b05fdbc	God Emperor of Dune	Frank Herbert	Science	A science book by Frank Herbert, first published in 1981.	2266320513	1981-01-01	2026-12-25 18:20:18.424387+00
f56bbb64-14ab-48e1-86c3-be77eb75b043	The Mote in God's Eye	Larry Niven	Science	A science book by Larry Niven, first published in 1974.	9780671491758	1974-01-01	2026-12-25 18:20:19.43844+00
7312bada-8c07-4930-b3c1-04a8d62b005a	Lucifer's Hammer	Larry Niven	Science	A science book by Larry Niven, first published in 1977.	1857230965	1977-01-01	2026-12-25 18:20:20.447794+00
\.


--
-- Data for Name: __EFMigrationsHistory; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public."__EFMigrationsHistory" ("MigrationId", "ProductVersion") FROM stdin;
20261221042210_InitialCreate	10.0.16
\.


--
-- Name: BookFiles PK_BookFiles; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public."BookFiles"
    ADD CONSTRAINT "PK_BookFiles" PRIMARY KEY ("Id");


--
-- Name: Books PK_Books; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public."Books"
    ADD CONSTRAINT "PK_Books" PRIMARY KEY ("Id");


--
-- Name: __EFMigrationsHistory PK___EFMigrationsHistory; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public."__EFMigrationsHistory"
    ADD CONSTRAINT "PK___EFMigrationsHistory" PRIMARY KEY ("MigrationId");


--
-- Name: IX_BookFiles_BookId; Type: INDEX; Schema: public; Owner: admin
--

CREATE INDEX "IX_BookFiles_BookId" ON public."BookFiles" USING btree ("BookId");


--
-- Name: IX_BookFiles_StorageKey; Type: INDEX; Schema: public; Owner: admin
--

CREATE UNIQUE INDEX "IX_BookFiles_StorageKey" ON public."BookFiles" USING btree ("StorageKey");


--
-- Name: BookFiles FK_BookFiles_Books_BookId; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public."BookFiles"
    ADD CONSTRAINT "FK_BookFiles_Books_BookId" FOREIGN KEY ("BookId") REFERENCES public."Books"("Id") ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict YfInRTXMxUhPaExas8BRY9fP0LU8TVVYxh3Ln0ch5j4zbU44gI0o3CzgbaqgRrU

