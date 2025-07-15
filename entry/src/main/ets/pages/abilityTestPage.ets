

@Entry
@Component
struct AbilityTestPage {
  @State message: string = 'Hello World';
  @StorageLink('ax') ax: string = ''
  build() {
    Column(){
      Text(this.ax)
        .onClick(()=>{
          this.ax += 'ball'
        })
    }
  }
}

console.log('--> abilityTestPage running')