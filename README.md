# Laravel Deployment Manager 🚀
![GitHub release](https://img.shields.io/github/v/release/balanchi/laravel-deployment-manager)
![GitHub license](https://img.shields.io/github/license/balanchi/laravel-deployment-manager)
![GitHub stars](https://img.shields.io/github/stars/balanchi/laravel-deployment-manager)
![Platform](https://img.shields.io/badge/platform-Linux-blue)
![Laravel](https://img.shields.io/badge/Laravel-11-red)
![PHP](https://img.shields.io/badge/PHP-8%2B-purple)


A lightweight Bash-based deployment automation tool for Laravel applications.

مدیر استقرار خودکار پروژه‌های Laravel مبتنی بر Bash


## Overview | معرفی

Laravel Deployment Manager is a release-based deployment automation system designed to simplify Laravel application deployments on Linux servers.

This tool provides a safe and structured deployment workflow with release management, automatic backups, rollback support, shared resources management, and Laravel optimization.

این ابزار برای مدیریت استقرار پروژه‌های Laravel روی سرورهای Linux طراحی شده و یک فرآیند امن و استاندارد برای Deploy، مدیریت نسخه‌ها، Backup، Rollback و بهینه‌سازی Laravel فراهم می‌کند.


## Features | امکانات

- ✅ Release-based deployment
- ✅ Zero downtime deployment strategy
- ✅ Automatic database backup before deployment
- ✅ Shared storage management
- ✅ Shared `.env` configuration
- ✅ Laravel cache management
- ✅ Database migration support
- ✅ Database seeder support
- ✅ Rollback to previous release
- ✅ Deployment lock mechanism
- ✅ Health check after deployment
- ✅ Old release cleanup
- ✅ Deployment status monitoring


## Architecture | معماری

The project uses a release-based deployment architecture.

ساختار پروژه بر اساس معماری Release-based Deployment طراحی شده است.

```
deployment/

├── releases/
│   ├── 20260711_191052/
│   ├── 20260711_200759/
│   └── 20260711_202146/
│
├── current -> releases/latest
│
├── shared/
│   ├── .env
│   ├── storage/
│   └── bootstrap/cache/
│
├── backups/
│
├── logs/
│
└── locks/
```

More details:

[Architecture Documentation](docs/ARCHITECTURE.md)


## Deployment Workflow | فرآیند استقرار

Each deployment follows these steps:

هر Deploy شامل مراحل زیر است:

1. Validate environment
2. Check Git working tree
3. Create database backup
4. Create new release directory
5. Clone latest repository version
6. Install Composer dependencies
7. Link shared resources
8. Run database migrations
9. Clear Laravel caches
10. Build production caches
11. Run health check
12. Activate new release


## Installation | نصب

Clone the repository:

```bash
git clone https://github.com/balanchi/laravel-deployment-manager.git
```

Make the deployment script executable:

```bash
chmod +x deploy.sh
```

Configure your deployment settings:

```bash
scripts/config.sh
```


## Configuration | تنظیمات

Main configuration file:

```
scripts/config.sh
```

Available options:

```bash
REPOSITORY_URL
DEPLOY_BRANCH
DEPLOY_ROOT
PHP_BIN
COMPOSER_BIN
KEEP_RELEASES
```

Example:

```bash
REPOSITORY_URL="https://github.com/example/project.git"
DEPLOY_BRANCH="main"
KEEP_RELEASES=5
```


## Usage | نحوه استفاده


### Deploy

```bash
./deploy.sh
```


### Deployment Status

نمایش وضعیت نسخه فعال:

```bash
./deploy.sh --status
```


### Rollback

بازگشت به نسخه قبلی:

```bash
./deploy.sh --rollback
```


### Remove Deployment Lock

حذف قفل استقرار:

```bash
./deploy.sh --unlock
```


### Run Database Seeder

اجرای Seeder بعد از Migration:

```bash
./deploy.sh --seed
```


### Help

نمایش راهنما:

```bash
./deploy.sh --help
```


## Requirements | پیش‌نیازها

- Linux Server
- Bash
- Git
- PHP 8.2+
- Composer
- MySQL / MariaDB
- Laravel 10/11


## Production Testing | تست عملیاتی

This deployment manager has been tested on a real Laravel production environment.

این ابزار در یک محیط واقعی Production برای پروژه Laravel تست شده است.

Tested scenarios:

- ✅ Successful deployment
- ✅ Database backup creation
- ✅ Release switching
- ✅ Rollback operation
- ✅ Shared storage persistence
- ✅ Laravel cache rebuild
- ✅ Health check validation


## Project Structure

```
laravel-deployment-manager/

├── deploy.sh
│
├── scripts/
│   ├── artisan.sh
│   ├── backup.sh
│   ├── composer.sh
│   ├── config.sh
│   ├── helpers.sh
│   ├── lock.sh
│   ├── notify.sh
│   ├── releases.sh
│   ├── rollback.sh
│   └── status.sh
│
├── docs/
│   └── ARCHITECTURE.md
│
├── LICENSE
│
└── README.md
```


## Roadmap | مسیر توسعه آینده

- [ ] Slack / Telegram deployment notifications
- [ ] Automatic health URL checking
- [ ] Multi-server deployment support
- [ ] Docker support
- [ ] Web dashboard for deployment monitoring


## License

MIT License


## Author | توسعه‌دهنده

**Vahid Balanchi**

GitHub:
# Laravel Deployment Manager

A lightweight release-based deployment manager for Laravel applications using Bash scripts.

مدیر استقرار سبک و قابل توسعه برای پروژه‌های Laravel بر پایه Bash Script و استراتژی Release-Based Deployment.

---

## Features | امکانات

- 🚀 Zero-downtime deployment strategy
- 📦 Release-based version management
- 🔄 Fast rollback mechanism
- 🔐 Deployment lock protection
- 💾 Automatic database backup before deployment
- 🔗 Shared storage management
- ⚙️ Shared environment configuration
- 🧹 Laravel cache optimization
- 🩺 Deployment health check
- 📝 Deployment logging

---

## Architecture | معماری

The deployment manager uses a release-based deployment strategy.

این ابزار از معماری استقرار مبتنی بر نسخه‌های Release استفاده می‌کند.

Each deployment creates a new release directory and switches the active application using a symbolic link.

در هر استقرار، یک نسخه جدید از برنامه ایجاد شده و با استفاده از Symbolic Link نسخه فعال تغییر می‌کند.

### Deployment Structure

https://github.com/balanchi