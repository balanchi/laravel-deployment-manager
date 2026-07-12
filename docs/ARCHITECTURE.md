# Architecture

## Deployment Structure

The deployment manager uses a release-based deployment strategy.
deployment/
│
├── releases/
│ ├── 20260711_202146/
│ ├── 20260711_200759/
│ └── ...
│
├── current -> releases/latest
│
├── shared/
│ ├── .env
│ ├── storage/
│ └── bootstrap/cache/
│
├── backups/
│
└── logs/


## Deployment Flow

The deployment process follows these steps:

1. Create database backup
2. Create a new release directory
3. Clone the latest repository version
4. Install Composer dependencies
5. Link shared resources
6. Run Laravel database migrations
7. Clear Laravel caches
8. Build production caches
9. Run application health check
10. Switch the active release

## Rollback

Rollback works by switching the `current` symbolic link to the previous release.

This allows fast recovery without rebuilding the application.

## Shared Resources

The following resources are shared between releases:

- `.env` configuration file
- `storage` directory
- `bootstrap/cache` directory

This prevents losing application data when switching between releases.

## Release Management

Each deployment creates a new timestamp-based release.

Example:
releases/
├── 20260711_191052
├── 20260711_200759
└── 20260711_202146


The active application always points to the `current` symbolic link.

## Backup Strategy

Before every deployment:

- Database backup is created automatically
- Backups are stored separately from releases
- Old backups are removed based on retention policy

## Design Goals

- Zero downtime deployment
- Safe production updates
- Fast rollback capability
- Separation of code and persistent data
- Simple server-side management