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
            Text("").font(.title4)  /// Seem to require this or the first heading of the markdown doesn't work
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
