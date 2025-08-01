

@Extend(Text) function fextend(x:number){
  .width(100)
}

let xxxxx: undefined = undefined
console.log(`${xxxxx}`)

// console.log('', 0 == '0')
// console.log('', '0' == false)
// console.log('', 1 == '1.0')
// console.log('', [] == false)
// console.log('', [0] == false)
// console.log('', true == '2')

// console.log('', {} == 0)
// console.log('', [1,2] == '1,2')

// console.log('', null == 0)
// console.log('', undefined == '')
console.log('', undefined == null)  // true

// console.log('', null === 0)
// console.log('', undefined === '')
console.log('', undefined === null)  // false

@Entry
@Component
struct Temp {
  aboutToAppear(): void {
    // let x: string = 1 as string
    for (let i = 1; i< 123456789; i++) {
      i = i
    }

    let y1: string = 1 as Object as string
    console.log("1 == '1':", y1 == '1', '\n')

    let y2 = '0' as Object as boolean
    let y3 = '' as Object as boolean
    console.log('', y2==false, y3==false, y2==y3) // true, true, false

    let y4 = [] as Object as boolean
    let y5 = [0] as Object as boolean
    let y6 = 0 as Object as boolean
    console.log('', y4==y5, y5==y6, y4==y5) // false true false
  }

  build() {
    Column(){
      Text('hello')
    }
  }
}