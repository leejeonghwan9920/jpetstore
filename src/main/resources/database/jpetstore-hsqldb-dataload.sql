--
--    Copyright 2010-2026 the original author or authors.
--
--    Licensed under the Apache License, Version 2.0 (the "License");
--    you may not use this file except in compliance with the License.
--    You may obtain a copy of the License at
--
--       https://www.apache.org/licenses/LICENSE-2.0
--
--    Unless required by applicable law or agreed to in writing, software
--    distributed under the License is distributed on an "AS IS" BASIS,
--    WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
--    See the License for the specific language governing permissions and
--    limitations under the License.
--

INSERT INTO sequence VALUES('ordernum', 1000);

INSERT INTO signon VALUES('j2ee','j2ee');
INSERT INTO signon VALUES('ACID','ACID');

INSERT INTO account VALUES('j2ee','yourname@yourdomain.com','ABC', 'XYX', 'OK', '901 San Antonio Road', 'MS UCUP02-206', 'Palo Alto', 'CA', '94303', 'USA',  '555-555-5555');
INSERT INTO account VALUES('ACID','acid@yourdomain.com','ABC', 'XYX', 'OK', '901 San Antonio Road', 'MS UCUP02-206', 'Palo Alto', 'CA', '94303', 'USA',  '555-555-5555');

INSERT INTO profile VALUES('j2ee','english','DOGS',1,1);
INSERT INTO profile VALUES('ACID','english','CATS',1,1);

INSERT INTO bannerdata VALUES ('FISH','<image src="/jpetstore/images/banner_fish.gif">');
INSERT INTO bannerdata VALUES ('CATS','<image src="/jpetstore/images/banner_cats.gif">');
INSERT INTO bannerdata VALUES ('DOGS','<image src="/jpetstore/images/banner_dogs.gif">');
INSERT INTO bannerdata VALUES ('REPTILES','<image src="/jpetstore/images/banner_reptiles.gif">');
INSERT INTO bannerdata VALUES ('BIRDS','<image src="/jpetstore/images/banner_birds.gif">');

INSERT INTO category VALUES ('FISH','Fish','<image src="/jpetstore/images/fish_icon.gif"><font size="5" color="blue"> Fish</font>');
INSERT INTO category VALUES ('DOGS','Dogs','<image src="/jpetstore/images/dogs_icon.gif"><font size="5" color="blue"> Dogs</font>');
INSERT INTO category VALUES ('REPTILES','Reptiles','<image src="/jpetstore/images/reptiles_icon.gif"><font size="5" color="blue"> Reptiles</font>');
INSERT INTO category VALUES ('CATS','Cats','<image src="/jpetstore/images/cats_icon.gif"><font size="5" color="blue"> Cats</font>');
INSERT INTO category VALUES ('BIRDS','Birds','<image src="/jpetstore/images/birds_icon.gif"><font size="5" color="blue"> Birds</font>');

INSERT INTO product VALUES ('FI-SW-01','FISH','Angelfish','<image src="/jpetstore/images/fish1.gif">Salt Water fish from Australia');
INSERT INTO product VALUES ('FI-SW-02','FISH','Tiger Shark','<image src="/jpetstore/images/fish4.gif">Salt Water fish from Australia');
INSERT INTO product VALUES ('FI-FW-01','FISH', 'Koi','<image src="/jpetstore/images/fish3.gif">Fresh Water fish from Japan');
INSERT INTO product VALUES ('FI-FW-02','FISH', 'Goldfish','<image src="/jpetstore/images/fish2.gif">Fresh Water fish from China');
INSERT INTO product VALUES ('K9-BD-01','DOGS','Bulldog','<image src="/jpetstore/images/dog2.gif">Friendly dog from England');
INSERT INTO product VALUES ('K9-PO-02','DOGS','Poodle','<image src="/jpetstore/images/dog6.gif">Cute dog from France');
INSERT INTO product VALUES ('K9-DL-01','DOGS', 'Dalmation','<image src="/jpetstore/images/dog5.gif">Great dog for a Fire Station');
INSERT INTO product VALUES ('K9-RT-01','DOGS', 'Golden Retriever','<image src="/jpetstore/images/dog1.gif">Great family dog');
INSERT INTO product VALUES ('K9-RT-02','DOGS', 'Labrador Retriever','<image src="/jpetstore/images/dog5.gif">Great hunting dog');
INSERT INTO product VALUES ('K9-CW-01','DOGS', 'Chihuahua','<image src="/jpetstore/images/dog4.gif">Great companion dog');
INSERT INTO product VALUES ('RP-SN-01','REPTILES','Rattlesnake','<image src="/jpetstore/images/snake1.gif">Doubles as a watch dog');
INSERT INTO product VALUES ('RP-LI-02','REPTILES','Iguana','<image src="/jpetstore/images/lizard1.gif">Friendly green friend');
INSERT INTO product VALUES ('FL-DSH-01','CATS','Manx','<image src="/jpetstore/images/cat2.gif">Great for reducing mouse populations');
INSERT INTO product VALUES ('FL-DLH-02','CATS','Persian','<image src="/jpetstore/images/cat1.gif">Friendly house cat, doubles as a princess');
INSERT INTO product VALUES ('AV-CB-01','BIRDS','Amazon Parrot','<image src="/jpetstore/images/bird2.gif">Great companion for up to 75 years');
INSERT INTO product VALUES ('AV-SB-02','BIRDS','Finch','<image src="/jpetstore/images/bird1.gif">Great stress reliever');

INSERT INTO supplier VALUES (1,'XYZ Pets','AC','600 Avon Way','','Los Angeles','CA','94024','212-947-0797');
INSERT INTO supplier VALUES (2,'ABC Pets','AC','700 Abalone Way','','San Francisco ','CA','94024','415-947-0797');

INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-1','FI-SW-01',16.50,10.00,1,'P','Large');
INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-2','FI-SW-01',16.50,10.00,1,'P','Small');
INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-3','FI-SW-02',18.50,12.00,1,'P','Toothless');
INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-4','FI-FW-01',18.50,12.00,1,'P','Spotted');
INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-5','FI-FW-01',18.50,12.00,1,'P','Spotless');
INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-6','K9-BD-01',18.50,12.00,1,'P','Male Adult');
INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-7','K9-BD-01',18.50,12.00,1,'P','Female Puppy');
INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-8','K9-PO-02',18.50,12.00,1,'P','Male Puppy');
INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-9','K9-DL-01',18.50,12.00,1,'P','Spotless Male Puppy');
INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-10','K9-DL-01',18.50,12.00,1,'P','Spotted Adult Female');
INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-11','RP-SN-01',18.50,12.00,1,'P','Venomless');
INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-12','RP-SN-01',18.50,12.00,1,'P','Rattleless');
INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-13','RP-LI-02',18.50,12.00,1,'P','Green Adult');
INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-14','FL-DSH-01',58.50,12.00,1,'P','Tailless');
INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-15','FL-DSH-01',23.50,12.00,1,'P','With tail');
INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-16','FL-DLH-02',93.50,12.00,1,'P','Adult Female');
INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-17','FL-DLH-02',93.50,12.00,1,'P','Adult Male');
INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-18','AV-CB-01',193.50,92.00,1,'P','Adult Male');
INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-19','AV-SB-02',15.50, 2.00,1,'P','Adult Male');
INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-20','FI-FW-02',5.50, 2.00,1,'P','Adult Male');
INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-21','FI-FW-02',5.29, 1.00,1,'P','Adult Female');
INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-22','K9-RT-02',135.50, 100.00,1,'P','Adult Male');
INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-23','K9-RT-02',145.49, 100.00,1,'P','Adult Female');
INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-24','K9-RT-02',255.50, 92.00,1,'P','Adult Male');
INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-25','K9-RT-02',325.29, 90.00,1,'P','Adult Female');
INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-26','K9-CW-01',125.50, 92.00,1,'P','Adult Male');
INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-27','K9-CW-01',155.29, 90.00,1,'P','Adult Female');
INSERT INTO  item (itemid, productid, listprice, unitcost, supplier, status, attr1) VALUES('EST-28','K9-RT-01',155.29, 90.00,1,'P','Adult Female');

INSERT INTO inventory (itemid, qty ) VALUES ('EST-1',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-2',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-3',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-4',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-5',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-6',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-7',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-8',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-9',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-10',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-11',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-12',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-13',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-14',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-15',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-16',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-17',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-18',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-19',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-20',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-21',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-22',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-23',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-24',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-25',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-26',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-27',10000);
INSERT INTO inventory (itemid, qty ) VALUES ('EST-28',10000);

-- Pet License AI (개발용 샘플, ./mysql/03-pet-dataload.sql과 내용을 함께 맞춥니다)
INSERT INTO pet_admin (userid, created_at) VALUES ('j2ee', CURRENT_TIMESTAMP);

INSERT INTO pet_exam_policy (productid, risk_level, pass_score, area_weights) VALUES ('FI-FW-02', 'NORMAL', 80, 'ENVIRONMENT:25|DAILY_CARE:25|LONG_ABSENCE:25|RESPONSIBILITY:25');

INSERT INTO pet_knowledge (knowledge_id, productid, area, title, content, importance, difficulty, key_concepts, source, verified) VALUES (1, 'FI-FW-02', 'ENVIRONMENT', '금붕어 사육 수조 환경', '금붕어는 다 자라면 몸길이가 15cm 이상이 되고 배설량이 많아, 작은 어항보다 여과기가 있는 충분히 큰 수조에서 길러야 한다. 18~24°C 정도의 냉수 환경이 적합하며, 새 수조는 물속에 유익한 박테리아가 자리잡도록 물잡이(사이클링) 기간을 거친 뒤 물고기를 넣는다.', 'HIGH', 'NORMAL', '여과기|넓은 수조|물잡이|수온', '개발용 샘플 데이터 (실제 지식 조사 후 교체)', TRUE);
INSERT INTO pet_knowledge (knowledge_id, productid, area, title, content, importance, difficulty, key_concepts, source, verified) VALUES (2, 'FI-FW-02', 'DAILY_CARE', '금붕어 먹이 급여와 환수', '먹이는 하루 1~2회, 2~3분 안에 다 먹을 만큼만 준다. 남은 먹이는 수질을 나쁘게 하므로 건져낸다. 매주 물의 20~30% 정도를 염소를 제거한 물로 부분 환수한다.', 'HIGH', 'EASY', '소량 급여|부분 환수|염소 제거', '개발용 샘플 데이터 (실제 지식 조사 후 교체)', TRUE);
INSERT INTO pet_knowledge (knowledge_id, productid, area, title, content, importance, difficulty, key_concepts, source, verified) VALUES (3, 'FI-FW-02', 'LONG_ABSENCE', '집을 비울 때 금붕어 관리', '건강한 성체 금붕어는 며칠 정도 먹이를 먹지 않아도 견딜 수 있으므로, 짧은 외출 전에 먹이를 한꺼번에 많이 넣어 두면 수질만 나빠진다. 오래 비울 때는 자동 급이기를 쓰거나 돌봐줄 사람에게 급여량을 알려 주고, 출발 전에 환수와 여과기 점검을 해 둔다.', 'NORMAL', 'NORMAL', '과다 급여 금지|자동 급이기|사전 점검', '개발용 샘플 데이터 (실제 지식 조사 후 교체)', TRUE);
INSERT INTO pet_knowledge (knowledge_id, productid, area, title, content, importance, difficulty, key_concepts, source, verified) VALUES (4, 'FI-FW-02', 'RESPONSIBILITY', '금붕어 입양 전 책임', '금붕어는 적절히 관리하면 10년 이상 살 수 있어 오랫동안 돌볼 계획이 필요하다. 기르기 어려워졌다고 하천이나 연못에 방류하면 생태계를 교란하므로 절대 방류하지 않고 새로 키울 사람을 찾아야 한다.', 'HIGH', 'EASY', '긴 수명|방류 금지|재분양', '개발용 샘플 데이터 (실제 지식 조사 후 교체)', TRUE);

INSERT INTO pet_question (question_id, productid, knowledge_id, area, type, difficulty, points, question, options, answer, key_concepts, explanation, status, source_type, created_at, reviewed_by, reviewed_at, published_at) VALUES (1, 'FI-FW-02', 1, 'ENVIRONMENT', 'MULTIPLE_CHOICE', 'EASY', 15, '금붕어를 기르기에 가장 적합한 환경은?', '물을 자주 갈아 주는 작은 유리 어항|여과기가 있는 충분히 큰 수조|햇빛이 하루 종일 드는 창가의 어항|수온을 30°C 이상으로 유지하는 수조', '2', NULL, '금붕어는 크게 자라고 배설량이 많아 여과기가 있는 넓은 수조가 필요하다.', 'PUBLISHED', 'MANUAL', CURRENT_TIMESTAMP, 'j2ee', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO pet_question (question_id, productid, knowledge_id, area, type, difficulty, points, question, options, answer, key_concepts, explanation, status, source_type, created_at, reviewed_by, reviewed_at, published_at) VALUES (2, 'FI-FW-02', 1, 'ENVIRONMENT', 'SHORT_ANSWER', 'NORMAL', 10, '새 수조에 물고기를 넣기 전, 물속에 유익한 박테리아가 자리잡도록 기다리는 과정을 무엇이라고 하는가?', NULL, '물잡이|사이클링', NULL, '물잡이(사이클링)를 거치지 않으면 암모니아가 쌓여 물고기가 위험해진다.', 'PUBLISHED', 'MANUAL', CURRENT_TIMESTAMP, 'j2ee', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO pet_question (question_id, productid, knowledge_id, area, type, difficulty, points, question, options, answer, key_concepts, explanation, status, source_type, created_at, reviewed_by, reviewed_at, published_at) VALUES (3, 'FI-FW-02', 2, 'DAILY_CARE', 'OX', 'EASY', 10, '금붕어 먹이는 남더라도 넉넉하게 주는 것이 좋다.', NULL, 'X', NULL, '남은 먹이는 수질을 나쁘게 하므로 2~3분 안에 먹을 양만 준다.', 'PUBLISHED', 'MANUAL', CURRENT_TIMESTAMP, 'j2ee', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO pet_question (question_id, productid, knowledge_id, area, type, difficulty, points, question, options, answer, key_concepts, explanation, status, source_type, created_at, reviewed_by, reviewed_at, published_at) VALUES (4, 'FI-FW-02', 2, 'DAILY_CARE', 'ESSAY', 'NORMAL', 15, '금붕어 수조의 수질을 유지하기 위한 일상 관리 방법을 설명하시오.', NULL, '먹이는 2~3분 안에 먹을 양만 주고, 매주 물의 20~30%를 염소를 제거한 물로 부분 환수한다.', '소량 급여|부분 환수|염소 제거', '먹이 양 조절과 정기적인 부분 환수가 수질 관리의 기본이다.', 'PUBLISHED', 'MANUAL', CURRENT_TIMESTAMP, 'j2ee', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO pet_question (question_id, productid, knowledge_id, area, type, difficulty, points, question, options, answer, key_concepts, explanation, status, source_type, created_at, reviewed_by, reviewed_at, published_at) VALUES (5, 'FI-FW-02', 3, 'LONG_ABSENCE', 'MULTIPLE_CHOICE', 'NORMAL', 10, '3일 동안 집을 비울 때 가장 적절한 행동은?', '먹이를 3일 치 한꺼번에 넣어 둔다|출발 전 환수와 여과기를 점검하고, 필요하면 자동 급이기를 사용한다|여과기를 끄고 물을 가득 채워 둔다|수조 뚜껑을 닫고 조명을 계속 켜 둔다', '2', NULL, '먹이를 한꺼번에 넣으면 수질이 나빠진다. 출발 전 점검과 자동 급이기가 안전하다.', 'PUBLISHED', 'MANUAL', CURRENT_TIMESTAMP, 'j2ee', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO pet_question (question_id, productid, knowledge_id, area, type, difficulty, points, question, options, answer, key_concepts, explanation, status, source_type, created_at, reviewed_by, reviewed_at, published_at) VALUES (6, 'FI-FW-02', 3, 'LONG_ABSENCE', 'ESSAY', 'HARD', 15, '장기간 집을 비울 때 금붕어를 위해 준비해야 할 내용을 설명하시오.', NULL, '먹이를 한꺼번에 많이 넣지 않고 자동 급이기나 돌봐줄 사람을 준비하며, 출발 전 환수와 여과기를 점검한다.', '과다 급여 금지|자동 급이기|사전 점검', '과다 급여를 피하고, 급여 방법과 수조 상태를 미리 준비해야 한다.', 'PUBLISHED', 'MANUAL', CURRENT_TIMESTAMP, 'j2ee', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO pet_question (question_id, productid, knowledge_id, area, type, difficulty, points, question, options, answer, key_concepts, explanation, status, source_type, created_at, reviewed_by, reviewed_at, published_at) VALUES (7, 'FI-FW-02', 4, 'RESPONSIBILITY', 'OX', 'EASY', 10, '기르기 어려워진 금붕어는 가까운 하천에 놓아주는 것이 바람직하다.', NULL, 'X', NULL, '방류된 금붕어는 생태계를 교란하므로 새로 키울 사람을 찾아야 한다.', 'PUBLISHED', 'MANUAL', CURRENT_TIMESTAMP, 'j2ee', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO pet_question (question_id, productid, knowledge_id, area, type, difficulty, points, question, options, answer, key_concepts, explanation, status, source_type, created_at, reviewed_by, reviewed_at, published_at) VALUES (8, 'FI-FW-02', 4, 'RESPONSIBILITY', 'MULTIPLE_CHOICE', 'NORMAL', 15, '금붕어를 입양하기 전에 고려해야 할 내용으로 가장 적절한 것은?', '금붕어는 1~2년만 살기 때문에 짧게 기를 계획이면 된다|적절히 관리하면 10년 이상 살 수 있으므로 오랫동안 돌볼 계획이 필요하다|다 자라도 크기가 변하지 않아 작은 어항이면 충분하다|기르기 어려워지면 하천에 방류하면 된다', '2', NULL, '금붕어는 수명이 길어 입양 전에 장기 사육 계획을 세워야 한다.', 'PUBLISHED', 'MANUAL', CURRENT_TIMESTAMP, 'j2ee', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO pet_question (question_id, productid, knowledge_id, area, type, difficulty, points, question, options, answer, key_concepts, explanation, status, source_type, created_at, reviewed_by, reviewed_at, published_at) VALUES (9, 'FI-FW-02', 1, 'ENVIRONMENT', 'OX', 'EASY', 10, '금붕어는 열대어이므로 수온을 28°C 이상으로 유지해야 한다.', NULL, 'X', NULL, '금붕어는 18~24°C 정도의 냉수 환경이 적합하다.', 'DRAFT', 'MANUAL', CURRENT_TIMESTAMP, NULL, NULL, NULL);

ALTER TABLE pet_knowledge ALTER COLUMN knowledge_id RESTART WITH 100;
ALTER TABLE pet_question ALTER COLUMN question_id RESTART WITH 100;
