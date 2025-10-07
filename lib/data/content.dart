import '../models/content.dart';

final List<Field> fields = [
  Field(
    id: 'computer_science',
    name: 'علوم کامپیوتر',
    icon: 'laptop',
    color: '#FF8C00',
    description: 'برنامه نویسی، الگوریتم‌ها و توسعه نرم‌افزار'
  ),
  Field(
    id: 'bba',
    name: 'اقتصاد',
    icon: 'briefcase',
    color: '#FF6B35',
    description: 'مدیریت، امور مالی و استراتژی تجاری'
  )
];

final List<Year> years = [
  Year(
    id: 'cs_year_1',
    fieldId: 'computer_science',
    number: 1,
    title: 'سال ۱ - مبانی',
    description: 'اصول برنامه نویسی و مبانی ریاضی'
  ),
  Year(
    id: 'cs_year_2',
    fieldId: 'computer_science',
    number: 2,
    title: 'سال ۲ - مفاهیم اصلی',
    description: 'ساختار داده‌ها، الگوریتم‌ها و طراحی سیستم'
  ),
  Year(
    id: 'cs_year_3',
    fieldId: 'computer_science',
    number: 3,
    title: 'سال ۳ - موضوعات پیشرفته',
    description: 'حوزه‌های تخصصی و کار پروژه'
  ),
  Year(
    id: 'cs_year_4',
    fieldId: 'computer_science',
    number: 4,
    title: 'سال ۴ - پروژه نهایی',
    description: 'پروژه‌های نهایی و آماده‌سازی برای صنعت'
  ),
  Year(
    id: 'bba_year_1',
    fieldId: 'bba',
    number: 1,
    title: 'سال ۱ - مبانی تجارت',
    description: 'مقدمه‌ای بر تجارت و اقتصاد'
  ),
  Year(
    id: 'bba_year_2',
    fieldId: 'bba',
    number: 2,
    title: 'سال ۲ - وظایف اصلی',
    description: 'بازاریابی، امور مالی و عملیات'
  ),
  Year(
    id: 'bba_year_3',
    fieldId: 'bba',
    number: 3,
    title: 'سال ۳ - تخصص',
    description: 'حوزه تمرکز تجاری خود را انتخاب کنید'
  ),
  Year(
    id: 'bba_year_4',
    fieldId: 'bba',
    number: 4,
    title: 'سال ۴ - استراتژی',
    description: 'رهبری و مدیریت استراتژیک'
  )
];

final List<Semester> semesters = [
  Semester(id: 'cs_y1_s1', yearId: 'cs_year_1', number: 1, title: 'سمستر ۱', subjectCount: 4),
  Semester(id: 'cs_y1_s2', yearId: 'cs_year_1', number: 2, title: 'سمستر ۲', subjectCount: 3),
  Semester(id: 'cs_y2_s1', yearId: 'cs_year_2', number: 1, title: 'سمستر ۱', subjectCount: 3),
  Semester(id: 'cs_y2_s2', yearId: 'cs_year_2', number: 2, title: 'سمستر ۲', subjectCount: 3),
  Semester(id: 'bba_y1_s1', yearId: 'bba_year_1', number: 1, title: 'سمستر ۱', subjectCount: 3),
  Semester(id: 'bba_y1_s2', yearId: 'bba_year_1', number: 2, title: 'سمستر ۲', subjectCount: 3),
  Semester(id: 'bba_y2_s1', yearId: 'bba_year_2', number: 1, title: 'سمستر ۱', subjectCount: 3),
  Semester(id: 'bba_y2_s2', yearId: 'bba_year_2', number: 2, title: 'سمستر ۲', subjectCount: 3),
];

final List<Subject> subjects = [
  Subject(
    id: 'cs_y1_s1_calculus',
    semesterId: 'cs_y1_s1',
    name: 'Calculus',
    description: 'ریاضیات پایه و نظریه اعداد',
    icon: 'calculator',
    chapterCount: 14
  ),
  Subject(
    id: 'cs_y1_s1_english',
    semesterId: 'cs_y1_s1',
    name: 'English',
    description: 'زبان انگلیسی عمومی و تخصصی',
    icon: 'book-open',
    chapterCount: 14
  ),
  Subject(
    id: 'cs_y1_s1_intro_computing',
    semesterId: 'cs_y1_s1',
    name: 'Introduction to Computing',
    description: 'مقدمه‌ای بر علوم کامپیوتر و محاسبات',
    icon: 'laptop',
    chapterCount: 14
  ),
  Subject(
    id: 'cs_y1_s1_intro_programming',
    semesterId: 'cs_y1_s1',
    name: 'Introduction to Programming-I',
    description: 'مبانی برنامه نویسی و الگوریتم‌ها',
    icon: 'code',
    chapterCount: 14
  ),
  Subject(
    id: 'cs_y1_s1_it_skills',
    semesterId: 'cs_y1_s1',
    name: 'IT Skills',
    description: 'مهارت‌های فناوری اطلاعات و کامپیوتر',
    icon: 'computer',
    chapterCount: 14
  ),
  Subject(
    id: 'cs_y1_s1_network_fundamental',
    semesterId: 'cs_y1_s1',
    name: 'Network Fundamental',
    description: 'مبانی شبکه‌های کامپیوتری',
    icon: 'network',
    chapterCount: 14
  ),
];

final List<Chapter> chapters = [
  // Calculus Chapters (14 chapters)
  Chapter(id: 'calculus_ch1', subjectId: 'cs_y1_s1_calculus', title: 'Chapter 1: Introduction to Sets', description: 'Basic concepts of sets and set theory', content: '''# Chapter 1: Introduction to Sets

This chapter covers the fundamental concepts of set theory, including:
- Definition of sets
- Set notation
- Types of sets
- Set operations

Sets are fundamental building blocks in mathematics and computer science.''', estimatedReadTime: 15, order: 1),
  Chapter(id: 'calculus_ch2', subjectId: 'cs_y1_s1_calculus', title: 'Chapter 2: Functions and Relations', description: 'Understanding mathematical functions and relations', content: '''# Chapter 2: Functions and Relations

This chapter explores:
- Definition of functions
- Types of functions
- Relations between sets
- Function composition

Functions are essential for understanding calculus concepts.''', estimatedReadTime: 18, order: 2),
  Chapter(id: 'calculus_ch3', subjectId: 'cs_y1_s1_calculus', title: 'Chapter 3: Limits and Continuity', description: 'Introduction to limits and continuous functions', content: '''# Chapter 3: Limits and Continuity

Key topics include:
- Concept of limits
- Limit laws
- Continuity of functions
- Types of discontinuities

Limits form the foundation of differential calculus.''', estimatedReadTime: 20, order: 3),
  Chapter(id: 'calculus_ch4', subjectId: 'cs_y1_s1_calculus', title: 'Chapter 4: Derivatives', description: 'Basic concepts of differentiation', content: '''# Chapter 4: Derivatives

This chapter covers:
- Definition of derivatives
- Differentiation rules
- Chain rule
- Applications of derivatives

Derivatives measure rates of change.''', estimatedReadTime: 22, order: 4),
  Chapter(id: 'calculus_ch5', subjectId: 'cs_y1_s1_calculus', title: 'Chapter 5: Applications of Derivatives', description: 'Real-world applications of differentiation', content: '''# Chapter 5: Applications of Derivatives

Practical applications include:
- Optimization problems
- Related rates
- Curve sketching
- Motion problems

Derivatives solve many real-world problems.''', estimatedReadTime: 25, order: 5),
  Chapter(id: 'calculus_ch6', subjectId: 'cs_y1_s1_calculus', title: 'Chapter 6: Integration Basics', description: 'Introduction to integral calculus', content: '''# Chapter 6: Integration Basics

Fundamental concepts:
- Antiderivatives
- Indefinite integrals
- Basic integration rules
- Fundamental theorem of calculus

Integration is the reverse of differentiation.''', estimatedReadTime: 20, order: 6),
  Chapter(id: 'calculus_ch7', subjectId: 'cs_y1_s1_calculus', title: 'Chapter 7: Definite Integrals', description: 'Computing areas and definite integrals', content: '''# Chapter 7: Definite Integrals

Topics covered:
- Riemann sums
- Properties of definite integrals
- Area under curves
- Average value of functions

Definite integrals have geometric interpretations.''', estimatedReadTime: 18, order: 7),
  Chapter(id: 'calculus_ch8', subjectId: 'cs_y1_s1_calculus', title: 'Chapter 8: Integration Techniques', description: 'Advanced methods of integration', content: '''# Chapter 8: Integration Techniques

Advanced methods:
- Integration by parts
- Trigonometric substitution
- Partial fractions
- Numerical integration

These techniques solve complex integrals.''', estimatedReadTime: 24, order: 8),
  Chapter(id: 'calculus_ch9', subjectId: 'cs_y1_s1_calculus', title: 'Chapter 9: Sequences and Series', description: 'Introduction to infinite sequences and series', content: '''# Chapter 9: Sequences and Series

Key concepts:
- Convergence and divergence
- Arithmetic and geometric series
- Power series
- Taylor series

Series represent functions as infinite sums.''', estimatedReadTime: 22, order: 9),
  Chapter(id: 'calculus_ch10', subjectId: 'cs_y1_s1_calculus', title: 'Chapter 10: Parametric Equations', description: 'Working with parametric curves', content: '''# Chapter 10: Parametric Equations

Parametric representations:
- Parametric curves
- Calculus with parametric equations
- Arc length
- Surface area

Parametric equations describe complex curves.''', estimatedReadTime: 19, order: 10),
  Chapter(id: 'calculus_ch11', subjectId: 'cs_y1_s1_calculus', title: 'Chapter 11: Polar Coordinates', description: 'Calculus in polar coordinate system', content: '''# Chapter 11: Polar Coordinates

Polar system topics:
- Polar coordinate system
- Converting between systems
- Calculus in polar coordinates
- Area in polar coordinates

Polar coordinates simplify certain problems.''', estimatedReadTime: 17, order: 11),
  Chapter(id: 'calculus_ch12', subjectId: 'cs_y1_s1_calculus', title: 'Chapter 12: Differential Equations', description: 'Introduction to differential equations', content: '''# Chapter 12: Differential Equations

Basic concepts:
- First-order differential equations
- Separable equations
- Linear equations
- Applications

Differential equations model dynamic systems.''', estimatedReadTime: 21, order: 12),
  Chapter(id: 'calculus_ch13', subjectId: 'cs_y1_s1_calculus', title: 'Chapter 13: Multivariable Functions', description: 'Functions of several variables', content: '''# Chapter 13: Multivariable Functions

Multivariable calculus:
- Functions of two variables
- Partial derivatives
- Multiple integrals
- Applications

Extending calculus to higher dimensions.''', estimatedReadTime: 23, order: 13),
  Chapter(id: 'calculus_ch14', subjectId: 'cs_y1_s1_calculus', title: 'Chapter 14: Review and Applications', description: 'Comprehensive review and real-world applications', content: '''# Chapter 14: Review and Applications

Comprehensive review:
- Key concepts summary
- Problem-solving strategies
- Real-world applications
- Exam preparation

Bringing together all calculus concepts.''', estimatedReadTime: 16, order: 14),

  // English Chapters (14 chapters)
  Chapter(id: 'english_ch1', subjectId: 'cs_y1_s1_english', title: 'Chapter 1: Basic Grammar Review', description: 'Fundamental English grammar concepts', content: '''# Chapter 1: Basic Grammar Review

Grammar fundamentals:
- Parts of speech
- Sentence structure
- Verb tenses
- Common errors

Solid grammar foundation is essential.''', estimatedReadTime: 12, order: 1),
  Chapter(id: 'english_ch2', subjectId: 'cs_y1_s1_english', title: 'Chapter 2: Academic Vocabulary', description: 'Building academic and technical vocabulary', content: '''# Chapter 2: Academic Vocabulary

Vocabulary building:
- Academic word lists
- Context clues
- Word formation
- Technical terms

Expanding vocabulary improves communication.''', estimatedReadTime: 14, order: 2),
  Chapter(id: 'english_ch3', subjectId: 'cs_y1_s1_english', title: 'Chapter 3: Reading Comprehension', description: 'Strategies for effective reading', content: '''# Chapter 3: Reading Comprehension

Reading strategies:
- Skimming and scanning
- Main idea identification
- Critical reading
- Note-taking techniques

Effective reading enhances learning.''', estimatedReadTime: 16, order: 3),
  Chapter(id: 'english_ch4', subjectId: 'cs_y1_s1_english', title: 'Chapter 4: Writing Fundamentals', description: 'Basic principles of academic writing', content: '''# Chapter 4: Writing Fundamentals

Writing basics:
- Paragraph structure
- Topic sentences
- Supporting details
- Transitions

Clear writing communicates ideas effectively.''', estimatedReadTime: 18, order: 4),
  Chapter(id: 'english_ch5', subjectId: 'cs_y1_s1_english', title: 'Chapter 5: Essay Writing', description: 'Structure and organization of essays', content: '''# Chapter 5: Essay Writing

Essay components:
- Introduction and thesis
- Body paragraphs
- Conclusion
- Revision strategies

Well-structured essays present arguments clearly.''', estimatedReadTime: 20, order: 5),
  Chapter(id: 'english_ch6', subjectId: 'cs_y1_s1_english', title: 'Chapter 6: Research Skills', description: 'Finding and evaluating sources', content: '''# Chapter 6: Research Skills

Research fundamentals:
- Source evaluation
- Citation methods
- Avoiding plagiarism
- Database searching

Good research supports strong arguments.''', estimatedReadTime: 17, order: 6),
  Chapter(id: 'english_ch7', subjectId: 'cs_y1_s1_english', title: 'Chapter 7: Presentation Skills', description: 'Effective oral communication', content: '''# Chapter 7: Presentation Skills

Presentation elements:
- Organization and structure
- Visual aids
- Delivery techniques
- Audience engagement

Confident presentation enhances impact.''', estimatedReadTime: 15, order: 7),
  Chapter(id: 'english_ch8', subjectId: 'cs_y1_s1_english', title: 'Chapter 8: Technical Communication', description: 'Writing for technical audiences', content: '''# Chapter 8: Technical Communication

Technical writing:
- Clarity and precision
- Documentation standards
- User manuals
- Technical reports

Technical communication requires special skills.''', estimatedReadTime: 19, order: 8),
  Chapter(id: 'english_ch9', subjectId: 'cs_y1_s1_english', title: 'Chapter 9: Business English', description: 'Professional communication skills', content: '''# Chapter 9: Business English

Business communication:
- Email etiquette
- Meeting participation
- Negotiation language
- Professional correspondence

Business English opens career opportunities.''', estimatedReadTime: 16, order: 9),
  Chapter(id: 'english_ch10', subjectId: 'cs_y1_s1_english', title: 'Chapter 10: Critical Thinking', description: 'Developing analytical skills', content: '''# Chapter 10: Critical Thinking

Critical analysis:
- Logical reasoning
- Argument evaluation
- Bias recognition
- Problem-solving

Critical thinking improves decision-making.''', estimatedReadTime: 18, order: 10),
  Chapter(id: 'english_ch11', subjectId: 'cs_y1_s1_english', title: 'Chapter 11: Literature Analysis', description: 'Understanding and analyzing texts', content: '''# Chapter 11: Literature Analysis

Literary analysis:
- Theme identification
- Character analysis
- Symbolism
- Cultural context

Literature analysis develops interpretation skills.''', estimatedReadTime: 21, order: 11),
  Chapter(id: 'english_ch12', subjectId: 'cs_y1_s1_english', title: 'Chapter 12: Media Literacy', description: 'Understanding modern media', content: '''# Chapter 12: Media Literacy

Media analysis:
- Digital communication
- Social media impact
- Information verification
- Media bias

Media literacy is essential in digital age.''', estimatedReadTime: 14, order: 12),
  Chapter(id: 'english_ch13', subjectId: 'cs_y1_s1_english', title: 'Chapter 13: Cross-Cultural Communication', description: 'Communicating across cultures', content: '''# Chapter 13: Cross-Cultural Communication

Cultural awareness:
- Cultural differences
- Communication styles
- Avoiding misunderstandings
- Global perspectives

Cultural sensitivity improves communication.''', estimatedReadTime: 17, order: 13),
  Chapter(id: 'english_ch14', subjectId: 'cs_y1_s1_english', title: 'Chapter 14: Language Portfolio', description: 'Compiling and reflecting on learning', content: '''# Chapter 14: Language Portfolio

Portfolio development:
- Self-assessment
- Learning reflection
- Goal setting
- Continuous improvement

Portfolios track language development.''', estimatedReadTime: 13, order: 14),

  // Introduction to Computing Chapters (14 chapters)
  Chapter(id: 'intro_computing_ch1', subjectId: 'cs_y1_s1_intro_computing', title: 'Chapter 1: Computer Fundamentals', description: 'Basic concepts of computer systems', content: '''# Chapter 1: Computer Fundamentals

Computer basics:
- What is a computer?
- Types of computers
- Computer components
- Input/Output devices

Understanding computer fundamentals is essential.''', estimatedReadTime: 15, order: 1),
  Chapter(id: 'intro_computing_ch2', subjectId: 'cs_y1_s1_intro_computing', title: 'Chapter 2: Hardware Components', description: 'Understanding computer hardware', content: '''# Chapter 2: Hardware Components

Hardware elements:
- CPU and processors
- Memory types
- Storage devices
- Motherboard components

Hardware forms the physical foundation.''', estimatedReadTime: 18, order: 2),
  Chapter(id: 'intro_computing_ch3', subjectId: 'cs_y1_s1_intro_computing', title: 'Chapter 3: Software Systems', description: 'Introduction to software and operating systems', content: '''# Chapter 3: Software Systems

Software categories:
- System software
- Application software
- Operating systems
- Device drivers

Software brings hardware to life.''', estimatedReadTime: 16, order: 3),
  Chapter(id: 'intro_computing_ch4', subjectId: 'cs_y1_s1_intro_computing', title: 'Chapter 4: Number Systems', description: 'Binary, decimal, and hexadecimal systems', content: '''# Chapter 4: Number Systems

Number representations:
- Binary system
- Decimal system
- Hexadecimal system
- Conversions between systems

Computers work with different number systems.''', estimatedReadTime: 20, order: 4),
  Chapter(id: 'intro_computing_ch5', subjectId: 'cs_y1_s1_intro_computing', title: 'Chapter 5: Data Representation', description: 'How computers store and process data', content: '''# Chapter 5: Data Representation

Data storage:
- Character encoding
- Image representation
- Audio and video data
- Compression techniques

Data representation affects storage and processing.''', estimatedReadTime: 17, order: 5),
  Chapter(id: 'intro_computing_ch6', subjectId: 'cs_y1_s1_intro_computing', title: 'Chapter 6: Computer Networks', description: 'Basics of networking and internet', content: '''# Chapter 6: Computer Networks

Networking fundamentals:
- Network types
- Internet protocols
- Network topologies
- Communication methods

Networks connect computers globally.''', estimatedReadTime: 19, order: 6),
  Chapter(id: 'intro_computing_ch7', subjectId: 'cs_y1_s1_intro_computing', title: 'Chapter 7: Internet and Web', description: 'World Wide Web and internet services', content: '''# Chapter 7: Internet and Web

Web technologies:
- Web browsers
- HTML basics
- URLs and domains
- Web services

The web revolutionized information sharing.''', estimatedReadTime: 16, order: 7),
  Chapter(id: 'intro_computing_ch8', subjectId: 'cs_y1_s1_intro_computing', title: 'Chapter 8: Database Concepts', description: 'Introduction to databases and data management', content: '''# Chapter 8: Database Concepts

Database fundamentals:
- Data organization
- Database types
- DBMS systems
- Data relationships

Databases organize and manage information.''', estimatedReadTime: 18, order: 8),
  Chapter(id: 'intro_computing_ch9', subjectId: 'cs_y1_s1_intro_computing', title: 'Chapter 9: Computer Security', description: 'Basic security concepts and practices', content: '''# Chapter 9: Computer Security

Security essentials:
- Threats and vulnerabilities
- Password security
- Antivirus software
- Safe computing practices

Security protects digital assets.''', estimatedReadTime: 17, order: 9),
  Chapter(id: 'intro_computing_ch10', subjectId: 'cs_y1_s1_intro_computing', title: 'Chapter 10: Algorithms and Logic', description: 'Problem-solving with algorithms', content: '''# Chapter 10: Algorithms and Logic

Algorithmic thinking:
- Problem-solving steps
- Flowcharts
- Pseudocode
- Logic structures

Algorithms solve computational problems.''', estimatedReadTime: 21, order: 10),
  Chapter(id: 'intro_computing_ch11', subjectId: 'cs_y1_s1_intro_computing', title: 'Chapter 11: Computer Graphics', description: 'Basics of digital graphics and multimedia', content: '''# Chapter 11: Computer Graphics

Graphics concepts:
- Raster vs vector graphics
- Color models
- Image formats
- Graphics software

Graphics enhance digital communication.''', estimatedReadTime: 15, order: 11),
  Chapter(id: 'intro_computing_ch12', subjectId: 'cs_y1_s1_intro_computing', title: 'Chapter 12: Artificial Intelligence', description: 'Introduction to AI and machine learning', content: '''# Chapter 12: Artificial Intelligence

AI fundamentals:
- What is AI?
- Machine learning basics
- AI applications
- Future of AI

AI transforms how computers solve problems.''', estimatedReadTime: 19, order: 12),
  Chapter(id: 'intro_computing_ch13', subjectId: 'cs_y1_s1_intro_computing', title: 'Chapter 13: Ethics in Computing', description: 'Ethical considerations in technology', content: '''# Chapter 13: Ethics in Computing

Ethical issues:
- Privacy concerns
- Digital rights
- Technology impact
- Professional responsibility

Ethics guide responsible technology use.''', estimatedReadTime: 16, order: 13),
  Chapter(id: 'intro_computing_ch14', subjectId: 'cs_y1_s1_intro_computing', title: 'Chapter 14: Future of Computing', description: 'Emerging technologies and trends', content: '''# Chapter 14: Future of Computing

Emerging trends:
- Quantum computing
- Cloud computing
- Internet of Things
- Blockchain technology

Computing continues to evolve rapidly.''', estimatedReadTime: 18, order: 14),

  // Introduction to Programming-I Chapters (14 chapters)
  Chapter(id: 'intro_programming_ch1', subjectId: 'cs_y1_s1_intro_programming', title: 'Chapter 1: Programming Basics', description: 'Introduction to programming concepts', content: '''# Chapter 1: Programming Basics

Programming fundamentals:
- What is programming?
- Programming languages
- Development environment
- First program

Programming brings ideas to life.''', estimatedReadTime: 16, order: 1),
  Chapter(id: 'intro_programming_ch2', subjectId: 'cs_y1_s1_intro_programming', title: 'Chapter 2: Variables and Data Types', description: 'Working with data in programs', content: '''# Chapter 2: Variables and Data Types

Data handling:
- Variable declaration
- Data types
- Constants
- Type conversion

Variables store and manipulate data.''', estimatedReadTime: 18, order: 2),
  Chapter(id: 'intro_programming_ch3', subjectId: 'cs_y1_s1_intro_programming', title: 'Chapter 3: Operators and Expressions', description: 'Mathematical and logical operations', content: '''# Chapter 3: Operators and Expressions

Operations:
- Arithmetic operators
- Comparison operators
- Logical operators
- Expression evaluation

Operators perform computations.''', estimatedReadTime: 17, order: 3),
  Chapter(id: 'intro_programming_ch4', subjectId: 'cs_y1_s1_intro_programming', title: 'Chapter 4: Control Structures', description: 'Decision making and program flow', content: '''# Chapter 4: Control Structures

Program control:
- If statements
- Switch statements
- Nested conditions
- Boolean logic

Control structures direct program execution.''', estimatedReadTime: 20, order: 4),
  Chapter(id: 'intro_programming_ch5', subjectId: 'cs_y1_s1_intro_programming', title: 'Chapter 5: Loops and Iteration', description: 'Repeating code execution', content: '''# Chapter 5: Loops and Iteration

Iteration concepts:
- For loops
- While loops
- Do-while loops
- Loop control

Loops enable repetitive tasks.''', estimatedReadTime: 19, order: 5),
  Chapter(id: 'intro_programming_ch6', subjectId: 'cs_y1_s1_intro_programming', title: 'Chapter 6: Functions and Methods', description: 'Organizing code with functions', content: '''# Chapter 6: Functions and Methods

Code organization:
- Function definition
- Parameters and arguments
- Return values
- Function scope

Functions promote code reusability.''', estimatedReadTime: 21, order: 6),
  Chapter(id: 'intro_programming_ch7', subjectId: 'cs_y1_s1_intro_programming', title: 'Chapter 7: Arrays and Lists', description: 'Working with collections of data', content: '''# Chapter 7: Arrays and Lists

Data collections:
- Array declaration
- Array operations
- Multi-dimensional arrays
- Dynamic lists

Arrays store multiple related values.''', estimatedReadTime: 18, order: 7),
  Chapter(id: 'intro_programming_ch8', subjectId: 'cs_y1_s1_intro_programming', title: 'Chapter 8: Strings and Text Processing', description: 'Manipulating text data', content: '''# Chapter 8: Strings and Text Processing

Text handling:
- String operations
- String methods
- Text parsing
- Regular expressions

Strings handle textual information.''', estimatedReadTime: 17, order: 8),
  Chapter(id: 'intro_programming_ch9', subjectId: 'cs_y1_s1_intro_programming', title: 'Chapter 9: File Input/Output', description: 'Reading and writing files', content: '''# Chapter 9: File Input/Output

File operations:
- File opening/closing
- Reading from files
- Writing to files
- File handling errors

File I/O enables data persistence.''', estimatedReadTime: 19, order: 9),
  Chapter(id: 'intro_programming_ch10', subjectId: 'cs_y1_s1_intro_programming', title: 'Chapter 10: Error Handling', description: 'Managing program errors and exceptions', content: '''# Chapter 10: Error Handling

Error management:
- Types of errors
- Exception handling
- Try-catch blocks
- Debugging techniques

Error handling improves program reliability.''', estimatedReadTime: 16, order: 10),
  Chapter(id: 'intro_programming_ch11', subjectId: 'cs_y1_s1_intro_programming', title: 'Chapter 11: Object-Oriented Basics', description: 'Introduction to OOP concepts', content: '''# Chapter 11: Object-Oriented Basics

OOP fundamentals:
- Classes and objects
- Encapsulation
- Inheritance basics
- Method overriding

OOP organizes code around objects.''', estimatedReadTime: 22, order: 11),
  Chapter(id: 'intro_programming_ch12', subjectId: 'cs_y1_s1_intro_programming', title: 'Chapter 12: Data Structures', description: 'Basic data organization techniques', content: '''# Chapter 12: Data Structures

Data organization:
- Stacks and queues
- Linked lists
- Trees basics
- Hash tables

Data structures optimize data access.''', estimatedReadTime: 20, order: 12),
  Chapter(id: 'intro_programming_ch13', subjectId: 'cs_y1_s1_intro_programming', title: 'Chapter 13: Testing and Debugging', description: 'Ensuring program correctness', content: '''# Chapter 13: Testing and Debugging

Quality assurance:
- Testing strategies
- Unit testing
- Debugging tools
- Code review

Testing ensures program correctness.''', estimatedReadTime: 18, order: 13),
  Chapter(id: 'intro_programming_ch14', subjectId: 'cs_y1_s1_intro_programming', title: 'Chapter 14: Project Development', description: 'Building complete programs', content: '''# Chapter 14: Project Development

Project skills:
- Project planning
- Code organization
- Documentation
- Version control

Projects apply programming skills comprehensively.''', estimatedReadTime: 21, order: 14),

  // IT Skills Chapters (14 chapters)
  Chapter(id: 'it_skills_ch1', subjectId: 'cs_y1_s1_it_skills', title: 'Chapter 1: Computer Literacy', description: 'Basic computer operation skills', content: '''# Chapter 1: Computer Literacy

Basic skills:
- Operating system navigation
- File management
- System settings
- Keyboard shortcuts

Computer literacy is fundamental today.''', estimatedReadTime: 14, order: 1),
  Chapter(id: 'it_skills_ch2', subjectId: 'cs_y1_s1_it_skills', title: 'Chapter 2: Word Processing', description: 'Creating and formatting documents', content: '''# Chapter 2: Word Processing

Document creation:
- Text formatting
- Document structure
- Tables and lists
- Templates and styles

Word processing creates professional documents.''', estimatedReadTime: 16, order: 2),
  Chapter(id: 'it_skills_ch3', subjectId: 'cs_y1_s1_it_skills', title: 'Chapter 3: Spreadsheets', description: 'Data analysis with spreadsheet software', content: '''# Chapter 3: Spreadsheets

Spreadsheet skills:
- Cell operations
- Formulas and functions
- Charts and graphs
- Data analysis

Spreadsheets organize and analyze data.''', estimatedReadTime: 18, order: 3),
  Chapter(id: 'it_skills_ch4', subjectId: 'cs_y1_s1_it_skills', title: 'Chapter 4: Presentations', description: 'Creating effective presentations', content: '''# Chapter 4: Presentations

Presentation design:
- Slide layouts
- Visual elements
- Animations and transitions
- Delivery techniques

Presentations communicate ideas visually.''', estimatedReadTime: 17, order: 4),
  Chapter(id: 'it_skills_ch5', subjectId: 'cs_y1_s1_it_skills', title: 'Chapter 5: Internet and Email', description: 'Web browsing and email communication', content: '''# Chapter 5: Internet and Email

Online communication:
- Web browsing techniques
- Search strategies
- Email management
- Online etiquette

Internet skills enable global communication.''', estimatedReadTime: 15, order: 5),
  Chapter(id: 'it_skills_ch6', subjectId: 'cs_y1_s1_it_skills', title: 'Chapter 6: Cloud Computing', description: 'Using cloud services and storage', content: '''# Chapter 6: Cloud Computing

Cloud services:
- Cloud storage
- Online collaboration
- Cloud applications
- Data synchronization

Cloud computing provides flexible access.''', estimatedReadTime: 16, order: 6),
  Chapter(id: 'it_skills_ch7', subjectId: 'cs_y1_s1_it_skills', title: 'Chapter 7: Digital Security', description: 'Protecting digital information', content: '''# Chapter 7: Digital Security

Security practices:
- Password management
- Safe browsing
- Malware protection
- Data backup

Security protects digital assets.''', estimatedReadTime: 17, order: 7),
  Chapter(id: 'it_skills_ch8', subjectId: 'cs_y1_s1_it_skills', title: 'Chapter 8: Social Media', description: 'Professional use of social platforms', content: '''# Chapter 8: Social Media

Social networking:
- Platform features
- Professional networking
- Content creation
- Digital reputation

Social media builds professional networks.''', estimatedReadTime: 14, order: 8),
  Chapter(id: 'it_skills_ch9', subjectId: 'cs_y1_s1_it_skills', title: 'Chapter 9: Digital Content Creation', description: 'Creating multimedia content', content: '''# Chapter 9: Digital Content Creation

Content creation:
- Image editing
- Video basics
- Audio recording
- Web content

Digital content engages audiences.''', estimatedReadTime: 19, order: 9),
  Chapter(id: 'it_skills_ch10', subjectId: 'cs_y1_s1_it_skills', title: 'Chapter 10: Project Management Tools', description: 'Using digital tools for project management', content: '''# Chapter 10: Project Management Tools

Project organization:
- Task management
- Timeline planning
- Collaboration tools
- Progress tracking

Digital tools enhance project efficiency.''', estimatedReadTime: 18, order: 10),
  Chapter(id: 'it_skills_ch11', subjectId: 'cs_y1_s1_it_skills', title: 'Chapter 11: Data Management', description: 'Organizing and managing digital data', content: '''# Chapter 11: Data Management

Data organization:
- File systems
- Database basics
- Data backup
- Version control

Good data management prevents loss.''', estimatedReadTime: 16, order: 11),
  Chapter(id: 'it_skills_ch12', subjectId: 'cs_y1_s1_it_skills', title: 'Chapter 12: Troubleshooting', description: 'Solving common computer problems', content: '''# Chapter 12: Troubleshooting

Problem solving:
- Common issues
- Diagnostic techniques
- Solution strategies
- Help resources

Troubleshooting skills solve technical problems.''', estimatedReadTime: 17, order: 12),
  Chapter(id: 'it_skills_ch13', subjectId: 'cs_y1_s1_it_skills', title: 'Chapter 13: Digital Citizenship', description: 'Responsible technology use', content: '''# Chapter 13: Digital Citizenship

Responsible use:
- Digital ethics
- Online behavior
- Information literacy
- Digital footprint

Digital citizenship promotes responsible use.''', estimatedReadTime: 15, order: 13),
  Chapter(id: 'it_skills_ch14', subjectId: 'cs_y1_s1_it_skills', title: 'Chapter 14: Emerging Technologies', description: 'Staying current with technology trends', content: '''# Chapter 14: Emerging Technologies

Technology trends:
- Mobile computing
- Artificial intelligence
- Virtual reality
- Internet of Things

Staying current with technology is essential.''', estimatedReadTime: 16, order: 14),

  // Network Fundamental Chapters (14 chapters)
  Chapter(id: 'network_fundamental_ch1', subjectId: 'cs_y1_s1_network_fundamental', title: 'Chapter 1: Network Basics', description: 'Introduction to computer networking', content: '''# Chapter 1: Network Basics

Networking fundamentals:
- What is a network?
- Network benefits
- Network types
- Basic terminology

Networks connect devices for communication.''', estimatedReadTime: 15, order: 1),
  Chapter(id: 'network_fundamental_ch2', subjectId: 'cs_y1_s1_network_fundamental', title: 'Chapter 2: Network Topologies', description: 'Physical and logical network arrangements', content: '''# Chapter 2: Network Topologies

Network layouts:
- Bus topology
- Star topology
- Ring topology
- Mesh topology

Topology affects network performance.''', estimatedReadTime: 17, order: 2),
  Chapter(id: 'network_fundamental_ch3', subjectId: 'cs_y1_s1_network_fundamental', title: 'Chapter 3: Network Hardware', description: 'Devices that enable networking', content: '''# Chapter 3: Network Hardware

Network devices:
- Network cards
- Hubs and switches
- Routers
- Access points

Hardware enables network connectivity.''', estimatedReadTime: 18, order: 3),
  Chapter(id: 'network_fundamental_ch4', subjectId: 'cs_y1_s1_network_fundamental', title: 'Chapter 4: Network Protocols', description: 'Rules for network communication', content: '''# Chapter 4: Network Protocols

Communication rules:
- Protocol basics
- TCP/IP suite
- HTTP and HTTPS
- FTP and SMTP

Protocols enable standardized communication.''', estimatedReadTime: 19, order: 4),
  Chapter(id: 'network_fundamental_ch5', subjectId: 'cs_y1_s1_network_fundamental', title: 'Chapter 5: OSI Model', description: 'Seven-layer network reference model', content: '''# Chapter 5: OSI Model

Layered approach:
- Physical layer
- Data link layer
- Network layer
- Transport layer

OSI model organizes network functions.''', estimatedReadTime: 20, order: 5),
  Chapter(id: 'network_fundamental_ch6', subjectId: 'cs_y1_s1_network_fundamental', title: 'Chapter 6: IP Addressing', description: 'Network addressing and subnetting', content: '''# Chapter 6: IP Addressing

Address systems:
- IPv4 addressing
- IPv6 basics
- Subnetting
- DHCP

IP addresses identify network devices.''', estimatedReadTime: 21, order: 6),
  Chapter(id: 'network_fundamental_ch7', subjectId: 'cs_y1_s1_network_fundamental', title: 'Chapter 7: Local Area Networks', description: 'LAN technologies and implementation', content: '''# Chapter 7: Local Area Networks

LAN concepts:
- Ethernet standards
- Wireless LANs
- Network setup
- LAN management

LANs connect local devices efficiently.''', estimatedReadTime: 18, order: 7),
  Chapter(id: 'network_fundamental_ch8', subjectId: 'cs_y1_s1_network_fundamental', title: 'Chapter 8: Wide Area Networks', description: 'WAN technologies and internet', content: '''# Chapter 8: Wide Area Networks

WAN technologies:
- Internet structure
- ISP connections
- WAN protocols
- Remote access

WANs connect distant networks.''', estimatedReadTime: 17, order: 8),
  Chapter(id: 'network_fundamental_ch9', subjectId: 'cs_y1_s1_network_fundamental', title: 'Chapter 9: Network Security', description: 'Protecting network resources', content: '''# Chapter 9: Network Security

Security measures:
- Firewalls
- Encryption
- Access control
- Security policies

Security protects network resources.''', estimatedReadTime: 19, order: 9),
  Chapter(id: 'network_fundamental_ch10', subjectId: 'cs_y1_s1_network_fundamental', title: 'Chapter 10: Wireless Networks', description: 'Wireless communication technologies', content: '''# Chapter 10: Wireless Networks

Wireless technologies:
- Wi-Fi standards
- Bluetooth
- Cellular networks
- Wireless security

Wireless networks provide mobility.''', estimatedReadTime: 16, order: 10),
  Chapter(id: 'network_fundamental_ch11', subjectId: 'cs_y1_s1_network_fundamental', title: 'Chapter 11: Network Services', description: 'Common network applications and services', content: '''# Chapter 11: Network Services

Network applications:
- Web services
- Email systems
- File sharing
- Remote access

Services provide network functionality.''', estimatedReadTime: 18, order: 11),
  Chapter(id: 'network_fundamental_ch12', subjectId: 'cs_y1_s1_network_fundamental', title: 'Chapter 12: Network Troubleshooting', description: 'Diagnosing and fixing network problems', content: '''# Chapter 12: Network Troubleshooting

Problem solving:
- Diagnostic tools
- Common issues
- Troubleshooting steps
- Performance monitoring

Troubleshooting maintains network health.''', estimatedReadTime: 20, order: 12),
  Chapter(id: 'network_fundamental_ch13', subjectId: 'cs_y1_s1_network_fundamental', title: 'Chapter 13: Network Management', description: 'Managing and monitoring networks', content: '''# Chapter 13: Network Management

Management tasks:
- Performance monitoring
- Configuration management
- User administration
- Backup strategies

Management ensures network reliability.''', estimatedReadTime: 17, order: 13),
  Chapter(id: 'network_fundamental_ch14', subjectId: 'cs_y1_s1_network_fundamental', title: 'Chapter 14: Future of Networking', description: 'Emerging networking technologies', content: '''# Chapter 14: Future of Networking

Emerging trends:
- Software-defined networking
- Cloud networking
- Internet of Things
- 5G technology

Networking continues to evolve rapidly.''', estimatedReadTime: 16, order: 14),
];