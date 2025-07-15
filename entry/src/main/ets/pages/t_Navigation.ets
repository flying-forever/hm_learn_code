@Entry
@Component
struct T_Navigation {
  @State message: string = 'Hello World';
  ns: NavPathStack = new NavPathStack()

  @Builder pageMap(name: string) {
    if(name == 'PageOne') {
      PageOne()
    }
  }

  build() {
    Navigation(this.ns) {
      Text(this.message)
    }
    .title('Hello, Navigation')
    .titleMode(NavigationTitleMode.Mini)
    .toolbarConfiguration([
      {value: 'one', icon: $r('app.media.heart_fill')},
      {value: 'two', icon: $r('app.media.book'), action: ()=>{
        console.log('--> click nav 2')
        this.ns.pushPath({name: 'PageOne'})
      }}
    ])
    // :跳转到一个空页面，且log不会执行。
    // .navDestination((name: string) => {
    //   console.log('navDestination')
    //   return PageOne()
    // })
    .navDestination(this.pageMap)
  }
}

@Component
struct PageOne {
  build(){
    NavDestination(){
      Text('PageOne')
    }
  }
}