export class myBasicSource<T> implements IDataSource{
  protected list: T[] = []

  constructor(_list: T[]) {
    this.list = _list
  }

  totalCount(): number {
    return this.list.length
  }

  getData(index: number): T {
    return this.list[index]
  }

  registerDataChangeListener(listener: DataChangeListener): void {
    console.log(`没有实现`)
  }

  unregisterDataChangeListener(listener: DataChangeListener): void {
    console.log(`没有实现`)
  }


}