# macro n = how many friends: the first page
$data modify storage cg_phantom_familiars:t book.components."minecraft:written_book_content".pages insert 0 value {text:"Phantom Diary\n\n",bold:1b,color:"#4a2f7a",extra:[{text:"Friends: $(n)",bold:0b,color:"#555555"}]}
