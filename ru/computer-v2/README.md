# Компьютер v2
💻 [Компьютер v1](../computer-v1/README.md) | **Компьютер v2** &nbsp;&nbsp;&nbsp;
🌐 [English](../../computer-v2/README.md) | **Русский**
<br><br>

<table>
  <thead>
    <tr>
      <td valign="top" width="50%">
        Полноценный компьютер, целиком собранный из стрелочек: 8-битный процессор, до 32 КБ памяти,
        клавиатура, цветной дисплей, терминал, цифровой индикатор и набор дискет с программами и
        играми, созданными в том числе участниками сообщества.<br><br>
        <ul>
          <li><a href="https://logic-arrows.io/map-computer"><b>Карта с компьютером ⇾</b></a></li>
          <li><a href="https://logic-arrows.io/map-computer-32k"><b>Версия на 32 КБ ⇾</b></a></li>
        </ul>
        <ul>
          <li><a href="specification.md">Устройство и характеристики</a></li>
          <li><a href="programming.md">Программирование</a></li>
          <li><a href="#examples">Готовые программы</a></li>
          <li><a href="#links">Ссылки</a></li>
        </ul>
      </td>
      <td valign="top">
        <a href="https://logic-arrows.io/map-computer"><img src="../../computer-v2/img/summary.jpg"
          alt="Компьютер v2"></a>
      </td>
    </tr>
  </thead>
</table>
<br>


## Демонстрация работы
Зайдите на [карту с компьютером](https://logic-arrows.io/map-computer). В нижнем ползунке установите
максимальную скорость. Нажмите на кнопку `Demo` и дождитесь загрузки программы в память компьютера.
Во время загрузки на дисплей будет выведена цветная бабочка. Далее нажмите на кнопку `RUN` и
наблюдайте, как программа в терминале напишет «Hello, Onigiri!», нарисует изображение онигири и
позвонит в колокольчик. По окончании загорится лампочка `DONE`.

Чтобы запустить на компьютере вашу собственную программу, см. [Программирование](programming.md).
<br><br><br>


## <a name="examples"></a>Готовые программы
<table>
  <thead>
    <tr>
      <td valign="top" width="33%">
        <a href="asm/tetris.asm">
          <img src="../../computer-v2/img/tetris.jpg" alt="Игра «Тетрис»"><br>
          <b>Игра «Тетрис»</b>
        </a><br>
        Заполняйте ряды и повышайте счёт. Классическая игра-головоломка с цветной графикой.<br><br>
      </td>
      <td valign="top" width="33%">
        <a href="asm/game-of-life.asm">
          <img src="../../computer-v2/img/game-of-life.jpg" alt="Игра «Жизнь»"><br>
          <b>Игра «Жизнь»</b>
        </a><br>
        Заполняет дисплей случайными пикселями и вычисляет последующие поколения<br><br>
      </td>
      <td valign="top" width="33%">
        <a href="https://github.com/mihail-moseev/program_for_computer_in_logic-arrows/blob/main/computer%20v2/programs/code%20snake.asm">
          <img src="../../computer-v2/img/snake.jpg" alt="Игра «Змейка»"><br>
          <b>Игра «Змейка»</b>
        </a><br>
        Собирайте яблоки и не врезайтесь в собственный хвост. Автор —
        <a href="https://github.com/mihail-moseev/program_for_computer_in_logic-arrows">
        Михаил Мосеев</a>.<br><br>
      </td>
    </tr>
    <tr>
      <td valign="top">
        <a href="https://github.com/farmer2010/Chubrik-processor-emulator/blob/main/programs/farmer_2010/arcanoid.asm">
          <img src="../../computer-v2/img/arkanoid-farmer.jpg" alt="Игра «Арканоид»"><br>
          <b>Игра «Арканоид»</b>
        </a><br>
        Отбивайте мяч платформой, чтобы разбить все блоки на экране. Автор —
        <a href="https://github.com/farmer2010">farmer_2010</a>.<br><br>
      </td>
      <td valign="top">
        <a href="https://github.com/mihail-moseev/program_for_computer_in_logic-arrows/blob/main/computer%20v2/programs/code%20arkanoid.asm">
          <img src="../../computer-v2/img/arkanoid-moseev.jpg" alt="Игра «Арканоид»"><br>
          <b>Игра «Арканоид»</b>
        </a><br>
        Отбивайте мяч под разными углами и зарабатывайте очки. Автор —
        <a href="https://github.com/mihail-moseev/program_for_computer_in_logic-arrows">
        Михаил Мосеев</a>.<br><br>
      </td>
      <td valign="top">
        <a href="https://github.com/NnicanBuak/LogicArrows/blob/main/qr-terminal/qr_terminal21.asm">
          <img src="../../computer-v2/img/qr-generator.jpg" alt="Генератор QR-кодов"><br>
          <b>Генератор QR-кодов</b>
        </a><br>
        Наберите до 16 символов и получите настоящий QR-код. Коды Рида — Соломона над полем Галуа
        процессор считает сам. Автор —
        <a href="https://github.com/NnicanBuak/LogicArrows">Nnican</a>.<br><br>
      </td>
    </tr>
    <tr>
      <td valign="top">
        <a href="https://github.com/mihail-moseev/program_for_computer_in_logic-arrows/blob/main/computer%20v2/programs/code%203d%20maze.asm">
          <img src="../../computer-v2/img/3d-maze-moseev.jpg" alt="3D-лабиринт"><br>
          <b>3D-лабиринт</b>
        </a><br>
        Найдите выход из лабиринта, глядя от первого лица. Цветной рейкастинг позволяет различать
        направления у стен. Автор —
        <a href="https://github.com/mihail-moseev/program_for_computer_in_logic-arrows">
        Михаил Мосеев</a>.<br><br>
      </td>
      <td valign="top">
        <a href="https://github.com/farmer2010/Chubrik-processor-emulator/blob/main/programs/farmer_2010/raycasting.asm">
          <img src="../../computer-v2/img/3d-maze-farmer.jpg" alt="3D-лабиринт"><br>
          <b>3D-лабиринт</b>
        </a><br>
        Прогулка по лабиринту от первого лица. Цветной рейкастинг позволяет чувствовать дистанцию.
        Автор — <a href="https://github.com/farmer2010">farmer_2010</a>.<br><br>
      </td>
      <td valign="top">
        <a href="https://github.com/farmer2010/Chubrik-processor-emulator/blob/main/programs/farmer_2010/XO_bot.asm">
          <img src="../../computer-v2/img/tic-tac-toe.jpg" alt="Игра «Крестики-нолики»"><br>
          <b>Игра «Крестики-нолики»</b>
        </a><br>
        Соберите линию из трёх, играя против бота. Также есть
        <a href="https://github.com/farmer2010/Chubrik-processor-emulator/blob/main/programs/farmer_2010/XO_pvp.asm">версия для двоих</a>. Автор —
        <a href="https://github.com/farmer2010">farmer_2010</a>.<br><br>
      </td>
    </tr>
    <tr>
      <td valign="top">
        <a href="https://github.com/farmer2010/Chubrik-processor-emulator/blob/main/programs/farmer_2010/1d_ca.asm">
          <img src="../../computer-v2/img/1d-cellular-automaton.jpg" alt="1D клеточный автомат"><br>
          <b>1D клеточный автомат</b>
        </a><br>
        Введите правило в двоичном виде и наблюдайте за эволюцией клеток на дисплее. Автор —
        <a href="https://github.com/farmer2010">farmer_2010</a>.<br><br>
      </td>
      <td valign="top">
        <a href="https://github.com/mihail-moseev/program_for_computer_in_logic-arrows/blob/main/computer%20v2/programs/code%20minesweeper.asm">
          <img src="../../computer-v2/img/minesweeper.jpg" alt="Игра «Сапёр»"><br>
          <b>Игра «Сапёр»</b>
        </a><br>
        Открывайте клетки, ориентируясь по цифрам, и не подорвитесь на мине. Автор —
        <a href="https://github.com/mihail-moseev/program_for_computer_in_logic-arrows">
        Михаил Мосеев</a>.<br><br>
      </td>
      <td valign="top">
        <a href="asm/space-fight.asm">
          <img src="../../computer-v2/img/space-fight.jpg" alt="Игра «Бой в космосе»"><br>
          <b>Игра «Бой в космосе»</b>
        </a><br>
        К вам приближаются вражеские корабли, которые нужно сбить за ограниченное время. В случае
        победы вы получите приз.<br><br>
      </td>
    </tr>
    <tr>
      <td valign="top">
        <a href="asm/guess-number.asm">
          <img src="../../computer-v2/img/guess-number.jpg" alt="Игра «Угадай число»"><br>
          <b>Игра «Угадай число»</b>
        </a><br>
        Угадывайте числа по правилу «больше/меньше» и повышайте общий счёт побед<br><br>
      </td>
      <td valign="top">
        <a href="https://github.com/mihail-moseev/program_for_computer_in_logic-arrows/blob/main/computer%20v2/programs/code%20casino.asm">
          <img src="../../computer-v2/img/casino.jpg" alt="Игра «Казино»"><br>
          <b>Игра «Казино»</b>
        </a><br>
        Делайте ставки и крутите барабаны: три одинаковых символа умножают ставку, а три семёрки —
        вдесятеро. Автор —
        <a href="https://github.com/mihail-moseev/program_for_computer_in_logic-arrows">
        Михаил Мосеев</a>.<br><br>
      </td>
      <td valign="top">
        <a href="https://github.com/farmer2010/Chubrik-processor-emulator/blob/main/programs/farmer_2010/langton_ant.asm">
          <img src="../../computer-v2/img/langton-ant.jpg" alt="Муравей Лэнгтона"><br>
          <b>Муравей Лэнгтона</b>
        </a><br>
        Муравей ползает по дисплею, перекрашивает клетки и поворачивает по простому правилу,
        порождая сложный узор. Автор —
        <a href="https://github.com/farmer2010">farmer_2010</a>.<br><br>
      </td>
    </tr>
    <tr>
      <td valign="top">
        <a href="asm/demo.asm">
          <img src="../../computer-v2/img/summary.jpg" alt="Демо"><br>
          <b>Демо</b>
        </a><br>
        Выводит на дисплей цветную бабочку, пишет в терминал «Hello, Onigiri!», рисует изображение
        онигири и звонит в колокольчик<br><br>
      </td>
      <td valign="top">
        <a href="https://github.com/farmer2010/Chubrik-processor-emulator/blob/main/programs/farmer_2010/maze_generator.asm">
          <img src="../../computer-v2/img/maze-generator.jpg" alt="Генератор лабиринтов"><br>
          <b>Генератор лабиринтов</b>
        </a><br>
        Генерирует на дисплее случайный лабиринт методом поиска с возвратом. Автор —
        <a href="https://github.com/farmer2010">farmer_2010</a>.<br><br>
      </td>
      <td valign="top">
        <a href="asm/prime-numbers.asm">
          <img src="../../computer-v2/img/prime-numbers.jpg" alt="Простые числа"><br>
          <b>Простые числа</b>
        </a><br>
        Находит первые 16 простых чисел и выводит их на цифровой индикатор, а также на дисплей
        в двоичном формате<br><br>
      </td>
    </tr>
    <tr>
      <td valign="top">
        <a href="asm/fibonacci-sequence.asm">
          <img src="../../computer-v2/img/fibonacci-sequence.jpg" alt="Числа Фибоначчи"><br>
          <b>Числа Фибоначчи</b>
        </a><br>
        Находит 12 чисел Фибоначчи. Выводит их на цифровой индикатор, а также на дисплей в двоичном
        формате<br><br>
      </td>
      <td valign="top">
        <a href="asm/font-test.asm">
          <img src="../../computer-v2/img/font-test.jpg" alt="Тест шрифта"><br>
          <b>Тест шрифта</b>
        </a><br>
        Выводит в терминал все возможные символы (кодировка
        <a href="https://ru.wikipedia.org/wiki/Windows-1251">cp1251</a>)<br><br>
      </td>
      <td valign="top">
        <a href="asm/typewriter.asm">
          <img src="../../computer-v2/img/typewriter.jpg" alt="Пишущая машинка"><br>
          <b>Пишущая машинка</b>
        </a><br>
        Выводит в терминал текст, набираемый на клавиатуре<br><br>
      </td>
    </tr>
    <tr>
      <td valign="top">
        <a href="asm/terminal-art.asm">
          <img src="../../computer-v2/img/terminal-art.jpg" alt="Арт в терминале"><br>
          <b>Арт в терминале</b>
        </a><br>
        Использует графический режим терминала для вывода изображения<br><br>
      </td>
      <td valign="top">
        <a href="asm/ram-art.asm">
          <img src="../../computer-v2/img/ram-art-1k.jpg" alt="Арт в RAM"><br>
          <b>Арт в RAM</b>
        </a><br>
        Программа-шутка, использует RAM как холст для вывода изображения<br><br>
      </td>
      <td valign="top">
        <a href="https://github.com/mihail-moseev/program_for_computer_in_logic-arrows/blob/main/computer%20v2%2032%20K/programs/code%20RAM%20ART.asm">
          <img src="../../computer-v2/img/ram-art-32k.jpg" alt="Арт в RAM"><br>
          <b>Арт в RAM</b>
        </a><br>
        Та же шутка на компьютере с RAM 32 КБ. Автор —
        <a href="https://github.com/mihail-moseev/program_for_computer_in_logic-arrows">
        Михаил Мосеев</a>.<br><br>
      </td>
    </tr>
    <tr>
      <td valign="top">
        <a href="asm/community/calculator.asm">
          <img src="../../computer-v2/img/calculator.jpg" alt="Калькулятор"><br>
          <b>Калькулятор</b>
        </a><br>
        Складывает, вычитает, умножает и делит числа в терминале: до 15 цифр до точки и до 15 после
        неё. Автор — <a href="https://github.com/farmer2010">farmer_2010</a>.<br><br>
      </td>
      <td valign="top">
        <a href="asm/community/digit-recognition.asm">
          <img src="../../computer-v2/img/digit-recognition.jpg" alt="Распознавание цифр"><br>
          <b>Распознавание цифр</b>
        </a><br>
        Нейросеть распознаёт нарисованную на дисплее цифру и выводит её на цифровой индикатор.
        Автор — <a href="https://github.com/farmer2010">farmer_2010</a>.<br><br>
      </td>
      <td valign="top">
        <a href="asm/community/mandelbrot.asm">
          <img src="../../computer-v2/img/mandelbrot.jpg" alt="Множество Мандельброта"><br>
          <b>Множество Мандельброта</b>
        </a><br>
        Вычисляет множество Мандельброта и рисует его в терминале. На выполнение требуется несколько
        часов. Автор — <a href="https://github.com/farmer2010">farmer_2010</a>.<br><br>
      </td>
    </tr>
    <tr>
      <td valign="top">
        <a href="https://github.com/saymonnet1/mk61_logic-arrows/blob/main/mk61_online_stack12x4.asm">
          <img src="../../computer-v2/img/mk-61.jpg" alt="Калькулятор МК-61"><br>
          <b>Калькулятор МК-61</b>
        </a><br>
        Эмулирует программируемый калькулятор «Электроника МК-61»: стек, научные функции,
        регистры памяти и режим программирования. Автор —
        <a href="https://github.com/saymonnet1">saymonnet1</a>.<br><br>
      </td>
    </tr>
  </thead>
</table>
<br>


## <a name="links"></a>Ссылки

- [Онлайн-компилятор](https://chubrik.github.io/arrows-compiler/) – напишите программу и получите
  дискету для вставки в игру
- [GraphDLC](https://github.com/MerinPrime/GraphDLC) – необходимое расширение для браузера,
  ускоряющее Стрелочки в 10 000 раз
- [Программы Михаила Мосеева](https://github.com/mihail-moseev/program_for_computer_in_logic-arrows)
  – репозиторий автора нескольких программ из списка выше
- [Программы от Nnican](https://github.com/NnicanBuak/LogicArrows) – репозиторий автора одной
  из программ из списка выше
- [Калькулятор МК-61](https://github.com/saymonnet1/mk61_logic-arrows) – репозиторий участника
  сообщества saymonnet1 с подробным описанием программы
- [Эмулятор на Python](https://github.com/farmer2010/Chubrik-processor-emulator) – написан
  участником сообщества farmer_2010, автором нескольких программ из списка выше
- [Дискорд-сервер](https://discord.gg/yR8aaJWWH5) и [Телеграм-канал](https://t.me/logic_arrows) –
  здесь обсуждают компьютер, делятся идеями и новыми программами
- [Компьютер v1](../computer-v1/README.md) – ранняя версия компьютера, созданная по физическому
  прототипу
