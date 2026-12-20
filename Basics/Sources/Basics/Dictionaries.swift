/// Dictionaries
struct Dictionaries: Demo {
    /// Run the demo
    func demo() {
        var occupations = [
            "Malcolm": "Captain",
            "Kaylee": "Mechanic",
         ]

        // Add a new entry
        occupations["Jayne"] = "Public Relations"

        print(occupations)
    }
}
