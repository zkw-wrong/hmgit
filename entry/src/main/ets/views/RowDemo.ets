import { ColorBox } from './Common';

// 横向布局 Row 的全部对齐属性示例
@Component
export struct RowDemo {
  @Builder
  demoBox(align: FlexAlign, title: string, desc: string) {
    Column() {
      Text(title)
        .fontSize(15)
        .fontWeight(FontWeight.Medium)
        .fontColor('#333333')
      Text(desc)
        .fontSize(12)
        .fontColor('#999999')
        .margin({ top: 2 })
      Row() {
        ColorBox({ label: '1', boxColor: '#EE6666' })
        ColorBox({ label: '2', boxColor: '#5470C6' })
        ColorBox({ label: '3', boxColor: '#91CC75' })
      }
      .width('100%')
      .height(110)
      .justifyContent(align)
      .alignItems(VerticalAlign.Center)
      .backgroundColor('#F5F7FA')
      .borderRadius(8)
      .border({ width: 1, color: '#E0E0E0' })
      .margin({ top: 8 })
    }
    .width('100%')
    .alignItems(HorizontalAlign.Start)
    .padding(12)
    .backgroundColor(Color.White)
    .borderRadius(12)
    .margin({ bottom: 12 })
  }

  @Builder
  crossBox(align: VerticalAlign, title: string, desc: string) {
    Column() {
      Text(title)
        .fontSize(15)
        .fontWeight(FontWeight.Medium)
        .fontColor('#333333')
      Text(desc)
        .fontSize(12)
        .fontColor('#999999')
        .margin({ top: 2 })
      Row() {
        ColorBox({ label: '1', boxColor: '#EE6666' })
        ColorBox({ label: '2', boxColor: '#5470C6' })
        ColorBox({ label: '3', boxColor: '#91CC75' })
      }
      .width('100%')
      .height(160)
      .justifyContent(FlexAlign.SpaceEvenly)
      .alignItems(align)
      .backgroundColor('#F5F7FA')
      .borderRadius(8)
      .border({ width: 1, color: '#E0E0E0' })
      .margin({ top: 8 })
    }
    .width('100%')
    .alignItems(HorizontalAlign.Start)
    .padding(12)
    .backgroundColor(Color.White)
    .borderRadius(12)
    .margin({ bottom: 12 })
  }

  build() {
    Tabs({ barPosition: BarPosition.Start }) {
      TabContent() {
        Scroll() {
          Column() {
            this.demoBox(FlexAlign.Start, 'FlexAlign.Start', '主轴（横向）起点对齐，默认值')
            this.demoBox(FlexAlign.Center, 'FlexAlign.Center', '主轴居中：内容整体水平居中')
            this.demoBox(FlexAlign.End, 'FlexAlign.End', '主轴末端对齐：靠右')
            this.demoBox(FlexAlign.SpaceBetween, 'FlexAlign.SpaceBetween', '两端对齐，中间均分')
            this.demoBox(FlexAlign.SpaceAround, 'FlexAlign.SpaceAround', '子项两侧均分间距，边缘为一半')
            this.demoBox(FlexAlign.SpaceEvenly, 'FlexAlign.SpaceEvenly', '所有间距完全相等')
          }
          .width('100%')
          .padding(12)
        }
        .width('100%')
        .height('100%')
        .scrollable(ScrollDirection.Vertical)
        .scrollBar(BarState.Off)
      }
      .tabBar('主轴')

      TabContent() {
        Scroll() {
          Column() {
            this.crossBox(VerticalAlign.Top, 'VerticalAlign.Top', '交叉轴起点：子项靠上')
            this.crossBox(VerticalAlign.Center, 'VerticalAlign.Center', '交叉轴居中：子项垂直居中')
            this.crossBox(VerticalAlign.Bottom, 'VerticalAlign.Bottom', '交叉轴末端：子项靠下')
          }
          .width('100%')
          .padding(12)
        }
        .width('100%')
        .height('100%')
        .scrollable(ScrollDirection.Vertical)
        .scrollBar(BarState.Off)
      }
      .tabBar('交叉轴')

      TabContent() {
        Scroll() {
          Column() {
            Column() {
              Text('旧写法')
                .fontSize(15)
                .fontWeight(FontWeight.Medium)
                .fontColor('#C0392B')
              Text('position + markAnchor 手动定位，自己算一半宽高')
                .fontSize(12)
                .fontColor('#999999')
                .margin({ top: 2 })
              Stack() {
                ColorBox({ label: '1', boxColor: '#EE6666' })
                  .position({ x: '50%', y: '50%' })
                  .markAnchor({ x: 22, y: 22 })
              }
              .width('100%')
              .height(110)
              .backgroundColor('#FDF3F3')
              .borderRadius(8)
              .border({ width: 1, color: '#F0C8C8' })
              .margin({ top: 8 })
              Text('缺点：容器或内容尺寸一变就错位')
                .fontSize(12)
                .fontColor('#C0392B')
                .margin({ top: 8 })
            }
            .width('100%')
            .alignItems(HorizontalAlign.Start)
            .padding(12)
            .backgroundColor(Color.White)
            .borderRadius(12)
            .margin({ bottom: 12 })

            Column() {
              Text('新写法')
                .fontSize(15)
                .fontWeight(FontWeight.Medium)
                .fontColor('#2E7D32')
              Text('justifyContent + alignItems 对齐属性')
                .fontSize(12)
                .fontColor('#999999')
                .margin({ top: 2 })
              Row() {
                ColorBox({ label: '1', boxColor: '#2E7D32' })
              }
              .width('100%')
              .height(110)
              .justifyContent(FlexAlign.Center)
              .alignItems(VerticalAlign.Center)
              .backgroundColor('#F0F7F0')
              .borderRadius(8)
              .border({ width: 1, color: '#BFDFBF' })
              .margin({ top: 8 })
              Text('优点：自适应容器尺寸，始终精确居中')
                .fontSize(12)
                .fontColor('#2E7D32')
                .margin({ top: 8 })
            }
            .width('100%')
            .alignItems(HorizontalAlign.Start)
            .padding(12)
            .backgroundColor(Color.White)
            .borderRadius(12)
          }
          .width('100%')
          .padding(12)
        }
        .width('100%')
        .height('100%')
        .scrollable(ScrollDirection.Vertical)
        .scrollBar(BarState.Off)
      }
      .tabBar('新旧对比')
    }
    .width('100%')
    .height('100%')
  }
}
