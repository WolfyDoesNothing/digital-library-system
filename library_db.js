use library_db;

//Drop all collection
db.users.drop();
db.books.drop();
db.subscriptions.drop();
db.borrows.drop();

// Insert Users
db.users.insertMany([
  { _id: 1, name: "Kaung Khant Soe Han", email: "kaungkhant@example.com", join_date: new Date("2023-01-15"), role: "student", student: { student_id: "STU001", major: "Computer Science" } },
  { _id: 2, name: "Kyaw Kyaw", email: "kyawkyaw@example.com", join_date: new Date("2023-02-10"), role: "student", student: { student_id: "STU002", major: "Information Technology" } },
  { _id: 3, name: "San Tun", email: "santun@example.com", join_date: new Date("2023-03-05"), role: "teacher", teacher: { employee_id: "EMP001", department: "Computer Science" } },
  { _id: 4, name: "Aya", email: "ayaaya@example.com", join_date: new Date("2023-03-20"), role: "student", student: { student_id: "STU003", major: "Software Engineering" } },
  { _id: 5, name: "Kyal Sin", email: "kyalsin@example.com", join_date: new Date("2023-04-02"), role: "student", student: { student_id: "STU004", major: "Data Science" } },
  { _id: 6, name: "Zaw Moe", email: "zawmoe@example.com", join_date: new Date("2023-04-15"), role: "teacher", teacher: { employee_id: "EMP002", department: "Information Systems" } },
  { _id: 7, name: "Yadanar", email: "yadanar@example.com", join_date: new Date("2023-05-01"), role: "student", student: { student_id: "STU005", major: "Cyber Security" } },
  { _id: 8, name: "Maung Kyaw", email: "maungkyaw@example.com", join_date: new Date("2023-05-18"), role: "student", student: { student_id: "STU006", major: "Artificial Intelligence" } },
  { _id: 9, name: "Soe Sandar", email: "soesandar.martinez@example.com", join_date: new Date("2023-06-05"), role: "teacher", teacher: { employee_id: "EMP003", department: "Data Analytics" } },
  { _id: 10, name: "Aung Kaung", email: "aungkaung@example.com", join_date: new Date("2023-06-22"), role: "student", student: { student_id: "STU007", major: "Cloud Computing" } }
]);

// Insert Books 
db.books.insertMany([
  { _id: 1, title: "Database Systems: The Complete Book", author: "Hector Garcia-Molina", year: 2008, genre: "Education", type: "ebook", ebook: { sizeMB: 25.5, format: "PDF" } },
  { _id: 2, title: "Clean Code", author: "Robert C. Martin", year: 2008, genre: "Programming", type: "ebook", ebook: { sizeMB: 5.2, format: "EPUB" } },
  { _id: 3, title: "Introduction to Algorithms", author: "Thomas H. Cormen", year: 2009, genre: "Education", type: "ebook", ebook: { sizeMB: 30.1, format: "PDF" } },
  { _id: 4, title: "Artificial Intelligence: A Modern Approach", author: "Stuart Russell", year: 2010, genre: "AI", type: "ebook", ebook: { sizeMB: 12.4, format: "MOBI" } },
  { _id: 5, title: "Design Patterns", author: "Erich Gamma", year: 1994, genre: "Software Engineering", type: "ebook", ebook: { sizeMB: 8.7, format: "PDF" } },
  { _id: 6, title: "The Pragmatic Programmer", author: "Andrew Hunt", year: 1999, genre: "Programming", type: "physical", physical: { shelf: "A1-12" } },
  { _id: 7, title: "Deep Learning", author: "Ian Goodfellow", year: 2016, genre: "AI", type: "physical", physical: { shelf: "B2-05" } },
  { _id: 8, title: "Data Science from Scratch", author: "Joel Grus", year: 2015, genre: "Data Science", type: "physical", physical: { shelf: "C3-21" } },
  { _id: 9, title: "Cybersecurity and Cyberwar", author: "P.W. Singer", year: 2014, genre: "Cyber Security", type: "physical", physical: { shelf: "D4-07" } },
  { _id: 10, title: "Eloquent JavaScript", author: "Marijn Haverbeke", year: 2018, genre: "Programming", type: "physical", physical: { shelf: "E5-14" } }
]);

// Insert Subscriptions
db.subscriptions.insertMany([
  { _id: 1, user_id: 1, start_date: new Date("2023-01-15T00:00:00Z"), end_date: new Date("2023-07-15T00:00:00Z"), plan_type: "Premium", status: "Active" },
  { _id: 2, user_id: 2, start_date: new Date("2023-02-10T00:00:00Z"), end_date: new Date("2023-08-10T00:00:00Z"), plan_type: "Standard", status: "Expired" },
  { _id: 3, user_id: 3, start_date: new Date("2023-03-05T00:00:00Z"), end_date: new Date("2023-09-05T00:00:00Z"), plan_type: "Basic", status: "Active" },
  { _id: 4, user_id: 4, start_date: new Date("2023-03-20T00:00:00Z"), end_date: new Date("2023-09-20T00:00:00Z"), plan_type: "Premium", status: "Expired" },
  { _id: 5, user_id: 5, start_date: new Date("2023-04-02T00:00:00Z"), end_date: new Date("2023-10-02T00:00:00Z"), plan_type: "Standard", status: "Expired" },
  { _id: 6, user_id: 6, start_date: new Date("2023-04-15T00:00:00Z"), end_date: new Date("2023-10-15T00:00:00Z"), plan_type: "Basic", status: "Active" },
  { _id: 7, user_id: 7, start_date: new Date("2023-05-01T00:00:00Z"), end_date: new Date("2023-11-01T00:00:00Z"), plan_type: "Premium", status: "Active" },
  { _id: 8, user_id: 8, start_date: new Date("2023-05-18T00:00:00Z"), end_date: new Date("2023-11-18T00:00:00Z"), plan_type: "Standard", status: "Active" },
  { _id: 9, user_id: 9, start_date: new Date("2023-06-05T00:00:00Z"), end_date: new Date("2023-12-05T00:00:00Z"), plan_type: "Basic", status: "Active" },
  { _id: 10, user_id: 10, start_date: new Date("2023-06-22T00:00:00Z"), end_date: new Date("2023-12-22T00:00:00Z"), plan_type: "Premium", status: "Active" }
]);

//Payments into Subscriptions
db.subscriptions.updateOne(
  { _id: 1 },
  { $set: { payments: [
      { payment_id: 1, amount: 20, method: "Credit Card", payment_date: new Date("2023-01-15") },
      { payment_id: 12, amount: 25, method: "Credit Card", payment_date: new Date("2025-09-16") },
      { payment_id: 14, amount: 40, method: "Credit Card", payment_date: new Date("2025-07-03") }
  ] } }
);

db.subscriptions.updateOne(
  { _id: 2 },
  { $set: { payments: [
      { payment_id: 2, amount: 15, method: "Bank Transfer", payment_date: new Date("2023-02-10") }
  ] } }
);

db.subscriptions.updateOne(
  { _id: 3 },
  { $set: { payments: [
      { payment_id: 3, amount: 10, method: "Credit Card", payment_date: new Date("2023-03-05") }
  ] } }
);

db.subscriptions.updateOne(
  { _id: 4 },
  { $set: { payments: [
      { payment_id: 4, amount: 20, method: "Credit Card", payment_date: new Date("2023-03-20") }
  ] } }
);

db.subscriptions.updateOne(
  { _id: 5 },
  { $set: { payments: [
      { payment_id: 5, amount: 15, method: "Bank Transfer", payment_date: new Date("2023-04-02") },
      { payment_id: 13, amount: 15, method: "Bank Transfer", payment_date: new Date("2025-07-03") }
  ] } }
);

db.subscriptions.updateOne(
  { _id: 6 },
  { $set: { payments: [
      { payment_id: 6, amount: 10, method: "Credit Card", payment_date: new Date("2023-04-15") }
  ] } }
);

db.subscriptions.updateOne(
  { _id: 7 },
  { $set: { payments: [
      { payment_id: 7, amount: 20, method: "Credit Card", payment_date: new Date("2023-05-01") },
      { payment_id: 11, amount: 20, method: "Credit Card", payment_date: new Date("2023-11-01") }
  ] } }
);

db.subscriptions.updateOne(
  { _id: 8 },
  { $set: { payments: [
      { payment_id: 8, amount: 15, method: "Bank Transfer", payment_date: new Date("2023-05-18") }
  ] } }
);

db.subscriptions.updateOne(
  { _id: 9 },
  { $set: { payments: [
      { payment_id: 9, amount: 10, method: "Credit Card", payment_date: new Date("2023-06-05") }
  ] } }
);

db.subscriptions.updateOne(
  { _id: 10 },
  { $set: { payments: [
      { payment_id: 10, amount: 20, method: "Bank Transfer", payment_date: new Date("2023-06-22") }
  ] } }
);

//Insert Borrowings
db.borrows.insertMany([
  { _id: 1, user_id: 1, borrow_date: new Date("2023-07-01"), due_date: new Date("2023-07-15"), return_date: new Date("2023-07-15"), 
    books: [{ book_id: 2, title: "Database System Concepts" }, { book_id: 6, title: "Artificial Intelligence: A Modern Approach" }] },
  { _id: 2, user_id: 2, borrow_date: new Date("2023-07-05"), due_date: new Date("2023-07-20"), return_date: new Date("2023-07-20"), 
    books: [{ book_id: 3, title: "Introduction to Algorithms" }] },
  { _id: 3, user_id: 4, borrow_date: new Date("2023-07-10"), due_date: new Date("2023-07-25"), return_date: new Date("2023-07-25"), 
    books: [{ book_id: 8, title: "Computer Networks" }, { book_id: 9, title: "Operating System Concepts" }] },
  { _id: 4, user_id: 5, borrow_date: new Date("2023-08-01"), due_date: new Date("2023-08-16"), return_date: new Date("2023-08-16"), 
    books: [{ book_id: 1, title: "Clean Code" }] },
  { _id: 5, user_id: 7, borrow_date: new Date("2023-08-03"), due_date: new Date("2023-08-18"), return_date: new Date("2023-08-18"), 
    books: [{ book_id: 7, title: "Deep Learning" }] }
]);

// For inserting borrows with checks
function addBorrow(borrow) {
  checkSubscription(borrow);
  borrow = setDueDate(borrow);
  db.borrows.insertOne(borrow);
  print("Borrow inserted with id " + borrow._id);
}

// Function 1: dafault due_date trigger
function setDueDate(borrow) {
  if (!borrow.due_date) {
    borrow.due_date = new Date(borrow.borrow_date);
    borrow.due_date.setDate(borrow.due_date.getDate() + 14);
  }
  return borrow;
}

// Function 2: check active subscription trigger
function checkSubscription(borrow) {
  const sub = db.subscriptions.findOne({
    user_id: borrow.user_id,
    start_date: { $lte: borrow.borrow_date },
    end_date: { $gte: borrow.borrow_date },
    status: "Active"
  });

  if (!sub) {
    throw new Error("Borrow denied: no active subscription.");
  }
  return true;
}

// Function 1 Test
addBorrow({
  _id: 6,
  user_id: 1,
  borrow_date: new Date("2023-06-01T00:00:00Z"),
  books: [
    { book_id: 2, title: "Clean Code" },
    { book_id: 6, title: "The Pragmatic Programmer" }
  ]
});

db.borrows.findOne({ _id: 6 });

// Function 2 Test
db.users.insertOne({
  _id: 11,
  name: "Test User",
  email: "testuser@example.com",
  join_date: new Date("2025-09-30"),
  role: "student",
  student: {
    student_id: "STU999",
    major: "Cyber Security"
  }
});

try {
  addBorrow({
    _id: 7,
    user_id: 11,
    borrow_date: new Date("2025-09-10T00:00:00Z"),
    books: [
      { book_id: 3, title: "Introduction to Algorithms" }
    ]
  });
} catch (e) {
  print("Expected error: " + e.message);
}

// Total
db.subscriptions.aggregate([
  { $match: { _id: 1 } },
  { $unwind: "$payments" },
  { $group: { _id: "$_id", total: { $sum: "$payments.amount" } } }
]);

// Find
db.borrows.find(
  { user_id: 1 },
  { _id: 1, borrow_date: 1, due_date: 1 }
).sort({ borrow_date: -1 });
