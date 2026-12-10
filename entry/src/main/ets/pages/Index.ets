import { toast } from '../utils/ToastUtil';
import { ColumnDemo } from '../views/ColumnDemo';
import { RowDemo } from '../views/RowDemo';
import { StackDemo } from '../views/StackDemo';
import { FlexDemo } from '../views/FlexDemo';
import { RelativeDemo } from '../views/RelativeDemo';

@Entry
@Component
struct Index {
  aboutToAppear(): void {
    toast.init(this.getUIContext())//第五次
  }
//develop
  build() {//第一次
    Column() {//第二次
      Text('开始 · 对齐属性示例我是有改动的')
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .width('100%')
        .textAlign(TextAlign.Center)
        .padding({ top: 14, bottom: 10 })
        .backgroundColor(Color.White)
        .onClick(() => {
          toast.show('点击了')
        })

      Tabs({ barPosition: BarPosition.End }) {//第四次
        TabContent() {
          ColumnDemo()
        }
        .tabBar('Column')

        TabContent() {
          RowDemo()
        }
        .tabBar('Row')

        TabContent() {
          StackDemo()
        }
        .tabBar('Stack')

        TabContent() {
          FlexDemo()
        }
        .tabBar('Flex')

        TabContent() {
          RelativeDemo()
        }
        .tabBar('Relative')
      }
      .layoutWeight(1)
      .barBackgroundColor('#FFFFFF')
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F2F3F5')
  }
}
