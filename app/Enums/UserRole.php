<?php

namespace App\Enums;

enum UserRole: string
{
    case SuperAdmin = 'super_admin';
    case Admin = 'admin';
    case Principal = 'principal';
    case Teacher = 'teacher';
    case Accountant = 'accountant';
    case Parent = 'parent';
    case Student = 'student';

    /**
     * Get the human-readable label for the role.
     */
    public function label(): string
    {
        return match ($this) {
            self::SuperAdmin => 'Super Administrator',
            self::Admin => 'School Administrator',
            self::Principal => 'Principal / Headmaster',
            self::Teacher => 'Teacher / Faculty',
            self::Accountant => 'Accountant / Bursar',
            self::Parent => 'Parent / Guardian',
            self::Student => 'Student',
        };
    }

    /**
     * Get badge color styling class for UI presentation.
     */
    public function badgeColor(): string
    {
        return match ($this) {
            self::SuperAdmin => 'purple',
            self::Admin => 'indigo',
            self::Principal => 'blue',
            self::Teacher => 'emerald',
            self::Accountant => 'amber',
            self::Parent => 'cyan',
            self::Student => 'rose',
        };
    }
}
