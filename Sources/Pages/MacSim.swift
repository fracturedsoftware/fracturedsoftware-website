import Foundation
import Ignite
import RegexBuilder

struct MacSim: StaticPage {
    @Environment(\.decode) var decode
    
    var title = "fracturedSoftware"

    var body: some HTML {
        let page = decode.data(forResource: "macsim.md")!
        let str = String(decoding: page, as: UTF8.self)
        let result = parseContent(content: str)
        
        Section{
            Text("MacSim - AVR Simulator for OSX").font(.title3).fontWeight(.thin)
            Text{
                Link("DOWNLOAD 0.8 b1 FREE (1.6MB)", target: "/downloads/macsim 0.8 b1.zip")
            }
        }.class("d-flex justify-content-between align-items-center p-2")
   
        Text(markdown: result.3)
            .horizontalAlignment(.center)
        
        Section{
            Image("/images/macsim.jpg").resizable().frame(maxHeight: 400)
        }.horizontalAlignment(.center)
        .padding(.top, 15).padding(.bottom, 30)
        
        Text(markdown: result.0)
        
        Text("FEATURES")
        Grid(alignment: .topLeading){
            Section{
                Divider()
                Text(markdown: result.1)
            }.padding(.trailing, 50)
            Section{
                Divider()
                Text(markdown: result.2)
            }.padding(.leading, 50)
        }.columns(2).margin(.top,-40).margin(.bottom,-10)
//        Text("New!").fontWeight(.bold)
//        Grid(alignment: .top){
//            Section{
//                Text(markdown: result.3)
//            }.padding(.trailing, 50)
//            Section{
//                Text(markdown: result.4)
//            }.padding(.leading, 50)
//        }.columns(2).margin(.top,-40).margin(.bottom,-10)
        Divider()
        Section{
            Text("Licence").fontWeight(.bold)
            Text("&nbsp;- MacSim is currently free &nbsp;&nbsp;| &nbsp;&nbsp;")
            Text("Current Version").fontWeight(.bold)
            Text("&nbsp;- 0.8 &nbsp;&nbsp;| &nbsp;&nbsp;")
            Text("System Requirements").fontWeight(.bold)
            Text("&nbsp;- OSX 10.14+")
        }.class("d-flex justify-content-center")  /// 'bootstrap' - place side by side
        .margin(.bottom, -15)
        .font(.xSmall)
    }
}


/// Uses Regex to seperate out blurb, features1, features2 and new features
func parseContent(content: String) ->(String, String, String, String, String){
    
    let result = Capture{
        OneOrMore(
            CharacterClass(.any)
        )
    }
    
    let match = Regex{
        "blurb:"
        result
        "features1:"
        result
        "features2:"
        result
        "update:"
        result
        "new2:"
        result
    }
    
    if let match = content.firstMatch(of: match) {
        let (_, blurb, features1, features2, new1, new2) = match.output
        return (String(blurb), String(features1), String(features2), String(new1), String(new2))
    }
    
    return ("","","","","")
}
