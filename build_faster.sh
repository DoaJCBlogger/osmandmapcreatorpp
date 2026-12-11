rm -f "osmandmapcreator++"
rm -f "sqlite3.o"
rm -f "OBF.pb.o"
clang++ -O3 -m64 main.cpp -o "osmandmapcreator++" -Isqlite sqlite3.o OBF.pb.o `pkg-config --cflags --libs protobuf`