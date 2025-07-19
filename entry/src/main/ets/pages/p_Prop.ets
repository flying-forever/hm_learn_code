

@Entry
@Component
struct ParentPage {
  @State name: string = '1'

  build() {
    Column() {
      son({ name: this.name })
      Text('父组件:' + this.name)
      Button('父组件')
        .onClick(() => {
          this.name = '小黄'
        })
    }
  }
}

@Component
struct son {
  @Prop name: string = '小白'

  build() {
    Column() {
      Text(this.name)
      Button('子组件')
        .onClick(() => {
          this.name = '小黑'
        })
    }
  }
}