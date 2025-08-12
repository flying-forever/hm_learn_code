@Entry
@Component
struct A_sql_demo {
  @State message: string = '创建SQL数据库';

  build() {
    Text(this.message).fontSize(32)
  }
}