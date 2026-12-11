import UIKit

//---for-in loop----//

for value in 1...5{
    print("the values are \(value)")
}
for _ in 1...10{
    print("the values are ")
}


for _ in 1..<10{
    print("the values are ")
}

var name=["ram ", "shyam","naman"]
for name in ["ram ", "shyam","naman"]{
print(name)
}

struct  Product{
    
    var name:String
    var price:Int
}

//can create multiple instances of different products
//better way is to create an array of products

 var myproducts=[Product(name: "cookies", price: 200), // way to access properties of a structure in iteration
                 Product(name: "bread", price: 70),
                Product(name: "jam", price: 160)]


var  cartAmount:Int=0
for product in myproducts{
    cartAmount += product.price
 
}
print(cartAmount)
 

for letter in "galgotias"{
 print("the letter is \(letter)")
}


//--- .enumerated() method: to acces both index and values---//

for (index,number) in [100,200,300,400] .enumerated(){
    print("the number at position \(index+1) is \(number)")
}


var stock=["AC":100,"Fridge":500,"Inductions":200]
for (product,count) in stock{
    print("There are \(count) \(product) in stock")
}



//---while loop---//
 var noOflives=10
while noOflives>0{
   print("play")
    noOflives-=2
}
  var opponentLeft=true
while opponentLeft==true{
    
    if opponentLeft{
        print("opponent left")
        break
    }
}
  

var users=["iron man":"active","batman":"inactive","superman":"active"]
for(username,status) in users{
    
        if status=="active"{
           continue
            
    }
    print("the user \(username) is \(status)")
}


