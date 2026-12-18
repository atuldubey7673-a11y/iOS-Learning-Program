//
//  StudentView.swift
//  AppDataTry
//
//  Created by Ishuu<3 on 18/12/26.
//

import SwiftUI
struct StudentView: View {
    @Environment(ViewModelNew.self) private var viewModel
    
    var body: some View {
        NavigationStack{
            List{
                ForEach(viewModel.students) {
                    student in
                    Section(student.name){
                        ForEach(viewModel.getCourses(for: student)) {
                            course in
                            Text(course.name)
                        }
                    }
                }
            }
        }
    }
}
#Preview {
    StudentView()
        .environment(ViewModelNew())
}
