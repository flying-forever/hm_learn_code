

@Entry
@Component
struct Nav_har_demo {
  @State message: string = 'Nav_har_demo';
  ns: NavPathStack = new NavPathStack()

  aboutToAppear(): void {

  }

  build() {
    Navigation(this.ns){
      Column(){
        Text(this.message)
        Text('跳到har').onClick(()=>{
          this.ns.pushPath({name: 'nav_har_1'})
        })

        Text('跳到hsp').onClick(()=>{
          this.ns.pushPath({name: 'nav_hsp_1'})
        })
      }
    }
  }
}