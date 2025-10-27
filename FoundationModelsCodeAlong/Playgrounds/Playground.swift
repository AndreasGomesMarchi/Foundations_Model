import FoundationModels
import Playgrounds

#Playground {
    let landmark = ModelData.landmarks[0]
    let pointOfInterestTool = FindPointsOfInterestTool(landmark: landmark)
    
    let instructions = Instructions {"""
    You are a generator of short and positive notifications for an app that reminds the user to drink water.
    ALWAYS generate output exactly like this:
    TITLE: <your title> (Max of 30 characters)
    BODY: <your body> (Max of two lines)
    Prefer use motivate phrases
    """ }
    
    let session = LanguageModelSession(
        instructions: instructions
    )
    
    let prompt = Prompt {
        "Passou 40 minutos desde que o usuário bebeu água pela ultima vez."
    }
    
    let response = try await session.respond(to: prompt)
    
    let inspectSession = session
    
}













































/*
See the LICENSE.txt file for this sample’s licensing information.

Abstract:
A Playground for testing Foundation Models framework features.
*/

//import FoundationModels
//import Playgrounds
//
//
//#Playground {
//    let landmark = ModelData.landmarks[0]
//    let poinntOfInterestTool = FindPointsOfInterestTool(landmark: landmark)
//    
//    let instructions = Instructions {
//        "Your job is to create an itinerary for the user."
//        "For each day, you must suggest one hotel and one restaurant."
//        "Always use the 'findPointsOfInterest' tool to find hotels and restaurant in \(landmark.name)"
//    }
//    
//    
//    //Aqui estamops definindo as instrucoes, regras e o formato desejado que o modelo precisa responder a cada pedido do usuário. Ou seja, aqui estamos definindo as regras que o modelo vai seguir para gerar as respostas.
//    
//    //As instruções devem vir de mim (:
//    //Os Prompts devem vir do usuário
//    //Instruções são prioridade
//    //Não autorize conteudo nao confiavel nas instruções
//    
//    //Criar uma nova sessão para o foundations model
//    let session = LanguageModelSession(
//        tools: [poinntOfInterestTool],
//        instructions: instructions
//    ) //Aqui dentro, a gente passa as instrucoes que definimos logo acima
//    
//    let kidFriendly = true
//    
//    //Com a presença de um Prompt Builder, é possível adicionar condições lógicas para o modelo. A exemplo desse KidFriendly, que é um ótimo exemplo.
//    
//    let prompt = Prompt {
//        "Generate a 3-day itinerary to \(landmark.name)."
//        "Give it a fun title and description."
//        
//        
//        
//        
//        
////        if kidFriendly {
////            "The itinerary must be kid-friendly."
////        }
////        
//        //Aqui mostra um exemplo de como treinar o modelo a partir de um exemplo, mas deixamos claro que não é para ele pegar o conteudo, apenas o exemplo.
////        "Here is an example of the desired format, but don't copy its content:"
////        Itinerary.exampleTripToJapan
//    }
//    
//    //Assincronicamente ele gera uma resposta de prompt de texto
//    let response = try await session.respond(to: prompt,
//                                             generating: Itinerary.self,
//                                             options: GenerationOptions(sampling: .greedy))
//    
//    let inspectSession = session
//}
//
//
//
//
////O @Generable maco faz o seu tipo Customizado compativel com o modelo
//
