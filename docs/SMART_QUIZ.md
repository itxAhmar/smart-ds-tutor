# Smart Quiz Management System

Smart Quiz is integrated with the existing Smart DS Tutor Teacher/Student
login. There is no second login system. Teachers create, assign and analyse
quizzes; students see only quizzes assigned to them.

## Teacher workflows

### 1. Manual quiz builder
- Quiz title, description, subject and topic.
- Unlimited questions: MCQ (four options), True/False and short answer.
- Correct answer, explanation and marks per question.
- Edit, delete and reorder questions.
- Save as **Draft** or **Publish**.

### 2. Excel / CSV import
- Download the provided CSV/Excel template, fill it in, and upload it.
- The file structure and required fields are validated; errors are shown
  clearly before anything is saved.
- A preview is shown before saving, and duplicate imports are prevented.
- **Limit:** binary `.xlsx` files must first be saved/exported as **CSV**
  (in Excel: *File → Save As → CSV UTF-8*), then imported. The template
  itself opens directly in Excel.

### 3. PDF import
- Upload a PDF question paper; questions and answer options are extracted.
- Answer keys are detected when present in the PDF. Uncertain or missing
  answers are **left unset** — the teacher must set them manually.
- Extracted content can be reviewed and corrected, extraction errors are
  displayed, and publishing is blocked until the teacher confirms every
  answer. Uncertain extracted answers are never assumed correct.
- **Limit:** PDF extraction uses the pdf.js library loaded from a CDN
  (`cdnjs.cloudflare.com`), so internet is needed once to load it. Manual
  and CSV import work without it.

### Assignment
- Assign to **entire classes**, to **individual students** (search by name
  or roll number, across classes), or **both combined** in one assignment.
- Duplicate recipients are automatically removed, and the teacher sees how
  many students will receive the quiz.

### Configuration
Duration, total marks, passing marks, start date/time, submission deadline,
number of attempts, random question ordering, random option ordering,
immediate or scheduled publishing, result visibility, and instructions for
students.

### Analytics and audit
Total assigned quizzes, submitted/pending/overdue attempts, individual
student performance, class-wise performance, average/highest/lowest score,
pass/fail statistics and quiz-wise reports. Teachers can inspect individual
student results, manually grade answers that cannot be auto-evaluated, and
review the audit log of important quiz operations. Correct answers are not
exposed to students before the permitted result release.

## Student workflow
- **Available, Upcoming, Active, Completed and Expired** quiz lists.
- Timed player with countdown, question navigation, answered/unanswered
  highlighting, mark-for-review, autosave and a confirmation before final
  submission.
- Deadlines and attempt limits are enforced; unpublished quizzes are not
  accessible.
- Automatic evaluation for MCQs: earned marks, percentage and pass/fail.
- Each student's assignments, attempts and results are stored under that
  student's own identity — there is no fallback to another student's record.

## Honest limits of this standalone edition
- This zip is the standalone browser edition: quiz data is stored in the
  browser's **localStorage**. There is **no server and no server database**
  in this package, so records live in one browser profile until reset or
  cleared, and role checks are enforced in the app itself rather than by a
  backend. (The separate server edition of Smart DS Tutor uses FastAPI +
  SQLite with hashed-password authentication.)
- The Teacher/Student login here is a demonstration login: it accepts any
  non-empty password and contains no stored credentials. Do not reuse a
  real password.
- Binary `.xlsx` import requires saving as CSV first (see above).
- PDF import needs internet once to load pdf.js from the CDN; Three.js
  (3D visualizers) and Google Fonts also load from CDNs on first open.
  Everything else runs locally.
- Seed classes, students and quizzes are synthetic demonstration data.
