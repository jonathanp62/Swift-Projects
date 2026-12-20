/// Dictionaries
struct Dictionaries: Demo {
    /// Run the demo
    func demo() {
        var occupations = [
            "Malcolm": "Captain",
            "Kaylee": "Mechanic",
         ]

        // Add a new entry

        occupations = self.addOccupation(occupations: occupations, name: "Jayne", occupation: "Public Relations")

        print(occupations)
    }

    /// Add an occupation to the dictionary
    /// - Parameters:
    ///   - occupations: The dictionary of occupations
    ///   - name: The name of the person
    ///   - occupation: The occupation of the person
    /// - Returns: The updated dictionary of occupations
    internal func addOccupation(occupations: [String: String], name: String, occupation: String) -> [String: String] {
        var updatedOccupations = occupations
        
        updatedOccupations[name] = occupation

        return updatedOccupations
    }
}
