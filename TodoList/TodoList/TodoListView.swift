import SwiftUI

class ListItemViewModel: ObservableObject {
    @Published var text: String = ""
}

struct ListItemView: View {
    let title: String
    @StateObject var viewModel = ListItemViewModel()
  
    
    var body: some View {
        HStack {
            Text(title)
                .padding(.trailing, 64)
            TextField("Add Task", text: $viewModel.text)
            Button("Save") {}
        }
    }
}

struct ListView: View {
    @State private var text: String = ""
    private let tasks: [String] = ["Monring Walk", "Singing", "Dancing", "Shopping", "Doing Project", "Eating", "Learn a new Language"]
   
    
    var body: some View {
        VStack {
            TextField("Search", text: $text)
            List {
                ForEach(tasks, id: \.self) { task in
                    if task.contains(text) || text.isEmpty {
                        ListItemView(title: task)
                    }
                }
            }
        }
    }
}
