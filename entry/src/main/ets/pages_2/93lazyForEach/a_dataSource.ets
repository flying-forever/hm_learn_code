import { myBasicSource } from "./a_basicSouce";

export class PeopleSource extends myBasicSource<People> {
  constructor(datas: People[]) {
    super(datas)
  }
  pushData(data: People){
    this.list.push(data)
    this.notifyAdd(this.totalCount() - 1)
  }
  pushSuperData(data: People){
    super.list.push(data)
  }
}

@ObservedV2
export class People {
  @Trace name: string
  @Trace age: number
  dog: Dog
  constructor(name: string, age: number, dogName: string, dogAge: number) {
    this.name = name
    this.age = age
    this.dog = new Dog(dogName, dogAge)
  }
}

@ObservedV2
export class Dog {
  @Trace name: string
  @Trace age: number
  constructor(name: string, age: number) {
    this.name = name
    this.age = age
  }
}
