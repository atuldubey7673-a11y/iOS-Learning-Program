//
//  ViewModelNew.swift
//  AppDataTry
//
//
import Foundation
@Observable
class ViewModelNew{
    var courses : [Course]
    var students : [Student]
    init(){
        //Course ID
        let course1ID = UUID()
        let course2ID = UUID()
        
        //Student ID
        let student1ID = UUID()
        let student2ID = UUID()
        courses = [
            Course(id: course1ID, name: "Course1", studentIDs: [student1ID]),
            Course(id: course2ID, name: "Course2", studentIDs: [student2ID])
        ]
        
        students = [
            Student(id: student1ID, name: "Ipsa", courseIDs: [course1ID, course2ID]),
            Student(id: student2ID, name: "Riti", courseIDs: [course2ID])
        ]
    }
    //Get all courses for a given student
    func getCourses(for student : Student) -> [Course]{
        courses.filter{
            student.courseIDs.contains($0.id)
        }
    }
    //Get all students for a given course
    func getStudents(for course : Course) -> [Student]{
        students.filter{
            course.studentIDs.contains($0.id)
        }
    }
}
