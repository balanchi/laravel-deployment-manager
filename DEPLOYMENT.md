# Laravel Deployment Manager - Deployment Guide

راهنمای کامل استقرار پروژه Laravel با استفاده از Laravel Deployment Manager.

---

# 1. Server Requirements | نیازمندی‌های سرور

## English

The server should have:

- Linux OS
- PHP 8+
- Composer
- Git
- MySQL / MariaDB
- Bash Shell

## فارسی

سرور باید دارای موارد زیر باشد:

- سیستم عامل Linux
- PHP نسخه ۸ یا بالاتر
- Composer
- Git
- MySQL یا MariaDB
- Bash Shell

---

# 2. Server Directory Structure | ساختار دایرکتوری سرور

Example:

```text
/home/user/

├── laravel-project/
│
├── deployment/
│
│   ├── current/
│   │
│   ├── releases/
│   │
│   ├── shared/
│   │
│   ├── backups/
│   │
│   ├── locks/
│   │
│   └── logs/
│
└── public_html/