<?php

namespace App\Services;

class GpaCalculationService
{
    /**
     * Convert numeric total score (0-100) to Letter Grade and Grade Point (4.0 scale).
     *
     * @return array{letter_grade: string, grade_point: float, remarks: string}
     */
    public static function calculateGradePoint(float $score): array
    {
        return match (true) {
            $score >= 80 => ['letter_grade' => 'A', 'grade_point' => 4.00, 'remarks' => 'Excellent'],
            $score >= 75 => ['letter_grade' => 'B+', 'grade_point' => 3.50, 'remarks' => 'Very Good'],
            $score >= 70 => ['letter_grade' => 'B', 'grade_point' => 3.00, 'remarks' => 'Good'],
            $score >= 65 => ['letter_grade' => 'C+', 'grade_point' => 2.50, 'remarks' => 'Fairly Good'],
            $score >= 60 => ['letter_grade' => 'C', 'grade_point' => 2.00, 'remarks' => 'Average'],
            $score >= 55 => ['letter_grade' => 'D+', 'grade_point' => 1.50, 'remarks' => 'Below Average'],
            $score >= 50 => ['letter_grade' => 'D', 'grade_point' => 1.00, 'remarks' => 'Marginal Pass'],
            $score >= 45 => ['letter_grade' => 'E', 'grade_point' => 0.50, 'remarks' => 'Unsatisfactory'],
            default => ['letter_grade' => 'F', 'grade_point' => 0.00, 'remarks' => 'Fail'],
        };
    }

    /**
     * Determine Class Honours based on Cumulative Grade Point Average (CGPA).
     */
    public static function determineClassHonours(float $cgpa): string
    {
        return match (true) {
            $cgpa >= 3.60 => 'First Class Honours',
            $cgpa >= 3.00 => 'Second Class Honours (Upper Division)',
            $cgpa >= 2.00 => 'Second Class Honours (Lower Division)',
            $cgpa >= 1.50 => 'Third Class Honours',
            $cgpa >= 1.00 => 'Pass',
            default => 'Fail / Unsatisfactory',
        };
    }

    /**
     * Determine academic standing (e.g. Good Standing vs Academic Probation).
     */
    public static function determineAcademicStanding(float $cgpa, float $semesterGpa): string
    {
        if ($cgpa >= 3.75) {
            return "Dean's Honour Roll";
        }

        if ($cgpa >= 2.00) {
            return 'Good Standing';
        }

        if ($cgpa >= 1.50) {
            return 'Academic Warning';
        }

        return 'Academic Probation';
    }
}
