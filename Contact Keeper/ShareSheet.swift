//
//  ShareSheet.swift
//  Contact Keeper
//
//  Created by Michael Fluharty on 11/28/25.
//

import SwiftUI
import Contacts
import ContactsUI

struct ShareSheet: UIViewControllerRepresentable {
    let contact: CNMutableContact
    let image: UIImage?
    @Environment(\.dismiss) private var dismiss

    func makeUIViewController(context: Context) -> UIActivityViewController {
        var items: [Any] = []

        // Create vCard data
        if let vCardData = try? CNContactVCardSerialization.data(with: [contact]) {
            // Create temp file for vCard
            let tempURL = FileManager.default.temporaryDirectory.appendingPathComponent("\(contact.givenName)_\(contact.familyName).vcf")
            try? vCardData.write(to: tempURL)
            items.append(tempURL)
        }

        // Also add text representation for Notes/Messages
        var textParts: [String] = []
        let fullName = "\(contact.givenName) \(contact.familyName)".trimmingCharacters(in: .whitespaces)
        if !fullName.isEmpty {
            textParts.append(fullName)
        }
        if !contact.organizationName.isEmpty {
            textParts.append(contact.organizationName)
        }
        if let phone = contact.phoneNumbers.first?.value.stringValue {
            textParts.append(phone)
        }
        if let email = contact.emailAddresses.first?.value as String? {
            textParts.append(email)
        }
        if !textParts.isEmpty {
            items.append(textParts.joined(separator: "\n"))
        }

        // Add image if present
        if let image = image {
            items.append(image)
        }

        let controller = UIActivityViewController(activityItems: items, applicationActivities: nil)
        controller.completionWithItemsHandler = { _, _, _, _ in
            dismiss()
        }
        return controller
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}
