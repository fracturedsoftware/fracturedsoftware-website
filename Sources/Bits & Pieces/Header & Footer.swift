import Foundation
import Ignite


struct WebsiteHeader: HTML {
    
    var body: some HTML {
        Section{
            Link("fractured/software", target: "/").font(.title2).fontWeight(.thin)
            Section{
                Link("MacSim", target: "/").padding(.trailing, 10)
                Link("Rondo", target: Rondo()).padding(.trailing, 10)
                Link("Resources", target: Resources()).padding(.trailing, 10)
                Link("Support", target: Support()).padding(.trailing, 10)
                Link("Blog", target: Blog())
            }
        }.class("d-flex justify-content-between align-items-center p-2")
            .margin(.top, 40)
        Divider()
    }
}


struct WebsiteFooter: HTML {
    
    var body: some HTML {
        Section{
            Text("© 2015 - <span id='currentYear'></span> Macsim.app &nbsp;&nbsp;| &nbsp;&nbsp;")
            /// JavaScript to dynamically update the date
            Script(code: "document.getElementById('currentYear').textContent = new Date().getFullYear();")
            Text {
                "Created in Swift with "
                Link("Ignite", target: URL(static: "https://github.com/twostraws/Ignite"))
            }
            Text {
                "&nbsp;&nbsp; | &nbsp;&nbsp; Source Code for this site is at "
                Link("GitHub ", target: URL(static: "https://github.com/fracturedsoftware/fracturedsoftware-website"))
            }
        }.class("d-flex justify-content-center")  /// 'bootstrap' - place side by side
        .margin(.small)
        .font(.xSmall)
    }
}
