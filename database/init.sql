
-- حذف الجداول القديمة
DROP TABLE IF EXISTS 
  grades, quiz_answers, quiz_attempts, questions, quizzes,
  standards, lessons, sections, units, teacher_course_assignments, courses,
  class_schedules, messages, submissions, assignments,
  parents, announcements,
  users, classes, roles, schools,
  academic_levels, grade_levels 
CASCADE;

-- جدول المدارس
CREATE TABLE schools (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  address TEXT
);

-- جدول المراحل الدراسية المرتبطة بالمدرسة
CREATE TABLE grade_levels (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  school_id INT REFERENCES schools(id)
);

-- جدول الصفوف داخل المرحلة الدراسية
CREATE TABLE academic_levels (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  grade_level_id INT REFERENCES grade_levels(id)
);

-- جدول الأدوار
CREATE TABLE roles (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL
);

-- جدول الفصول الدراسية
CREATE TABLE classes (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  academic_level_id INT REFERENCES academic_levels(id),
  school_id INT REFERENCES schools(id),
  academic_year TEXT
);

-- جدول المستخدمين
CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  first_name TEXT NOT NULL,
  middle_name TEXT NOT NULL,
  grand_name TEXT,
  last_name TEXT NOT NULL,
  email TEXT UNIQUE,
  password TEXT NOT NULL,
  role_id INT REFERENCES roles(id),
  school_id INT REFERENCES schools(id),
  grade_level_id INT REFERENCES grade_levels(id),
  academic_level_id INT REFERENCES academic_levels(id),
  class_id INT REFERENCES classes(id),
  national_id CHAR(10) UNIQUE,
  is_active BOOLEAN DEFAULT FALSE,
  birth_date DATE,
  phone_number TEXT
);

-- جدول أولياء الأمور
CREATE TABLE parents (
  id SERIAL PRIMARY KEY,
  national_id CHAR(10) UNIQUE NOT NULL,
  student_id INT REFERENCES users(id)
);

-- جدول المواد الدراسية
CREATE TABLE courses (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  description TEXT,
  image_url TEXT,
  school_id INT REFERENCES schools(id),
  grade_level_id INT REFERENCES grade_levels(id),
  academic_level_id INT REFERENCES academic_levels(id)
);

-- جدول تعيين المعلم لمادة وفصل
CREATE TABLE teacher_course_assignments (
  id SERIAL PRIMARY KEY,
  teacher_id INT REFERENCES users(id),
  course_id INT REFERENCES courses(id),
  class_id INT REFERENCES classes(id)
);

-- جدول جدول الحصص
CREATE TABLE class_schedules (
  id SERIAL PRIMARY KEY,
  day_of_week TEXT,
  start_time TIME,
  end_time TIME,
  subject TEXT,
  class_id INT REFERENCES classes(id),
  teacher_id INT REFERENCES users(id)
);

-- جدول الإعلانات
CREATE TABLE announcements (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  content TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  school_id INT REFERENCES schools(id)
);

-- جدول الوحدات
CREATE TABLE units (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  description TEXT,
  image_url TEXT,
  course_id INT REFERENCES courses(id),
  "order" INT
);

-- جدول الفصول داخل الوحدة (اختياري)
CREATE TABLE sections (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  unit_id INT REFERENCES units(id),
  "order" INT
);

-- جدول الدروس
CREATE TABLE lessons (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  content TEXT,
  video_url TEXT,
  image_url TEXT,
  section_id INT REFERENCES sections(id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- جدول المعايير
CREATE TABLE standards (
  id SERIAL PRIMARY KEY,
  lesson_id INT REFERENCES lessons(id),
  title TEXT NOT NULL,
  description TEXT,
  video_url TEXT,
  "order" INT
);

-- جدول الاختبارات
CREATE TABLE quizzes (
  id SERIAL PRIMARY KEY,
  standard_id INT REFERENCES standards(id),
  title TEXT NOT NULL,
  instructions TEXT,
  duration INT
);

-- جدول الأسئلة
CREATE TABLE questions (
  id SERIAL PRIMARY KEY,
  quiz_id INT REFERENCES quizzes(id),
  question_text TEXT NOT NULL,
  option_a TEXT,
  option_b TEXT,
  option_c TEXT,
  option_d TEXT,
  correct_option CHAR(1)
);

-- جدول محاولات الاختبار
CREATE TABLE quiz_attempts (
  id SERIAL PRIMARY KEY,
  quiz_id INT REFERENCES quizzes(id),
  student_id INT REFERENCES users(id),
  score INT,
  submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- جدول إجابات الطلاب
CREATE TABLE quiz_answers (
  id SERIAL PRIMARY KEY,
  attempt_id INT REFERENCES quiz_attempts(id),
  question_id INT REFERENCES questions(id),
  selected_option CHAR(1),
  is_correct BOOLEAN
);

-- جدول الواجبات
CREATE TABLE assignments (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  description TEXT,
  lesson_id INT REFERENCES lessons(id),
  due_date DATE
);

-- جدول تسليمات الطلاب
CREATE TABLE submissions (
  id SERIAL PRIMARY KEY,
  assignment_id INT REFERENCES assignments(id),
  student_id INT REFERENCES users(id),
  answer_text TEXT,
  submission_file TEXT,
  submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- جدول الدرجات
CREATE TABLE grades (
  id SERIAL PRIMARY KEY,
  submission_id INT REFERENCES submissions(id),
  grade INT,
  feedback TEXT
);

-- جدول الرسائل
CREATE TABLE messages (
  id SERIAL PRIMARY KEY,
  sender_id INT REFERENCES users(id),
  receiver_id INT REFERENCES users(id),
  content TEXT NOT NULL,
  sent_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
