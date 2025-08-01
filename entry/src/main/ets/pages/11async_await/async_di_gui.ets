// todo 连续调用异步：先执行每层不含await的同步代码块

function do_something(text?: string){
  for(let j=0; j<2; j++){
    for(let i=0; i<12345678; i++){
      i = i
    }
  }
  console.log(text ?? '')
}

let async_count: number = 0

async function ff(){
  let x = async_count

  do_something('a' + x)
  if (async_count < 3) {
    async_count += 1
    await ff()
  }
  do_something('b' + x)
}

async function ff2(){
  console.log(`ff2 start...`)
  ff()
  console.log(`ff2 end...`)
}

ff2()

// ————————————————————————————————————————————————————————————

function g1(){
  g2(1)
  console.log('g mid...')
  g2(2)
  console.log('g end...')
}

async function g2(x: number) {
  do_something()
  console.log('hello', x)

  await g3(x)

  do_something()
  console.log('world', x)
}

async function g3(x: number) {
  do_something()
  console.log('good', x)

  await ''

  do_something()
  console.log('morning', x)
}

// g1()



@Entry
@Component
struct Async_di_gui {
  build() {

  }
}