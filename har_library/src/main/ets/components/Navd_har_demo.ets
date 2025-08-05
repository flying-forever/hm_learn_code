
@Component
struct Navd_har_demo {
  @State message: string = 'Nav_har_demo in Har';

  aboutToAppear(): void {

  }

  build() {
    NavDestination(){
      Column(){
        Text(this.message)
        Text('??').onClick(()=>{

        })
      }
    }
  }
}

@Builder
function navd_in_har(){
  Navd_har_demo()
}