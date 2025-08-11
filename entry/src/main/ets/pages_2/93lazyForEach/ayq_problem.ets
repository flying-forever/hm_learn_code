/*
* todo 当时struct和系统组件重名了。
 */
import { BasicLazyForEach } from './ayq_problem_2';

@Entry
@Component
struct LazyForEach_2 {
  data: BasicLazyForEach<string> = new BasicLazyForEach('1', '2', '3', '4', '5', '6', '7', '8', '9', '10');

  build() {
    Column() {
      List() {
        LazyForEach(this.data, ()=>{

        })

      }.size({width: '100%', height: '100%'})
    }
    .height('100%')
    .width('100%')
  }
}