import { newDemo } from './newDemo'
import { oldDemo } from './oldDemo'


const isNew: boolean = true


@Entry
@Component
struct waterFlowDemo {
  build(){
    Column(){
      if (isNew){
        newDemo()
      } else {
        oldDemo()
      }
    }
  }
}
