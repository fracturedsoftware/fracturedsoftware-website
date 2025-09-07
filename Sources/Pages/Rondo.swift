import Foundation
import Ignite
import RegexBuilder

struct Rondo: StaticPage {
    @Environment(\.decode) var decode
    
    var title = "fracturedSoftware"

    var body: some HTML {
        let page = decode.data(forResource: "rondo.md")!
        let str = String(decoding: page, as: UTF8.self)
        let result = parseRondoContent(content: str)
        
        Section{
            Section{
                Text("Rondo - MIDI for your Mac").font(.title3).fontWeight(.thin)
                Text{
                    Link("DOWNLOAD 3.1 FREE (7.7MB)", target: "/downloads/rondo.dmg")
                }
            }.class("d-flex justify-content-between align-items-center p-2")
            
            Text(markdown: result.3)
                .horizontalAlignment(.center)
            
            Section{
                Image("/images/rondo.jpg").resizable()
            }.horizontalAlignment(.center)
            .padding(.top, 15).padding(.bottom, 30)
            
            Text(markdown: result.0)
            
            Text("FEATURES")
            Grid(alignment: .topLeading){
                Section{
                    Divider()
                    Text(markdown: result.1).class("feature-list")
                }.padding(.trailing, 50)
                Section{
                    Divider()
                    Text(markdown: result.2)
                }.padding(.leading, 50)
            }.columns(2).margin(.top,-40).margin(.bottom,-10)
            Divider()
            Section{
                Text("Licence").fontWeight(.bold)
                Text("&nbsp;- Rondo is no longer being developed or supported &nbsp;&nbsp;| &nbsp;&nbsp;")
                Text("Current Version").fontWeight(.bold)
                Text("&nbsp;- 3.1 &nbsp;&nbsp;| &nbsp;&nbsp;")
                Text("System Requirements").fontWeight(.bold)
                Text("&nbsp;- OSX 10.9 - 10.14")
            }.class("d-flex justify-content-center")  /// 'bootstrap' - place side by side
                .margin(.bottom, -15)
                .font(.xSmall)
        }
    }
}



/// Uses Regex to seperate out blurb, features1 and features2
func parseRondoContent(content: String) ->(String, String, String, String){
    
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
    }
    
    if let match = content.firstMatch(of: match) {
        let (_, blurb, features1, features2, update) = match.output
        return (String(blurb), String(features1), String(features2), String(update))
    }
    
    return ("","","","")
}
