//
//  CourseView.swift
//  AppDataTry
//
//  Created by Ishuu<3 on 18/12/26.
//

import SwiftUI

struct CourseView: View {
    @Environment(ViewModelNew.self) private var viewModel
    var body: some View {
        NavigationStack{
            List{
                ForEach(viewModel.courses){
                    course in
                    Section(course.name){
                        ForEach(viewModel.getStudents(for: course)) {
                            student in
                            Text(student.name)
                        }
                    }
                }
            }
            .navigationTitle("Course & Student")
        }
    }
}

#Preview {
    CourseView()
        .environment(ViewModelNew())
}
