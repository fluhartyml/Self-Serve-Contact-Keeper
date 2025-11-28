//
//  ContentView.swift
//  Contact Keeper
//
//  Created by Michael Fluharty on 11/28/25.
//

import SwiftUI
import Contacts
import PhotosUI

struct ContentView: View {
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var phone = ""
    @State private var email = ""
    @State private var company = ""
    @State private var selfieImage: UIImage?
    @State private var showingCamera = false
    @State private var showingShareSheet = false
    @State private var showingSavedAlert = false
    @State private var selectedPhotoItem: PhotosPickerItem?

    var isFormValid: Bool {
        !firstName.trimmingCharacters(in: .whitespaces).isEmpty ||
        !lastName.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Selfie Photo
                    selfieSection

                    // Contact Form
                    formSection

                    // Action Buttons
                    actionButtons
                }
                .padding()
            }
            .navigationTitle("Add Me")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Clear") {
                        clearForm()
                    }
                    .disabled(!isFormValid && selfieImage == nil)
                }
            }
            .fullScreenCover(isPresented: $showingCamera) {
                CameraView(image: $selfieImage)
            }
            .sheet(isPresented: $showingShareSheet) {
                if let contact = createContact() {
                    ShareSheet(contact: contact, image: selfieImage)
                }
            }
            .alert("Saved to Contacts", isPresented: $showingSavedAlert) {
                Button("OK") {
                    clearForm()
                }
            }
        }
    }

    // MARK: - Selfie Section
    private var selfieSection: some View {
        VStack(spacing: 12) {
            if let image = selfieImage {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 150, height: 150)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(Color.secondary.opacity(0.3), lineWidth: 2))
            } else {
                Circle()
                    .fill(Color.secondary.opacity(0.2))
                    .frame(width: 150, height: 150)
                    .overlay {
                        Image(systemName: "person.crop.circle")
                            .font(.system(size: 60))
                            .foregroundStyle(.secondary.opacity(0.5))
                    }
            }

            // Photo options
            HStack(spacing: 16) {
                Button {
                    showingCamera = true
                } label: {
                    Label("Camera", systemImage: "camera.fill")
                        .font(.subheadline)
                }

                PhotosPicker(selection: $selectedPhotoItem, matching: .images) {
                    Label("Library", systemImage: "photo.on.rectangle")
                        .font(.subheadline)
                }
                .onChange(of: selectedPhotoItem) { _, newItem in
                    Task {
                        if let data = try? await newItem?.loadTransferable(type: Data.self),
                           let uiImage = UIImage(data: data) {
                            selfieImage = uiImage
                        }
                    }
                }

                if selfieImage != nil {
                    Button(role: .destructive) {
                        selfieImage = nil
                        selectedPhotoItem = nil
                    } label: {
                        Label("Remove", systemImage: "xmark.circle.fill")
                            .font(.subheadline)
                    }
                }
            }
        }
    }

    // MARK: - Form Section
    private var formSection: some View {
        VStack(spacing: 16) {
            HStack(spacing: 12) {
                FormField(title: "First Name", text: $firstName, keyboardType: .default)
                FormField(title: "Last Name", text: $lastName, keyboardType: .default)
            }

            FormField(title: "Phone", text: $phone, keyboardType: .phonePad)
            FormField(title: "Email", text: $email, keyboardType: .emailAddress)
            FormField(title: "Company (optional)", text: $company, keyboardType: .default)
        }
    }

    // MARK: - Action Buttons
    private var actionButtons: some View {
        VStack(spacing: 12) {
            // Save to Contacts
            Button {
                saveToContacts()
            } label: {
                Label("Save to Contacts", systemImage: "person.crop.circle.badge.plus")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(isFormValid ? Color.blue : Color.gray.opacity(0.3))
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .disabled(!isFormValid)

            // Share
            Button {
                showingShareSheet = true
            } label: {
                Label("Share...", systemImage: "square.and.arrow.up")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(isFormValid ? Color.green : Color.gray.opacity(0.3))
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .disabled(!isFormValid)
        }
        .padding(.top, 8)
    }

    // MARK: - Actions
    private func clearForm() {
        firstName = ""
        lastName = ""
        phone = ""
        email = ""
        company = ""
        selfieImage = nil
        selectedPhotoItem = nil
    }

    private func createContact() -> CNMutableContact? {
        guard isFormValid else { return nil }

        let contact = CNMutableContact()
        contact.givenName = firstName.trimmingCharacters(in: .whitespaces)
        contact.familyName = lastName.trimmingCharacters(in: .whitespaces)

        if !phone.isEmpty {
            contact.phoneNumbers = [CNLabeledValue(label: CNLabelPhoneNumberMain, value: CNPhoneNumber(stringValue: phone))]
        }

        if !email.isEmpty {
            contact.emailAddresses = [CNLabeledValue(label: CNLabelHome, value: email as NSString)]
        }

        if !company.isEmpty {
            contact.organizationName = company.trimmingCharacters(in: .whitespaces)
        }

        if let image = selfieImage, let imageData = image.jpegData(compressionQuality: 0.8) {
            contact.imageData = imageData
        }

        return contact
    }

    private func saveToContacts() {
        guard let contact = createContact() else { return }

        let store = CNContactStore()
        let saveRequest = CNSaveRequest()
        saveRequest.add(contact, toContainerWithIdentifier: nil)

        do {
            try store.execute(saveRequest)
            showingSavedAlert = true
        } catch {
            print("Error saving contact: \(error)")
        }
    }
}

// MARK: - Form Field Component
struct FormField: View {
    let title: String
    @Binding var text: String
    var keyboardType: UIKeyboardType = .default

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
            TextField(title, text: $text)
                .keyboardType(keyboardType)
                .textContentType(contentType)
                .autocorrectionDisabled()
                .padding(12)
                .background(Color(.systemGray6))
                .clipShape(RoundedRectangle(cornerRadius: 8))
        }
    }

    private var contentType: UITextContentType? {
        switch title.lowercased() {
        case let t where t.contains("first"): return .givenName
        case let t where t.contains("last"): return .familyName
        case let t where t.contains("phone"): return .telephoneNumber
        case let t where t.contains("email"): return .emailAddress
        case let t where t.contains("company"): return .organizationName
        default: return nil
        }
    }
}

#Preview {
    ContentView()
}
