
@Builder function _builder(){
  Text('hello')
}

class CpBuilder {
  // @Builder builder() {
  //   return ()=>{_builder()}
  // }
}

function cpBuilder() {
  return new CpBuilder()
}

/*

 */
let x = new CpBuilder()

@Entry
@Component
struct Indexex{
  build(){
    Column(){
      // x.builder()
    }
  }
}