import Foundation

/// The pastry photos live in their own library target so the app target stays testable.
public enum PhotoBundle {
    public static var bundle: Bundle { .module }
}
