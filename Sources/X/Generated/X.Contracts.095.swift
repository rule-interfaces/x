public import HTTP
public import HTTP_Router_Interface
public import Interface

extension X.API.Notes {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            var notesWritten: X.API.Notes.Search.NotesWritten { get }
            var postsEligibleForNotes: X.API.Notes.Search.PostsEligibleForNotes { get }
        }
    }
}

extension X.API.Notes.Search: HTTP.Interface {}
