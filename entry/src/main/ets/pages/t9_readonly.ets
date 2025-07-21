
class A {
  readonly a1: string = 'a1'
  readonly a2: B = {b1: 'b1'}
  a3: string = 'a3'
}

class B {
  b1: string = 'b1'
}

let x = new A()
// x.a1 = '梁崇'
x.a2.b1 = 'lc'
// x.a2 = new B()


@Entry
@Component
struct SharedElementTransitionPage {
  build() {

  }
}