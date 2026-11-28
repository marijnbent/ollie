import SwiftUI

extension Binding {
    @MainActor
    func dictationElement<Element: Identifiable>(id: Element.ID) -> Binding<Element>? where Value == [Element] {
        guard let element = wrappedValue.first(where: { $0.id == id }) else { return nil }
        return Binding<Element>(
            get: { wrappedValue.first(where: { $0.id == id }) ?? element },
            set: { updated in
                var elements = wrappedValue
                guard let index = elements.firstIndex(where: { $0.id == id }) else { return }
                elements[index] = updated
                wrappedValue = elements
            }
        )
    }
}
