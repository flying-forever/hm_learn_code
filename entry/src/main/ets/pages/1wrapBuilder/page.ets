import builderMap from './a.ets'
let m = builderMap
type mt = WrappedBuilder<[string]>

@Entry
@Component
struct Page {
  @State message: string = 'Hello World';

  build() {
    Column(){
      // todo 直接m['A']拿到的是undifined
      (m.get('A') as mt).builder('stupid')
      f()
    }
  }
}

// todo wrapBuilder在Builder里使用，即ui声明的地方。
@Builder function f(){
  (m.get('A') as mt).builder('smart')
}
