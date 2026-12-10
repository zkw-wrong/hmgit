import { ColorBox } from './Common';

// 弹性布局 Flex 的全部对齐属性示例
@Component
export struct FlexDemo {
  @Builder
  justifyBox(align: FlexAlign, title: string, desc: string) {
    Column() {
      Text(title)
        .fontSize(15)
        .fontWeight(FontWeight.Medium)
        .fontColor('#333333')
      Text(desc)
        .fontSize(12)
        .fontColor('#999999')
        .margin({ top: 2 })
      Flex({ direction: FlexDirection.Row, justifyContent: align, alignItems: ItemAlign.Center }) {
        ColorBox({ label: '1', boxColor: '#EE6666' })
        ColorBox({ label: '2', boxColor: '#5470C6' })
        ColorBox({ label: '3', boxColor: '#91CC75' })
      }
      .width('100%')
      .height(110)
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
  crossBox(align: ItemAlign, title: string, desc: string, useFixedHeight: boolean) {
    Column() {
      Text(title)
        .fontSize(15)
        .fontWeight(FontWeight.Medium)
        .fontColor('#333333')
      Text(desc)
        .fontSize(12)
        .fontColor('#999999')
        .margin({ top: 2 })
      Flex({ direction: FlexDirection.Row, justifyContent: FlexAlign.SpaceEvenly, alignItems: align }) {
        if (useFixedHeight) {
          Text('高')
            .fontSize(14)
            .fontColor(Color.White)
            .textAlign(TextAlign.Center)
            .width(60)
            .height(60)
            .backgroundColor('#EE6666')
            .borderRadius(8)
          Text('中')
            .fontSize(14)
            .fontColor(Color.White)
            .textAlign(TextAlign.Center)
            .width(60)
            .height(44)
            .backgroundColor('#5470C6')
            .borderRadius(8)
          Text('矮')
            .fontSize(14)
            .fontColor(Color.White)
            .textAlign(TextAlign.Center)
            .width(60)
            .height(28)
            .backgroundColor('#91CC75')
            .borderRadius(8)
        } else {
          Text('高')
            .fontSize(14)
            .fontColor(Color.White)
            .textAlign(TextAlign.Center)
            .width(60)
            .padding(10)
            .backgroundColor('#EE6666')
            .borderRadius(8)
          Text('中')
            .fontSize(14)
            .fontColor(Color.White)
            .textAlign(TextAlign.Center)
            .width(60)
            .padding(10)
            .backgroundColor('#5470C6')
            .borderRadius(8)
          Text('矮')
            .fontSize(14)
            .fontColor(Color.White)
            .textAlign(TextAlign.Center)
            .width(60)
            .padding(10)
            .backgroundColor('#91CC75')
            .borderRadius(8)
        }
      }
      .width('100%')
      .height(130)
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
  multiLineBox(align: FlexAlign, title: string, desc: string) {
    Column() {
      Text(title)
        .fontSize(15)
        .fontWeight(FontWeight.Medium)
        .fontColor('#333333')
      Text(desc)
        .fontSize(12)
        .fontColor('#999999')
        .margin({ top: 2 })
      Flex({
        direction: FlexDirection.Row,
        wrap: FlexWrap.Wrap,
        justifyContent: FlexAlign.Center,
        alignContent: align
      }) {
        ColorBox({ label: '1', boxColor: '#EE6666' })
        ColorBox({ label: '2', boxColor: '#5470C6' })
        ColorBox({ label: '3', boxColor: '#91CC75' })
        ColorBox({ label: '4', boxColor: '#FAC858' })
        ColorBox({ label: '5', boxColor: '#EE6666' })
        ColorBox({ label: '6', boxColor: '#5470C6' })
        ColorBox({ label: '7', boxColor: '#91CC75' })
        ColorBox({ label: '8', boxColor: '#FAC858' })
      }
      .width('100%')
      .height(220)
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
            this.justifyBox(FlexAlign.Start, 'FlexAlign.Start', '主轴起点对齐，默认值')
            this.justifyBox(FlexAlign.Center, 'FlexAlign.Center', '主轴居中')
            this.justifyBox(FlexAlign.End, 'FlexAlign.End', '主轴末端对齐')
            this.justifyBox(FlexAlign.SpaceBetween, 'FlexAlign.SpaceBetween', '两端对齐，中间均分')
            this.justifyBox(FlexAlign.SpaceAround, 'FlexAlign.SpaceAround', '子项两侧均分间距')
            this.justifyBox(FlexAlign.SpaceEvenly, 'FlexAlign.SpaceEvenly', '所有间距完全相等')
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
            this.crossBox(ItemAlign.Start, 'ItemAlign.Start', '交叉轴起点：靠上', true)
            this.crossBox(ItemAlign.Center, 'ItemAlign.Center', '交叉轴居中', true)
            this.crossBox(ItemAlign.End, 'ItemAlign.End', '交叉轴末端：靠下', true)
            this.crossBox(ItemAlign.Stretch, 'ItemAlign.Stretch', '拉伸：子项无固定高度时被拉满容器高', false)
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
            this.multiLineBox(FlexAlign.Start, 'FlexAlign.Start', '多行内容整体靠上')
            this.multiLineBox(FlexAlign.Center, 'FlexAlign.Center', '多行内容整体垂直居中')
            this.multiLineBox(FlexAlign.SpaceBetween, 'FlexAlign.SpaceBetween', '多行两端对齐')
            this.multiLineBox(FlexAlign.SpaceEvenly, 'FlexAlign.SpaceEvenly', '多行间距完全相等')
            Column() {
              Text('alignSelf：单个子项覆盖父容器对齐')
                .fontSize(15)
                .fontWeight(FontWeight.Medium)
                .fontColor('#333333')
              Text('父容器 alignItems 为 Start，三个子项分别用 Auto / Center / End')
                .fontSize(12)
                .fontColor('#999999')
                .margin({ top: 2 })
              Flex({
                direction: FlexDirection.Row,
                justifyContent: FlexAlign.SpaceAround,
                alignItems: ItemAlign.Start
              }) {
                ColorBox({ label: 'A', boxColor: '#EE6666' })
                ColorBox({ label: 'B', boxColor: '#5470C6' })
                  .alignSelf(ItemAlign.Center)
                ColorBox({ label: 'C', boxColor: '#91CC75' })
                  .alignSelf(ItemAlign.End)
              }
              .width('100%')
              .height(130)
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
          .width('100%')
          .padding(12)
        }
        .width('100%')
        .height('100%')
        .scrollable(ScrollDirection.Vertical)
        .scrollBar(BarState.Off)
      }
      .tabBar('多行/alignSelf')

      TabContent() {
        Scroll() {
          Column() {
            Column() {
              Text('旧写法')
                .fontSize(15)
                .fontWeight(FontWeight.Medium)
                .fontColor('#C0392B')
              Text('position + markAnchor 手动定位')
                .fontSize(12)
                .fontColor('#999999')
                .margin({ top: 2 })
              Stack() {
                ColorBox({ label: '1', boxColor: '#EE6666' })
                  .position({ x: '50%', y: '50%' })
                  .markAnchor({ x: 22, y: 22 })
              }
              .width('100%')
              .height(120)
              .backgroundColor('#FDF3F3')
              .borderRadius(8)
              .border({ width: 1, color: '#F0C8C8' })
              .margin({ top: 8 })
              Text('缺点：坐标写死，无法自适应')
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
              Text('Flex 声明式对齐：justifyContent + alignItems')
                .fontSize(12)
                .fontColor('#999999')
                .margin({ top: 2 })
              Flex({ direction: FlexDirection.Row, justifyContent: FlexAlign.Center, alignItems: ItemAlign.Center }) {
                ColorBox({ label: '1', boxColor: '#2E7D32' })
              }
              .width('100%')
              .height(120)
              .backgroundColor('#F0F7F0')
              .borderRadius(8)
              .border({ width: 1, color: '#BFDFBF' })
              .margin({ top: 8 })
              Text('优点：一行属性，容器尺寸变化自动保持居中')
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
