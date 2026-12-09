import { image } from '@kit.ImageKit';

@Entry
@Component
struct Index {
  @State pixMap: image.PixelMap | null = null

  build() {
    Swiper() {
      Column({ space: 16 }) {
        Button('Capture Page 1')
          .size({ width: '80%', height: 60 })
          .onClick(async () => {
            try {
              this.pixMap = this.getUIContext()
                .getComponentSnapshot()
                .getSync('page1', { scale: 2, waitUntilRenderFinished: true })

              console.info(`Page 1 captured`)
            } catch (error) {
              console.error(`Could not capture page 1: ${error}`)
            }
          })

        Button('Capture Page 2')
          .size({ width: '80%', height: 60 })
          .onClick(async () => {
            try {
              this.pixMap = await this.getUIContext()
                .getComponentSnapshot()
                .createFromBuilder(() => {
                  this.Page2Builder()
                })

              console.info(`Page 2 captured`)
            } catch (error) {
              console.error(`Could not capture page 2: ${error}`)
            }
          })
      }
      .size({ width: '100%', height: '100%' })
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)
      .id('page1')

      Column() {
        Text('Captured')
          .height('15%')

        Image(this.pixMap)
          .size({ width: '70%', height: '70%' })
          .border({ color: Color.Black, width: 2 })
      }
      .size({ width: '100%', height: '100%' })
      .alignItems(HorizontalAlign.Center)
    }
  }

  @Builder
  Page2Builder() {
    Page2()
  }
}

@Component
struct Page2 {
  build() {
    Column() {
      Text('This page will be captured without being visible')
        .fontColor(Color.Black)
    }
    .size({ width: '100%', height: '100%' })
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
  }
}