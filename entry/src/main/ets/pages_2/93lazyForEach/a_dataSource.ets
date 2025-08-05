import { myBasicSource } from "./a_basicSouce";

export class PeopleSource extends myBasicSource<People> {
  constructor(datas: People[]) {
    super(datas)
  }
  pushData(data: People){
    this.list.push(data)
  }
  pushSuperData(data: People){
    super.list.push(data)
  }
}

@ObservedV2
export class People {
  @Trace name: string
  age: number
  dog: Dog
  constructor(name: string, age: number, dogName: string, dogAge: number) {
    this.name = name
    this.age = age
    this.dog = new Dog(dogName, dogAge)
  }
}

export class Dog {
  name: string
  age: number
  constructor(name: string, age: number) {
    this.name = name
    this.age = age
  }
}
