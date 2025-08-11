/*
* todo 简介：LazyForEach的更新机制
* todo 1. 元素内容的更新可用@ObservedV2
* todo 2. 但数组操作还得监听机制，继续@ObservedV2套壳没有用
 */

import { People, PeopleSource, Dog } from './a_dataSource';
import { People as PeopleV2, PeopleSource as PeopleSourceV2, Dog as DogV2 } from './b_dataSource';

@Entry
@Component
struct A_lazyForEach {

  @State message: string = 'A_lazyForEach';

  // todo State装饰数据源没有用
  @State source: PeopleSource = new PeopleSource([
    new People('张三', 1, 'jerry', 2),
    new People('张三', 1, 'jerry', 2),
    new People('张三', 1, 'jerry', 2),
    new People('张三', 1, 'jerry', 2),
    new People('张三', 2, 'jerry', 2),
  ])

  @State source_v2: PeopleSourceV2 = new PeopleSourceV2([
    new People('小白', 1, '大黑', 2),
    new People('小白', 1, '大黑', 2),
    new People('小白', 1, '大黑', 2),
    new People('小白', 1, '大黑', 2),
    new People('小白', 2, '大黑', 2),
  ])

  aboutToAppear(): void {
    setInterval(()=>{
      console.log(`数据源1长度：${this.source.totalCount()}, 数据源2长度：${this.source_v2.totalCount()}`)
    }, 2000)
  }


  build() {
    Column(){
      Text(this.message).fontSize(32)
      Row(){
        Column(){
          Text('数组监听').fontSize(24)
          lazyList({
            source: this.source,
            onAdd: ()=>{
              this.source.pushData(new People('小明', 18, '大明', 10))
            },
            onDog: (dog)=>{
              dog.name += ' Bark'
            },
            onPeople: (it)=>{
              it.name += 'Halo'
            }
          })
        }.width('50%')

        Column(){
          Text('全改ObservedV2').fontSize(24)
          lazyList({
            source: this.source_v2,
            onAdd: ()=>{
              this.source_v2.pushData(new PeopleV2('小明', 18, '大明', 10))
            },
            onDog: (dog)=>{
              dog.name += ' 你好'
            }
          })
        }.width('50%')
      }
      .alignItems(VerticalAlign.Top)
    }
  }
}

@Component
struct lazyList {
  // todo [随笔] 联合类型确实很好用啊，要整好几个泛型其实挺麻烦的
  @Link source: PeopleSource | PeopleSourceV2
  onAdd: ()=>void = ()=>{}
  onDog: (dog: Dog | DogV2)=>void = (dog: Dog | DogV2)=>{}
  onPeople: (peo: People | PeopleV2) => void = (peo: People | PeopleV2)=>{}

  build(){
    Column(){
      Button('加数据').onClick(this.onAdd).backgroundColor(Color.Pink)
      List({space: 10}){
        LazyForEach(this.source, (it: People, i: number)=>{
          ListItem(){
            Column({space: 5}){
              Row({space: 5}){
                Text(`${it.name}`)
                Text(`${it.age}`)
                Text('修改People').onClick(()=>{ this.onPeople(it) })
              }
              Row({space: 5}){
                Text(it.dog.name)
                Text(`${it.dog.age}`)
                Text('修改Dog').onClick(()=>{ this.onDog(it.dog) })
              }
            }
            .border({width: 1, radius: 5})
            .padding(8)
          }
        })
      }
    }
  }
}
