import SwiftUI


struct ContentView: View {
    
    
    @State var selectedFuel : String = "92"
    @State var currencyType : String = "USD"
    @State private var searchText: String = ""
    let aseanCountries = ["SINGAPORE", "MALAYSIA", "THAILAND", "INDONESIA", "MYANMAR"]
    let middleEastCountries = ["SAUDI ARABIA", "IRAN", "IRAQ", "TURKEY", "EGYPT"]
    let northAmericaCountries = ["UNITED STATES", "CANADA", "MEXICO"]
    
    
    var body: some View {
        
        
        //MARK: - FUEL PRICES in ZStack and black background
        NavigationStack{
            ZStack{
                
                Color.black.ignoresSafeArea()
                
                VStack(alignment: .leading){
                    
                    Text("FUEL PRICES")
                        .foregroundColor(.white)
                        .font(.largeTitle)
                        .fontDesign(.monospaced)
                        .padding(.leading, 15)
                    HStack{
                        Text("APR 2026")
                            .foregroundColor(.orange)
                            .padding(.init(top:-15, leading: 20, bottom: 0, trailing: 0))
                            .fontDesign(.monospaced)
                        Spacer()
                        Text("PER LITRE")
                            .foregroundColor(.orange)
                            .padding(.init(top:-15, leading: 20, bottom: 0, trailing: 10))
                            .fontDesign(.monospaced)
                    }
                    
                    //MARK: - 92, 95 CHIPS
                    HStack{
                        Text("showing")
                            .foregroundColor(.white)
                            .fontDesign(.monospaced)
                            .padding(.init(top:10, leading: 20, bottom: 0, trailing: 0))
                            .font(.body)
                        
                        Picker("Fuel", selection: $selectedFuel){
                            Text("92").tag("92").foregroundColor(.white)
                            Text("95").tag("95").foregroundColor(.white)
                        }
                        .pickerStyle(.automatic)
                        .padding(.top, 10)
                        Text("fuel in")
                            .foregroundColor(.white)
                            .fontDesign(.monospaced)
                            .padding(.init(top:10, leading: 0, bottom: 0, trailing: 0))
                            .font(.body)
                        Picker("currency", selection: $currencyType){
                            Text("USD").tag("USD").foregroundColor(.white)
                            Text("SGD").tag("SGD").foregroundColor(.white)
                        }
                        .pickerStyle(.menu)
                        .padding(.top, 10)
                        
                        Spacer()
                        
                    }
                    .padding(.init(top:10, leading: 0, bottom: 0, trailing: 0))
                    Spacer()
                    //MARK: - Search bar
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    //MARK: - Oil Prices Listings - ASEAN
                 
                    List{
                        Section(header: Text("ASEAN")){   // for asean countries
                            ForEach(aseanCountries, id: \.self){country in
                                HStack{
                                    Image(systemName: "flag.fill")
                                        .foregroundColor(.white)
                                    VStack(alignment: .leading){
                                        Text(country)
                                            .foregroundColor(.white)
                                            .fontWeight(.semibold)
                                        Text("SGD")
                                            .foregroundStyle(.white)
                                            .fontWeight(.ultraLight)
                                            .fontDesign(.monospaced)
                                            .font(.footnote)
                                    }
                                    .padding(.leading, 10)
                                
                                Spacer()
                                    
                                    VStack{
                                        Text("$5.555").foregroundStyle(Color.white).padding(.bottom,2)
                                        HStack(spacing:0){
                                            Image(systemName: "triangle")
                                            Text("0.05%").font(.footnote)
                                        }
                                    }
                                
                                }.listRowBackground(Color.gray.opacity(0.2))

                            }
                        }
                        //MARK: - Oil Prices Listings - MID EAST

                        Section(header: Text("MIDDLE EAST")){   // for mid east countries
                            ForEach(middleEastCountries, id: \.self){country in
                                HStack{
                                    Image(systemName: "flag.fill")
                                        .foregroundColor(.white)
                                    VStack(alignment: .leading){
                                        Text(country)
                                            .foregroundColor(.white)
                                            .fontWeight(.semibold)
                                        Text("SGD")
                                            .foregroundStyle(.white)
                                            .fontWeight(.ultraLight)
                                            .fontDesign(.monospaced)
                                            .font(.footnote)
                                    }
                                    .padding(.leading, 10)
                                
                                Spacer()
                                    
                                    VStack{
                                        Text("$5.555").foregroundStyle(Color.white).padding(.bottom,2)
                                        HStack(spacing:0){
                                            Image(systemName: "triangle")
                                            Text("0.05%").font(.footnote)
                                        }
                                    }
                                
                                }.listRowBackground(Color.gray.opacity(0.2))
                            }
                        }
                        //MARK: - Oil Prices Listings - NORTH AMERICA

                        Section(header: Text("NORTH AMERICA")){   // for mid east countries
                            ForEach(northAmericaCountries, id: \.self){country in
                                HStack{
                                    Image(systemName: "flag.fill")
                                        .foregroundColor(.white)
                                    VStack(alignment: .leading){
                                        Text(country)
                                            .foregroundColor(.white)
                                            .fontWeight(.semibold)
                                        Text("SGD")
                                            .foregroundStyle(.white)
                                            .fontWeight(.ultraLight)
                                            .fontDesign(.monospaced)
                                            .font(.footnote)
                                    }
                                    .padding(.leading, 10)
                                
                                Spacer()
                                    
                                    VStack{
                                        Text("$5.555").foregroundStyle(Color.white).padding(.bottom,2)
                                        HStack(spacing:0){
                                            Image(systemName: "triangle")
                                            Text("0.05%").font(.footnote)
                                        }
                                    }
                                
                                }.listRowBackground(Color.gray.opacity(0.2))
                            }
                        }
                        
                    }
//                    .listStyle(.plain)
                    .cornerRadius(80)
                    .scrollContentBackground(.hidden)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .searchable(text: $searchText)
                    
                    
                    
                    
                    
                } // closing of ZStack
                
                
            }
            
        }
    }
}


#Preview {
    ContentView()
}
