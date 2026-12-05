pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
-- what the workshop knows of
-- the game: written by
-- tools/make_workshop.py
-- from the build of the game.
-- the store: where it is,
-- its size, and how many
-- blocks it has.
store=0x600
room=0x2a00
blocks=18
-- for each level, the block
-- of the tiles of its place;
-- their flags are the next
place_of=split"0,0,2,2,4,4,6,6"
-- the map of level n is
-- block first_map+n; then
-- tom's pictures. the last
-- block, the big name of the
-- title, is not opened
first_map=7
tom_block=16
-- the sizes, opened
sheet_size=3584
flag_size=96
map_size=1408
tom_size=1536
-->8
-- the workshop of dreadcastle.
-- the drawings of the places,
-- the maps and tom's pictures
-- are kept packed in the
-- cartridge of the game: its
-- editors show them as noise.
-- this cartridge opens a
-- level here, where the
-- editors of pico-8 show it
-- and can change it.

-- the game, in the folder of
-- this cartridge
game="dreadcastle.p8"
-- what the menu says when the
-- game is not there
lost="no game in "..game
-- where things are opened:
-- the tiles of the place in
-- rows 3 to 9 of the sheet,
-- tom's pictures in rows 10
-- to 12, the map, the flags
-- of the tiles
sheet=0x600
tom_at=0x1400
map_at=0x2000
flag_at=0x3040
-- the level that is open is
-- written in the last byte
-- of the sounds
mark=0x42ff
-- above the cartridge there
-- is memory to work in.
-- the store of the game is
-- read to old.
old=0x8000
-- a sheet, a tile after the
-- other, goes to aside.
aside=0xd400

-- read the store of the game.
-- answers if the game is
-- there: a store begins with
-- the place of its first
-- block, which comes after
-- two bytes for each block
-- and two more.
-- the first two bytes of old
-- are cleared before: with
-- no game to read, reload
-- changes nothing
function fetch()
 poke2(old,0)
 reload(old,store,room,game)
 return %old==blocks*2+2
end

-- where its block n starts
function start(n)
 return old+%(old+n*2)
end

-- a sheet is packed a tile
-- after the other, and drawn
-- row by row.
-- the 4 bytes of each row of
-- each tile go from aside to
-- the sheet.
function tiles()
 local a=aside
 local last=sheet+sheet_size
 for y=sheet,last-512,512 do
  for x=y,y+60,4 do
   for i=x,x+448,64 do
    poke4(i,$a)
    a+=4
   end
  end
 end
end

-- open level n here: its
-- tiles and their flags, its
-- map, tom's pictures, and
-- the sprites that are
-- always there. then write
-- this cartridge: the
-- editors show what it holds.
-- answers true. with no game
-- it does nothing, and has
-- no answer
function open(n)
 if (not fetch()) return
 reload(0,0,store,game)
 --memset(store,0,room+256)
 local t=place_of[n]
 expand(start(t),aside,
  sheet_size)
 tiles()
 expand(start(t+1),flag_at,
  flag_size)
 expand(start(first_map+n),
  map_at,map_size)
 expand(start(tom_block),
  tom_at,tom_size)
 poke(mark,n)
 cstore()
 return true
end

-- the menu begins at the
-- level that is open, or at
-- the first.
function _init()
 lv=mid(1,@mark,8)
 msg="choose a level"
end

-- up and down choose a level.
-- x opens it here.
function _update()
 if (btnp(2)) lv=max(1,lv-1)
 if (btnp(3)) lv=min(8,lv+1)
 if btnp(5) then
  if open(lv) then
   msg="open: esc, then edit"
  else
   msg=lost
  end
 end
end

-- the screen: what the
-- buttons do, the last answer
-- and the level open now.
function say(s)
 cls(1)
 print("the workshop",8,8,7)
 print("level "..lv,8,24,10)
 print("up/down: choose",8,40,6)
 print("x: open it here",8,48,6)
 print(s,8,72,7)
 local n=@mark
 if n>0 then
  print("open now: "..n,8,88,6)
 end
end

-- every frame, the screen
-- with the last answer.
function _draw()
 say(msg)
end
-->8
-- open a pack: the function
-- of the game, as it is in
-- its level tab.
-- make size bytes at b from
-- the packed bytes at a. the
-- pack is a row of items, and
-- a flag says what each is
function expand(a,b,size)
 local last,flags=b+size,1
 while b<last do
  -- the flags come eight in a
  -- byte, with a ninth bit
  -- above them: when only
  -- that is left, the next
  if flags<2 then
   flags=@a+256
   a+=1
  end
  local n=@a
  a+=1
  if flags%2==0 then
   -- a byte as it is
   poke(b,n)
   b+=1
  else
   -- a copy: n bytes again,
   -- from so far back
   local back=n%32+1
   if n<128 then
    -- a short one
    n=n\32+2
   else
    -- a long one: one more
    -- byte for how far back
    back=n%4*256+@a+1
    n=n\4-29
    a+=1
   end
   for i=1,n do
    poke(b,@(b-back))
    b+=1
   end
  end
  flags\=2
 end
end
