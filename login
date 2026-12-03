<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>GOAL SPACE - AI Twin | MCA MSCB University</title>
<style>
*{box-sizing:border-box;font-family:'Segoe UI',Arial,sans-serif}
body{margin:0;background:#FFF7ED;color:#1F2937}
nav{background:#FF6B35;color:white;padding:0 28px;display:flex;justify-content:space-between;align-items:center;position:sticky;top:0;z-index:10}
nav h1{font-size:24px;margin:14px 0}
.nav-links{display:flex;gap:6px;flex-wrap:wrap}
.nav-links button{background:transparent;color:white;border:none;padding:10px 14px;border-radius:20px;font-size:15px;font-weight:700;cursor:pointer}
.nav-links button.active{background:white;color:#FF6B35}
.main{max-width:1280px;margin:0 auto;padding:20px;display:grid;grid-template-columns:1fr 1fr;gap:18px;align-items:start}
@media(max-width:900px){.main{grid-template-columns:1fr}nav{flex-direction:column;padding:12px}}
.card{background:white;border-radius:18px;padding:20px;margin-bottom:16px;box-shadow:0 6px 20px rgba(0,0,0,.07);border:1px solid #FFE8D6}
h2{margin:0 0 10px;font-size:20px;color:#EA580C}
h3{color:#C2410C}
label{font-weight:700;font-size:14px;display:block;margin:12px 0 6px}
input,select,textarea{width:100%;padding:12px;border:2px solid #FDBA74;border-radius:12px;font-size:15px;outline:none;background:#FFFBEB}
.btn{background:#FF6B35;color:white;border:none;padding:13px;width:100%;border-radius:12px;font-size:15px;font-weight:800;cursor:pointer;margin-top:12px}
.btn2{background:#1F2937}.btn3{background:#059669}.btn4{background:#DC2626}.btnVideo{background:#DC2626}
.btnSmall{background:#059669;color:white;border:none;padding:9px 14px;border-radius:10px;font-weight:700;cursor:pointer;margin-top:8px}
.badge{display:inline-block;background:#FEF3C7;color:#92400E;padding:6px 10px;border-radius:20px;font-size:13px;font-weight:700;margin:3px}
.topic-chip{background:#FFF1E6;border:1px solid #FFD6B3;padding:8px 10px;border-radius:20px;font-size:13px;cursor:pointer;display:inline-block;margin:4px}
.topic-chip:hover{background:#FF6B35;color:white}
.q{border:1px solid #FFE4CC;padding:14px;border-radius:14px;margin:10px 0;background:#FFFBEB}
.mcq label{font-weight:400;display:block;margin:6px 0;background:white;padding:9px;border-radius:10px;border:1px solid #E5E7EB;cursor:pointer}
.reminder{background:#FEF3C7;border:2px solid #F59E0B;padding:16px;border-radius:14px}
.page{display:none}.page.active{display:block}
.history-item{background:#FFFBEB;border:1px solid #FDE68A;padding:12px;border-radius:10px;margin:8px 0;display:flex;justify-content:space-between;align-items:center}
.big{font-size:42px;text-align:center;font-weight:900}
.correct{background:#DCFCE7!important;border-color:#22C55E!important}
.wrong{background:#FEE2E2!important;border-color:#EF4444!important}
.def-box{background:#FFF7E6;border-left:5px solid #F59E0B;padding:12px;border-radius:10px;margin:12px 0;font-size:14px;line-height:1.6}
.result-box{background:linear-gradient(135deg,#DCFCE7,#FEF3C7);border:2px solid #22C55E;padding:20px;border-radius:16px;text-align:center;margin:15px 0}
.score-big{font-size:48px;font-weight:900;color:#16A34A}
.exam-header{background:#1F2937;color:white;padding:12px;border-radius:12px;display:flex;justify-content:space-between;align-items:center;margin-bottom:12px}
.video-box{background:#FEE2E2;border:1px solid #FCA5A5;padding:14px;border-radius:12px;margin:12px 0;text-align:center}
.mark-tag{display:inline-block;background:#DCFCE7;color:#166534;padding:6px 10px;border-radius:20px;font-size:12px;font-weight:800;margin-top:6px}

/* ===== LOGIN PAGE - NEW ===== */
.login-wrap{min-height:92vh;display:flex;align-items:center;justify-content:center;padding:20px;background:linear-gradient(135deg,#FFF7ED,#FFE4CC,#FFEDD5)}
.login-box{background:white;width:100%;max-width:480px;border-radius:26px;padding:32px 28px;box-shadow:0 20px 50px rgba(234,88,12,.25);border:2px solid #FFD6B3;text-align:center}
.logo-3d{font-size:56px;font-weight:900;letter-spacing:2px;line-height:1;margin:6px 0 4px;background:linear-gradient(180deg,#FFD166 0%,#FF6B35 45%,#C2410C 100%);-webkit-background-clip:text;background-clip:text;color:transparent;text-shadow:0 1px 0 #FFE8D6,0 2px 0 #FFC89A,0 3px 0 #FFA76E,0 4px 0 #FF8A4A,0 5px 0 #E85D1F,0 6px 0 #C2410C,0 8px 0 rgba(0,0,0,.12),0 12px 22px rgba(234,88,12,.35);transform:perspective(600px) rotateX(6deg);filter:drop-shadow(0 6px 0 rgba(0,0,0,.05))}
.logo-sub{font-size:20px;font-weight:900;letter-spacing:8px;color:#1F2937;margin:0}
.logo-sub span{color:#FF6B35}
.login-tag{color:#666;font-size:14px;margin:8px 0 18px}
.login-tabs{display:flex;background:#FFF7ED;border-radius:12px;padding:5px;margin-bottom:8px}
.login-tabs button{flex:1;border:none;padding:11px;border-radius:10px;font-weight:800;cursor:pointer;background:transparent;color:#666}
.login-tabs button.active{background:#FF6B35;color:white}
.login-box label{text-align:left}
.login-msg{margin-top:10px;font-weight:700;font-size:14px;min-height:20px}
.login-msg.error{color:#DC2626}.login-msg.success{color:#059669}
.demo-box{background:#FFFBEB;border:1px dashed #F59E0B;padding:10px;border-radius:12px;font-size:13px;margin-top:14px}
.welcome-user{font-weight:800;color:#FF6B35}
@media(max-width:640px){.logo-3d{font-size:42px}}
</style>
</head>
<body>
<nav>
<h1>✨ GOAL SPACE - AI Twin</h1>
<div class="nav-links">
<button id="btn-home" class="active" onclick="showPage('home')">🏠 Home</button>
<button id="btn-learn" onclick="showPage('learn')">📚 Learn + Exam</button>
<button id="btn-revise" onclick="showPage('revise')">🎮 Revise Game</button>
<button id="btn-progress" onclick="showPage('progress')">📊 Progress</button>
</div>
<div style="display:flex;gap:10px;align-items:center;flex-wrap:wrap;justify-content:center">
<div id="streakTop" style="font-weight:800">🔥 0 | ⭐ 0</div>
<span id="userNameTop" class="welcome-user"></span>
<button id="logoutBtn" onclick="doLogout()" style="display:none;background:white;color:#FF6B35;border:none;padding:8px 14px;border-radius:20px;font-weight:800;cursor:pointer">Logout 🚪</button>
</div>
</nav>

<!-- ===== LOGIN PAGE ===== -->
<div id="page-login" class="page active">
<div class="login-wrap">
<div class="login-box">
<div style="font-size:32px">✨</div>
<h1 class="logo-3d">GOAL SPACE</h1>
<p class="logo-sub">AI <span>TWIN</span></p>
<p class="login-tag">MCA • MSCB University • Learn in 10 Minutes Daily</p>
<div class="login-tabs">
<button id="tabLogin" class="active" onclick="switchLoginTab('login')">Login</button>
<button id="tabRegister" onclick="switchLoginTab('register')">Register</button>
</div>
<div id="regNameBox" style="display:none">
<label>Full Name *</label>
<input id="regName" placeholder="Ex: Aro Behera">
</div>
<label>Email *</label>
<input type="email" id="loginEmail" placeholder="Ex: aro@gmail.com">
<label>Password * (Min 6 chars)</label>
<input type="password" id="loginPass" placeholder="******">
<button class="btn" id="loginMainBtn" onclick="handleLogin()">Login to GOAL SPACE →</button>
<div id="loginMsg" class="login-msg"></div>
<div class="demo-box">🎓 <b>Demo Account for Testing:</b><br>Email: <b>student@test.com</b> | Password: <b>123456</b><br><button class="btnSmall" onclick="fillDemo()">Fill Demo Account</button></div>
<p style="font-size:12px;color:#999;margin-top:12px">Your account is saved on this device. No one can see your progress without your login.</p>
</div>
</div>
</div>

<div id="page-home" class="page">
<div class="main">
<div>
<div class="card"><h2>Welcome to GOAL SPACE</h2><p>Hi <b id="welcomeName">Student</b> 👋 Your AI Twin will help you learn daily in <b>10 Minutes</b>. Select topic, Watch Video, take <b>10 MCQ Exam - 10 Marks in 10 Minutes</b>, then write <b>Example + Theory - No Timer</b>, get instant result + AI feedback, revise next day with Game.</p></div>
<div id="yesterdayBox"></div>
<div class="card"><h2>🎯 My Goal</h2><input id="goalInput" placeholder="Ex: Get A+ in Sem 1"><button class="btn" onclick="saveGoal()">Save Goal</button><div id="goalShow"></div></div>
</div>
<div>
<div class="card"><h2>⏱️ 10 Minute MCQ Timer</h2><div class="big" id="timer">10:00</div><button class="btn btn2" onclick="startTimer()">Start Timer</button><p style="text-align:center;font-size:13px;color:#666">Timer is ONLY for 10 MCQ. Example + Theory has NO TIMER.</p></div>
<div class="card"><h2>🚀 Quick Start</h2><button class="btn" onclick="showPage('learn')">Go to Learn + Exam →</button><button class="btn btn3" onclick="showPage('revise')">Go to Revise Game →</button></div>
<div class="card"><button class="btn btn4" onclick="startFresh()">Start Fresh</button></div>
</div>
</div>
</div>

<div id="page-learn" class="page">
<div class="main">
<div>
<div class="card"><h2>📚 What Did You Learn Today?</h2>
<label>Subject - MCA Only</label>
<select id="subject" onchange="loadUnits()">
<option value="">-- Select Subject --</option>
<option value="CA-101">CA-101 - Discrete Mathematics</option>
<option value="CA-102">CA-102 - Data Structures using C</option>
<option value="CA-103">CA-103 - Computer System Architecture</option>
<option value="CA-104">CA-104 - Python Programming</option>
<option value="CA-105">CA-105 - Computer Network</option>
<option value="CA-106">CA-106 - Indian Knowledge System</option>
</select>
<label>Unit (1,2,3,4)</label>
<select id="unit" onchange="loadTopics()"><option value="">Select Subject First</option></select>
<label>Topics - Click any:</label><div id="topics"></div>
<label>Or Type Your Topic:</label><input id="topicInput" placeholder="Ex: Stack, Cache Memory, List, OSI Model">
<button class="btn" onclick="generate()">Generate Exam from Twin 🤖</button>
</div>
</div>
<div><div id="output"><div class="card"><h2>🤖 Twin is Here</h2><p>Select Subject + Unit + Topic. Twin will give <b>Definition + Video + 10 MCQ (10 Marks, 10 Min) + 3 Example (No Timer) + 2 Theory (No Timer)</b></p><p><b>Marking:</b> Each MCQ = 1 Mark | Total MCQ = 10 Marks | Pass = 4 Marks | Example = 2 Marks each = 6 | Theory = 3 Marks each = 6 | Grand Total = 22</p><p><b>Random Questions:</b> Same topic again = New Questions every time.</p></div></div></div>
</div>
</div>

<div id="page-revise" class="page">
<div class="main">
<div>
<div class="card"><h2>🎮 Revision Game</h2><p>No Flashcard. Play game, revision will be done automatically.</p><input id="reviseInput" placeholder="Ex: Stack"><button class="btn btn3" onclick="doRevise()">Start Revision Game</button></div>
<div class="card"><h2>📅 History - What You Studied</h2><div id="history"></div></div>
</div>
<div><div id="revisionArea"><div class="card"><h2>How Revision Game Works</h2><p>1. Fill in the Blank - 2 Marks<br>2. True / False Game - 2 Marks<br>3. One Line Challenge - 2 Marks<br>Total Revision = 6 Marks</p></div></div></div>
</div>
</div>

<div id="page-progress" class="page">
<div class="main">
<div><div class="card"><h2>🔥 Your Streak</h2><div class="big" id="streakBig">🔥 0</div><p style="text-align:center">Complete today's task to increase streak. <b>Only 1 time per day.</b></p><button class="btn" id="completeBtn" onclick="completeDay()">✅ Mark Today as Complete</button><div id="completeMsg"></div></div></div>
<div><div class="card"><h2>📊 Your Progress + Marks</h2><div id="progressBox"></div><div id="leaderboard"></div></div>
<div class="card"><h2>🏆 How It Works</h2><p>1. Learn 1 Topic Daily<br>2. Watch Video (2 Min)<br>3. Give 10 MCQ in 10 Minutes - 10 Marks<br>4. Write Example + Theory - No Timer<br>5. Revise Next Day with Game</p></div></div>
</div>
</div>

<script>
const SYLLABUS={
"CA-101":{"Unit 1":["Logic","Propositions","Predicate Calculus","Proof Techniques","Mathematical Induction","Matrices","Eigen Values"],"Unit 2":["Graph Theory","Directed Graphs","Eulerian Graph","Trees","Binary Trees","Spanning Trees"],"Unit 3":["Algebraic Structures","Groups","Subgroups","Lagrange's Theorem","Normal Subgroup"],"Unit 4":["Lattices","Boolean Algebra","Normal Forms"]},
"CA-102":{"Unit 1":["C Language","Data Types","Operators","Loop Control","Arrays","Functions","Recursion","Structures","Pointers","Dynamic Memory"],"Unit 2":["Stacks","Queue","Circular Queue","Linked List","Doubly Linked List","Circular Linked List"],"Unit 3":["Trees","Binary Search Trees","AVL Trees","Graph","DFS","BFS"],"Unit 4":["Binary Search","Sorting - Bubble Sort","Merge Sort","Quick Sort","Heap Sort","Hashing","Hash Functions"]},
"CA-103":{"Unit 1":["Basic Function Units","Single Bus Structure","Logic Circuits","AND OR NOT Gates","K-Map","Binary Arithmetic","Floating Point"],"Unit 2":["Instruction Code","Instruction Set","Instruction Cycle","Addressing Modes","Data Path","ALU Design"],"Unit 3":["Memory Hierarchy","RAM","ROM","Cache Memory","Mapping Techniques","Virtual Memory","Associative Memory","Secondary Storage"],"Unit 4":["Programmed I/O","Memory Mapped I/O","Interrupt Driven I/O","DMA Data Transfer","Synchronous Transfer"]},
"CA-104":{"Unit 1":["Python Basics","Strings","Control Flow","Loop - break continue pass","Console Input/Output"],"Unit 2":["Lists","Tuples","Sets","Dictionaries","Dictionary Comprehension"],"Unit 3":["Functions","Lambda Functions","Recursive Functions","Modules","Classes and Objects","Iterators","Generators"],"Unit 4":["Inheritance","Exception Handling","File Input/Output","File Opening Modes"]},
"CA-105":{"Unit 1":["Networks","Topologies - Mesh Star Bus Ring","OSI Model","Transmission Media","Digital-to-Digital Conversion"],"Unit 2":["Multiplexing","Error Detection - CRC","Data Link Control","Ethernet","Switching"],"Unit 3":["ISDN","Frame Relay","Congestion Control","Leaky Bucket Algorithm"],"Unit 4":["Repeaters","Bridges","Routers","Gateways","FTP","HTTP","World Wide Web"]},
"CA-106":{"Unit 1":["Indian Knowledge Systems","Vedic Texts","Dharma Karma Moksha"],"Unit 2":["Number Systems in India","Katapayadi System","Pingala and Binary System"],"Unit 3":["Linguistics","Ashtadhyayi","Phonetics","Sanskrit in NLP"],"Unit 4":["Knowledge Framework","Pramana","Samsaya","Siddhanta"]}
};
const DETAILS={
"Logic":"Logic studies True / False. Proposition is a statement which is either True or False, not both.",
"Propositions":"Proposition is a statement which is either True or False. Example: 2+2=4 is True, 2+2=5 is False.",
"Predicate Calculus":"Predicate Calculus uses predicates like P(x) and quantifiers For All, There Exists to make logic for variables.",
"Proof Techniques":"Proof Techniques are methods to prove a statement is true - Direct Proof, Contradiction, Contrapositive.",
"Mathematical Induction":"Mathematical Induction proves for all n: 1. Prove for n=1, 2. Assume true for n=k, 3. Prove for n=k+1.",
"Matrices":"Matrix is rectangular array of numbers in rows and columns. Used to solve equations.",
"Eigen Values":"Eigen Value is a special number lambda such that A x = lambda x, where x is Eigen Vector.",
"Graph Theory":"Graph Theory studies Graphs = Vertices + Edges. Used for networks, maps, social networks.",
"Directed Graphs":"Directed Graph has edges with direction - arrow from one vertex to another.",
"Eulerian Graph":"Eulerian Graph is a graph where we can travel all edges exactly once and come back to start.",
"Trees":"Tree is hierarchical. Top = Root, bottom = Leaf. Each node has parent and children.",
"Binary Trees":"Binary Tree is a tree where each node has maximum 2 children - Left and Right.",
"Spanning Trees":"Spanning Tree is a tree that connects all vertices of a graph with minimum edges, no cycle.",
"Algebraic Structures":"Algebraic Structure is a Set + Operations like + , * with rules.",
"Groups":"Group = Set + One operation satisfying Closure, Associative, Identity, Inverse.",
"Subgroups":"Subgroup is a subset of a Group which itself is also a Group.",
"Lagrange's Theorem":"Lagrange's Theorem says Order of Subgroup divides Order of Group.",
"Normal Subgroup":"Normal Subgroup is a subgroup where gHg^-1 = H for all g in Group.",
"Lattices":"Lattice is a partially ordered set where every two elements have a join and meet.",
"Boolean Algebra":"Boolean Algebra uses 0/1, AND OR NOT. Used in digital circuits. Laws: De Morgan, Distributive.",
"Normal Forms":"Normal Forms are standard forms of Boolean expression - DNF, CNF, Principal DNF, Principal CNF.",
"C Language":"C is a high-level, structured programming language. It is fast and used for system programming.",
"Data Types":"Data Types tell what type of data - int, float, char, double.",
"Operators":"Operators do operations - Arithmetic (+ - * /), Relational, Logical, Assignment.",
"Loop Control":"Loop repeats work. for loop when count known, while loop when condition known.",
"Arrays":"Array stores same type items in continuous memory. Index starts from 0. Access is O(1).",
"Functions":"Function is a block of code that does one work. We define once, call many times. In Python: def add(a,b): return a+b",
"Recursion":"Recursion = Function calls itself. Must have base case otherwise infinite loop. Example: factorial(n) = n * factorial(n-1)",
"Structures":"Structure groups different types under one name. Example: struct Student { int roll; char name[20]; };",
"Pointers":"Pointer stores address of another variable. In C: int *p = &a;",
"Dynamic Memory":"Dynamic Memory is allocated at run time using malloc(), calloc(), free() in C.",
"Stacks":"Stack is LIFO - Last In First Out. Push = Add on top, Pop = Remove from top. Example: Stack of Plates.",
"Stack":"Stack is LIFO - Last In First Out. Push = Add on top, Pop = Remove from top.",
"Queue":"Queue is FIFO - First In First Out. Enqueue = Add at rear, Dequeue = Remove from front. Example: Ticket line.",
"Circular Queue":"Circular Queue is a Queue where last position connects to first, so space is not wasted.",
"Linked List":"Linked List = Nodes connected by address. Each Node = Data + Next. Size not fixed, insertion easy.",
"Doubly Linked List":"Doubly Linked List has 2 pointers - Next and Previous. Can move both directions.",
"Circular Linked List":"Circular Linked List is a Linked List where last node points to first node.",
"Binary Search Trees":"BST: Left < Root < Right. Searching, Insertion, Deletion fast - O(log n) average.",
"AVL Trees":"AVL Tree is a balanced BST. Balance Factor is -1, 0 or 1. Rotations keep it balanced.",
"Graph":"Graph = Vertices + Edges. Can be directed / undirected, weighted / unweighted.",
"DFS":"DFS = Depth First Search. Goes deep using Stack / Recursion. Visits one path fully first.",
"BFS":"BFS = Breadth First Search. Goes level by level using Queue.",
"Binary Search":"Binary Search works only on sorted array. Divide array in half again and again. Time: O(log n).",
"Sorting - Bubble Sort":"Bubble Sort compares neighbours and swaps. Largest bubbles to end. Time: O(n^2).",
"Merge Sort":"Merge Sort = Divide and Conquer. Divide array, sort, merge. Time: O(n log n). Stable.",
"Quick Sort":"Quick Sort picks pivot, smaller left, larger right. Average O(n log n), Worst O(n^2).",
"Heap Sort":"Heap Sort uses Heap data structure. Build Max Heap, then extract max one by one. Time: O(n log n).",
"Hashing":"Hashing converts key to index by hash function. Collision handled by chaining / open addressing.",
"Hash Functions":"Hash Function converts key to index. Example: h(key) = key % table_size.",
"Basic Function Units":"Computer has 3 main parts - ALU, Control Unit, Memory. ALU does calculation, Control Unit controls, Memory stores.",
"Single Bus Structure":"System where CPU, Memory and I/O are connected to one single bus for data transfer.",
"Logic Circuits":"Circuits made from gates like AND, OR, NOT which take 0 and 1 as input and give 0 or 1 as output.",
"AND OR NOT Gates":"AND gives 1 only when both are 1. OR gives 1 when any is 1. NOT changes 0 to 1 and 1 to 0.",
"K-Map":"Karnaugh Map is a method to simplify Boolean expressions and reduce logic gates.",
"Binary Arithmetic":"Maths in binary numbers - 0 and 1 only, like Binary Addition, Subtraction, Multiplication.",
"Floating Point":"Method to represent decimal numbers using Mantissa and Exponent, like 1.25 x 10^2.",
"Instruction Code":"Instruction Code is binary form of instruction. Has 2 parts - Opcode and Operand. Example: ADD R1,R2",
"Instruction Set":"Complete collection of all instructions that CPU can understand and execute.",
"Instruction Cycle":"Process of Fetch, Decode, Execute, Store to complete one instruction.",
"Addressing Modes":"Addressing Mode tells how operand address is found. Types: Immediate, Direct, Indirect, Register, Indexed.",
"Data Path":"Path through which data travels between ALU, Registers and Memory.",
"ALU Design":"Design of Arithmetic Logic Unit which performs ADD, SUB, AND, OR, NOT operations.",
"Memory Hierarchy":"Speed: Register > Cache > RAM > Hard Disk. Cost opposite. Capacity opposite.",
"RAM":"Random Access Memory - Temporary volatile memory. Data lost when power OFF.",
"ROM":"Read Only Memory - Permanent non-volatile memory. Stores BIOS.",
"Cache Memory":"Cache is small, very fast memory between CPU and RAM. Stores frequently used data. L1 < L2 < L3, L1 fastest.",
"Mapping Techniques":"Cache Mapping decides how data is placed in cache - Direct, Associative, Set-Associative.",
"Virtual Memory":"Virtual Memory uses Hard Disk as extra RAM. Pages swapped in/out. Page Fault when page not in RAM.",
"Associative Memory":"Memory where data is searched by content, not by address.",
"Secondary Storage":"Permanent storage like Hard Disk, SSD, Pen Drive for long time data storage.",
"Programmed I/O":"CPU continuously checks if I/O device is ready. CPU time is wasted.",
"Memory Mapped I/O":"I/O devices given memory addresses. CPU accesses them like memory.",
"Interrupt Driven I/O":"Device sends Interrupt signal when ready. CPU does other work till then.",
"DMA Data Transfer":"DMA = Direct Memory Access. Device transfers data to memory without CPU. CPU free.",
"Synchronous Transfer":"Sender and Receiver use same clock for data transfer.",
"Python Basics":"Python is easy, high-level language. No semicolon needed. Uses indentation. Example: print('Hello')",
"Strings":"String is sequence of characters in quotes. Example: 'Hello'. Methods: upper(), lower(), len().",
"Control Flow":"Control Flow decides which code runs - if, elif, else.",
"Loop - break continue pass":"Loop repeats work. break stops loop, continue skips one time, pass does nothing.",
"Console Input/Output":"Input: input() takes from user. Output: print() shows on screen.",
"Lists":"List is Ordered, Changeable, Allows Duplicate. Example: [10,20,30]. Methods: append(), pop(), sort()",
"Tuples":"Tuple is Ordered, Unchangeable, Allows Duplicate. Example: (10,20). Faster than List.",
"Sets":"Set is Unordered, No Duplicate, No Index. Example: {1,2,3}. Used for unique values.",
"Dictionaries":"Dictionary = Key : Value pair. Example: {'name':'Aro','age':18}. Keys must be unique.",
"Dictionary Comprehension":"Dictionary Comprehension creates dict in one line. Example: {x:x*x for x in [1,2,3]}",
"Lambda Functions":"Lambda is small anonymous function in one line. Example: x = lambda a: a+10",
"Recursive Functions":"Recursive Function calls itself. Must have base case. Example: factorial.",
"Modules":"Module is a Python file with functions. We import it. Example: import math",
"Classes and Objects":"Class is blueprint, Object is real instance. Example: class Student: , s1 = Student()",
"Iterators":"Iterator is object with __iter__ and __next__. Used in for loop. Example: iter([1,2,3])",
"Generators":"Generator uses yield, not return. Gives values one by one, saves memory.",
"Inheritance":"Inheritance = Child class gets properties of Parent class. Example: class Dog(Animal):",
"Exception Handling":"try: risky code, except: if error happens. Prevents program crash.",
"File Input/Output":"open('file.txt','r') to read, 'w' to write, 'a' to append. Always close file.",
"File Opening Modes":"Modes: r = read, w = write, a = append, r+ = read+write, wb = write binary.",
"Networks":"Network is connection of 2 or more computers to share data and resources.",
"Topologies - Mesh Star Bus Ring":"Topology is layout of network. Mesh = all connected, Star = all to hub, Bus = one cable, Ring = circle.",
"OSI Model":"OSI has 7 Layers: Physical, Data Link, Network, Transport, Session, Presentation, Application.",
"Transmission Media":"Transmission Media carries data - Guided like Twisted Pair, Coaxial, Fiber and Unguided like Radio, Microwave.",
"Digital-to-Digital Conversion":"Digital-to-Digital Conversion converts digital data to digital signal using Line Coding like NRZ, RZ, Manchester.",
"Multiplexing":"Multiplexing = Many signals share one channel. Types: FDM, TDM, WDM.",
"Error Detection - CRC":"CRC = Cyclic Redundancy Check. Sender adds remainder, receiver checks. Detects burst errors.",
"Data Link Control":"Data Link Control manages framing, flow control and error control between two devices.",
"Ethernet":"Ethernet is LAN technology. Uses CSMA/CD, Frame format, MAC address.",
"Switching":"Switching connects sender to receiver. Types: Circuit, Packet, Message Switching.",
"ISDN":"ISDN = Integrated Services Digital Network. Sends voice, video, data over digital telephone line.",
"Frame Relay":"Frame Relay is packet switching for WAN. Uses Virtual Circuits, no error correction, fast.",
"Congestion Control":"Congestion Control prevents network from overloading. Techniques: Leaky Bucket, Token Bucket.",
"Leaky Bucket Algorithm":"Leaky Bucket Algorithm controls traffic. Bucket leaks at fixed rate, extra packets are dropped.",
"Repeaters":"Repeater works on Physical Layer. Amplifies weak signal, extends distance.",
"Bridges":"Bridge works on Data Link Layer. Connects two LANs, filters traffic by MAC address.",
"Routers":"Router works on Network Layer. Connects different networks, chooses best path using IP.",
"Gateways":"Gateway connects two different networks with different protocols.",
"FTP":"FTP = File Transfer Protocol. Port 20,21. Used to upload/download files.",
"HTTP":"HTTP = HyperText Transfer Protocol. Port 80. Used to transfer web pages. HTTPS = Secure, Port 443.",
"World Wide Web":"WWW is collection of web pages linked by hyperlinks, accessed via browser using HTTP.",
"Indian Knowledge Systems":"Indian Knowledge System is ancient knowledge from Vedas, Upanishads, Ayurveda, Yoga, Maths, Astronomy.",
"Vedic Texts":"Vedic Texts are 4 Vedas - Rig, Sama, Yajur, Atharva. Oldest knowledge of India.",
"Dharma Karma Moksha":"Dharma = duty, Karma = action, Moksha = freedom from cycle of birth and death.",
"Number Systems in India":"India gave Decimal System, Zero, Place Value System to the world.",
"Katapayadi System":"Katapayadi System is ancient Indian system to represent numbers using letters.",
"Pingala and Binary System":"Pingala used binary system 2000 years ago in Chandas Shastra for short and long syllables.",
"Linguistics":"Linguistics is study of language - sound, grammar, meaning.",
"Ashtadhyayi":"Ashtadhyayi is book by Panini with 4000 rules of Sanskrit grammar. It is like first programming language.",
"Phonetics":"Phonetics is study of sounds of speech - how sounds are produced.",
"Sanskrit in NLP":"Sanskrit grammar is very logical, so it is used in Natural Language Processing and AI.",
"Knowledge Framework":"Indian Knowledge Framework classifies knowledge by Pramana, Samsaya, Siddhanta.",
"Pramana":"Pramana means valid source of knowledge - Pratyaksha, Anumana, Shabda, Upamana.",
"Samsaya":"Samsaya means doubt. When we are not sure between two options.",
"Siddhanta":"Siddhanta means established truth or principle accepted after proof."
};
function getVideoLink(topic){return "https://www.youtube.com/results?search_query="+encodeURIComponent(topic+" explained easy");}
const QBANK={
"Logic":{mcq:[["Proposition is?","Statement which is True or False","Question","Order","Exclamation",0],["Which is Proposition?","2+2=4","What is your name?","Please sit","Wow!",0],["Negation of True is?","False","True","Both","None",0],["AND is True when?","Both True","One False","Both False","Any False",0],["OR is False when?","Both False","One True","Both True","Any True",0]],ex:["Write 2 Propositions and 2 Non-Propositions.","What is Conjunction and Disjunction?","Explain Truth Table for AND."],code:["Draw Truth Table for AND, OR, NOT.","Exam: What is Logic? Define Proposition with example."]},
"Stacks":{mcq:[["Stack follows?","LIFO","FIFO","LILO","Random",0],["Push means?","Add on top","Remove top","See top","Clear",0],["Pop means?","Remove top","Add","See","Sort",0],["Peek means?","See top without removing","Remove all","Add bottom","Reverse",0],["Stack example?","Undo in MS Word","Ticket line","Printer queue","Traffic",0]],ex:["Push 10,20,30 Pop once. Top?","Why Stack used in Undo?","Stack vs Queue - 2 points."],code:["Write code for Push and Pop using list.","Exam: What is Stack? Draw diagram."]},
"Queue":{mcq:[["Queue follows?","FIFO","LIFO","LILO","FILO",0],["Enqueue means?","Add at rear","Remove front","See front","Clear",0],["Dequeue means?","Remove from front","Add rear","See rear","Reverse",0],["Queue example?","Printer Queue","Undo","Browser Back","Call Stack",0],["Front is for?","Delete","Insert","Both","None",0]],ex:["Enqueue 5,10,15 Dequeue once. Who goes?","2 examples of Queue.","Simple vs Circular Queue."],code:["Write code for Enqueue Dequeue.","Exam: What is Queue?"]},
"Linked List":{mcq:[["Node has?","Data + Next Address","Only Data","Data + Prev only","Only Address",0],["Advantage over Array?","Size not fixed, insertion easy","Access faster","Less memory","Sorting easy",0],["Head is?","First node address","Last node","Middle","Empty",0],["Last node Next?","NULL","First","Itself","Second",0],["Search time?","O(n)","O(1)","O(log n)","O(0)",0]],ex:["Draw 10->20->30->NULL","Why insertion easy?","Singly vs Doubly."],code:["Write C struct Node.","Exam: What is Linked List?"]},
"Lists":{mcq:[["List in Python?","[1,2,3]","(1,2,3)","{1,2,3}","<1,2,3>",0],["List is?","Ordered and Changeable","Unordered","No duplicate","No index",0],["append() does?","Adds at end","Removes","Sorts","Reverses",0],["list[0] is?","First element","Last","Length","Error",0],["len([10,20,30])?","3","30","10","0",0]],ex:["Create marks=[80,90,70] Add 100.","List vs Tuple - 3 points.","What is slicing?"],code:["Write code fruits list.","Exam: What is List? 4 methods."]},
"Cache Memory":{mcq:[["Cache placed where?","Between CPU and RAM","RAM and Disk","Inside Disk","Inside Printer",0],["Cache is?","Small, Very Fast, Costly","Large, Slow","Large, Fast","Slowest",0],["Fastest?","L1 Cache","L2","RAM","Hard Disk",0],["Why Cache?","Reduce CPU waiting","Store movies","Increase disk","Print fast",0],["Cache Hit means?","Data found in Cache","Not found","Full","Empty",0]],ex:["Arrange speed: Register, Cache, RAM, Disk","Cache vs RAM - 3 points.","Cache Hit vs Miss."],code:["Draw Memory Hierarchy.","Exam: What is Cache? L1 L2 L3."]},
"OSI Model":{mcq:[["How many layers?","7","5","4","3",0],["Topmost?","Application","Physical","Network","Session",0],["Routing layer?","Network","Physical","Data Link","Presentation",0],["Encryption layer?","Presentation","Network","Physical","Session",0],["IP on which layer?","Network","Physical","Application","Data Link",0]],ex:["Write 7 layers top to bottom.","OSI vs TCP/IP.","Switch Router Hub - which layer?"],code:["Draw OSI diagram.","Exam: What is OSI? 7 layers."]},
"Functions":{mcq:[["Define function in Python?","def myfunc():","function myfunc():","create myfunc():","define myfunc():",0],["return does?","Sends value back and stops","Prints","Deletes","Repeats",0],["Parameter is?","Value when defined","Value returned","Loop variable","Global",0],["add(2,3) returns?","5","23","Error","None",0],["Why functions?","Reuse code","Slow program","Increase error","Delete variables",0]],ex:["Write function square.","add(a,b) with 10,20.","Parameter vs Argument."],code:["Write greet(name) call 2 times.","Exam: What is function?"]},
"RAM":{mcq:[["RAM full form?","Random Access Memory","Read Access Memory","Run Access Memory","Real Access Memory",0],["RAM is?","Volatile","Non-Volatile","Permanent","ROM",0],["Light goes, RAM data?","Lost","Remains","Saved","Doubled",0],["RAM is?","Temporary","Permanent","ROM","Cache",0],["RAM speed vs Hard Disk?","Faster","Slower","Same","No",0]],ex:["RAM vs ROM - 3 points.","Why RAM is Volatile?","What is SRAM DRAM?"],code:["Draw Memory Hierarchy.","Exam: What is RAM?"]},
"DMA Data Transfer":{mcq:[["DMA full form?","Direct Memory Access","Direct Memory Address","Data Memory Access","Digital Memory Access",0],["In DMA, CPU is?","Free","Busy","Stopped","Sleeping",0],["DMA transfers between?","Memory and I/O directly","CPU and ALU","RAM and ROM","Cache and CPU",0],["DMA advantage?","CPU free, Fast transfer","CPU busy","Slow","Costly",0],["DMA Controller does?","Manages transfer without CPU","Controls CPU","Controls Printer","Controls RAM",0]],ex:["DMA vs Programmed I/O.","Why DMA is fast?","Draw DMA diagram."],code:["Draw DMA transfer diagram.","Exam: What is DMA?"]},
"HTTP":{mcq:[["HTTP full form?","HyperText Transfer Protocol","High Text Transfer Protocol","HyperText Transmission Protocol","High Transfer Protocol",0],["HTTP Port?","80","21","25","443",0],["HTTPS Port?","443","80","21","25",0],["HTTP used for?","Web pages","Files only","Emails only","Games only",0],["HTTPS means?","Secure HTTP","Slow HTTP","Simple HTTP","Small HTTP",0]],ex:["HTTP vs HTTPS.","What is URL?","What is Browser?"],code:["Write HTTP request example.","Exam: What is HTTP?"]}
};
// ===== LOGIN LOGIC - NEW =====
let loginMode='login';
let currentUserName='';
function switchLoginTab(mode){loginMode=mode;document.getElementById('tabLogin').classList.toggle('active',mode==='login');document.getElementById('tabRegister').classList.toggle('active',mode==='register');document.getElementById('regNameBox').style.display=mode==='register'?'block':'none';document.getElementById('loginMainBtn').textContent=mode==='login'?'Login to GOAL SPACE →':'Register & Start Learning →';document.getElementById('loginMsg').textContent='';}
function fillDemo(){document.getElementById('loginEmail').value='student@test.com';document.getElementById('loginPass').value='123456';switchLoginTab('login');document.getElementById('loginMsg').textContent='Demo filled! Now click Login.';document.getElementById('loginMsg').className='login-msg success';}
function handleLogin(){
  let email=document.getElementById('loginEmail').value.trim().toLowerCase();
  let pass=document.getElementById('loginPass').value;
  let msg=document.getElementById('loginMsg');
  if(!email||!email.includes('@')){msg.textContent='❌ Please enter valid Email';msg.className='login-msg error';return;}
  if(!pass||pass.length<6){msg.textContent='❌ Password must be 6+ characters';msg.className='login-msg error';return;}
  let users=JSON.parse(localStorage.getItem('gs_users')||'[]');
  if(loginMode==='register'){
    let name=document.getElementById('regName').value.trim();
    if(!name){msg.textContent='❌ Please enter your Full Name';msg.className='login-msg error';return;}
    if(users.find(u=>u.email===email)){msg.textContent='❌ Email already registered! Please Login.';msg.className='login-msg error';switchLoginTab('login');return;}
    users.push({name,email,pass});localStorage.setItem('gs_users',JSON.stringify(users));
    msg.textContent='✅ Registered! Now Login with same Email + Password';msg.className='login-msg success';switchLoginTab('login');return;
  } else {
    if(email==='student@test.com'&&pass==='123456'){localStorage.setItem('gs_loggedIn',JSON.stringify({name:'Demo Student',email}));afterLogin('Demo Student');return;}
    let u=users.find(x=>x.email===email&&x.pass===pass);
    if(!u){msg.textContent='❌ Wrong Email or Password! If new, click Register.';msg.className='login-msg error';return;}
    localStorage.setItem('gs_loggedIn',JSON.stringify({name:u.name,email:u.email}));afterLogin(u.name);
  }
}
function afterLogin(name){currentUserName=name;document.getElementById('userNameTop').textContent='Hi, '+name+' 👋';document.getElementById('welcomeName').textContent=name;document.getElementById('logoutBtn').style.display='block';document.getElementById('loginMsg').textContent='';showPage('home');}
function doLogout(){localStorage.removeItem('gs_loggedIn');currentUserName='';document.getElementById('userNameTop').textContent='';document.getElementById('logoutBtn').style.display='none';document.getElementById('loginEmail').value='';document.getElementById('loginPass').value='';showPage('login');}
function checkLoginOnLoad(){let saved=JSON.parse(localStorage.getItem('gs_loggedIn')||'null');if(saved){afterLogin(saved.name);}else{showPage('login');}}
// ===== OLD LOGIC - SAME =====
let currentExam={topic:'',answers:{},total:10,attempted:0,correctMap:{}};
let examScores=JSON.parse(localStorage.getItem('examScores')||'[]');
let exampleMarks=0, theoryMarks=0;
function shuffleOptions(options,correctIndex){let arr=options.map((opt,i)=>({text:opt,isCorrect:i===correctIndex}));for(let i=arr.length-1;i>0;i--){let j=Math.floor(Math.random()*(i+1));[arr[i],arr[j]]=[arr[j],arr[i]];}let nc=arr.findIndex(x=>x.isCorrect);return{shuffled:arr.map(x=>x.text),newCorrectIndex:nc};}
function showPage(p){
  if(p!=='login' && !localStorage.getItem('gs_loggedIn')){p='login';}
  document.querySelectorAll('.page').forEach(e=>e.classList.remove('active'));document.getElementById('page-'+p).classList.add('active');
  document.querySelectorAll('.nav-links button').forEach(e=>e.classList.remove('active'));
  let btn=document.getElementById('btn-'+p);if(btn)btn.classList.add('active');
  window.scrollTo(0,0);
}
function loadUnits(){let s=document.getElementById('subject').value;let u=document.getElementById('unit');u.innerHTML='<option value="">-- Select Unit --</option>';if(!s)return;Object.keys(SYLLABUS[s]).forEach(k=>u.innerHTML+=`<option>${k}</option>`);document.getElementById('topics').innerHTML='';}
function loadTopics(){let s=document.getElementById('subject').value;let u=document.getElementById('unit').value;let d=document.getElementById('topics');d.innerHTML='';if(!s||!u)return;SYLLABUS[s][u].forEach(t=>d.innerHTML+=`<span class="topic-chip" onclick="document.getElementById('topicInput').value='${t}'">${t}</span>`);}
function saveGoal(){let g=document.getElementById('goalInput').value;if(!g)return alert('Please write your Goal');localStorage.setItem('goal',g);document.getElementById('goalShow').innerHTML=`<div style="background:#DCFCE7;padding:10px;border-radius:10px;margin-top:10px">🎯 <b>${g}</b></div>`;}
function startTimer(){let sec=600;let el=document.getElementById('timer');clearInterval(window._t);window._t=setInterval(()=>{let m=Math.floor(sec/60),s=sec%60;el.textContent=String(m).padStart(2,'0')+':'+String(s).padStart(2,'0');if(sec<=0){clearInterval(window._t);alert('10 Minutes Completed! Only MCQ Part is Submitted. Example + Theory has NO TIMER, you can write slowly.');submitMCQOnly();}sec--;},1000);}
function startFresh(){let keep=localStorage.getItem('gs_loggedIn');let users=localStorage.getItem('gs_users');localStorage.clear();if(keep)localStorage.setItem('gs_loggedIn',keep);if(users)localStorage.setItem('gs_users',users);location.reload();}
function saveHistory(subject,unit,topic){let h=JSON.parse(localStorage.getItem('history')||'[]');let today=new Date().toLocaleDateString('en-IN');h.unshift({date:today,subject,unit,topic});localStorage.setItem('history',JSON.stringify(h.slice(0,20)));localStorage.setItem('lastTopic',topic);localStorage.setItem('lastDate',today);localStorage.setItem('lastSubject',subject+' '+unit);renderHistory();renderYesterday();renderProgress();}
function renderHistory(){let h=JSON.parse(localStorage.getItem('history')||'[]');let div=document.getElementById('history');if(!h.length){div.innerHTML='<p>No topic studied yet.</p>';return;}div.innerHTML=h.map(x=>`<div class="history-item"><span><b>${x.topic}</b><br><small>${x.subject} ${x.unit} - ${x.date}</small></span><button onclick="document.getElementById('reviseInput').value='${x.topic}';doRevise()" style="background:#059669;color:white;border:none;padding:7px 12px;border-radius:8px;cursor:pointer">Revise Game</button></div>`).join('');}
function renderYesterday(){let last=localStorage.getItem('lastTopic');let date=localStorage.getItem('lastDate');let subj=localStorage.getItem('lastSubject');let today=new Date().toLocaleDateString('en-IN');let div=document.getElementById('yesterdayBox');if(last&&date!==today){div.innerHTML=`<div class="reminder"><b>⏰ Twin Reminder:</b> Yesterday you studied <b>${last}</b> (${subj}). Please revise it with Game.<br><button class="btn btn3" onclick="document.getElementById('reviseInput').value='${last}';showPage('revise');doRevise()">Play Revision Game - ${last}</button></div>`;}else if(last&&date===today){div.innerHTML=`<div class="reminder">✅ Today you studied <b>${last}</b>. Great job!</div>`;}else{div.innerHTML=`<div class="reminder">👋 First time? Start your first topic from Learn page.</div>`;}}
function doRevise(){
  let t=document.getElementById('reviseInput').value.trim()||document.getElementById('topicInput').value.trim();
  if(!t) return alert('Please select a topic first');
  let detail=DETAILS[t]||`${t} is an important topic. Remember its definition, 1 example and 1 difference.`;
  let words=detail.split(' '); let blankWord=words.length>5?words[5]:t;
  document.getElementById('revisionArea').innerHTML=`
  <div class="card"><h2>🎮 Revision Game - ${t}</h2><p style="background:#FEF3C7;padding:10px;border-radius:10px">No Flashcard. Play game, revision will be done automatically.</p>
  <div class="q"><b>Game 1 - Fill in the Blank ✍️ [2 Marks]</b><br><br>${detail.replace(blankWord,'_____')}<br><br><input id="blankAns" placeholder="What will come in blank?"><button class="btnSmall" onclick="checkBlank('${blankWord}')">Check Answer</button><div id="blankRes"></div><small>Hint: It is a word from definition</small></div>
  <div class="q"><b>Game 2 - True / False? 🤔 [2 Marks]</b><br><br>Statement: <b>"${detail}"</b><br><br>Is this correct?<br><br><button class="btnSmall" style="background:#059669" onclick="document.getElementById('tfRes').innerHTML='<span class=mark-tag>✅ Correct! This is the definition. You got 2 Marks!</span>'">✅ TRUE</button> <button class="btnSmall" style="background:#DC2626" onclick="document.getElementById('tfRes').innerHTML='<span class=mark-tag style=background:#FEE2E2;color:#991B1B>❌ Wrong! This definition is correct.</span>'">❌ FALSE</button><div id="tfRes"></div></div>
  <div class="q"><b>Game 3 - One Line Challenge 🎤 [2 Marks]</b><br><br>Write in your own words, in 1 line - <b>What is ${t}?</b><br><textarea id="oneLineAns" placeholder="Ex: Stack is LIFO..."></textarea><button class="btnSmall" onclick="checkOneLine()">Check My One Line</button><div id="oneLineRes"></div><small>Rule: 1 line = 1 Mark, 2 lines = 2 Marks</small></div>
  <p style="text-align:center;font-weight:800;color:#059669">🎉 Revision Complete! You played a 6 Marks Game.</p><button class="btn btn3" onclick="showPage('learn')">Next Topic →</button></div>`;
}
function checkBlank(correctWord){let ans=document.getElementById('blankAns').value.trim().toLowerCase();let res=document.getElementById('blankRes');if(!ans){res.innerHTML=`<span class="mark-tag" style="background:#FEE2E2;color:#991B1B">Please write something first!</span>`;return;}if(ans===correctWord.toLowerCase()||correctWord.toLowerCase().includes(ans)||ans.includes(correctWord.toLowerCase())){res.innerHTML=`<span class="mark-tag">✅ Perfect! Answer was - ${correctWord}. You got 2 Marks!</span>`;}else{res.innerHTML=`<span class="mark-tag" style="background:#FEF3C7;color:#92400E">🤔 Slightly wrong. Correct Answer - <b>${correctWord}</b>. You got 1 Mark.</span>`;}}
function checkOneLine(){let ans=document.getElementById('oneLineAns').value.trim();let res=document.getElementById('oneLineRes');if(ans.length<15){res.innerHTML=`<span class="mark-tag" style="background:#FEE2E2;color:#991B1B">❌ Too short, write a little more!</span>`;return;}let marks=ans.length>60?2:1;res.innerHTML=`<span class="mark-tag">✅ Great! You remembered in your own words. You got ${marks} / 2 Marks!</span>`;}
function selectAnswer(qi,chosen,correct,el){if(currentExam.answers[qi]!==undefined)return;currentExam.answers[qi]=chosen;currentExam.attempted++;let parent=el.closest('.q');let labels=parent.querySelectorAll('label');labels.forEach((l,idx)=>{if(idx===correct)l.classList.add('correct');else if(idx===chosen)l.classList.add('wrong');});document.getElementById('attemptedCount').innerText=`Attempted: ${currentExam.attempted}/10 | MCQ Marks: ${calculateMarks()}/10`;let p=parseInt(localStorage.getItem('points')||0);if(chosen===correct){p+=1;localStorage.setItem('points',p);document.getElementById('streakTop').innerText=`🔥 ${localStorage.getItem('streak')||0} | ⭐ ${p}`;}}
function calculateMarks(){let m=0;for(let k in currentExam.answers){if(currentExam.answers[k]===currentExam.correctMap[k])m+=1;}return m;}
function checkExample(idx,maxMarks){let ta=document.getElementById('exAns'+idx);let ans=ta.value.trim();let res=document.getElementById('exRes'+idx);if(ans.length<20){res.innerHTML=`<span class="mark-tag" style="background:#FEE2E2;color:#991B1B">❌ Too short! Write at least 2 lines. 0 / ${maxMarks} Marks</span>`;return;}if(ta.disabled)return;let marks=ans.length>80?maxMarks:1;ta.disabled=true;exampleMarks+=marks;res.innerHTML=`<span class="mark-tag">✅ Checked! You got ${marks} / ${maxMarks} Marks | Total Example: ${exampleMarks} / 6</span>`;updateTotalMarks();}
function checkTheory(idx,maxMarks){let ta=document.getElementById('thAns'+idx);let ans=ta.value.trim();let res=document.getElementById('thRes'+idx);if(ans.length<30){res.innerHTML=`<span class="mark-tag" style="background:#FEE2E2;color:#991B1B">❌ Too short! Write at least 3 lines. 0 / ${maxMarks} Marks</span>`;return;}if(ta.disabled)return;let marks=ans.length>120?maxMarks:2;ta.disabled=true;theoryMarks+=marks;res.innerHTML=`<span class="mark-tag">✅ Checked! You got ${marks} / ${maxMarks} Marks | Total Theory: ${theoryMarks} / 6</span>`;updateTotalMarks();}
function updateTotalMarks(){let el=document.getElementById('totalMarksLive');if(el)el.innerText=`Live Total: MCQ ${calculateMarks()}/10 + Example ${exampleMarks}/6 + Theory ${theoryMarks}/6 = Total ${calculateMarks()+exampleMarks+theoryMarks} / 22`;}
function submitMCQOnly(){clearInterval(window._t);let mcqMarks=calculateMarks();document.getElementById('resultArea').innerHTML=`<div class="result-box"><h2>✅ Part 1 Done - MCQ Result</h2><div class="score-big">${mcqMarks} / 10</div><p>MCQ Timer Stopped.</p><p>👇 Now Part 2 - Example + Theory, write slowly, there is NO TIMER.</p></div>`;let b=document.getElementById('mcqSubmitBtn');if(b){b.innerText="✅ MCQ Submitted - Timer Stopped";b.disabled=true;}}
function submitExam(){clearInterval(window._t);let mcqMarks=calculateMarks();let total=mcqMarks+exampleMarks+theoryMarks;let percent=Math.round((mcqMarks/10)*100);let grade=percent>=90?'A+ - Excellent!':percent>=70?'A - Very Good!':percent>=50?'B - Good, Revise Once':percent>=40?'C - Pass, Need Practice':'Fail - Revise Again Tomorrow';let pass=mcqMarks>=4?'✅ PASS':'❌ FAIL - Revise Again';let feedback=percent>=80?'Twin says: Amazing! You mastered this topic.':percent>=50?'Twin says: Good! 1 more revision and you will get full marks.':'Twin says: No problem! Revise this topic tomorrow, you will do better.';examScores.unshift({topic:currentExam.topic,marks:mcqMarks,date:new Date().toLocaleDateString('en-IN')});localStorage.setItem('examScores',JSON.stringify(examScores.slice(0,10)));document.getElementById('resultArea').innerHTML=`<div class="result-box"><h2>🎉 Final Result - ${currentExam.topic}</h2><div class="score-big">${mcqMarks} / 10 <span style="font-size:18px">(MCQ)</span></div><p><b>${percent}% - ${grade}</b><br>${pass}</p><p>📝 Example Marks: ${exampleMarks} / 6<br>📖 Theory Marks: ${theoryMarks} / 6<br><b>⭐ Grand Total: ${total} / 22</b></p><p style="background:white;padding:10px;border-radius:10px">🤖 <b>AI Twin Feedback:</b> ${feedback}</p><button class="btn btn3" onclick="showPage('revise');document.getElementById('reviseInput').value='${currentExam.topic}';doRevise()">Play Revision Game 🔁</button></div>`;document.getElementById('resultArea').scrollIntoView({behavior:'smooth'});renderProgress();}
function make10MCQ(t,s,u,detail){
  let bank = QBANK[t];
  let base = bank ? bank.mcq : [];
  let attempt = parseInt(localStorage.getItem('attempt_'+t) || '0') + 1;
  localStorage.setItem('attempt_'+t, attempt);
  let n1 = 5 + Math.floor(Math.random()*20);
  let n2 = n1 + 10;
  let n3 = n2 + 5;
  let n4 = 2 + Math.floor(Math.random()*8);
  let genericPool = [
    [`What is the main idea of ${t}?`, detail, `${t} has no idea`, `${t} is only for exam`, `None of these`, 0],
    [`Which one is TRUE about ${t}?`, `It is important in ${s} ${u}`, `It is never used`, `It has no definition`, `It is not in syllabus`, 0],
    [`Which one is FALSE about ${t}?`, `It has no use`, `It has a definition`, `It has an example`, `It is in syllabus`, 0],
    [`If teacher asks 2 marks on ${t}, what will you write first?`, `Definition`, `Only name`, `Only diagram`, `Nothing`, 0],
    [`In exam, ${t} is asked for 5 marks. Best answer is?`, `Definition + Example + Difference`, `Only name`, `Only diagram`, `Nothing`, 0],
    [`What is the first step to learn ${t}?`, `Understand Definition`, `Directly solve exam`, `Skip topic`, `Copy answer`, 0],
    [`What is the main use of ${t} in real life?`, `To solve problems and get marks`, `To waste time`, `To forget`, `No reason`, 0],
    [`Which example is CORRECT for ${t}?`, `Example given in definition`, `Unrelated example`, `No example`, `Wrong example`, 0],
    [`What happens if we use ${t} in a wrong way?`, `Answer becomes wrong / Error`, `Answer becomes correct`, `No effect`, `Marks increase`, 0],
    [`Which statement is CORRECT about ${t}?`, detail, `It is opposite of definition`, `It is not related`, `It is wrong`, 0],
    [`In ${u}, ${t} is used for?`, `To solve problems of ${u}`, `To waste time`, `To increase syllabus`, `No use`, 0],
    [`If you forget ${t}, what should you do?`, `Revise with Game`, `Leave it`, `Skip exam`, `Do nothing`, 0],
    [`What is the difference between ${t} and a similar topic?`, `Definition and use are different`, `Both are same`, `No difference`, `Both are wrong`, 0],
    [`Give ${n4} points about ${t}. How many points are needed?`, `${n4} points`, `0 points`, `1 point only`, `No points`, 0],
    [`If ${t} has example with ${n1}, ${n2}, ${n3}, which one is the first?`, `${n1}`, `${n2}`, `${n3}`, `None`, 0],
    [`Why do we study ${t} in ${s}?`, `To understand ${u} and get marks`, `To waste time`, `To forget`, `No reason`, 0],
    [`What will Twin say if you get full marks in ${t}?`, `Excellent! You mastered it`, `Fail`, `Try again`, `Skip`, 0],
    [`Which is the best way to remember ${t}?`, `Definition + Example + Revision Game`, `Only reading once`, `Only copying`, `Not studying`, 0],
    [`What is the most important part of ${t}?`, `Definition`, `Only name`, `Only spelling`, `Only diagram`, 0],
    [`If someone asks - What is ${t}? - What will you answer?`, detail, `I do not know`, `It is not important`, `It is wrong`, 0]
  ];
  let pool = [...base, ...genericPool];
  for(let i = pool.length - 1; i > 0; i--){let j = Math.floor(Math.random() * (i + 1));[pool[i], pool[j]] = [pool[j], pool[i]];}
  let start = (attempt * 4) % pool.length;
  let selected = [];
  for(let k = 0; k < 10; k++){selected.push(pool[(start + k) % pool.length]);}
  return selected;
}
function generate(){let s=document.getElementById('subject').value;let u=document.getElementById('unit').value;let t=document.getElementById('topicInput').value.trim();if(!s||!u||!t)return alert('Please select Subject + Unit + Topic');let detail=DETAILS[t]||`${t} is an important topic from ${s} ${u}. Remember definition, example, difference and code.`;let bank=QBANK[t];let exList=bank?bank.ex:[`Explain ${t} in your own words in 2 lines.`,`Give 1 real-life example of ${t}.`,`What is difference between ${t} and a similar topic?`];let codeList=bank?bank.code:[`Write 5 lines of code / definition for ${t}.`,`In exam 5 marks: What is ${t}? Write definition, 2 points, 1 example.`];saveHistory(s,u,t);exampleMarks=0;theoryMarks=0;currentExam={topic:t,answers:{},correctMap:{},total:10,attempted:0};let attemptNo=parseInt(localStorage.getItem('attempt_'+t)||'0');let tenMCQ=make10MCQ(t,s,u,detail);let mcqHtml=tenMCQ.map((q,i)=>{let opts=[q[1],q[2],q[3],q[4]];let r=shuffleOptions(opts,q[5]);currentExam.correctMap[i]=r.newCorrectIndex;return `<div class="q"><b>Q${i+1}. ${q[0]} <span style="color:#DC2626">[1 Mark]</span></b><div class="mcq">${r.shuffled.map((opt,j)=>`<label onclick="selectAnswer(${i},${j},${r.newCorrectIndex},this)"><input type="radio" name="q${i}"> ${String.fromCharCode(65+j)}) ${opt}</label>`).join('')}</div><small style="color:#059669">Click any option - Once answered, cannot change</small></div>`;}).join('');let exHtml=exList.map((e,idx)=>`<div class="q"><b>Example Q${idx+1} [2 Marks] - NO TIMER</b><br>${e}<br><textarea id="exAns${idx}" placeholder="Write your answer here in 2 lines..."></textarea><button class="btnSmall" onclick="checkExample(${idx},2)">Check My Answer & Get Marks ✅</button><div id="exRes${idx}"></div><small>Rule: 20+ letters = 1 Mark, 80+ letters = 2 Marks</small></div>`).join('');let thHtml=codeList.map((e,idx)=>`<div class="q"><b>Theory Q${idx+1} [3 Marks] - NO TIMER</b><br>${e}<br><textarea id="thAns${idx}" placeholder="Write your theory answer here in 3-4 lines..."></textarea><button class="btnSmall" onclick="checkTheory(${idx},3)">Check My Answer & Get Marks ✅</button><div id="thRes${idx}"></div><small>Rule: 30+ letters = 2 Marks, 120+ letters = 3 Marks</small></div>`).join('');document.getElementById('output').innerHTML=`<div class="card"><div class="exam-header"><span>📝 <b>EXAM - ${t}</b></span><span id="attemptedCount">Attempted: 0/10 | MCQ Marks: 0/10</span></div><div id="totalMarksLive" style="background:#FEF3C7;padding:10px;border-radius:10px;font-weight:800;text-align:center;margin:10px 0">Live Total: MCQ 0/10 + Example 0/6 + Theory 0/6 = Total 0 / 22</div><span class="badge">${s}</span><span class="badge">${u}</span><span class="badge">Attempt ${attemptNo}</span><span class="badge">Total MCQ: 10</span><span class="badge">Time: 10 Min MCQ Only</span><div class="def-box"><b>📖 Understand First:</b> ${detail}</div><div class="video-box"><b>🎥 First Watch Video - 2 Min, Topic Will Be Clear</b><br><a href="${getVideoLink(t)}" target="_blank"><button class="btn btnVideo">▶ Watch ${t} Video on YouTube</button></a></div><h3>Part A - 10 MCQ - 10 Marks - ⏱️ TIMER WALA (10 Min) - Attempt ${attemptNo} - New Questions Every Time 🔀</h3><p style="font-size:13px;color:#DC2626">⚠️ These questions are different from last time. Do not memorize, understand and answer.</p>${mcqHtml}<button id="mcqSubmitBtn" class="btn btn3" onclick="submitMCQOnly()">Submit MCQ Only (Timer Stop) ✅</button><div id="resultArea"></div><h3>Part B - 3 Example Questions - 6 Marks - ✍️ NO TIMER</h3><p style="font-size:13px;color:#666">Write slowly, no hurry.</p>${exHtml}<h3>Part C - 2 Theory Questions - 6 Marks - ✍️ NO TIMER</h3><p style="font-size:13px;color:#666">Write slowly, no hurry.</p>${thHtml}<button class="btn" onclick="submitExam()">Submit Full Final Result (MCQ + Example + Theory) ✅</button></div>`;startTimer();}
let streak=parseInt(localStorage.getItem('streak')||'0');let points=parseInt(localStorage.getItem('points')||'0');
function renderStreak(){document.getElementById('streakTop').innerText=`🔥 ${streak} | ⭐ ${points}`;document.getElementById('streakBig').innerText=`🔥 ${streak}`;}
function renderProgress(){let h=JSON.parse(localStorage.getItem('history')||'[]');let scores=JSON.parse(localStorage.getItem('examScores')||'[]');let avg=scores.length?(scores.reduce((a,b)=>a+b.marks,0)/scores.length).toFixed(1):0;document.getElementById('progressBox').innerHTML=`<p><b>Total Topics Studied:</b> ${h.length}</p><p><b>Total Exams Given:</b> ${scores.length}</p><p><b>Average MCQ Marks:</b> ${avg} / 10</p><p><b>Streak:</b> ${streak} days</p><p><b>Points:</b> ${points}</p><p><b>Last Topic:</b> ${localStorage.getItem('lastTopic')||'None yet'}</p>`;document.getElementById('leaderboard').innerHTML=`<h3>🏆 Recent Exam Scores</h3>`+(scores.length?scores.map(s=>`<div class="history-item"><span><b>${s.topic}</b> - ${s.date}</span><b>${s.marks}/10</b></div>`).join(''):'<p>No exam given yet.</p>');}
function completeDay(){let today=new Date().toLocaleDateString('en-IN');let lastComplete=localStorage.getItem('lastCompleteDate');if(lastComplete===today){alert('Today task already complete! Please try again tomorrow.');return;}streak++;points+=10;localStorage.setItem('streak',streak);localStorage.setItem('points',points);localStorage.setItem('lastCompleteDate',today);renderStreak();renderProgress();document.getElementById('completeMsg').innerHTML=`<div style="background:#DCFCE7;padding:10px;border-radius:10px;margin-top:10px">🎉 Today task complete! Your streak is now ${streak} days! Come again tomorrow.</div>`;let btn=document.getElementById('completeBtn');if(btn){btn.disabled=true;btn.innerText='✅ Today Completed - Come Tomorrow';btn.style.opacity='0.6';}}
renderStreak();renderHistory();renderYesterday();renderProgress();checkLoginOnLoad();
let todayCheck=new Date().toLocaleDateString('en-IN');
if(localStorage.getItem('lastCompleteDate')===todayCheck){let btn=document.getElementById('completeBtn');if(btn){btn.disabled=true;btn.innerText='✅ Today Completed - Come Tomorrow';btn.style.opacity='0.6';}}
if(localStorage.getItem('goal'))document.getElementById('goalShow').innerHTML=`<div style="background:#DCFCE7;padding:10px;border-radius:10px;margin-top:10px">🎯 <b>${localStorage.getItem('goal')}</b></div>`;
</script>
</body>
</html>
