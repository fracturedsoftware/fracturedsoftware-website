import Foundation
import Ignite


struct MainLayout: Layout {
    
    var body: some Document {
        Head{
            /// Add css for the page layout
            MetaLink(href: "/css/site.css", rel: .stylesheet)
        }
        Body {
            Section{
                WebsiteHeader()
                content
                WebsiteFooter()
            }.padding([.leading,.trailing], 100)
        }
    }
}
