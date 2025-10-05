import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 0) {
            iPodBody()
                .frame(width: 344, height: 704)
                .shadow(color: .black.opacity(0.25), radius: 30, x: 0, y: 20)
        }
        .padding(.vertical, 40)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(.sRGB, white: 0.94, opacity: 1))
            .ignoresSafeArea()
    }
}

struct iPodBody: View {
    var body: some View {
        ZStack {
            // Корпус
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(bodyFill)
                .overlay(
                    RoundedRectangle(cornerRadius: 28, style: .continuous)
                        .strokeBorder(.white.opacity(0.08), lineWidth: 1)
                )
                .shadow(color: .black.opacity(0.25), radius: 10, x: 0, y: 8)

            VStack(spacing: 26) {
                Screen()
                    .frame(height: 315)
                    .padding(.horizontal, 36)

                ClickWheel()
                    .frame(width: 260, height: 260)
                    .padding(.bottom, 14)
            }
        }
        .padding(18)
    }

    private var bodyFill: some ShapeStyle { AnyShapeStyle(Color(.sRGB, white: 0.94, opacity: 1)) }
}

struct Screen: View {
    // Цвета из Figma
    private let screenTop = Color(.sRGB, red: 226/255, green: 222/255, blue: 215/255, opacity: 1) // #E2DED7
    private let screenBottom = Color(.sRGB, red: 171/255, green: 167/255, blue: 157/255, opacity: 1) // #ABA79D

    @State private var progress: Double = 0.4

    var body: some View {
        ZStack(alignment: .top) {
            RoundedRectangle(cornerRadius: 7, style: .continuous)
                .fill(
                    LinearGradient(
                        gradient: Gradient(stops: [
                            .init(color: screenTop,    location: 0.0),
                            .init(color: screenBottom, location: 1.0)
                        ]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 7, style: .continuous)
                        .stroke(.black.opacity(0.3), lineWidth: 1)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 7, style: .continuous)
                        .strokeBorder(.black.opacity(0.08), lineWidth: 3)
                        .blur(radius: 0.8)
                        .clipShape(RoundedRectangle(cornerRadius: 7, style: .continuous))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 7, style: .continuous)
                        .stroke(Color.black.opacity(0.10), lineWidth: 8)
                        .blur(radius: 6)
                        .offset(x: 2, y: 3)
                        .mask(
                            RoundedRectangle(cornerRadius: 7, style: .continuous)
                                .fill(
                                    LinearGradient(colors: [.black, .clear],
                                                   startPoint: .bottomTrailing,
                                                   endPoint: .topLeading)
                                )
                        )
                )

            VStack(spacing: 10) {
                // Верхняя панель + линия ближе друг к другу
                VStack(spacing: 2) {
                    HStack(spacing: 10) {
                        Text("Apple Music")
                            .font(.custom("ChicagoFLF", size: 16))
                            .foregroundStyle(.black)
                        Spacer()
                        Image(systemName: "battery.100")
                            .font(.system(size: 14))
                            .foregroundStyle(.black)
                    }
                    .padding(.top, 10)
                    .padding(.horizontal, 14)

                    Rectangle()
                        .fill(.black)
                        .frame(maxWidth: .infinity)
                        .frame(height: 2)
                }

                    .padding(.top, 6)

                // Трек/инфо (фиктивно)
                VStack(spacing: 6) {
                    Spacer(minLength: 0)
                    VStack(spacing: 6) {
                        Text("Good Hair Day")
                            .font(.custom("ChicagoFLF", size: 16))
                            .foregroundStyle(.black)
                        VStack {
                            Text(" ChemicalMullet –")
                            Text("Ultraviolet Salon")
                        }
                        .font(.custom("ChicagoFLF", size: 16))
                        .foregroundStyle(.black.opacity(0.8))
                    }
                    .multilineTextAlignment(.center)
                    Spacer(minLength: 0)

                    ProgressView(value: progress)
                    .progressViewStyle(.linear)
                    .tint(.black)
                    .scaleEffect(x: 1, y: 2.5, anchor: .center)

                    HStack {
                        Text("1:27").foregroundStyle(.black.opacity(0.8))
                        Spacer()
                        Image(systemName: "shuffle").foregroundStyle(.black.opacity(0.8))
                        Image(systemName: "repeat").foregroundStyle(.white.opacity(0.8))
                        Spacer()
                        Text("-6:43").foregroundStyle(.black.opacity(0.8))
                    }
                    .font(.system(size: 11))
                }
                .multilineTextAlignment(.center)
                .padding(.horizontal, 16)
                .padding(.top, 8)

                Spacer()
            }
        }
    }
}

import SwiftUI

struct ClickWheel: View {
    var body: some View {
        GeometryReader { proxy in
            let d = min(proxy.size.width, proxy.size.height)
            let outerSize = d * 1 // Размер большого круга
            let centerSize = d * 0.22 // Размер маленького центра
            let lineThickness = d * 0.0021 // Толщина линий креста
            let iconOffset = d * 0.444 // Расстояние иконок от центра
            let iconSize = d * 0.06 // Размер иконок
            let midSize = d * 0.8 // Размер среднего круга

            ZStack {
                // Группа для большого круга и креста — поворот на 45° вправо
                Group {
                    // Большой круг — основа с градиентом для объёма (без тени)
                    Circle()
                      .fill(
                        RadialGradient(
                          colors: [
                            Color(.sRGB, white: 0.99, opacity: 1),
                            Color(.sRGB, white: 0.88, opacity: 1)
                          ],
                          center: .topLeading,
                          startRadius: 0, endRadius: outerSize * 1.1 // было 0.95
                        )
                      )
                        .frame(width: outerSize, height: outerSize)
                        .overlay(Circle().stroke(.black.opacity(0.2), lineWidth: 1))

                    // Крест-накрест: горизонтальная линия (ось X) — чёрная
                    Rectangle()
                        .fill(.black.opacity(0.15)) // Чёрный цвет
                        .frame(width: outerSize, height: lineThickness)
                        .overlay(Rectangle().stroke(.black.opacity(0.2), lineWidth: 0.5))
                        .shadow(color: .black.opacity(0.1), radius: 0.5, x: 0, y: 0.5)

                    // Крест-накрест: вертикальная линия (ось Y) — чёрная
                    Rectangle()
                        .fill(.black.opacity(0.2)) // Чёрный цвет
                        .frame(width: lineThickness, height: outerSize)
                        .overlay(Rectangle().stroke(.black.opacity(0.2), lineWidth: 0.5))
                        .shadow(color: .black.opacity(0.1), radius: 0.5, x: 0, y: 0.5)
                }
                .rotationEffect(.degrees(45)) // Поворот круга и креста на 45° вправо

                // Средний круг — над большим, под маленьким (с тенью вверх-влево)
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [Color(.sRGB, white: 0.98, opacity: 1), Color(.sRGB, white: 0.89, opacity: 1)],
                            center: .topLeading,
                            startRadius: 0, endRadius: midSize * 0.95
                        )
                    )
                    .frame(width: midSize, height: midSize)
                    .overlay(Circle().stroke(.black.opacity(0.4), lineWidth: 0.5))
                    .shadow(color: .black.opacity(0.15), radius: d * 0.025, x: -d * 0.01, y: -d * 0.01) // Тень вверх-влево

                // Иконки — поворот вместе с кругом, но контр-поворот для upright вида
                Group {
                    // 12 часов: Menu (волны)
                    Image(systemName: "dot.radiowaves.left.and.right")
                        .font(.system(size: iconSize))
                        .foregroundStyle(.black.opacity(0.4))
                        .offset(y: -iconOffset)

                    // 3 часа: Forward (>>)
                    Image(systemName: "forward.fill")
                        .font(.system(size: iconSize))
                        .foregroundStyle(.black.opacity(0.4))
                        .offset(x: iconOffset)

                    // 6 часов: Center/Play (стрелка вниз)
                    Image(systemName: "chevron.down")
                        .font(.system(size: iconSize))
                        .foregroundStyle(.black.opacity(0.4))
                        .offset(y: iconOffset)

                    // 9 часов: Back (<<)
                    Image(systemName: "backward.fill")
                        .font(.system(size: iconSize))
                        .foregroundStyle(.black.opacity(0.4))
                        .offset(x: -iconOffset)
                }
                .rotationEffect(.degrees(45)) // Поворот позиций с кругом
                .rotationEffect(.degrees(-45)) // Контр-поворот иконок на -45° для прямого вида

                // Маленький центральный круг — выпуклый эффект как на втором скриншоте
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [Color(.sRGB, white: 0.89, opacity: 1),
                                     Color(.sRGB, white: 0.89, opacity: 1),
                                     Color(.sRGB, white: 0.89, opacity: 1),
                                     Color(.sRGB, white: 0.89, opacity: 1),
                                     Color(.sRGB, white: 0.6, opacity: 1)], // Более выраженный градиент для объёма
                            center: .topLeading,
                            startRadius: 0, endRadius: centerSize * 1.2
                        )
                    )
                    .frame(width: centerSize, height: centerSize)
                    .overlay(Circle().stroke(.black.opacity(0.25), lineWidth: 1.2)) // Чёткая обводка
                    .shadow(color: .black.opacity(0.3), radius: d * 0.04, x: d * 0.02, y: d * 0.02) // Сильная тень вниз-вправо для выпуклости
//                    .overlay(
//                        // Усиленный блик сверху-слева для рельефа
////                        Circle()
////                            .fill(.white.opacity(0.6))
////                            .frame(width: centerSize * 0.6, height: centerSize * 0.6)
////                            .blur(radius: 2)
////                            .offset(x: -centerSize * 0.15, y: -centerSize * 0.15)
//                    )
                    .overlay(
                        // Иконка playpause в центре
                        Image(systemName: "playpause.fill")
                            .font(.system(size: d * 0.06, weight: .medium))
                            .foregroundStyle(.black.opacity(0.4))
                    )
            }.frame(width: d, height: d, alignment: .center)
        }
        .padding(10)
        .aspectRatio(1, contentMode: .fit)
    }
}
