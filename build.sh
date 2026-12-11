rm -f "osmandmapcreator++"
rm -f "sqlite3.o"
rm -f "OBF.pb.o"
clang -c -O3 -m64 -DSQLITE_THREADSAFE=2 -DSQLITE_OMIT_LOAD_EXTENSION -DSQLITE_ENABLE_RTREE -DSQLITE_ENABLE_MATH_FUNCTIONS -D_FORTIFY_SOURCE=2 -DSQLITE_ENABLE_PERCENTILE -DSQLITE_DEFAULT_MEMSTATUS=0 -DSQLITE_LIKE_DOESNT_MATCH_BLOBS -DSQLITE_OMIT_DECLTYPE -DSQLITE_OMIT_PROGRESS_CALLBACK -DSQLITE_OMIT_SHARED_CACHE sqlite/sqlite3.c -Isqlite
clang++ -c -m64 -O3 OBF.pb.cc
clang++ -O3 -m64 main.cpp -o "osmandmapcreator++" -Isqlite sqlite3.o OBF.pb.o `pkg-config --cflags --libs protobuf`