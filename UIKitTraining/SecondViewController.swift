import UIKit

class SecondViewController: UIViewController {

    // MARK: - Properties
    var userEmail: String = ""
    
    private let viewModel = UserListViewModel()
    private var users: [User] = []
    
    // MARK: - UI Components
    private let tableView: UITableView = {
        let table = UITableView()
        table.translatesAutoresizingMaskIntoConstraints = false
        return table
    }()
    
    private let activityIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .large)
        indicator.hidesWhenStopped = true
        indicator.translatesAutoresizingMaskIntoConstraints = false
        return indicator
    }()
    
    private let infoLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.textColor = .secondaryLabel
        label.font = .preferredFont(forTextStyle: .headline)
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupTableView()
        setupBindings()
        
        viewModel.fetchUsers(matchingEmail: userEmail)
    }
    
    // MARK: - Setup
    private func setupUI() {
        title = "User Details"
        view.backgroundColor = .systemBackground
        
        // Add subviews
        view.addSubview(tableView)
        view.addSubview(activityIndicator)
        view.addSubview(infoLabel)
        
        // Setup Constraints
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            activityIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            
            infoLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            infoLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            infoLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
    
    private func setupTableView() {
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "UserCell")
    }
    
    private func setupBindings() {
        viewModel.onStateChange = { [weak self] state in
            guard let self = self else { return }
            
            switch state {
            case .idle:
                self.activityIndicator.stopAnimating()
                self.tableView.isHidden = true
                self.infoLabel.isHidden = true
                
            case .loading:
                self.activityIndicator.startAnimating()
                self.tableView.isHidden = true
                self.infoLabel.isHidden = true
                
            case .success(let fetchedUsers):
                self.activityIndicator.stopAnimating()
                self.users = fetchedUsers
                self.tableView.isHidden = false
                self.infoLabel.isHidden = true
                self.tableView.reloadData()
                
            case .failure(let errorMessage):
                self.activityIndicator.stopAnimating()
                self.tableView.isHidden = true
                self.infoLabel.isHidden = false
                if errorMessage == "No User Found" {
                    self.infoLabel.text = errorMessage
                }
                else {
                    self.infoLabel.text = "Error: \(errorMessage)"
                }
            }
        }
    }
}

// MARK: - UITableViewDataSource, UITableViewDelegate
extension SecondViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return users.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // Since we are using standard UITableViewCell, we construct it with .subtitle style for better readability.
        let cell = UITableViewCell(style: .subtitle, reuseIdentifier: "UserCell")
        let user = users[indexPath.row]
        
        cell.textLabel?.text = user.name
        cell.textLabel?.font = .preferredFont(forTextStyle: .headline)
        
        cell.detailTextLabel?.text = "\(user.email) • \(user.phone)"
        cell.detailTextLabel?.textColor = .secondaryLabel
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let user = users[indexPath.row]
        
        let alert = UIAlertController(title: user.name, message: "Username: @\(user.username)\nWebsite: \(user.website)\nEmail: \(user.email)", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
