public import HTTP
public import HTTP_Router_Interface
public import Interface

extension XContracts2.Notes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            var notesWritten: XContracts2.Notes.Search.NotesWritten { get }
            var postsEligibleForNotes: XContracts2.Notes.Search.PostsEligibleForNotes { get }
        }
    }
}

extension XContracts2.Notes.Search: HTTP.Interface {}
