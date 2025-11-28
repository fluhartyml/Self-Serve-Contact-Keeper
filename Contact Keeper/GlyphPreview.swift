//
//  GlyphPreview.swift
//  Contact Keeper
//
//  Created by Michael Fluharty on 11/28/25.
//

import SwiftUI

struct GlyphPreview: View {
    let glyphs: [(name: String, symbol: String)] = [
        // People / Contacts
        ("person.crop.circle", "person.crop.circle"),
        ("person.crop.circle.fill", "person.crop.circle.fill"),
        ("person.crop.square", "person.crop.square"),
        ("person.crop.square.fill", "person.crop.square.fill"),
        ("person.circle", "person.circle"),
        ("person.circle.fill", "person.circle.fill"),
        ("person.fill", "person.fill"),
        ("person.badge.plus", "person.badge.plus"),
        ("person.crop.circle.badge.plus", "person.crop.circle.badge.plus"),
        ("person.text.rectangle", "person.text.rectangle"),
        ("person.text.rectangle.fill", "person.text.rectangle.fill"),

        // Camera / Selfie
        ("camera", "camera"),
        ("camera.fill", "camera.fill"),
        ("camera.circle", "camera.circle"),
        ("camera.circle.fill", "camera.circle.fill"),
        ("camera.viewfinder", "camera.viewfinder"),
        ("camera.on.rectangle", "camera.on.rectangle"),
        ("camera.on.rectangle.fill", "camera.on.rectangle.fill"),

        // Contact Card / vCard
        ("rectangle.stack.person.crop", "rectangle.stack.person.crop"),
        ("rectangle.stack.person.crop.fill", "rectangle.stack.person.crop.fill"),
        ("person.crop.rectangle.stack", "person.crop.rectangle.stack"),
        ("person.crop.rectangle.stack.fill", "person.crop.rectangle.stack.fill"),
        ("person.crop.rectangle", "person.crop.rectangle"),
        ("person.crop.rectangle.fill", "person.crop.rectangle.fill"),

        // Address Book
        ("book.closed", "book.closed"),
        ("book.closed.fill", "book.closed.fill"),
        ("text.book.closed", "text.book.closed"),
        ("text.book.closed.fill", "text.book.closed.fill"),
        ("book.pages", "book.pages"),
        ("book.pages.fill", "book.pages.fill"),

        // ID / Badge
        ("creditcard", "creditcard"),
        ("creditcard.fill", "creditcard.fill"),
        ("wallet.pass", "wallet.pass"),
        ("wallet.pass.fill", "wallet.pass.fill"),

        // Combined concepts
        ("person.crop.circle.badge.checkmark", "person.crop.circle.badge.checkmark"),
        ("shared.with.you", "shared.with.you"),
        ("square.and.arrow.up", "square.and.arrow.up"),
        ("square.and.arrow.up.circle", "square.and.arrow.up.circle"),
        ("square.and.arrow.up.circle.fill", "square.and.arrow.up.circle.fill"),

        // Hand / Give phone
        ("hand.raised", "hand.raised"),
        ("hand.raised.fill", "hand.raised.fill"),
        ("hand.wave", "hand.wave"),
        ("hand.wave.fill", "hand.wave.fill"),
        ("hands.clap", "hands.clap"),
        ("hands.clap.fill", "hands.clap.fill"),

        // Plus / Add
        ("plus.circle", "plus.circle"),
        ("plus.circle.fill", "plus.circle.fill"),
        ("plus.rectangle", "plus.rectangle"),
        ("plus.rectangle.fill", "plus.rectangle.fill"),
        ("plus.rectangle.portrait", "plus.rectangle.portrait"),
        ("plus.rectangle.portrait.fill", "plus.rectangle.portrait.fill"),
    ]

    let columns = [
        GridItem(.adaptive(minimum: 80))
    ]

    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 20) {
                ForEach(glyphs, id: \.name) { glyph in
                    VStack(spacing: 8) {
                        Image(systemName: glyph.symbol)
                            .font(.system(size: 32))
                            .foregroundStyle(.primary)
                        Text(glyph.name)
                            .font(.system(size: 8))
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                            .lineLimit(2)
                    }
                    .frame(width: 80, height: 80)
                }
            }
            .padding()
        }
        .navigationTitle("Glyph Ideas")
    }
}

#Preview {
    NavigationStack {
        GlyphPreview()
    }
}
