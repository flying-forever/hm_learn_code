
@Component
struct Navd_hsp_demo {
  @State message: string = 'Navd_hsp_demo in Hsp';

  aboutToAppear(): void {
    console.log('hsp aboutToAppear')
  }

  build() {
    NavDestination(){
      Column(){
        Text(this.message)
        Text('??').onClick(()=>{

        })
      }
    }.onShown(()=>{
      console.log('hsp onShown')
    })
  }
}

@Builder function navd_in_hsp(){
  Navd_hsp_demo()
}