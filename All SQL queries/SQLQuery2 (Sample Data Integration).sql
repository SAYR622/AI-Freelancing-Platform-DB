-- 1. Insert Users (1-10: Freelancers, 11-20: Clients, 21-22: Admins)
INSERT INTO Users (FullName, Email, PasswordHash, UserRole, AccountStatus) VALUES
('Kasun Perera',         'kasun.p@aifreelance.lk',     'HASH_KP01', 'Freelancer', 'Active'),
('Nethmi Silva',         'nethmi.s@aifreelance.lk',    'HASH_NS02', 'Freelancer', 'Active'),
('Tharindu Jayasinghe',  'tharindu.j@aifreelance.lk',  'HASH_TJ03', 'Freelancer', 'Active'),
('Dilshan Fernando',     'dilshan.f@aifreelance.lk',   'HASH_DF04', 'Freelancer', 'Active'),
('Amaya Wijesinghe',     'amaya.w@aifreelance.lk',     'HASH_AW05', 'Freelancer', 'Active'),
('Ravindu Senanayake',   'ravindu.s@aifreelance.lk',   'HASH_RS06', 'Freelancer', 'Active'),
('Sanduni Bandara',      'sanduni.b@aifreelance.lk',   'HASH_SB07', 'Freelancer', 'Active'),
('Chathura De Silva',    'chathura.d@aifreelance.lk',  'HASH_CD08', 'Freelancer', 'Active'),
('Kavindi Ratnayake',    'kavindi.r@aifreelance.lk',   'HASH_KR09', 'Freelancer', 'Active'),
('Shehan Gunasekara',    'shehan.g@aifreelance.lk',    'HASH_SG10', 'Freelancer', 'Active'),
('Ruwan Abeysekara',     'ruwan@lankafintech.lk',      'HASH_RA11', 'Client',     'Active'),
('Malini Wickramasinghe','malini@medisync.lk',         'HASH_MW12', 'Client',     'Active'),
('Nuwan Rajapaksa',      'nuwan@ceylonretail.lk',      'HASH_NR13', 'Client',     'Active'),
('Priya Subramaniam',    'priya@colombologistics.lk',  'HASH_PS14', 'Client',     'Active'),
('Dinesh Karunaratne',   'dinesh@agroai.lk',           'HASH_DK15', 'Client',     'Active'),
('Sajith Rodrigo',       'sajith@eduspark.lk',         'HASH_SR16', 'Client',     'Active'),
('Hasini Mendis',        'hasini@serendibbank.lk',     'HASH_HM17', 'Client',     'Active'),
('Roshan Ekanayake',     'roshan@smartgrid.lk',        'HASH_RE18', 'Client',     'Active'),
('Fathima Nazeer',       'fathima@texvision.lk',       'HASH_FN19', 'Client',     'Active'),
('Ashan Samarasinghe',   'ashan@cloudnova.io',         'HASH_AS20', 'Client',     'Active'),
('Nimal Herath',         'admin.nimal@aifreelance.lk', 'HASH_NH21', 'Admin',      'Active'),
('Chamari Dias',         'admin.chamari@aifreelance.lk','HASH_CD22','Admin',      'Active');

-- 2. Insert UserContacts (12 records showing multi-valued support)
INSERT INTO UserContacts (UserID, ContactNo) VALUES
(1,  '+94-77-1002001'), (1,  '+94-11-2654321'),
(2,  '+94-77-1002002'), (3,  '+94-71-2003003'),
(4,  '+94-76-3004004'), (5,  '+94-77-4005005'),
(11, '+94-11-5006001'), (11, '+94-77-5006009'),
(12, '+94-11-5006002'), (13, '+94-81-5006003'),
(14, '+94-11-5006004'), (21, '+94-11-9000001');

-- 3. Insert Freelancers (10 records)
INSERT INTO Freelancers (FreelancerID, Bio, HourlyRate, ExperienceYears, PortfolioURL, AvgRating, AvailabilityStatus) VALUES
(1,  'Senior ML Engineer specializing in fraud detection and tabular models.',   45.00, 5, 'https://github.com/kasun-ml',     5.00, 'Available'),
(2,  'Deep Learning & PyTorch specialist for medical imaging diagnostics.',      55.00, 6, 'https://github.com/nethmi-dl',    4.00, 'Available'),
(3,  'NLP & Sinhala/English chatbot developer using Hugging Face Transformers.', 40.00, 4, 'https://github.com/tharindu-nlp', 5.00, 'Busy'),
(4,  'Computer Vision engineer building real-time YOLO quality inspection.',     50.00, 5, 'https://github.com/dilshan-cv',   4.00, 'Available'),
(5,  'Generative AI architect specializing in RAG pipelines and LLM agents.',    65.00, 4, 'https://github.com/amaya-genai',  5.00, 'Busy'),
(6,  'Data Analytics & BI consultant for retail forecasting and Power BI.',      35.00, 3, 'https://github.com/ravindu-data', 4.00, 'Available'),
(7,  'Reinforcement learning and time-series forecasting specialist.',           48.00, 4, 'https://github.com/sanduni-ai',   0.00, 'Busy'),
(8,  'Edge AI & Computer Vision developer for agriculture drones.',              42.00, 3, 'https://github.com/chathura-cv',  0.00, 'Busy'),
(9,  'Enterprise LLM fine-tuning and prompt engineering consultant.',            60.00, 5, 'https://github.com/kavindi-llm',  0.00, 'Busy'),
(10, 'Full-stack Data Scientist focused on predictive maintenance.',             38.00, 3, 'https://github.com/shehan-ds',    0.00, 'Available');

-- 4. Insert Clients (10 records)
INSERT INTO Clients (ClientID, OrganizationName, Industry, City, Country) VALUES
(11, 'Lanka FinTech Solutions', 'Financial Services', 'Colombo',    'Sri Lanka'),
(12, 'MediSync Diagnostics',    'Healthcare',         'Colombo',    'Sri Lanka'),
(13, 'Ceylon Retail Group',     'E-Commerce',         'Kandy',      'Sri Lanka'),
(14, 'Colombo Logistics Hub',   'Supply Chain',       'Colombo',    'Sri Lanka'),
(15, 'AgroAI Innovations',      'Agriculture',        'Kurunegala', 'Sri Lanka'),
(16, 'EduSpark Learning',       'EdTech',             'Galle',      'Sri Lanka'),
(17, 'Serendib Digital Bank',   'Banking',            'Colombo',    'Sri Lanka'),
(18, 'SmartGrid Energy Lanka',  'Energy',             'Negombo',    'Sri Lanka'),
(19, 'TexVision Apparel',       'Manufacturing',      'Gampaha',    'Sri Lanka'),
(20, 'CloudNova Global',        'Software SaaS',      'Singapore',  'Singapore');

-- 5. Insert AISkills (12 records across all 6 AI categories)
INSERT INTO AISkills (SkillName, AICategory, Description) VALUES
('Scikit-Learn',            'Machine Learning',          'Classical ML algorithms and model evaluation'),
('XGBoost',                 'Machine Learning',          'Gradient boosted decision trees for tabular data'),
('PyTorch',                 'Deep Learning',             'Deep neural network training and inference'),
('TensorFlow',              'Deep Learning',             'Production deep learning pipelines'),
('Hugging Face NLP',        'Natural Language Processing','Pretrained transformer models for text'),
('Text Sentiment Analysis', 'Natural Language Processing','Opinion mining and multilingual classification'),
('YOLOv8 Object Detection', 'Computer Vision',           'Real-time object detection and tracking'),
('OpenCV',                  'Computer Vision',           'Classical image processing and calibration'),
('LangChain RAG',           'Generative AI',             'Retrieval-Augmented Generation LLM pipelines'),
('LLM Fine-Tuning',         'Generative AI',             'LoRA/QLoRA domain adaptation for foundation models'),
('Power BI Analytics',      'Data Analytics',            'Interactive executive KPI dashboards'),
('Time-Series Forecasting', 'Data Analytics',            'Demand and load prediction using Prophet/ARIMA');

-- 6. Insert FreelancerSkills (16 records)
INSERT INTO FreelancerSkills (FreelancerID, SkillID, ProficiencyLevel, YearsUsed) VALUES
(1, 1,  'Expert',       5), (1, 2,  'Expert',       4),
(2, 3,  'Expert',       5), (2, 4,  'Intermediate', 3),
(3, 5,  'Expert',       4), (3, 6,  'Expert',       3),
(4, 7,  'Expert',       4), (4, 8,  'Expert',       5),
(5, 9,  'Expert',       3), (5, 10, 'Expert',       2),
(6, 11, 'Expert',       3), (6, 12, 'Intermediate', 2),
(7, 12, 'Expert',       4), (8, 7,  'Intermediate', 2),
(9, 10, 'Expert',       4), (10, 1, 'Intermediate', 3);

-- 7. Insert AIServices (10 records)
INSERT INTO AIServices (FreelancerID, ServiceTitle, AICategory, BasePrice, DeliveryDays, Description) VALUES
(1,  'Credit Risk & Fraud ML Model',          'Machine Learning',          1200.00, 14, 'End-to-end XGBoost fraud scoring API with SHAP explainability.'),
(2,  'Medical X-Ray Classification Network',  'Deep Learning',             2000.00, 21, 'Custom PyTorch CNN trained and validated on clinical datasets.'),
(3,  'Multilingual Customer Support Bot',     'Natural Language Processing',1500.00, 15, 'Transformer-based support assistant for English and Sinhala.'),
(4,  'Factory Defect Vision Pipeline',        'Computer Vision',           2500.00, 20, 'Real-time YOLOv8 defect detection deployed on edge cameras.'),
(5,  'Enterprise Document RAG Assistant',     'Generative AI',             2200.00, 14, 'Private vector search and citation-backed LLM Q&A system.'),
(6,  'Retail Sales Forecasting Dashboard',    'Data Analytics',            1000.00, 10, 'Automated Power BI and Prophet forecasting suite.'),
(7,  'Energy Load Time-Series Predictor',     'Data Analytics',            1800.00, 18, 'Hourly electricity demand prediction model with anomaly alerts.'),
(8,  'Drone Crop Health Vision Analyzer',     'Computer Vision',           1600.00, 16, 'Aerial multispectral disease segmentation for plantations.'),
(9,  'Domain-Specific LLM Fine-Tuning',       'Generative AI',             3000.00, 21, 'QLoRA fine-tuning and evaluation benchmark on custom corpora.'),
(10, 'IoT Predictive Maintenance Engine',     'Machine Learning',          1400.00, 14, 'Sensor failure prediction pipeline with REST endpoint.');

-- 8. Insert Projects (12 records: 1-6 Completed, 7-10 In Progress, 11-12 Open)
INSERT INTO Projects (ClientID, ProjectTitle, AICategory, Description, Budget, Deadline, ProjectStatus, PostedDate) VALUES
(11, 'Transaction Fraud Scoring Engine',     'Machine Learning',          'Detect anomalous card transactions in under 50ms.',        1600.00, '2026-06-30', 'Completed',   '2026-05-01'),
(12, 'Chest X-Ray Triage Classifier',        'Deep Learning',             'Assist radiologists by flagging high-risk lung scans.',    2500.00, '2026-07-15', 'Completed',   '2026-05-10'),
(13, 'E-Commerce Review Sentiment Tracker',  'Natural Language Processing','Analyze customer reviews across 50k product SKUs.',         2000.00, '2026-08-01', 'Completed',   '2026-06-01'),
(14, 'Warehouse Parcel Barcode Vision',      'Computer Vision',           'Detect damaged cartons on conveyor belts in real time.',   3200.00, '2026-08-20', 'Completed',   '2026-06-15'),
(16, 'AI Study Tutor RAG Platform',          'Generative AI',             'Syllabus-grounded Q&A assistant for university students.', 2400.00, '2026-09-10', 'Completed',   '2026-07-01'),
(13, 'Holiday Demand Forecasting Suite',     'Data Analytics',            'SKU-level seasonal inventory forecasting dashboard.',      1700.00, '2026-09-30', 'Completed',   '2026-07-20'),
(18, 'Solar Grid Load Forecaster',           'Data Analytics',            'Predict regional solar generation and peak grid loads.',   3000.00, '2026-12-15', 'In Progress', '2026-09-01'),
(15, 'Tea Leaf Blight Drone Detector',       'Computer Vision',           'Identify early blight from drone imagery.',                2200.00, '2026-12-20', 'In Progress', '2026-09-10'),
(17, 'Banking Compliance Policy Copilot',    'Generative AI',             'Internal LLM copilot fine-tuned on CBSL regulations.',     3600.00, '2026-12-28', 'In Progress', '2026-09-25'),
(19, 'Fabric Loom Predictive Maintenance',   'Machine Learning',          'Predict motor wear from vibration telemetry.',             2000.00, '2027-01-10', 'In Progress', '2026-10-05'),
(20, 'SaaS Churn Prediction Pipeline',       'Machine Learning',          'Identify enterprise accounts at risk of churn.',           2500.00, '2027-02-15', 'Open',        '2026-11-01'),
(11, 'KYC Document OCR & Verification',      'Computer Vision',           'Extract and verify NIC/passport fields automatically.',    2800.00, '2027-02-28', 'Open',        '2026-11-10');

-- 9. Insert ProjectRequirements (12 records)
INSERT INTO ProjectRequirements (ProjectID, ReqNumber, SkillID, RequirementDetail, PriorityLevel) VALUES
(1,  1, 2,  'Achieve ROC-AUC >= 0.94 using XGBoost on imbalanced data',  'Mandatory'),
(1,  2, 1,  'Provide Scikit-Learn preprocessing pipeline',               'Preferred'),
(2,  1, 3,  'Train ResNet/DenseNet architecture in PyTorch',             'Mandatory'),
(3,  1, 5,  'Fine-tune multilingual transformer for review polarity',    'Mandatory'),
(4,  1, 7,  'Run YOLOv8 inference at >= 30 FPS on Jetson Orin',          'Mandatory'),
(5,  1, 9,  'Implement LangChain RAG with PDF citation traceability',    'Mandatory'),
(6,  1, 11, 'Deliver interactive Power BI executive report',             'Mandatory'),
(7,  1, 12, 'Produce 7-day rolling forecast with MAPE < 6%',             'Mandatory'),
(8,  1, 7,  'Detect leaf blight bounding boxes on 4K drone frames',      'Mandatory'),
(9,  1, 10, 'Fine-tune open-weights LLM with QLoRA for banking QA',      'Mandatory'),
(10, 1, 1,  'Build anomaly classifier on 10kHz vibration windows',       'Mandatory'),
(11, 1, 2,  'Deliver churn probability scores with feature importance',  'Mandatory');

-- 10. Insert Proposals (14 records: 1-10 Accepted, 11-12 Rejected, 13-14 Pending)
INSERT INTO Proposals (ProjectID, FreelancerID, BidAmount, EstimatedDays, CoverLetter, SubmittedDate, ProposalStatus) VALUES
(1,  1,  1500.00, 18, '5 years in FinTech fraud ML with SHAP dashboards.',         '2026-05-03', 'Accepted'),
(2,  2,  2400.00, 28, 'Published clinical imaging models in PyTorch.',             '2026-05-12', 'Accepted'),
(3,  3,  1800.00, 20, 'Built bilingual e-commerce sentiment engines.',             '2026-06-03', 'Accepted'),
(4,  4,  3000.00, 25, 'Deployed YOLOv8 inspection lines in 3 factories.',          '2026-06-17', 'Accepted'),
(5,  5,  2200.00, 22, 'Production RAG architecture with strict citations.',        '2026-07-03', 'Accepted'),
(6,  6,  1600.00, 16, 'Retail forecasting specialist with Power BI.',              '2026-07-22', 'Accepted'),
(7,  7,  2800.00, 30, 'Time-series specialist for renewable energy grids.',        '2026-09-04', 'Accepted'),
(8,  8,  2000.00, 24, 'Experience with drone vision in Sri Lankan estates.',       '2026-09-12', 'Accepted'),
(9,  9,  3500.00, 35, 'Secure on-premise QLoRA fine-tuning for banks.',            '2026-09-28', 'Accepted'),
(10, 10, 1900.00, 22, 'Industrial IoT predictive maintenance pipelines.',          '2026-10-08', 'Accepted'),
(1,  10, 1550.00, 21, 'Competing ML fraud detection proposal.',                    '2026-05-04', 'Rejected'),
(2,  4,  2450.00, 30, 'Competing medical imaging CV proposal.',                    '2026-05-13', 'Rejected'),
(11, 1,  2300.00, 20, 'XGBoost churn scoring with CRM webhook integration.',       '2026-11-04', 'Pending'),
(11, 6,  2100.00, 25, 'Churn analytics plus executive Power BI retention board.',  '2026-11-05', 'Pending');

-- 11. Insert ProjectAssignments (10 records matching Proposals 1-10)
INSERT INTO ProjectAssignments (ProjectID, FreelancerID, ProposalID, AgreedAmount, AmountPaid, OutstandingAmount, AssignedDate, CompletionDate, AssignmentStatus) VALUES
(1,  1,  1,  1500.00, 1500.00,    0.00, '2026-05-06', '2026-06-25', 'Completed'),
(2,  2,  2,  2400.00, 2400.00,    0.00, '2026-05-15', '2026-07-12', 'Completed'),
(3,  3,  3,  1800.00, 1800.00,    0.00, '2026-06-05', '2026-07-28', 'Completed'),
(4,  4,  4,  3000.00, 3000.00,    0.00, '2026-06-20', '2026-08-18', 'Completed'),
(5,  5,  5,  2200.00, 2200.00,    0.00, '2026-07-05', '2026-09-05', 'Completed'),
(6,  6,  6,  1600.00, 1600.00,    0.00, '2026-07-25', '2026-09-25', 'Completed'),
(7,  7,  7,  2800.00, 1000.00, 1800.00, '2026-09-07', NULL,         'In Progress'),
(8,  8,  8,  2000.00,  800.00, 1200.00, '2026-09-15', NULL,         'In Progress'),
(9,  9,  9,  3500.00, 1500.00, 2000.00, '2026-10-01', NULL,         'In Progress'),
(10, 10, 10, 1900.00,  500.00, 1400.00, '2026-10-12', NULL,         'In Progress');

-- 12. Insert Payments (12 records matching AmountPaid totals)
INSERT INTO Payments (AssignmentID, ClientID, Amount, PaymentDate, PaymentMethod, PaymentStatus, TransactionRef) VALUES
(1,  11,  750.00, '2026-05-07', 'Escrow',        'Completed', 'TXN-2026-0001'),
(1,  11,  750.00, '2026-06-26', 'Escrow',        'Completed', 'TXN-2026-0002'),
(2,  12, 1200.00, '2026-05-16', 'Bank Transfer', 'Completed', 'TXN-2026-0003'),
(2,  12, 1200.00, '2026-07-13', 'Bank Transfer', 'Completed', 'TXN-2026-0004'),
(3,  13, 1800.00, '2026-07-29', 'Credit Card',   'Completed', 'TXN-2026-0005'),
(4,  14, 3000.00, '2026-08-19', 'Bank Transfer', 'Completed', 'TXN-2026-0006'),
(5,  16, 2200.00, '2026-09-06', 'PayPal',        'Completed', 'TXN-2026-0007'),
(6,  13, 1600.00, '2026-09-26', 'Credit Card',   'Completed', 'TXN-2026-0008'),
(7,  18, 1000.00, '2026-09-10', 'Escrow',        'Completed', 'TXN-2026-0009'),
(8,  15,  800.00, '2026-09-18', 'Bank Transfer', 'Completed', 'TXN-2026-0010'),
(9,  17, 1500.00, '2026-10-03', 'Escrow',        'Completed', 'TXN-2026-0011'),
(10, 19,  500.00, '2026-10-15', 'Bank Transfer', 'Completed', 'TXN-2026-0012');

-- 13. Insert Reviews (12 bidirectional reviews for Completed Assignments 1-6)
INSERT INTO Reviews (AssignmentID, ReviewerID, RevieweeID, Rating, Comment, ReviewDate) VALUES
(1, 11, 1,  5, 'Outstanding fraud model; exceeded AUC target ahead of schedule.', '2026-06-28'),
(1, 1,  11, 5, 'Clear requirements and prompt escrow milestone release.',         '2026-06-29'),
(2, 12, 2,  4, 'Strong deep learning accuracy; minor delay in documentation.',    '2026-07-15'),
(2, 2,  12, 5, 'Great clinical dataset preparation and responsive team.',         '2026-07-16'),
(3, 13, 3,  5, 'Excellent multilingual NLP handling for local customer reviews.', '2026-07-31'),
(3, 3,  13, 4, 'Good collaboration throughout testing.',                          '2026-08-01'),
(4, 14, 4,  4, 'Reliable real-time conveyor vision system.',                      '2026-08-21'),
(4, 4,  14, 5, 'Smooth warehouse deployment support.',                            '2026-08-22'),
(5, 16, 5,  5, 'RAG citations worked flawlessly with zero hallucinations.',       '2026-09-08'),
(5, 5,  16, 5, 'Well-defined syllabus corpus and fast feedback.',                 '2026-09-09'),
(6, 13, 6,  4, 'Clean Power BI forecasting visuals with solid accuracy.',         '2026-09-28'),
(6, 6,  13, 5, 'Pleasant repeat client experience.',                              '2026-09-29');
GO
