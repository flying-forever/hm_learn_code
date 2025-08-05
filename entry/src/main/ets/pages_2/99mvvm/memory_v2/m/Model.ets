import { tasks } from "../resources/defaultTasks"

export interface TodoM {
  isChoice: boolean
  text: string
}

export class TodoListM {
  static loadTasks(){
    let x: TodoM[] = JSON.parse(tasks)
    return x
  }
}