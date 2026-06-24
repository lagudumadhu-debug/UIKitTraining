import Foundation

enum ViewState {
    case idle
    case loading
    case success([User])
    case failure(String)
}

class UserListViewModel {
    private let apiService = APIService()
    
    // Binding closure to notify the View of state changes
    var onStateChange: ((ViewState) -> Void)?
    
    private(set) var state: ViewState = .idle {
        didSet {
            // Automatically notify the view controller on the main thread when state changes
            DispatchQueue.main.async {
                self.onStateChange?(self.state)
            }
        }
    }
    
    func fetchUsers(matchingEmail email: String) {
        state = .loading
        apiService.fetchUsers { [weak self] result in
            switch result {
            case .success(let users):
                if email == "AllUsers" {
                    self?.state = .success(users)
                } else {
                    let filtered = users.filter { $0.email == email }
                    if filtered.isEmpty {
                        self?.state = .failure("No User Found")
                    } else {
                        self?.state = .success(filtered)
                    }
                }
            case .failure(let error):
                self?.state = .failure(error.localizedDescription)
            }
        }
    }
    
}
