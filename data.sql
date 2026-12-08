--
-- PostgreSQL database dump
--

\restrict skL5OzGtp9XvqiCshgb31cT1LmtIwxJxKKt0TnQYpP7xdcfkdYVpt5jSf4bUEIz

-- Dumped from database version 18.0 (Postgres.app)
-- Dumped by pg_dump version 18.0 (Postgres.app)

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
-- Data for Name: providers; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.providers (id, name, contact_info, location) VALUES (1, 'Literacy Source', 'Phone: +1-206-782-2050; Website: www.literacysource.org', 'Seattle, WA');
INSERT INTO public.providers (id, name, contact_info, location) VALUES (2, 'Immigration Counseling and Referral Service (ICRS)', 'Phone: +1-206-317-5825; Website: ccsww.org', 'Seattle, WA');
INSERT INTO public.providers (id, name, contact_info, location) VALUES (3, 'OneAmerica', 'Phone (WA New Americans hotline): +1-206-926-3924; Email: info@weareoneamerica.org; Website: https://weareoneamerica.org', 'Seattle, WA');
INSERT INTO public.providers (id, name, contact_info, location) VALUES (4, 'Asian Counseling and Referral Service (ACRS)', 'Phone: +1-206-695-7600; Website: https://acrs.org', 'Seattle, WA');
INSERT INTO public.providers (id, name, contact_info, location) VALUES (5, 'Seattle Public Library', 'Website: www.spl.org', 'Seattle, WA (Multiple Branches)');
INSERT INTO public.providers (id, name, contact_info, location) VALUES (6, 'South Seattle College', 'Website: southseattle.edu', 'Seattle, WA (South Seattle)');
INSERT INTO public.providers (id, name, contact_info, location) VALUES (7, 'El Centro de la Raza', 'Phone: +1-206-973-4298; Email: tzarate@elcentrodelaraza.org; Website: https://www.elcentrodelaraza.org/get-help/education-asset-building-programs/esl-classes', 'Seattle, WA (Beacon Hill)');


--
-- Data for Name: educational_resources; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.educational_resources (id, title, description, url, category, provider_id, min_age, eligible_categories) VALUES (1, 'Community ESL – Literacy Source (Beginner)', 'In-person and online ESL classes for adult immigrants and refugees at beginner levels.', 'https://www.literacysource.org/our-programs', 'LANGUAGE', 1, 18, 'ASYLUM_SEEKER,OTHER,GREEN_CARD_HOLDER');
INSERT INTO public.educational_resources (id, title, description, url, category, provider_id, min_age, eligible_categories) VALUES (2, 'Community ESL – Literacy Source (Intermediate)', 'Intermediate English classes focused on work, daily life, and conversation skills.', 'https://www.literacysource.org/our-programs', 'LANGUAGE', 1, 18, 'ASYLUM_SEEKER,OTHER,GREEN_CARD_HOLDER');
INSERT INTO public.educational_resources (id, title, description, url, category, provider_id, min_age, eligible_categories) VALUES (3, 'Citizenship Preparation Classes – ICRS', 'Citizenship test preparation, N-400 application support, and legal referrals for immigrants.', 'https://ccsww.org/get-help/immigration/', 'OTHER', 2, 18, 'ASYLUM_SEEKER,OTHER,GREEN_CARD_HOLDER');
INSERT INTO public.educational_resources (id, title, description, url, category, provider_id, min_age, eligible_categories) VALUES (4, 'WA New Americans – Naturalization Support', 'Support for lawful permanent residents to navigate the naturalization process, clinics, and workshops.', 'https://weareoneamerica.org/our-work/wa-new-americans/', 'OTHER', 3, 18, 'GREEN_CARD_HOLDER');
INSERT INTO public.educational_resources (id, title, description, url, category, provider_id, min_age, eligible_categories) VALUES (5, 'Civic Engagement & Leadership for Immigrants – OneAmerica', 'Programs to help immigrants develop leadership, understand civic systems, and advocate for their communities.', 'https://weareoneamerica.org', 'OTHER', 3, 18, 'ASYLUM_SEEKER,OTHER,GREEN_CARD_HOLDER');
INSERT INTO public.educational_resources (id, title, description, url, category, provider_id, min_age, eligible_categories) VALUES (6, 'ESL & Job Training – ACRS', 'English language learning combined with job readiness for Asian and Pacific Islander immigrant communities.', 'https://acrs.org/services/employment-training/', 'VOCATIONAL', 4, 18, 'ASYLUM_SEEKER,OTHER,GREEN_CARD_HOLDER');
INSERT INTO public.educational_resources (id, title, description, url, category, provider_id, min_age, eligible_categories) VALUES (7, 'Youth Academic & After-School Support – ACRS', 'Academic support, tutoring, and enrichment programs for immigrant and refugee youth.', 'https://acrs.org/services/youth/', 'OTHER', 4, 14, 'ASYLUM_SEEKER,OTHER,GREEN_CARD_HOLDER');
INSERT INTO public.educational_resources (id, title, description, url, category, provider_id, min_age, eligible_categories) VALUES (8, 'ESL Conversation Groups – Seattle Public Library', 'Free English conversation practice groups at multiple library branches.', 'https://www.spl.org/programs-and-services/learning/immigrant-and-refugee-services', 'LANGUAGE', 5, 18, 'ASYLUM_SEEKER,OTHER,GREEN_CARD_HOLDER');
INSERT INTO public.educational_resources (id, title, description, url, category, provider_id, min_age, eligible_categories) VALUES (9, 'Citizenship Resources & Study Materials – SPL', 'Self-study materials and online tools to prepare for the U.S. citizenship test.', 'https://www.spl.org/programs-and-services/learning/citizenship', 'OTHER', 5, 18, 'GREEN_CARD_HOLDER,OTHER,ASYLUM_SEEKER');
INSERT INTO public.educational_resources (id, title, description, url, category, provider_id, min_age, eligible_categories) VALUES (10, 'ESL Classes – South Seattle College', 'College-based English as a Second Language courses for adult learners.', 'https://southseattle.edu/continuing-education/esl', 'LANGUAGE', 6, 18, 'ASYLUM_SEEKER,OTHER,GREEN_CARD_HOLDER');
INSERT INTO public.educational_resources (id, title, description, url, category, provider_id, min_age, eligible_categories) VALUES (11, 'High School Completion & GED – South Seattle College', 'Programs for adults to complete high school diploma or prepare for GED tests.', 'https://southseattle.edu/basic-and-transitional-studies', 'UNIVERSITY', 6, 18, 'ASYLUM_SEEKER,OTHER,GREEN_CARD_HOLDER');
INSERT INTO public.educational_resources (id, title, description, url, category, provider_id, min_age, eligible_categories) VALUES (12, 'ESL Classes – El Centro de la Raza', 'English classes focusing on community, employment, and daily life for adult immigrants.', 'https://www.elcentrodelaraza.org/get-help/education-asset-building-programs/esl-classes', 'LANGUAGE', 7, 18, 'ASYLUM_SEEKER,OTHER,GREEN_CARD_HOLDER');
INSERT INTO public.educational_resources (id, title, description, url, category, provider_id, min_age, eligible_categories) VALUES (13, 'Bilingual Job Readiness – El Centro de la Raza', 'Job readiness, resume support, and bilingual employment services for Latinx and immigrant communities.', 'https://www.elcentrodelaraza.org', 'VOCATIONAL', 7, 18, 'ASYLUM_SEEKER,OTHER,GREEN_CARD_HOLDER');


--
-- Name: educational_resources_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.educational_resources_id_seq', 13, true);


--
-- Name: providers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.providers_id_seq', 7, true);


--
-- PostgreSQL database dump complete
--

\unrestrict skL5OzGtp9XvqiCshgb31cT1LmtIwxJxKKt0TnQYpP7xdcfkdYVpt5jSf4bUEIz

