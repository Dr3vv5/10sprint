#!/bin/bash

# создаём каталог task с вложенными директориями
# task
#   dir1
#   dir2
#   dir3
#       dir4

mkdir -p task/dir1
mkdir -p task/dir2 
mkdir -p task/dir3/dir4

# изменяем текущую директорию на task

cd task || { echo "Ошибка: не удалось перейти в папку task! Скрипт остановлен."; exit 1; }

# создаём пустой файл task/dir2/empty

touch dir2/empty

# создаём файл task/dir2/hello.sh с таким содержанием:
# #!/bin/bash
# echo "$1, привет!"

cat > dir2/hello.sh << 'EOF'
#!/bin/bash
echo "$1, привет!"
EOF

# устанавливаем для task/dir2/hello.sh права rwxrw-r--

chmod 764 dir2/hello.sh

# сохраняем список файлов task/dir2 в task/dir2/list.txt

ls dir2 | grep -v "list.txt" > dir2/list.txt
echo "list.txt" >> dir2/list.txt
   
# копируем содержимое каталога task/dir2 в каталог task/dir3/dir4

cp -r dir2/* dir3/dir4

# записываем в task/dir1/summary.txt список файлов с расширением *.txt
# находящихся в task, включая поддиректории

# ВАЖНО: Сначала записываем пути через find (>), чтобы они были в начале файла
find . -name "*.txt" -not -path "dir1/summary.txt" > dir1/summary.txt

# дописываем в task/dir1/summary.txt содержимое task/dir2/list.txt (>>)
# Теперь простые имена (empty, hello.sh...) будут идти после путей
cat dir2/list.txt >> dir1/summary.txt

# определяем переменную окружения NAME со значением "Всем студентам"
# (Комментарий оставлен согласно заданию, но технически значение передаётся как аргумент $1)

# запускаем task/dir2/hello.sh с переменной окружения NAME в качестве аргумента
# вывод скрипта должен дописаться в файл task/dir1/summary.txt

./dir2/hello.sh "Всем студентам" >> dir1/summary.txt

# перемещаем с переименованием task/dir1/summary.txt в task/Практическое задание

mv dir1/summary.txt dir1/"Практическое задание"

# выводим на консоль содержимое файла task/Практическое задание

cat dir1/"Практическое задание"

# ищем в файле "Практическое задание" строки, которые содержат слово "dir"
# и затем отсортировываем их

grep "dir" dir1/"Практическое задание" | sort

# меняем текущую директорию на родительскую для task

cd ..   

# удаляем директорию task со всем содержимым

rm -rf task