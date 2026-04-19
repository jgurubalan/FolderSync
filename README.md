# FolderSync

FolderSync is a simple macOS automation tool that keeps a local folder in sync with a target location (such as iCloud Drive) using a shell script.

## What it does

- Syncs files using `rsync`
- Can be run manually or via macOS Automator
- Logs sync activity for debugging
- Provides real-time status through an Übersicht desktop widget

## Components

- `foldersync.sh` → Main sync script
- `FolderSync.app` → Automator application used to execute the script
- `sync-status.widget/` → Übersicht widget for live sync status
- Log files → Track success, errors, and output

## Execution method

The script is executed using **FolderSync.app (Automator application)**.

This is intentional because LaunchAgents or Daemons often do not have proper permissions to reliably access iCloud Drive folders due to macOS sandboxing and background execution restrictions.

Using Automator ensures the script runs in the correct user context with full file access permissions.

## How to use

1. Copy the `foldersync.sh` script into your desired source folder (the folder you want to sync).

2. Copy `FolderSync.app` into your **Applications** folder.

3. Add the `sync-status.widget` folder into your **Übersicht widgets directory**:README

4. Launch `FolderSync.app` whenever you want to trigger syncing.

5. Enable Übersicht to view live sync status on your desktop.

## Status Widget

The Übersicht widget displays:
- Idle
- Syncing
- Success
- Error

allowing real-time monitoring of sync activity directly on the desktop.

## Purpose

Designed for lightweight, reliable folder synchronization on macOS with iCloud-compatible execution and simple visual status tracking.
