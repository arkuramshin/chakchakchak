import Foundation

/// The bundled fonts live in their own library target so the app target stays testable.
public enum FontBundle {
    public static var bundle: Bundle { .module }
}
