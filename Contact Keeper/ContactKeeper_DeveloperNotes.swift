//
//  ContactKeeper_DeveloperNotes.swift
//  Self Serve Contact Keeper
//
//  Developer Notes — Persistent Memory for AI Assistants
//  Created: 2025 NOV 28 (Claude Code)
//

// ============================================================================
// MARK: - PROJECT IDENTITY
// ============================================================================
//
//  Name:           Self Serve Contact Keeper
//  Bundle ID:      com.NightGard.Contact-Keeper
//  Platform:       iOS, macOS, visionOS
//  Version:        1.0
//  Deployment:     26.1
//  Status:         REJECTED — needs redesign and overhaul
//  Location:       /Users/michaelfluharty/Developer/NightGard/Contact Keeper/

// ============================================================================
// MARK: - DESCRIPTION
// ============================================================================
//
//  Evernote Hello replacement — hand phone to someone, they enter their info
//  and take a selfie. Generates vCards for sharing. Built in ~3hrs on NOV 28.
//  Rejected by App Store — needs redesign before resubmission.

// ============================================================================
// MARK: - ARCHITECTURE
// ============================================================================
//
//  Contact_KeeperApp.swift         — App entry point
//  ContentView.swift (260 lines)   — Form: name, phone, email, company, selfie, save/share
//  CameraView.swift (51 lines)     — Front-facing camera via UIImagePickerController
//  ShareSheet.swift (61 lines)     — vCard (.vcf) creation + share
//  GlyphPreview.swift (112 lines)  — SF Symbol browser (not compiled)

// ============================================================================
// MARK: - KEY FEATURES
// ============================================================================
//
//  Contact Form: first/last name, phone, email, company
//  Photo: front camera selfie, PhotosPicker, removal, circular preview
//  Save: CNContactStore integration
//  Share: vCard + text + image via UIActivityViewController
//  Validation: requires first OR last name
//  Keyboard types: phonePad, emailAddress, default
//  Text content types for autofill

// ============================================================================
// MARK: - EASTER EGG
// ============================================================================
//
//  "Engineered with Claude by Anthropic" — present in developer notes

// ============================================================================
// MARK: - ABOUT THIS APP
// ============================================================================
//
//  Self Serve Contact Keeper v1.0
//  "Your contacts, their way in."
//
//  Engineered with Claude by Anthropic
//  Copyright (c) 2025 Michael Fluharty
//  Licensed under CC BY-SA 4.0
//  Website: https://fluharty.me
//  Contact: michael@fluharty.me

// ============================================================================
// MARK: - SHAKEDOWN CHECKLIST
// ============================================================================
//
//  [ ] App launches without crash
//  [ ] Camera permission prompt appears
//  [ ] Contacts permission prompt appears on save
//  [ ] Form fields accept input with correct keyboards
//  [ ] Camera opens in front-facing mode
//  [ ] Photo displays in circular preview
//  [ ] PhotosPicker selects image
//  [ ] Photo removal works
//  [ ] Save to Contacts creates valid contact
//  [ ] Share sheet opens with vCard
//  [ ] vCard contains all entered fields
//  [ ] Form validation prevents save without name
//  [ ] Clear button resets all fields
//  [ ] App runs on iPhone
//  [ ] App runs on iPad

// ============================================================================
// MARK: - KNOWN ISSUES
// ============================================================================
//
//  REJECTED by App Store — needs redesign and overhaul before resubmission.

// ============================================================================
// MARK: - DEVELOPER NOTES LOG
// ============================================================================
//
//  2026 MAR 20 — Developer notes documented. Status: REJECTED. (Claude Code)
//  2025 NOV 28 — Built and submitted in single ~3hr session. (Claude Code)
//
