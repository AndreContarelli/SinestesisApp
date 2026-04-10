
import UIKit
import MapKit

class ListViewController: UIViewController {
    
    let experiences: [ExperienceModel] = [
        ExperienceModel(objects: [], localização: CLLocationCoordinate2D(latitude: 20, longitude: 20), name: "Casa do João"),
        ExperienceModel(objects: [], localização: CLLocationCoordinate2D(latitude: 20, longitude: 20), name: "Casa do Gu"),
        ExperienceModel(objects: [], localização: CLLocationCoordinate2D(latitude: 20, longitude: 20), name: "Casa da Manu"),
        ExperienceModel(objects: [], localização: CLLocationCoordinate2D(latitude: 20, longitude: 20), name: "Casa do André"),
        ExperienceModel(objects: [], localização: CLLocationCoordinate2D(latitude: 20, longitude: 20), name: "Casa da Lina")
    ]
    
    private var scrollView: UIScrollView!
    private var stackViewVertical: UIStackView!
    
    override func viewDidLoad(){
        super.viewDidLoad()
        
        view.backgroundColor = .systemBackground
        title = "Localizações"
        
        view.backgroundColor = .gray
        setupScrollView()
        loadData()
    }
    
    private func setupScrollView() {
        scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        
        stackViewVertical = UIStackView()
        stackViewVertical.axis = .vertical
        stackViewVertical.spacing = 0
        stackViewVertical.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(stackViewVertical)
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            stackViewVertical.topAnchor.constraint(equalTo: scrollView.topAnchor, constant: 16),
            stackViewVertical.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: 16),
            stackViewVertical.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor, constant: -16),
            stackViewVertical.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor, constant: -16),
            
            stackViewVertical.widthAnchor.constraint(equalTo: scrollView.widthAnchor, constant: -32)
        ])
    }
    
    private func loadData() {

        stackViewVertical.arrangedSubviews.forEach { $0.removeFromSuperview() }
        
        for (index,loc) in experiences.enumerated() {
         
            let rowStack = createRow(for: loc)
    
            if index == 0 {
                rowStack.layer.cornerRadius = 10
                rowStack.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
            }
            else if index == experiences.count - 1{
                rowStack.layer.cornerRadius = 10
                rowStack.layer.maskedCorners = [.layerMinXMaxYCorner, .layerMaxXMaxYCorner]
                
            }
            stackViewVertical.addArrangedSubview(rowStack)
        }
    }
    
    private func createLine(){
        let line: UIView = {
            let view = UIView()
            view.backgroundColor = .gray
            view.translatesAutoresizingMaskIntoConstraints = false
            return view
        }()
    }
    
    private func createRow(for experience: ExperienceModel) -> UIView {
        let container = UIStackView()
        container.axis = .horizontal
        container.distribution = .equalSpacing
        container.alignment = .center
        container.isLayoutMarginsRelativeArrangement = true
        container.layoutMargins = UIEdgeInsets(top: 10, left: 15, bottom: 10, right: 15)
        container.backgroundColor = .white
        
        
        let nameLabel = UILabel()
        nameLabel.text = experience.name
        nameLabel.font = .systemFont(ofSize: 17, weight: .medium)
        

        let rightStack = UIStackView()
        rightStack.axis = .horizontal
        rightStack.spacing = 6
        rightStack.alignment = .center
        
        let verLabel = UILabel()
        verLabel.text = "Ver"
        verLabel.textColor = .systemBlue
        verLabel.font = .systemFont(ofSize: 15)
        
        let icon = UIImageView(image: UIImage(systemName: "chevron.right"))
        icon.tintColor = .systemBlue
        icon.preferredSymbolConfiguration = .init(pointSize: 14, weight: .semibold)
        
        rightStack.addArrangedSubview(verLabel)
        rightStack.addArrangedSubview(icon)
        
        container.addArrangedSubview(nameLabel)
        container.addArrangedSubview(rightStack)
        
        return container
    }
}

#Preview {
    ListViewController()
}
