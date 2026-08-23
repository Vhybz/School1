<?php

namespace Database\Seeders;

use App\Enums\UserRole;
use App\Models\AcademicYear;
use App\Models\Announcement;
use App\Models\Attendance;
use App\Models\Course;
use App\Models\CourseRegistration;
use App\Models\Department;
use App\Models\Enrollment;
use App\Models\Exam;
use App\Models\ExamRecord;
use App\Models\Faculty;
use App\Models\FeeCategory;
use App\Models\FeeInvoice;
use App\Models\FeeStructure;
use App\Models\House;
use App\Models\ParentProfile;
use App\Models\Payment;
use App\Models\ReportCard;
use App\Models\SchoolClass;
use App\Models\SchoolLevel;
use App\Models\Section;
use App\Models\ShsProgram;
use App\Models\ShsStudentDetail;
use App\Models\SmsBroadcastLog;
use App\Models\StudentBehavioralReport;
use App\Models\StudentCgpaRecord;
use App\Models\StudentProfile;
use App\Models\Subject;
use App\Models\TeacherProfile;
use App\Models\Term;
use App\Models\TimetableSlot;
use App\Models\UniversityProgram;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class ComprehensiveAcademicSeeder extends Seeder
{
    public function run(): void
    {
        $primary = SchoolLevel::where('code', 'PRIMARY')->first();
        $jhs = SchoolLevel::where('code', 'JHS')->first();
        $shs = SchoolLevel::where('code', 'SHS')->first();

        $academicYear = AcademicYear::where('is_current', true)->first();
        $currentTerm = Term::where('is_current', true)->first();

        $admin = User::where('email', 'admin@mmeredane.edu.gh')->first();
        $teacherUser = User::where('email', 'teacher@mmeredane.edu.gh')->first();
        $accountant = User::where('email', 'accountant@mmeredane.edu.gh')->first();
        $parentUser = User::where('email', 'parent@mmeredane.edu.gh')->first();
        $studentUser = User::where('email', 'student@mmeredane.edu.gh')->first();

        // 1. Teacher Profile
        TeacherProfile::updateOrCreate(
            ['employee_code' => 'TCH-2025-001'],
            [
                'user_id' => $teacherUser->id,
                'designation' => 'Senior Physics & Science Master',
                'qualification' => 'M.Sc. Applied Physics, B.Ed Science',
                'joining_date' => '2021-09-01',
                'specialization' => 'Physics, General Science',
            ]
        );

        // 2. Parent Profile
        $parentProfile = ParentProfile::updateOrCreate(
            ['user_id' => $parentUser->id],
            [
                'occupation' => 'Civil Engineer & Educationist',
                'relationship_type' => 'Father',
                'address' => 'No. 14 Palm Avenue, Airport Residential Area',
            ]
        );

        // 3. SHS Programs & Boarding Houses
        $sci = ShsProgram::firstOrCreate(['code' => 'SCI'], ['name' => 'General Science', 'description' => 'Physics, Chemistry, Biology & Elective Maths']);
        $bus = ShsProgram::firstOrCreate(['code' => 'BUS'], ['name' => 'Business Studies', 'description' => 'Accounting, Business Management, Economics & Costing']);
        $arts = ShsProgram::firstOrCreate(['code' => 'ARTS'], ['name' => 'General Arts', 'description' => 'Literature, Government, History, French & Geography']);

        $aggrey = House::firstOrCreate(['name' => 'Aggrey House'], ['gender' => 'BOYS', 'house_master_id' => $teacherUser->id, 'capacity' => 120]);
        $guggisberg = House::firstOrCreate(['name' => 'Guggisberg House'], ['gender' => 'BOYS', 'capacity' => 120]);
        $nduwom = House::firstOrCreate(['name' => 'Yaa Asantewaa House'], ['gender' => 'GIRLS', 'capacity' => 150]);

        // 4. Classes and Sections across Primary, JHS, and SHS
        $classesData = [
            // Primary
            ['level' => $primary, 'name' => 'Kindergarten 1', 'code' => 'KG1', 'numeric' => 0],
            ['level' => $primary, 'name' => 'Kindergarten 2', 'code' => 'KG2', 'numeric' => 0],
            ['level' => $primary, 'name' => 'Primary 1', 'code' => 'P1', 'numeric' => 1],
            ['level' => $primary, 'name' => 'Primary 2', 'code' => 'P2', 'numeric' => 2],
            ['level' => $primary, 'name' => 'Primary 3', 'code' => 'P3', 'numeric' => 3],
            ['level' => $primary, 'name' => 'Primary 4', 'code' => 'P4', 'numeric' => 4],
            ['level' => $primary, 'name' => 'Primary 5', 'code' => 'P5', 'numeric' => 5],
            ['level' => $primary, 'name' => 'Primary 6', 'code' => 'P6', 'numeric' => 6],
            // JHS
            ['level' => $jhs, 'name' => 'JHS 1 (Form 1)', 'code' => 'JHS1', 'numeric' => 7],
            ['level' => $jhs, 'name' => 'JHS 2 (Form 2)', 'code' => 'JHS2', 'numeric' => 8],
            ['level' => $jhs, 'name' => 'JHS 3 (BECE Candidates)', 'code' => 'JHS3', 'numeric' => 9],
            // SHS
            ['level' => $shs, 'name' => 'SHS 1 (Form 1)', 'code' => 'SHS1', 'numeric' => 10],
            ['level' => $shs, 'name' => 'SHS 2 (Form 2)', 'code' => 'SHS2', 'numeric' => 11],
            ['level' => $shs, 'name' => 'SHS 3 (WASSCE Candidates)', 'code' => 'SHS3', 'numeric' => 12],
        ];

        $sectionsCreated = [];
        foreach ($classesData as $c) {
            $classModel = SchoolClass::firstOrCreate(
                ['code' => $c['code']],
                [
                    'school_level_id' => $c['level']->id,
                    'name' => $c['name'],
                    'numeric_level' => $c['numeric'],
                ]
            );

            // Sections A & B
            $secA = Section::firstOrCreate(
                ['class_id' => $classModel->id, 'name' => 'Stream A'],
                ['capacity' => 35, 'room_number' => 'RM-'.$c['code'].'-A', 'class_teacher_id' => $teacherUser->id]
            );
            $secB = Section::firstOrCreate(
                ['class_id' => $classModel->id, 'name' => 'Stream B'],
                ['capacity' => 35, 'room_number' => 'RM-'.$c['code'].'-B']
            );

            $sectionsCreated[$c['code']] = $secA;
        }

        // 5. Subjects across levels
        $subjectsData = [
            // Primary Subjects
            ['level' => $primary, 'name' => 'English Language', 'code' => 'PRI-ENG', 'type' => 'core'],
            ['level' => $primary, 'name' => 'Mathematics', 'code' => 'PRI-MTH', 'type' => 'core'],
            ['level' => $primary, 'name' => 'Integrated Science', 'code' => 'PRI-SCI', 'type' => 'core'],
            ['level' => $primary, 'name' => 'Creative Arts & Design', 'code' => 'PRI-CAD', 'type' => 'general'],
            ['level' => $primary, 'name' => 'Our World Our People', 'code' => 'PRI-OWOP', 'type' => 'general'],

            // JHS Subjects
            ['level' => $jhs, 'name' => 'English Language', 'code' => 'JHS-ENG', 'type' => 'core'],
            ['level' => $jhs, 'name' => 'Mathematics', 'code' => 'JHS-MTH', 'type' => 'core'],
            ['level' => $jhs, 'name' => 'Integrated Science', 'code' => 'JHS-SCI', 'type' => 'core'],
            ['level' => $jhs, 'name' => 'Social Studies', 'code' => 'JHS-SOC', 'type' => 'core'],
            ['level' => $jhs, 'name' => 'Computing & ICT', 'code' => 'JHS-ICT', 'type' => 'general'],
            ['level' => $jhs, 'name' => 'French', 'code' => 'JHS-FRE', 'type' => 'elective'],

            // SHS Core Subjects
            ['level' => $shs, 'name' => 'Core Mathematics', 'code' => 'SHS-CMTH', 'type' => 'core'],
            ['level' => $shs, 'name' => 'English Language', 'code' => 'SHS-ENG', 'type' => 'core'],
            ['level' => $shs, 'name' => 'Integrated Science', 'code' => 'SHS-ISCI', 'type' => 'core'],
            ['level' => $shs, 'name' => 'Social Studies', 'code' => 'SHS-SOC', 'type' => 'core'],

            // SHS Elective Subjects
            ['level' => $shs, 'name' => 'Physics', 'code' => 'SHS-PHY', 'type' => 'elective'],
            ['level' => $shs, 'name' => 'Chemistry', 'code' => 'SHS-CHEM', 'type' => 'elective'],
            ['level' => $shs, 'name' => 'Elective Mathematics', 'code' => 'SHS-EMTH', 'type' => 'elective'],
            ['level' => $shs, 'name' => 'Financial Accounting', 'code' => 'SHS-ACC', 'type' => 'elective'],
            ['level' => $shs, 'name' => 'Economics', 'code' => 'SHS-ECON', 'type' => 'elective'],
            ['level' => $shs, 'name' => 'Literature in English', 'code' => 'SHS-LIT', 'type' => 'elective'],
        ];

        $createdSubjects = [];
        foreach ($subjectsData as $s) {
            $createdSubjects[$s['code']] = Subject::firstOrCreate(
                ['code' => $s['code']],
                [
                    'school_level_id' => $s['level']->id,
                    'name' => $s['name'],
                    'type' => $s['type'],
                    'credit_units' => 3,
                ]
            );
        }

        // Map SHS subjects to Programs
        $sci->subjects()->syncWithoutDetaching([
            $createdSubjects['SHS-CMTH']->id => ['is_core' => true],
            $createdSubjects['SHS-ENG']->id => ['is_core' => true],
            $createdSubjects['SHS-ISCI']->id => ['is_core' => true],
            $createdSubjects['SHS-SOC']->id => ['is_core' => true],
            $createdSubjects['SHS-PHY']->id => ['is_core' => false],
            $createdSubjects['SHS-CHEM']->id => ['is_core' => false],
            $createdSubjects['SHS-EMTH']->id => ['is_core' => false],
        ]);

        // 6. Student Profile & Enrolled SHS Student
        $studentProfile = StudentProfile::updateOrCreate(
            ['admission_number' => 'STU-2025-0842'],
            [
                'user_id' => $studentUser->id,
                'gender' => 'male',
                'date_of_birth' => '2008-04-14',
                'blood_group' => 'O+',
                'emergency_contact' => '+233 24 100 0006',
                'medical_notes' => 'None. Certified physically active.',
                'address' => 'No. 14 Palm Avenue, Airport Residential Area',
            ]
        );

        ShsStudentDetail::firstOrCreate(
            ['student_id' => $studentProfile->id],
            [
                'shs_program_id' => $sci->id,
                'residency_type' => 'BOARDER',
                'house_id' => $aggrey->id,
                'room_number' => 'Dormitory B-14',
            ]
        );

        // Link parent & student
        $parentProfile->students()->syncWithoutDetaching([
            $studentProfile->id => ['is_primary_contact' => true],
        ]);

        // Enrollment in SHS 2
        $shs2Section = $sectionsCreated['SHS2'];
        Enrollment::firstOrCreate(
            [
                'student_id' => $studentProfile->id,
                'academic_year_id' => $academicYear->id,
            ],
            [
                'section_id' => $shs2Section->id,
                'roll_number' => 'SHS2-SCI-012',
                'status' => 'active',
            ]
        );

        // Additional Realistic Student Profiles
        $additionalStudents = [
            ['name' => 'Akua Mensah', 'email' => 'akua.mensah@mmeredane.edu.gh', 'level' => 'PRIMARY', 'sec' => 'P4', 'gender' => 'female', 'adm' => 'STU-PRI-019'],
            ['name' => 'Kweku Baah', 'email' => 'kweku.baah@mmeredane.edu.gh', 'level' => 'JHS', 'sec' => 'JHS3', 'gender' => 'male', 'adm' => 'STU-JHS-104'],
            ['name' => 'Nana Ama Serwaa', 'email' => 'serwaa.ama@mmeredane.edu.gh', 'level' => 'SHS', 'sec' => 'SHS3', 'gender' => 'female', 'adm' => 'STU-SHS-058'],
        ];

        $pw = Hash::make('password');
        foreach ($additionalStudents as $st) {
            $u = User::firstOrCreate(
                ['email' => $st['email']],
                [
                    'name' => $st['name'],
                    'password' => $pw,
                    'role' => UserRole::Student,
                    'status' => 'active',
                    'avatar_url' => 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=150&auto=format&fit=crop&q=80',
                ]
            );

            $sp = StudentProfile::updateOrCreate(
                ['admission_number' => $st['adm']],
                [
                    'user_id' => $u->id,
                    'gender' => $st['gender'],
                    'date_of_birth' => '2010-06-12',
                ]
            );

            if ($st['level'] === 'SHS') {
                ShsStudentDetail::firstOrCreate(
                    ['student_id' => $sp->id],
                    [
                        'shs_program_id' => $bus->id,
                        'residency_type' => 'DAY',
                    ]
                );
            }

            Enrollment::firstOrCreate(
                ['student_id' => $sp->id, 'academic_year_id' => $academicYear->id],
                [
                    'section_id' => $sectionsCreated[$st['sec']]->id,
                    'roll_number' => 'R-'.$st['sec'].'-'.rand(10, 30),
                    'status' => 'active',
                ]
            );
        }

        // 7. Attendance Records for current week
        for ($i = 0; $i < 5; $i++) {
            $date = now()->startOfWeek()->addDays($i)->format('Y-m-d');
            Attendance::firstOrCreate(
                [
                    'student_id' => $studentProfile->id,
                    'section_id' => $shs2Section->id,
                    'date' => $date,
                ],
                [
                    'academic_year_id' => $academicYear->id,
                    'term_id' => $currentTerm->id,
                    'status' => $i === 3 ? 'late' : 'present',
                    'recorded_by' => $teacherUser->id,
                ]
            );
        }

        // 8. Timetable Slots for SHS 2
        $days = [1, 2, 3, 4, 5];
        $periods = [
            ['start' => '08:00', 'end' => '09:00', 'sub' => 'SHS-CMTH'],
            ['start' => '09:00', 'end' => '10:00', 'sub' => 'SHS-PHY'],
            ['start' => '10:30', 'end' => '11:30', 'sub' => 'SHS-CHEM'],
            ['start' => '11:30', 'end' => '12:30', 'sub' => 'SHS-ENG'],
            ['start' => '13:30', 'end' => '14:30', 'sub' => 'SHS-EMTH'],
        ];

        foreach ($days as $d) {
            foreach ($periods as $p) {
                if (isset($createdSubjects[$p['sub']])) {
                    TimetableSlot::firstOrCreate(
                        [
                            'section_id' => $shs2Section->id,
                            'day_of_week' => $d,
                            'start_time' => $p['start'],
                        ],
                        [
                            'subject_id' => $createdSubjects[$p['sub']]->id,
                            'teacher_id' => $teacherUser->id,
                            'end_time' => $p['end'],
                            'room_number' => 'Lab 2 / Science Rm',
                        ]
                    );
                }
            }
        }

        // 9. Examination & Marks Records (WASSCE 9-Point Grading)
        $exam = Exam::firstOrCreate(
            ['term_id' => $currentTerm->id, 'name' => 'Term 2 Mid-Semester Assessments'],
            [
                'school_level_id' => $shs->id,
                'start_date' => '2026-03-02',
                'end_date' => '2026-03-13',
            ]
        );

        $marksList = [
            ['code' => 'SHS-CMTH', 'class' => 28, 'exam' => 58, 'total' => 86, 'grade' => 'A1', 'remarks' => 'Excellent problem solving'],
            ['code' => 'SHS-PHY', 'class' => 27, 'exam' => 54, 'total' => 81, 'grade' => 'A1', 'remarks' => 'Superb conceptual clarity'],
            ['code' => 'SHS-CHEM', 'class' => 25, 'exam' => 50, 'total' => 75, 'grade' => 'B2', 'remarks' => 'Very good laboratory mastery'],
            ['code' => 'SHS-EMTH', 'class' => 26, 'exam' => 52, 'total' => 78, 'grade' => 'B2', 'remarks' => 'Strong analytical skills'],
            ['code' => 'SHS-ENG', 'class' => 24, 'exam' => 48, 'total' => 72, 'grade' => 'B3', 'remarks' => 'Good comprehension and composition'],
            ['code' => 'SHS-SOC', 'class' => 28, 'exam' => 60, 'total' => 88, 'grade' => 'A1', 'remarks' => 'Distinguished performance'],
        ];

        foreach ($marksList as $m) {
            if (isset($createdSubjects[$m['code']])) {
                ExamRecord::firstOrCreate(
                    [
                        'exam_id' => $exam->id,
                        'student_id' => $studentProfile->id,
                        'subject_id' => $createdSubjects[$m['code']]->id,
                    ],
                    [
                        'class_score' => $m['class'],
                        'exam_score' => $m['exam'],
                        'total_score' => $m['total'],
                        'grade' => $m['grade'],
                        'remarks' => $m['remarks'],
                    ]
                );
            }
        }

        // 10. Report Card
        ReportCard::firstOrCreate(
            [
                'student_id' => $studentProfile->id,
                'term_id' => $currentTerm->id,
                'academic_year_id' => $academicYear->id,
            ],
            [
                'total_marks' => 480,
                'average_score' => 80.00,
                'gpa_score' => 3.85,
                'position' => '3rd of 35',
                'attendance_percentage' => 97.5,
                'teacher_remarks' => 'An exemplary, diligent student with sharp aptitude in the physical sciences.',
                'principal_remarks' => 'Promising young scholar. Recommended for National Science & Maths Quiz team.',
                'status' => 'published',
            ]
        );

        // 11. Student Behavioral Report (Traits)
        StudentBehavioralReport::firstOrCreate(
            [
                'student_id' => $studentProfile->id,
                'term_id' => $currentTerm->id,
            ],
            [
                'conduct' => 'Exemplary',
                'punctuality' => 'Very Good',
                'neatness' => 'Impeccable',
                'attitude' => 'Enthusiastic & Respectful',
                'remarks' => 'Serves as Assistant Class Prefect with high integrity.',
            ]
        );

        // 12. Fee Categories, Structures & Invoices
        $tuition = FeeCategory::firstOrCreate(['name' => 'Tuition & Academic Facilities']);
        $boarding = FeeCategory::firstOrCreate(['name' => 'Boarding & Meals Levy']);
        $ictLab = FeeCategory::firstOrCreate(['name' => 'Science & ICT Laboratory Fee']);

        FeeStructure::firstOrCreate(
            [
                'academic_year_id' => $academicYear->id,
                'term_id' => $currentTerm->id,
                'fee_category_id' => $tuition->id,
                'school_level_id' => $shs->id,
            ],
            [
                'amount' => 450.00,
                'due_date' => '2026-03-31',
            ]
        );

        $invoice = FeeInvoice::firstOrCreate(
            ['invoice_number' => 'INV-2026-TERM2-00842'],
            [
                'student_id' => $studentProfile->id,
                'academic_year_id' => $academicYear->id,
                'term_id' => $currentTerm->id,
                'total_amount' => 750.00,
                'discount_amount' => 50.00,
                'paid_amount' => 450.00,
                'status' => 'partially_paid',
                'due_date' => '2026-03-31',
            ]
        );

        Payment::firstOrCreate(
            ['transaction_ref' => 'TXN-MM-20260218-0914'],
            [
                'fee_invoice_id' => $invoice->id,
                'amount' => 450.00,
                'payment_method' => 'Mobile Money (MTN)',
                'payment_date' => '2026-02-18',
                'received_by' => $accountant->id,
                'status' => 'successful',
                'notes' => 'Part-payment receipt issued via SMS & portal notification.',
            ]
        );

        // 13. School Community Posts & Announcements
        $notices = [
            [
                'title' => '🏆 Mmeredane Estate Tops 2026 Regional BECE Mock Rankings!',
                'content' => 'We are thrilled to announce that our JHS 3 candidates achieved a 98.6% distinction rate in the Regional BECE Mock Examination. Special commendations to the Mathematics, Integrated Science, and ICT departments for their tireless dedication! Let us maintain this momentum into the final WAEC exams.',
                'category' => 'achievement',
                'audience_type' => 'ALL',
                'school_level_id' => $jhs->id,
                'is_pinned' => true,
                'likes_count' => 48,
                'comments_data' => [
                    [
                        'id' => 1,
                        'user_name' => 'Dr. Michael Sterling',
                        'role' => 'Headmaster',
                        'avatar_url' => 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150&auto=format&fit=crop&q=80',
                        'text' => 'Excellence is our culture. Well done to all teachers and our brilliant candidates!',
                        'created_at' => '2 hours ago',
                    ],
                    [
                        'id' => 2,
                        'user_name' => 'Emmanuel Osei',
                        'role' => 'Science Master',
                        'avatar_url' => 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150&auto=format&fit=crop&q=80',
                        'text' => 'The extra morning practical sessions truly paid off. Proud of JHS 3-A and 3-B!',
                        'created_at' => '1 hour ago',
                    ],
                    [
                        'id' => 3,
                        'user_name' => 'David Annan',
                        'role' => 'Parent',
                        'avatar_url' => 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=150&auto=format&fit=crop&q=80',
                        'text' => 'Congratulations to the entire school management! We parents appreciate your hard work.',
                        'created_at' => '30 mins ago',
                    ],
                ],
            ],
            [
                'title' => '📢 Term 2 Mid-Term PTA Consultative Meeting & Academic Review',
                'content' => 'The general Parent-Teacher Association (PTA) consultative conference is scheduled for Saturday, March 14 at 9:00 AM at the School Main Hall. Agenda includes BECE Stanine review, campus bus route expansion, and terminal report card digital access.',
                'category' => 'announcement',
                'audience_type' => 'PARENTS',
                'school_level_id' => null,
                'is_pinned' => true,
                'likes_count' => 35,
                'comments_data' => [
                    [
                        'id' => 1,
                        'user_name' => 'Sarah Jenkins',
                        'role' => 'Secretary',
                        'avatar_url' => 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150&auto=format&fit=crop&q=80',
                        'text' => 'Meeting agenda packets and previous term minutes have been sent via SMS & Email to all guardians.',
                        'created_at' => '3 hours ago',
                    ],
                ],
            ],
            [
                'title' => '📚 Basic 6 & JHS 1 End-of-Week Science Revision Task Available',
                'content' => 'The Week 7 Integrated Science past questions review packet on "Photosynthesis and Ecosystems" has been uploaded. Pupils are expected to complete exercises 1 through 15 before Monday roll call.',
                'category' => 'homework',
                'audience_type' => 'PRIMARY',
                'school_level_id' => $primary->id,
                'is_pinned' => false,
                'likes_count' => 24,
                'comments_data' => [
                    [
                        'id' => 1,
                        'user_name' => 'Kofi Annan Jr.',
                        'role' => 'Student',
                        'avatar_url' => 'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=150&auto=format&fit=crop&q=80',
                        'text' => 'Revision packet downloaded, thank you Mr. Osei!',
                        'created_at' => '45 mins ago',
                    ],
                ],
            ],
            [
                'title' => '⚽ 2026 Inter-House Football & Athletics Championship on Friday',
                'content' => 'Get ready for the annual Inter-House Sports Gala! Aggrey House (Blue), Nkrumah House (Green), Yaa Asantewaa House (Gold), and Sterling House (Purple) will battle for the championship shield. Parents and alumni are cordially invited.',
                'category' => 'sports',
                'audience_type' => 'ALL',
                'school_level_id' => null,
                'is_pinned' => false,
                'likes_count' => 67,
                'comments_data' => [
                    [
                        'id' => 1,
                        'user_name' => 'Prof. Kwame Boateng',
                        'role' => 'Dean of Academics',
                        'avatar_url' => 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&auto=format&fit=crop&q=80',
                        'text' => 'May the best house win! Sportsmanship and discipline must prevail throughout.',
                        'created_at' => '10 mins ago',
                    ],
                ],
            ],
            [
                'title' => '📸 Senior Science Lab Practical Workshop (Basic 6 & JHS 2)',
                'content' => 'Captured this remarkable moment during our afternoon hands-on titration and electrical circuit workshop! Our students demonstrated exceptional curiosity, teamwork, and laboratory safety discipline. Proud of our future STEM innovators!',
                'category' => 'moment',
                'image_url' => 'https://images.unsplash.com/photo-1577896851231-70ef18881754?w=900&auto=format&fit=crop&q=80',
                'audience_type' => 'ALL',
                'school_level_id' => $jhs->id,
                'is_pinned' => false,
                'likes_count' => 89,
                'comments_data' => [
                    [
                        'id' => 1,
                        'user_name' => 'Emmanuel Osei',
                        'role' => 'Science Master',
                        'avatar_url' => 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150&auto=format&fit=crop&q=80',
                        'text' => 'Every pupil successfully calibrated their apparatus. Fantastic practical session!',
                        'created_at' => '15 mins ago',
                    ],
                    [
                        'id' => 2,
                        'user_name' => 'David Annan',
                        'role' => 'Parent',
                        'avatar_url' => 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=150&auto=format&fit=crop&q=80',
                        'text' => 'Inspiring to see our children in the practical lab with real science gear!',
                        'created_at' => '5 mins ago',
                    ],
                ],
            ],
            [
                'title' => '📸 2026 Cultural Heritage Day & Traditional Arts Exhibition',
                'content' => 'Our Primary and JHS cultural troupe set the stage ablaze with traditional drumming, Adowa choreography, and poetry celebrating our rich Ghanaian heritage. Huge congratulations to the creative arts faculty!',
                'category' => 'moment',
                'image_url' => 'https://images.unsplash.com/photo-1511632765486-a01980e01a18?w=900&auto=format&fit=crop&q=80',
                'audience_type' => 'ALL',
                'school_level_id' => null,
                'is_pinned' => false,
                'likes_count' => 114,
                'comments_data' => [
                    [
                        'id' => 1,
                        'user_name' => 'Sarah Jenkins',
                        'role' => 'Secretary',
                        'avatar_url' => 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150&auto=format&fit=crop&q=80',
                        'text' => 'The traditional regalia and drumming were simply breathtaking!',
                        'created_at' => '25 mins ago',
                    ],
                ],
            ],
            [
                'title' => '📸 Annual Speech & Prize-Giving Day Excellence Gala',
                'content' => 'A proud moment honoring our highest-achieving scholars and best-disciplined pupils across Basic 1 to JHS 3. Hard work, perseverance, and high morals celebrated with our parents and dignitaries.',
                'category' => 'moment',
                'image_url' => 'https://images.unsplash.com/photo-1523240795612-9a054b0db644?w=900&auto=format&fit=crop&q=80',
                'audience_type' => 'ALL',
                'school_level_id' => null,
                'is_pinned' => false,
                'likes_count' => 142,
                'comments_data' => [
                    [
                        'id' => 1,
                        'user_name' => 'Dr. Michael Sterling',
                        'role' => 'Headmaster',
                        'avatar_url' => 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150&auto=format&fit=crop&q=80',
                        'text' => 'Congratulations to all award winners and our selfless teaching faculty!',
                        'created_at' => '1 hour ago',
                    ],
                ],
            ],
            [
                'title' => '🎥 Watch: Basic 6 & JHS 2 Smart Solar Irrigation Invention Demo',
                'content' => 'Watch our student robotics team demonstrate their automated solar irrigation prototype with soil moisture sensors! In less than a minute, they show how technology can solve agricultural challenges across Ghana.',
                'category' => 'moment',
                'image_url' => 'https://images.unsplash.com/photo-1581092160607-ee22621dd758?w=900&auto=format&fit=crop&q=80',
                'video_url' => 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
                'audience_type' => 'ALL',
                'school_level_id' => $jhs->id,
                'is_pinned' => false,
                'likes_count' => 158,
                'comments_data' => [
                    [
                        'id' => 1,
                        'user_name' => 'Emmanuel Osei',
                        'role' => 'Science Master',
                        'avatar_url' => 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150&auto=format&fit=crop&q=80',
                        'text' => 'The circuit wiring and logic gates were designed 100% by the students!',
                        'created_at' => '12 mins ago',
                    ],
                    [
                        'id' => 2,
                        'user_name' => 'David Annan',
                        'role' => 'Parent',
                        'avatar_url' => 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=150&auto=format&fit=crop&q=80',
                        'text' => 'Brilliant presentation and confidence on camera. Keep it up!',
                        'created_at' => '3 mins ago',
                    ],
                ],
            ],
            [
                'title' => '🎥 Highlights: Mmeredane Youth Choir Performing at National Independence Parade',
                'content' => 'Watch the vibrant choral performance from our school singing troupe delivering a flawless four-part harmony at the regional celebration grounds.',
                'category' => 'moment',
                'image_url' => 'https://images.unsplash.com/photo-1516450360452-9312f5e86fc7?w=900&auto=format&fit=crop&q=80',
                'video_url' => 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyBlazes.mp4',
                'audience_type' => 'ALL',
                'school_level_id' => null,
                'is_pinned' => false,
                'likes_count' => 172,
                'comments_data' => [
                    [
                        'id' => 1,
                        'user_name' => 'Sarah Jenkins',
                        'role' => 'Secretary',
                        'avatar_url' => 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150&auto=format&fit=crop&q=80',
                        'text' => 'The entire crowd gave them a standing ovation!',
                        'created_at' => '18 mins ago',
                    ],
                ],
            ],
        ];

        foreach ($notices as $n) {
            Announcement::updateOrCreate(
                ['title' => $n['title']],
                [
                    'content' => $n['content'],
                    'category' => $n['category'],
                    'audience_type' => $n['audience_type'],
                    'school_level_id' => $n['school_level_id'],
                    'image_url' => $n['image_url'] ?? null,
                    'video_url' => $n['video_url'] ?? null,
                    'is_pinned' => $n['is_pinned'],
                    'likes_count' => $n['likes_count'],
                    'comments_data' => $n['comments_data'],
                    'published_at' => now(),
                    'created_by' => $admin->id,
                ]
            );
        }

        // 14. SMS Broadcast Logs
        $smsLogs = [
            [
                'sender_id' => 'MMEREDANE',
                'recipient_name' => 'David Annan (Father)',
                'phone_number' => '+233 24 100 0006',
                'message_type' => 'payment_receipt',
                'message' => 'MMEREDANE ESTATE: Payment of GH₵1,450.00 received via MTN MoMo for Kofi Annan (STU-2025-0842). Balance Due: GH₵0.00. Ref: MOMO-GH-2026-8942. Thank you!',
                'status' => 'delivered',
                'cost_pesewas' => 4,
                'sent_by' => $accountant->id,
                'sent_at' => now()->subHours(2),
            ],
            [
                'sender_id' => 'MMEREDANE',
                'recipient_name' => 'Beatrice Mensah (Mother)',
                'phone_number' => '+233 24 333 4455',
                'message_type' => 'attendance_alert',
                'message' => 'MMEREDANE ESTATE: Akua Mensah was marked PRESENT at morning roll call today (07:46 AM) in Basic 4 Stream A.',
                'status' => 'delivered',
                'cost_pesewas' => 4,
                'sent_by' => $admin->id,
                'sent_at' => now()->subHours(5),
            ],
            [
                'sender_id' => 'MMEREDANE',
                'recipient_name' => 'All JHS 3 Guardians (120 Recipients)',
                'phone_number' => '+233 24 000 0000',
                'message_type' => 'broadcast',
                'message' => 'MMEREDANE ESTATE: Reminder! National BECE candidate bio-data endorsement closes March 15. Please review spelling of names at the Admin Office.',
                'status' => 'delivered',
                'cost_pesewas' => 480,
                'sent_by' => $admin->id,
                'sent_at' => now()->subDays(1),
            ],
            [
                'sender_id' => 'MMEREDANE',
                'recipient_name' => 'George Baah (Guardian)',
                'phone_number' => '+233 27 888 9900',
                'message_type' => 'fee_reminder',
                'message' => 'MMEREDANE ESTATE: Friendly reminder that Term 2 tuition balance of GH₵350.00 for Kweku Baah is due by March 31. Kindly pay via MTN MoMo or Bursar Office.',
                'status' => 'delivered',
                'cost_pesewas' => 4,
                'sent_by' => $accountant->id,
                'sent_at' => now()->subDays(2),
            ],
        ];

        foreach ($smsLogs as $log) {
            SmsBroadcastLog::create($log);
        }

        // 15. Tertiary / University Structure & Semester Courses
        $tertiaryLevel = SchoolLevel::where('code', 'TERTIARY')->first();

        if ($tertiaryLevel) {
            // Faculties
            $fcis = Faculty::firstOrCreate(
                ['code' => 'FCIS'],
                [
                    'name' => 'Faculty of Computing & Information Science',
                    'dean_name' => 'Prof. Kwame Mensah-Ababio',
                    'dean_email' => 'dean@cliff.edu.gh',
                    'description' => 'Center of excellence for Computer Science, Software Engineering, and AI.',
                    'is_active' => true,
                ]
            );

            $sbm = Faculty::firstOrCreate(
                ['code' => 'SBM'],
                [
                    'name' => 'School of Business & Financial Management',
                    'dean_name' => 'Prof. Joyce Adobea',
                    'dean_email' => 'joyce.adobea@cliff.edu.gh',
                    'description' => 'Accredited faculty for Accounting, Finance, Marketing, and Entrepreneurship.',
                    'is_active' => true,
                ]
            );

            $feat = Faculty::firstOrCreate(
                ['code' => 'FEAT'],
                [
                    'name' => 'Faculty of Engineering & Applied Technology',
                    'dean_name' => 'Dr. Kwabena Acheampong',
                    'dean_email' => 'k.acheampong@cliff.edu.gh',
                    'description' => 'Cutting edge research in Robotics, Electrical Engineering, and Renewable Energy.',
                    'is_active' => true,
                ]
            );

            // Departments
            $deptCs = Department::firstOrCreate(
                ['code' => 'CS'],
                [
                    'faculty_id' => $fcis->id,
                    'name' => 'Department of Computer Science',
                    'hod_name' => 'Dr. Angela Danquah',
                    'hod_email' => 'a.danquah@cliff.edu.gh',
                    'description' => 'Theoretical computer science, algorithmic modeling, and systems programming.',
                    'is_active' => true,
                ]
            );

            $deptIt = Department::firstOrCreate(
                ['code' => 'IT'],
                [
                    'faculty_id' => $fcis->id,
                    'name' => 'Department of Information Technology',
                    'hod_name' => 'Dr. Felix Cudjoe',
                    'hod_email' => 'f.cudjoe@cliff.edu.gh',
                    'description' => 'Network infrastructure, cybersecurity, cloud computing, and web engineering.',
                    'is_active' => true,
                ]
            );

            $deptAcc = Department::firstOrCreate(
                ['code' => 'ACC'],
                [
                    'faculty_id' => $sbm->id,
                    'name' => 'Department of Accounting & Finance',
                    'hod_name' => 'Dr. Ernest Darko',
                    'hod_email' => 'e.darko@cliff.edu.gh',
                    'description' => 'Corporate finance, managerial accounting, and audit analytics.',
                    'is_active' => true,
                ]
            );

            // Programs
            $bcs = UniversityProgram::firstOrCreate(
                ['code' => 'BCS'],
                [
                    'department_id' => $deptCs->id,
                    'name' => 'BSc Computer Science',
                    'degree_type' => 'BSc',
                    'duration_years' => 4,
                    'total_credits_required' => 132,
                    'description' => 'Comprehensive 4-year undergraduate curriculum in computer science and software systems.',
                    'is_active' => true,
                ]
            );

            $bit = UniversityProgram::firstOrCreate(
                ['code' => 'BIT'],
                [
                    'department_id' => $deptIt->id,
                    'name' => 'BSc Information Technology',
                    'degree_type' => 'BSc',
                    'duration_years' => 4,
                    'total_credits_required' => 128,
                    'description' => 'Applied enterprise IT, systems administration, and cloud solutions architecture.',
                    'is_active' => true,
                ]
            );

            $bac = UniversityProgram::firstOrCreate(
                ['code' => 'BAC'],
                [
                    'department_id' => $deptAcc->id,
                    'name' => 'BSc Accounting with Computing',
                    'degree_type' => 'BSc',
                    'duration_years' => 4,
                    'total_credits_required' => 126,
                    'description' => 'Dual specialization in financial accounting standards and automated accounting systems.',
                    'is_active' => true,
                ]
            );

            // Courses
            $courseData = [
                [
                    'department_id' => $deptCs->id,
                    'program_id' => $bcs->id,
                    'course_code' => 'CSCD 101',
                    'title' => 'Introduction to Computer Science & Python',
                    'credit_hours' => 3,
                    'level' => 100,
                    'semester' => 1,
                    'is_elective' => false,
                    'lecturer_name' => 'Dr. Angela Danquah',
                    'lecturer_email' => 'a.danquah@cliff.edu.gh',
                    'lecture_venue' => 'Science Block Auditorium 1',
                    'description' => 'Foundational algorithms, basic control structures, and Python programming paradigms.',
                ],
                [
                    'department_id' => $deptCs->id,
                    'program_id' => $bcs->id,
                    'course_code' => 'MATH 121',
                    'title' => 'Calculus & Linear Algebra for Computer Science',
                    'credit_hours' => 3,
                    'level' => 100,
                    'semester' => 1,
                    'is_elective' => false,
                    'lecturer_name' => 'Prof. Evans Koranteng',
                    'lecturer_email' => 'e.koranteng@cliff.edu.gh',
                    'lecture_venue' => 'Mathematics Hall B',
                    'description' => 'Differential calculus, matrix operations, eigenvalues, and computational geometry.',
                ],
                [
                    'department_id' => $deptCs->id,
                    'program_id' => $bcs->id,
                    'course_code' => 'CSCD 201',
                    'title' => 'Data Structures & Algorithms in C++',
                    'credit_hours' => 3,
                    'level' => 200,
                    'semester' => 1,
                    'is_elective' => false,
                    'prerequisite_course_code' => 'CSCD 101',
                    'lecturer_name' => 'Dr. Felix Cudjoe',
                    'lecturer_email' => 'f.cudjoe@cliff.edu.gh',
                    'lecture_venue' => 'CS Lab 2',
                    'description' => 'Stacks, Queues, Trees, Graphs, Hash Tables, and dynamic programming algorithms.',
                ],
                [
                    'department_id' => $deptCs->id,
                    'program_id' => $bcs->id,
                    'course_code' => 'CSCD 301',
                    'title' => 'Relational Database Management Systems & SQL',
                    'credit_hours' => 3,
                    'level' => 300,
                    'semester' => 1,
                    'is_elective' => false,
                    'prerequisite_course_code' => 'CSCD 201',
                    'lecturer_name' => 'Dr. Felix Cudjoe',
                    'lecturer_email' => 'f.cudjoe@cliff.edu.gh',
                    'lecture_venue' => 'Database & Systems Lab',
                    'description' => 'ER modeling, 3NF normalization, PostgreSQL query tuning, transactions, and indexing.',
                ],
                [
                    'department_id' => $deptCs->id,
                    'program_id' => $bcs->id,
                    'course_code' => 'CSCD 311',
                    'title' => 'Modern Web & Mobile Application Engineering',
                    'credit_hours' => 3,
                    'level' => 300,
                    'semester' => 1,
                    'is_elective' => false,
                    'lecturer_name' => 'Prof. Kwame Mensah-Ababio',
                    'lecturer_email' => 'dean@cliff.edu.gh',
                    'lecture_venue' => 'Engineering Hub B1',
                    'description' => 'Full-stack reactive web applications using Laravel, Vue 3, Inertia, and REST APIs.',
                ],
                [
                    'department_id' => $deptCs->id,
                    'program_id' => $bcs->id,
                    'course_code' => 'CSCD 317',
                    'title' => 'Artificial Intelligence & Neural Networks',
                    'credit_hours' => 3,
                    'level' => 300,
                    'semester' => 1,
                    'is_elective' => false,
                    'lecturer_name' => 'Dr. Angela Danquah',
                    'lecturer_email' => 'a.danquah@cliff.edu.gh',
                    'lecture_venue' => 'AI Research Lab',
                    'description' => 'Heuristic search, deep neural networks, computer vision, and transformer models.',
                ],
                [
                    'department_id' => $deptIt->id,
                    'program_id' => $bit->id,
                    'course_code' => 'CSCD 319',
                    'title' => 'Computer Networks, Routing & Cloud Architecture',
                    'credit_hours' => 3,
                    'level' => 300,
                    'semester' => 1,
                    'is_elective' => false,
                    'lecturer_name' => 'Eng. Samuel Osei',
                    'lecturer_email' => 's.osei@cliff.edu.gh',
                    'lecture_venue' => 'Cisco Networking Suite',
                    'description' => 'TCP/IP protocol stack, subnetting, BGP/OSPF routing, and AWS cloud VPC setups.',
                ],
                [
                    'department_id' => $deptCs->id,
                    'program_id' => $bcs->id,
                    'course_code' => 'CSCD 325',
                    'title' => 'Cybersecurity & Ethical Hacking Principles',
                    'credit_hours' => 3,
                    'level' => 300,
                    'semester' => 1,
                    'is_elective' => true,
                    'lecturer_name' => 'Dr. Felix Cudjoe',
                    'lecturer_email' => 'f.cudjoe@cliff.edu.gh',
                    'lecture_venue' => 'Security Operations Center',
                    'description' => 'Applied cryptography, penetration testing, authentication tokens, and vulnerability audits.',
                ],
                [
                    'department_id' => $deptCs->id,
                    'program_id' => $bcs->id,
                    'course_code' => 'CSCD 401',
                    'title' => 'Undergraduate Capstone Research & Software Project',
                    'credit_hours' => 6,
                    'level' => 400,
                    'semester' => 1,
                    'is_elective' => false,
                    'lecturer_name' => 'Faculty Committee',
                    'lecturer_email' => 'projects@cliff.edu.gh',
                    'lecture_venue' => 'Grand Auditorium',
                    'description' => 'Individual research thesis and enterprise-grade software product defense.',
                ],
            ];

            $createdCourses = [];
            foreach ($courseData as $c) {
                $createdCourses[$c['course_code']] = Course::updateOrCreate(
                    ['course_code' => $c['course_code']],
                    $c
                );
            }

            // University Student Profile for Nana Kwesi Frimpong
            $undergradUser = User::where('email', 'undergrad@cliff.edu.gh')->first();
            if ($undergradUser) {
                $undergradProfile = StudentProfile::firstOrCreate(
                    ['user_id' => $undergradUser->id],
                    [
                        'admission_number' => 'UG-2023-CS-0419',
                        'gender' => 'male',
                        'date_of_birth' => '2003-06-14',
                        'blood_group' => 'O+',
                        'emergency_contact' => '+233 24 555 9901',
                        'medical_notes' => 'No known allergies. Registered with University Clinic.',
                        'address' => 'Hall 4 (Akuafo Hall), Room 114, University Campus',
                    ]
                );

                // Course Registrations for Nana Kwesi (Level 300, 1st Semester)
                $registeredCodes = [
                    'CSCD 301' => ['ca' => 36.50, 'exam' => 52.00, 'total' => 88.50, 'grade' => 'A', 'gp' => 4.00, 'remarks' => 'Excellent'],
                    'CSCD 311' => ['ca' => 38.00, 'exam' => 54.00, 'total' => 92.00, 'grade' => 'A', 'gp' => 4.00, 'remarks' => 'Outstanding Fullstack Project'],
                    'CSCD 317' => ['ca' => 33.00, 'exam' => 46.00, 'total' => 79.00, 'grade' => 'B+', 'gp' => 3.50, 'remarks' => 'Very Good Research Paper'],
                    'CSCD 319' => ['ca' => 35.00, 'exam' => 49.00, 'total' => 84.00, 'grade' => 'A', 'gp' => 4.00, 'remarks' => 'Excellent Network Lab'],
                    'CSCD 325' => ['ca' => 34.00, 'exam' => 48.00, 'total' => 82.00, 'grade' => 'A', 'gp' => 4.00, 'remarks' => 'Excellent Pen-testing Audit'],
                ];

                $semCredits = 0;
                $semGradePoints = 0;

                foreach ($registeredCodes as $code => $scores) {
                    if (isset($createdCourses[$code])) {
                        $course = $createdCourses[$code];
                        $semCredits += $course->credit_hours;
                        $semGradePoints += ($scores['gp'] * $course->credit_hours);

                        CourseRegistration::updateOrCreate(
                            [
                                'student_id' => $undergradProfile->id,
                                'course_id' => $course->id,
                                'academic_year_id' => $academicYear->id,
                                'term_id' => $currentTerm->id,
                            ],
                            [
                                'status' => 'completed',
                                'continuous_assessment_score' => $scores['ca'],
                                'exam_score' => $scores['exam'],
                                'total_score' => $scores['total'],
                                'letter_grade' => $scores['grade'],
                                'grade_point' => $scores['gp'],
                                'remarks' => $scores['remarks'],
                            ]
                        );
                    }
                }

                $semGpa = $semCredits > 0 ? round($semGradePoints / $semCredits, 2) : 0;

                // Student CGPA Record
                StudentCgpaRecord::updateOrCreate(
                    [
                        'student_id' => $undergradProfile->id,
                        'academic_year_id' => $academicYear->id,
                        'term_id' => $currentTerm->id,
                    ],
                    [
                        'level' => 300,
                        'semester' => 1,
                        'semester_credits_registered' => $semCredits,
                        'semester_credits_earned' => $semCredits,
                        'semester_grade_points' => $semGradePoints,
                        'semester_gpa' => $semGpa,
                        'cumulative_credits_earned' => 75,
                        'cumulative_grade_points' => 288.00,
                        'cumulative_cgpa' => 3.84,
                        'class_honours' => 'First Class Honours',
                        'academic_standing' => "Dean's Honour Roll",
                    ]
                );
            }
        }
    }
}
