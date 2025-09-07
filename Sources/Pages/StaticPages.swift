import Foundation
import Ignite

struct Resources: StaticPage {
    @Environment(\.decode) var decode
    
    var title = "Resources"
    
    var body: some HTML {
        let page = decode.data(forResource:"resources.md")!
        let str = String(decoding: page, as: UTF8.self)
        
        Section{
            Text(title)
                .font(.title3).fontWeight(.thin).margin(.bottom,30)
            Text("Free Rondo Licence").font(.title4)
            Text(markdown: str)
        }.margin(.bottom, .xLarge)
    }
}


struct Support: StaticPage {
    @Environment(\.decode) var decode
    
    var title = "MacSim Support"
    
    var body: some HTML {
        let page = decode.data(forResource:"support.md")!
        let str = String(decoding: page, as: UTF8.self)
        
        Section{
            Text(title)
                .font(.title3).fontWeight(.thin).margin(.bottom,30)
            Text(markdown: str)
        }.margin(.bottom, .xLarge)
    }
}
