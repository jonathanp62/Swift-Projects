/// Protocols
struct Protocols: Demo {
    /// Run the protocols demo
    func demo() {
        self.simpleClass()
        self.simpleStruct()
        self.simpleEnum()
    }

    /// The simple class
    private func simpleClass() {
        let mySimpleClass = SimpleClass()
        
        mySimpleClass.adjust()
        
        print(mySimpleClass.simpleDescription)
    }
    
    /// The simple structure
    private func simpleStruct() {
        var mySimpleStruct = SimpleStruct()
        
        mySimpleStruct.adjust()
        
        print(mySimpleStruct.simpleDescription)
    }
    
    /// The simple enumeration
    private func simpleEnum() {
        var order = SimpleEnumeration.pending
        
        print(order.simpleDescription)  // Processed
        order.adjust()
        print(order.simpleDescription)  // Shipped
        order.adjust()
        print(order.simpleDescription)  // Delivered
    }
}
