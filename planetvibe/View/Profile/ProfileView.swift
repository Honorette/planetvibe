import SwiftUI

struct ProfileView : View {
    
    @EnvironmentObject var progress: QuizProgressStore
    
    var body: some View {
        
        
        //        Button(action: {
        //
        //        },label:{
        NavigationStack{
            
            
            ZStack{
                
                Color(.primaryBlue)
                    .ignoresSafeArea()
                
                
                VStack (spacing:14) {
                    Image (.jeanclaudevandamn)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 99, height: 99)
                        .clipShape(Circle())
                        .foregroundColor(.white)
                    
                    Text("JEAN CLAUDE")
                        .font(.title2)
                        .bold()
                        .foregroundColor(.white)
                        .padding(.bottom, 50)
                    
                    
                    //                        NavigationLink("Modifier le profil") {
                    //
                    //
                    //                        }
                    
                    
                    
                    VStack(alignment:.leading){
                        
                        Text("Mes statistiques : ")
                            .font(.title)
                        
                        // MARK: premiere card
                        
                        HStack(spacing: 20){
                            VStack{
                                
                                
                                ZStack(alignment:.topLeading){
                                    
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(.secondaryBlue, lineWidth: 4)
                                        .frame(width: 95,height: 140)
                                    
                                    VStack(alignment:.leading){
                                        Text("5 ")
                                            .font(.system(size:70))
                                            .padding(.leading)
                                            .fontWeight(.bold)
                                            .foregroundStyle(.secondaryBlue)
                                        Text("Quiz")
                                            .padding(.leading)
                                            .fontWeight(.semibold)
                                        Text("fais")
                                            .padding(.leading)
                                            .fontWeight(.semibold)
                                        
                                    }
                                }
                            }
                            
                            ZStack(alignment:.topLeading){
                                // MARK: deuxieme card
                                
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(.gray, lineWidth: 4)
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 140)
                                
                                VStack(alignment:.leading) {
                                    
                                    HStack {
                                        
                                        Text("96")
                                            .font(.system(size:70))
                                            .foregroundStyle(.white)
                                            .padding(.leading)
                                        
                                        Text("%")
                                            .font(.system(size:20))
                                            .fontWeight(.heavy)
                                            .padding(.top, 33)
                                        
                                    }
                                    
                                    
                                    Text("de bonnes")
                                        .foregroundStyle(.white)
                                        .padding(.leading)
                                    
                                    VStack{
                                        Text("rÃ©ponses")
                                            .foregroundStyle(.white)
                                            .padding(.leading)
                                    }
                                    
                                }
                            }
                            
                            ZStack(alignment:.topLeading){
                                // MARK: Troisieme card
                                
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(.gray, lineWidth: 4)
                                    .frame(width: 95, height: 140)
                                    .padding(.trailing)
                                
                                
                                
                                VStack(alignment:.leading){
                                    Text("3")
                                        .font(.system(size:70))
                                        .padding(.leading)
                                    Text("Quiz par" )
                                        .padding(.leading)
                                    Text("semaine")
                                        .padding(.leading)
                                    
                                    
                                }
                            }
                        }
                        
                        Text ("Mes quiz faits :")
                            .padding(.top, 20)
                            .font(.title)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 20) {
                                
                                ForEach(quizzes.filter { progress.isCompleted($0) } ){ quiz in
                                    QuizCardView(quiz: quiz)
                                        .overlay(alignment: .topTrailing) {
                                            if progress.isCompleted(quiz) {
                                                Image(systemName: "checkmark.circle.fill")
                                                    .foregroundStyle(.green)
                                                    .padding(6)
                                            }
                                            
                                        }
                                }
                            }
                        } .padding(.bottom, 20)
                        
                        
                    }
                }
                
                .padding(.leading)
            }
        }
    }
}







//}

#Preview {
    ProfileView()
        .environmentObject(QuizProgressStore(quizzes: quizzes))
}
