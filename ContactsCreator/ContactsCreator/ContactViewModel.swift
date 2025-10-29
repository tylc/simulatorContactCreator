//
//  ContactViewModel.swift
//  ContactsCreator
//
//  Created by Enric Herce on 29/10/25.
//
import Foundation
import Combine
import Contacts

protocol ContactViewModelProtocol: ObservableObject {
    func createContacts(count: Int)
}

class ContactViewModel: ContactViewModelProtocol {
    func createContacts(count: Int) {
        let store = CNContactStore()
        
        store.requestAccess(for: .contacts) { granted, error in
            guard granted else { return }
            
            for i in 1...count {
                let contact = CNMutableContact()
                contact.givenName = "Contact \(i)"
                contact.familyName = "Sim"
                contact.phoneNumbers = [CNLabeledValue(
                    label: CNLabelPhoneNumberMobile,
                    value: CNPhoneNumber(stringValue: "600000\(String(format: "%03d", i))")
                )]
                
                let saveRequest = CNSaveRequest()
                saveRequest.add(contact, toContainerWithIdentifier: nil)
                
                do {
                    try store.execute(saveRequest)
                } catch {
                    print("Error al crear contacte \(i): \(error)")
                }
            }
        }
    }
}
