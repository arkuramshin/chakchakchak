import SwiftUI

/// Two segments, one per app language. The choice is saved and the whole tree rebuilds from the root.
struct LanguagePicker: View {
    @AppStorage(AppLanguage.storageKey) private var language = AppLanguage.ru

    var body: some View {
        Picker(L("Язык", "Language"), selection: $language) {
            ForEach(AppLanguage.allCases) { language in
                Text(verbatim: language.title).tag(language)
            }
        }
        .pickerStyle(.segmented)
    }
}
