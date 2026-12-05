pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
-- numbers and texts written
-- by tools/build.py from
-- game/assets

-- the level the game starts
-- from, and how many levels
first=1
levels=8

-- where oscar starts
start_x=16
start_y=72

-- the names of the levels
-- (shown in capitals)
names={
 "village of mortals",
 "the churchyard",
 "the wild wood",
 "the black mire",
 "the grey crags",
 "the frozen pass",
 "dreadcastle gate",
 "the throne tower",
}

-- the store: how many blocks;
-- the block of the tiles of
-- each level (the one after
-- it has their flags); the
-- block of the map of level
-- n is first_map+n; the bytes
-- of the tiles when opened.
-- after the maps: tom's block.
-- then the big name's.
blocks=18
tiles_of={
 0,0,2,2,4,4,6,6
}
first_map=7
sheet_size=3584

-- tom darkfang: the block of
-- his pictures; where they
-- are opened and how many
-- bytes; his first sprite;
-- where oscar comes into the
-- arena, the left end of it;
-- where tom waits; his name
-- (shown in capitals)
tom_block=16
tom_at=0x1400
tom_size=1536
tom_pic=160
arena_x=896
tom_x0=948
tom_name="tom darkfang"

-- the big name of the title:
-- its block (it is opened
-- where tom's pictures are)
-- and its first sprite
logo_block=17
logo_pic=160

-- the things of each level,
-- one on each line: what it
-- is, its column, its row.
-- for an enemy: its name, its
-- x, how far left and right
-- it goes, its line, 1 if it
-- looks right.
lists={
[[
relic,22,5
relic,74,2
relic,108,3
lantern,64,7
gate,123,6
moth,68,2
moth,80,2
moth,98,3
moth,102,3
crow,132,85,179,44,1
watchman,188,147,229,72,1
watchman,292,259,325,72,0
cat,380,356,395,32,0
watchman,404,355,461,72,1
watchman,620,571,677,72,0
crow,628,581,675,28,1
cat,724,692,763,72,0
watchman,868,835,909,72,1
cat,900,860,931,48,0
watchman,948,931,973,72,0
crow,956,941,979,36,0
]],
[[
relic,38,6
relic,76,0
relic,112,3
lantern,66,7
gate,123,6
moth,40,2
moth,56,3
moth,74,2
moth,96,3
moth,116,2
cat,84,68,107,72,0
crow,132,85,195,52,1
cat,164,132,211,72,0
crow,284,245,323,50,0
watchman,372,339,413,72,1
crow,436,421,459,56,0
watchman,612,579,645,48,1
crow,628,581,675,32,1
watchman,692,651,725,72,0
crow,772,725,819,52,1
crow,892,837,947,28,0
cat,932,868,963,40,0
]],
[[
staff,8,8
relic,30,7
relic,84,1
relic,112,3
lantern,64,7
gate,123,6
moth,36,1
moth,56,1
moth,68,1
moth,98,2
moth,104,2
owl,84,68,108,56,1
toad,156,140,179,72,0
scout,228,211,252,72,1
scout,300,283,324,72,0
toad,372,356,395,48,0
scout,444,427,468,72,0
owl,580,564,604,28,1
scout,652,635,676,72,0
owl,724,708,748,52,0
owl,796,780,820,60,1
owl,868,852,892,44,0
toad,940,924,959,72,0
]],
[[
relic,18,7
relic,77,1
relic,113,2
lantern,62,7
gate,123,6
moth,16,3
moth,32,3
moth,54,1
moth,70,1
moth,100,3
owl,84,68,108,52,0
owl,156,140,180,60,1
owl,228,212,252,52,0
toad,300,300,323,72,0
scout,428,411,452,48,1
owl,564,548,588,52,1
toad,636,636,659,72,0
owl,708,692,732,44,0
scout,780,763,804,64,0
toad,852,836,875,64,1
scout,924,907,948,72,0
scout,996,979,1020,72,0
]],
[[
relic,24,3
relic,55,1
relic,100,7
lantern,66,7
gate,123,6
moth,18,2
moth,50,2
moth,60,2
moth,74,2
moth,92,5
goat,84,69,107,56,1
gangwolf,156,141,178,72,0
goat,228,213,251,72,0
gangwolf,300,285,322,72,0
eagle,372,357,395,52,0
eagle,444,429,467,36,1
goat,596,581,619,72,1
gangwolf,668,653,690,72,0
eagle,740,725,763,50,1
goat,812,797,835,72,0
eagle,884,869,907,52,0
gangwolf,956,941,978,72,0
]],
[[
relic,20,7
relic,78,1
relic,116,3
lantern,64,7
gate,123,6
moth,24,2
moth,48,2
moth,60,2
moth,96,5
moth,116,2
eagle,84,69,107,52,1
goat,156,141,179,72,1
eagle,228,213,251,60,0
goat,300,285,323,72,0
eagle,372,357,395,52,0
gangwolf,444,429,466,72,0
eagle,580,565,603,52,1
gangwolf,652,652,674,72,0
goat,724,709,747,72,1
goat,820,805,843,40,1
eagle,884,869,907,32,0
goat,948,933,971,72,0
]],
[[
relic,32,8
relic,74,0
relic,96,2
lantern,66,7
gate,123,6
moth,14,2
moth,20,2
moth,54,2
moth,70,2
moth,100,2
tomcrow,84,69,107,52,0
tomcrow,156,141,179,60,1
guard,228,211,252,72,0
guard,300,283,324,72,1
gangwolf,372,372,394,72,0
tomcrow,444,429,467,44,1
tomcrow,596,581,619,28,1
gangwolf,668,653,690,72,0
guard,740,723,748,72,0
guard,812,795,836,32,0
guard,884,867,908,32,1
gangwolf,956,948,978,72,0
]],
[[
relic,22,8
relic,74,0
relic,96,3
lantern,64,7
gate,104,6
moth,30,2
moth,54,2
moth,66,2
moth,86,2
tomcrow,84,69,107,28,1
guard,156,139,180,72,1
tomcrow,228,213,251,36,0
guard,300,283,324,72,0
guard,372,355,396,72,1
gangwolf,444,429,466,72,0
tomcrow,580,565,603,32,1
gangwolf,652,637,674,72,0
guard,740,723,764,40,1
tomcrow,804,789,827,28,0
]]
}

-- each kind of enemy: its
-- name, how it moves, its
-- first sprite, how many
-- sprites make a picture, how
-- near across a touch is, how
-- far up and down its box is
breeds=[[
watchman,patrol,48,2,5,10,1
crow,flyer,52,1,7,5,2
cat,jumper,54,1,7,6,1
scout,patrol,48,2,6,10,1
owl,flyer,52,1,6,6,2
toad,jumper,54,1,7,5,1
goat,patrol,48,1,7,7,1
eagle,flyer,50,1,7,7,3
gangwolf,jumper,52,1,8,7,1
guard,patrol,48,2,6,10,1
tomcrow,flyer,54,1,7,5,2
]]

-- the pace of each level: the
-- speed of who walks and of
-- who flies, how long who
-- jumps waits, how near it
-- jumps, how far who walks
-- sees behind it
pace={
 {0x0.6b,0x0.78,55,56,32},
 {0x0.71,0x0.85,50,60,40},
 {0x0.78,0x0.85,46,64,44},
 {0x0.7f,0x0.93,41,68,48},
 {0x0.85,0x0.93,36,72,56},
 {0x0.8c,0x0.a0,31,72,64},
 {0x0.93,0x0.ad,29,76,72},
 {0x0.a0,0x0.bb,24,80,80},
}

-- the wave of who flies: how
-- many lines up or down,
-- frame after frame
wave=split[[
0,0,1,1,2,2,3,3,4,4,4,5,5,5,5,
6,6,6,6,6,6,6,6,6,6,5,5,5,5,4,
4,3,3,3,2,2,1,1,0,0,-1,-1,-2,
-2,-3,-3,-3,-4,-4,-5,-5,-5,-5,
-6,-6,-6,-6,-6,-6,-6,-6,-6,-6,
-5,-5,-5,-5,-4,-4,-4,-3,-3,-2,
-2,-1,-1,0]]

-- the colours of the night
-- of each level: a colour,
-- and the one shown instead
swaps={
 {
  1,129,
  8,136,
  3,130
 },
 {
  1,129,
  8,136,
  3,130,
  11,139
 },
 {
  1,129,
  8,136,
  3,131,
  11,139
 },
 {
  1,129,
  8,136,
  3,131,
  11,3
 },
 {
  1,129,
  8,136,
  3,133,
  11,134
 },
 {
  1,129,
  8,136,
  3,133,
  11,134
 },
 {
  1,129,
  8,136,
  3,130,
  11,3
 },
 {
  1,129,
  8,136,
  3,130,
  11,3
 }
}

-- the moon: its sprite, its
-- place on the screen and,
-- for each level, its line
-- (in the hall of level 8 it
-- is behind the windows)
moon=8
moon_x=106
moon_y=split"1,1,1,1,1,1,1,23"

-- the stars: x, y, colour
stars={
 6,5,7,
 20,11,6,
 33,3,7,
 47,9,13,
 58,4,6,
 70,12,7,
 84,6,6,
 96,10,13,
 15,2,13,
 125,13,6
}

-- the haze of each level:
-- first line, last line,
-- pattern.
-- the wood has none, the mire
-- a low mist.
-- in level 8 it is the vault
-- of the hall, every pixel.
hazes={
 {
  64,71,0xa0a0,
  72,87,0xa5a5
 },
 {
  64,71,0xa0a0,
  72,87,0xa5a5
 },
 {},
 {
  74,79,0x8000,
  80,83,0x8020,
  84,87,0xa0a0
 },
 {},
 {},
 {},
 {
  0,15,0xffff
 }
}
-- its colour over colour 1
haze_colour=0x31

-- the theme of the game: its
-- first music pattern; and
-- tom's theme
theme=0
tom_theme=8

-- the sound effects: for each
-- one its sound, its first
-- note, how many notes
fx={
 56,22,10,
 60,22,6,
 60,0,8,
 60,8,7,
 55,23,9,
 57,20,11,
 57,0,20,
 56,0,22,
 59,18,13,
 55,0,23,
 59,0,18,
 58,0,19,
 58,19,9,
 60,15,7,
 57,31,1
}
-- their numbers
fx_jump=4
fx_flap=2
fx_moth=4
fx_change=7
fx_heirloom=8
fx_lantern=9
fx_gate=10
fx_toll=11
fx_hurt=6
fx_blow=3
fx_struck=5
fx_growl=12
fx_tom_hit=13
fx_tom_land=14
-->8
-- dreadcastle 1.0.1
-- oscar the vampire is out in
-- the night, in the village of
-- mortals.
-- he walks and jumps.
-- he turns into a bat, and
-- flies.
-- he takes the three heirlooms
-- of a level, and its gate
-- opens. a level has its night.
-- the enemies hurt him.
-- so do the brambles and the
-- will-o'-the-wisps.
-- in the wood he finds the
-- staff of the count, and
-- strikes the enemies with it.
-- there are eight levels, from
-- the village to the throne
-- tower of dreadcastle.
-- behind the last door tom
-- darkfang waits in his arena.
-- at dawn the game is over. the
-- game begins from its title
-- and comes back to it: see the
-- last tab, the states.
-- left and right: he walks
-- o (the z key): he jumps
-- x: a blow of the staff
-- up and x: he is a bat
-- o: a beat of his wings
-- down: he dives
-- down and x: oscar again

-- the card with the name of a
-- level stays for a second
card_frames=60

function _init()
 -- black is a colour here,
 -- pink (14) is left out
 palt(0,false)
 palt(14,true)
 -- a button held down counts
 -- once: btnp never repeats
 poke(0x5f5c,255)
 tick=0 -- counts the frames
 read_store()
 read_breeds()
 -- the best points of the
 -- games played before
 cartdata("dreadcastle")
 best=dget(0)
 show_title()
end

-- a new game: no points yet,
-- and the first level.
-- oscar has no staff.
-- he plays: state 0.
function new_game()
 state=0
 score=0
 o_staff=false
 enter(first)
end

-- level n begins.
-- its card comes on the screen,
-- and behind it the level is
-- opened.
-- the theme of the game plays
-- from its beginning.
function enter(n)
 start_music()
 arena=false
 to_level,card=n,card_frames
end

function _update60()
 -- from 0 to 19, and again:
 -- for the pictures that move
 tick=(tick+1)%20
 if card>0 then
  -- the card is on the screen
  -- and the game waits, while
  -- the level is opened.
  -- it takes two frames: first
  -- its tiles, then its map.
  -- the arena has its own card:
  -- see tom.
  card-=1
  local n=card_frames-card
  if arena then
   arena_card(n)
  elseif n==1 then
   open_tiles(to_level)
  elseif n==2 then
   open_map(to_level)
  elseif state==1 then
   -- the third frame of the
   -- title's card
   title_on()
  end
  return
 end
 -- not playing: the turn of
 -- the state
 if state>0 then
  return state_turn()
 end
 update_oscar()
 move_enemies()
 hit_enemies()
 if (arena) fight_tom()
 touch_things()
 tick_night()
 follow()
 flicker()
end

function _draw()
 if card>0 then
  draw_card()
  return
 end
 cls(1)
 sky()
 -- the level begins under
 -- the sky
 camera(cam,-sky_h)
 draw_level()
 -- the title shows its level
 -- without the things in it
 if state!=1 then
  draw_things()
  draw_moths()
  draw_enemies()
 end
 if (arena) draw_tom()
 -- at dawn oscar goes in a
 -- puff of smoke
 if (not gone) draw_oscar()
 camera()
 -- over the level: the lines
 -- of the title, or the hud
 -- and the words of a state
 if state==1 then
  draw_title()
 else
  draw_hud()
  draw_words()
 end
end

-- the card: the number and the
-- name of the level, on black.
-- for the arena, tom's name.
function draw_card()
 cls()
 -- the title's card is black
 if (state==1) return
 if arena then
  centre(tom_name,57,10)
  return
 end
 centre("level "..to_level,
  52,10)
 centre(names[to_level],62,7)
end

-- a text in the middle of a
-- line of the screen
function centre(s,y,c)
 print(s,64-#s*2,y,c)
end
-->8
-- the level: its map, the sky
-- and the camera.
-- its tiles, what they are for
-- the game and its map come out
-- of the store.

sky_h=16    -- lines of sky
-- the camera keeps oscar
-- between these two columns
-- of the screen
zone_l=52
zone_r=68
cam_max=896 -- 128 tiles wide
-- the row of the map of what
-- hurts and flickers: it is
-- on the ground
hazard_row=8

-- the store is the part of the
-- cartridge where tiles and
-- maps are kept packed, one
-- block after the other. it
-- begins with the place where
-- each block starts
store=0x600
-- the tiles are opened in the
-- sheet, from sprite 64 on;
-- the map where maps are; the
-- flags of the tiles, a byte
-- each, where flags are
sheet=0x600
map_at=0x2000
map_size=1408 -- 128 x 11
flag_at=0x3040
flag_size=96
-- a sheet is packed a tile
-- after the other: it is
-- opened here first
aside=0x9000
starts={}

-- read where the blocks start
function read_store()
 for i=0,blocks do
  starts[i]=%(store+i*2)
 end
end

-- block n of the store, opened
-- at address d: size bytes.
-- reload takes it from the
-- cartridge: the memory may
-- have been written over
function fetch(n,d,size)
 reload(0x8000,store+starts[n],
  starts[n+1]-starts[n])
 expand(0x8000,d,size)
end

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

-- the tiles of level n, out of
-- the store into the sheet,
-- and their flags: they are
-- the block after the tiles
function open_tiles(n)
 local t=tiles_of[n]
 -- the tiles are packed one
 -- after the other: opened
 -- aside, the 8 rows of each
 -- tile go to their place, 4
 -- bytes at a time
 fetch(t,aside,sheet_size)
 local a=aside
 for y=sheet,sheet+sheet_size
  -512,512 do
  for x=y,y+60,4 do
   for i=x,x+448,64 do
    poke4(i,$a)
    a+=4
   end
  end
 end
 fetch(t+1,flag_at,flag_size)
end

-- level n: its moon and the
-- colours of its night, then
-- oscar.
-- its things, whole again.
-- its map, whole again, and its
-- night from the beginning.
function open_map(n)
 level=n
 moon_at,moon_top=moon_x,
  moon_y[n]
 fetch(first_map+n,map_at,
  map_size)
 read_things(lists[n])
 new_night()
 for i=0,15 do
  pal(i,i,1)
 end
 local s=swaps[n]
 for i=1,#s,2 do
  pal(s[i],s[i+1],1)
 end
 start_level()
end

-- oscar at the start of the
-- level, the camera on him, his
-- health full.
-- the moths he ate stay eaten.
-- if he has lit the lantern, he
-- starts there. what he took
-- stays taken, and the night
-- goes on.
-- in the arena he starts by its
-- wall, and tom from the
-- beginning.
function start_level()
 health=health_full
 if arena then
  new_oscar(arena_x,start_y)
  reset_tom()
 elseif lit then
  new_oscar(lamp%128*8,
   lamp\128*8+16)
 else
  new_oscar(start_x,start_y)
 end
 cam=mid(0,o_x-60,cam_max)
 reset_enemies()
end

-- the camera follows oscar when
-- he leaves the zone, one pixel
-- a frame.
-- the arena is the end of the
-- level, one screen wide: there
-- it stays.
function follow()
 if arena then
  cam=cam_max
  return
 end
 local sx=o_x\1-cam
 if sx>zone_r then
  cam=min(cam+1,cam_max)
 elseif sx<zone_l then
  cam=max(cam-1,0)
 end
end

-- the tiles that flicker (the
-- will-o'-the-wisps) have flag
-- 5, and their four pictures
-- are side by side in the
-- sheet, from a sprite that 4
-- divides. every five frames
-- each one on the screen takes
-- its next picture; its column
-- says which it starts from,
-- so that no two side by side
-- are alike
function flicker()
 for c=cam\8,cam\8+16 do
  local m=mget(c,hazard_row)
  if fget(m,5) then
   mset(c,hazard_row,m\4*4+
    (tick\5+c+c\2)%4)
  end
 end
end

-- the stars and the moon stay
-- where they are
function sky()
 for i=1,#stars,3 do
  pset(stars[i],stars[i+1],
   stars[i+2])
 end
 -- the haze. in the village the
 -- blue turns purple towards
 -- the roofs.
 -- the wood has none; the mire
 -- has a low mist.
 -- in the hall of level 8 the
 -- haze is the vault: it covers
 -- the stars.
 local h=hazes[level]
 for i=1,#h,3 do
  fillp(h[i+2])
  rectfill(0,h[i],127,h[i+1],
   haze_colour)
 end
 fillp()
 -- the moon, where this level
 -- has it.
 -- in the hall of level 8,
 -- lower, behind the windows.
 -- on the title it has a place
 -- of its own.
 spr(moon,moon_at,moon_top,2,2)
end

-- the 17 columns of the map
-- that the camera sees
function draw_level()
 map(cam\8,0,cam\8*8,0,17,11)
end
-->8
-- the things of a level: its
-- moths.
-- its heirlooms, its lantern,
-- its gate, and its night.
-- the staff, in the level that
-- has it.
-- the things are written in the
-- code, one on each line: what,
-- column, row. each is kept as
-- the number of its tile: its
-- column, and 128 more for each
-- row.

-- the first of the six
-- pictures of the heirlooms,
-- and the lantern when lit
relic_pic=32
lamp_pic=38
-- how near oscar's middle must
-- be to the middle of a thing
reach=6
-- the night of a level: 16
-- steps of 450 frames each, two
-- minutes. the last two are its
-- end.
-- each of the two begins with
-- the bell.
night_steps=16
night_step=450
toll_steps=2

function read_things(text)
 relics,moths={},{}
 enemies={}
 -- false: no staff in this
 -- level
 staff=false
 -- got: the heirlooms he has
 -- taken; found: how many;
 -- lit: the lantern
 got,found,lit={},0,false
 local lines=split(text,"\n")
 for l in all(lines) do
  local t=split(l)
  if (#t==6) add(enemies,t)
  if #t==3 then
   local tile=t[2]+t[3]*128
   if t[1]=="relic" then
    add(relics,tile)
   elseif t[1]=="moth" then
    add(moths,tile)
   elseif t[1]=="lantern" then
    lamp=tile
   elseif t[1]=="gate" then
    gate=tile
   elseif t[1]=="staff" then
    staff=tile
   end
  end
 end
end

-- is oscar on this tile? his
-- body across its lines, his
-- middle near its middle
function on_tile(t)
 local y,f=t\128*8,o_y\1
 return f>y and f-o_h<y+8 and
  abs(o_x\1-t%128*8)<reach
end

-- what oscar touches in this
-- frame
function touch_things()
 for i=1,#relics do
  if not got[i] and
   on_tile(relics[i]) then
   got[i]=true
   found+=1
   score+=relic_score
   effect(fx_heirloom)
   -- with the last one the
   -- gate opens
   if found==#relics then
    open_gate()
   end
  end
 end
 -- the staff: he takes it,
 -- and keeps it
 if staff and not o_staff and
  on_tile(staff) then
  o_staff=true
 end
 -- the lantern: his middle in
 -- its column, his feet not
 -- above it
 local col=(o_x\1+sensor)\8
 if not lit and
  col==lamp%128 and
  o_y>=lamp\128*8 then
  lit=true
  effect(fx_lantern)
 end
 -- the open gate: his middle in
 -- one of its two columns, his
 -- feet under its top.
 -- the night left is then
 -- counted (state 2).
 -- the gate of the last level
 -- is the door of the throne
 -- room: behind it, the arena.
 local d=col-gate%128
 if found==#relics and
  d>=0 and d<2 and
  o_y\1>gate\128*8 then
  if level==levels then
   enter_arena()
  else
   stop_game(2,clear_song)
  end
 end
end

-- the gate opens: its doors,
-- two columns of three tiles,
-- leave the map
function open_gate()
 effect(fx_gate)
 for i=0,5 do
  mset(gate%128+i%2,
   gate\128+i\2,0)
 end
end

-- which of the six pictures is
-- heirloom i of this level:
-- level 1 has the first three,
-- level 2 the others, and so
-- on
function relic_of(i)
 return relic_pic+
  (level*3+i-4)%6
end

function draw_things()
 for i=1,#relics do
  if not got[i] then
   local r=relics[i]
   -- it goes a pixel up and
   -- down as the night goes
   -- by
   spr(relic_of(i),r%128*8,
    r\128*8-night_time\20%2)
  end
 end
 -- the lantern, lit, over the
 -- dark one of the map
 if lit then
  spr(lamp_pic,lamp%128*8,
   lamp\128*8)
 end
 -- the staff, until he has it
 if staff and not o_staff then
  spr(staff_pic,staff%128*8,
   staff\128*8)
 end
end

-- the night of a level begins:
-- all its steps, and the
-- frames of the first one
function new_night()
 night=night_steps
 night_time=night_step
end

-- a frame of the night goes by.
-- at the end of a step there is
-- one step less.
-- with none left it is dawn and
-- the game is over (state 4).
-- in the last steps the bell
-- tolls.
function tick_night()
 night_time-=1
 if (night_time>0) return
 night_time=night_step
 night-=1
 if night==0 then
  keep_best()
  stop_game(4,dawn_song)
 elseif night<=toll_steps then
  effect(fx_toll)
 end
end
-->8
-- enemies.lua: the enemies of a
-- level, and what happens when
-- one of them touches oscar.
-- the brambles touch him the
-- same way.

look_frames=19 -- a watchman
               -- looks behind
step_frames=10 -- one picture
jump_up=0x1.4  -- a cat's jump
jump_across=0x0.6b
jump_pull=0x0.0b -- its weight
near_l=-128 -- from the screen:
near_r=256  -- farther, it waits
hit_damage=2   -- notches lost
safe_frames=60 -- he blinks
stun_frames=19 -- no buttons
knock_x=0x0.d5 -- thrown back
knock_y=0x0.d5 -- and up
bat_knock_x=0x0.a -- as a bat
bat_knock_y=0x0.6b

-- the kinds of enemy, each
-- under its name
function read_breeds()
 breed={}
 local lines=split(breeds,"\n")
 for l in all(lines) do
  local t=split(l)
  breed[t[1]]=t
 end
end

-- an enemy where it starts
function place(e)
 e.x,e.y=e[2],e[5]
 e.vx,e.vy=0,0
 e.d=e[6]*2-1 -- -1: left
 e.t=0   -- counts its frames
 e.pic=0 -- its picture: 0, 1
 e.air=false -- is it jumping?
 -- struck by the staff it is
 -- gone, after a puff of smoke
 e.gone=false
 e.puff=0
end

-- every enemy back where it
-- starts, at the pace of the
-- level
function reset_enemies()
 walk_pace,fly_pace,cat_wait,
  cat_reach,sight=
  unpack(pace[level])
 foreach(enemies,place)
end

-- far from the screen an enemy
-- waits; near, it moves as its
-- kind does. one that is gone
-- has only its smoke
function move_enemies()
 for e in all(enemies) do
  local d=e.x\1-cam
  e.far=d<near_l or d>=near_r
  if e.gone then
   if (e.puff>0) e.puff-=1
  elseif not e.far then
   local how=breed[e[1]][2]
   if how=="jumper" then
    hop(e)
   else
    walk(e,how)
   end
  end
 end
end

-- who walks and who flies: to
-- and fro between two limits
function walk(e,how)
 local v=fly_pace
 if how=="patrol" then
  v=walk_pace
  if e.t%look_frames==0 then
   -- is oscar behind it, as
   -- far as it sees? it turns
   local dx=o_x\1+4-e.x\1
   if (e.d>0) dx=-dx-1
   if dx>=0 and dx<sight then
    e.d=-e.d
   end
  end
 end
 e.x+=e.d*v
 if e.d>0 then
  if e.x\1>=e[4] then
   e.x,e.d=e[4],-1
  end
 elseif e.x\1<=e[3] then
  e.x,e.d=e[3],1
 end
 e.t+=1
 if how=="flyer" then
  e.y=e[5]+wave[e.t%#wave+1]
 end
 e.pic=e.t\step_frames%2
end

-- who jumps: sitting, it looks
-- at oscar and waits; then, if
-- he is near, it jumps at him
-- and comes down on the first
-- place to stand
function hop(e)
 local ex,ox=e.x\1,o_x\1+4
 if not e.air then
  e.d=1
  if (ox<ex) e.d=-1
  if e.t>0 then
   e.t-=1
   return
  end
  e.t=cat_wait
  if abs(ox-ex)<cat_reach then
   e.vx=e.d*jump_across
   e.vy=-jump_up
   e.air=true
   e.pic=1
  end
  return
 end
 e.x+=e.vx
 if e.vx>=0 then
  if e.x\1>=e[4] then
   e.x,e.vx=e[4],0
  end
 elseif e.x\1<=e[3] then
  e.x,e.vx=e[3],0
 end
 local old=e.y\1
 e.vy=min(e.vy+jump_pull,
  fall_max)
 e.y+=e.vy
 if e.vy>=0 then
  local floor=surface(e.x\1,
   old,e.y\1)
  if floor then
   e.y=floor
   e.vx,e.vy=0,0
   e.air=false
   e.pic=0
   e.t=cat_wait
  end
 end
 -- out of the level: back
 -- where it starts
 if (e.y>=bottom) place(e)
end

-- is there a bramble in pixel
-- column x, in one of the
-- lines of his body? brambles
-- are the tiles with flag 4
function thorns(x)
 local feet=o_y\1
 for y=feet-o_h,feet-1 do
  local tile=mget(x\8,y\8)
  if (fget(tile,4)) return true
 end
end

-- first his blow, if there is
-- one.
-- while he blinks nothing
-- touches him.
-- else the brambles, at his
-- right or at his left.
-- else the first enemy, from
-- the last, whose box is over
-- his body.
function hit_enemies()
 strike()
 if o_safe>0 then
  o_safe-=1
  return
 end
 local x=o_x\1
 if thorns(x+body_r) then
  hurt(true)
  return
 elseif thorns(x+body_l) then
  hurt(false)
  return
 end
 local ox,feet=x+4,o_y\1
 for i=#enemies,1,-1 do
  local e=enemies[i]
  local b=breed[e[1]]
  local dy=e.y\1-feet
  if not e.far and
   not e.gone and
   abs(e.x\1-ox)<=b[5] and
   dy<b[6] and
   dy>=b[7]-o_h then
   hurt(e.x\1>ox)
   return
  end
 end
end

-- a touch: he loses health and
-- blinks. the bat turns back
-- into oscar if there is room;
-- else he is thrown back, away
-- from what hurt him. no
-- health left: as after a fall
function hurt(from_right)
 effect(fx_hurt)
 health=max(health-hit_damage,0)
 o_safe=safe_frames
 if o_puff==0 then
  if o_bat and can_change() then
   change()
  else
   o_vx,o_vy=knock_x,-knock_y
   if o_bat then
    o_vx=bat_knock_x
    o_vy=-bat_knock_y
   end
   if (from_right) o_vx=-o_vx
   o_ground=false
   o_stun=stun_frames
  end
 end
 if (health==0) start_level()
end

function draw_enemies()
 for e in all(enemies) do
  local b=breed[e[1]]
  local p=b[3]+e.pic*b[4]
  local x,f=e.x-4,e.d<0
  if e.gone then
   -- its smoke, as large as
   -- oscar's, around its middle
   if e.puff>0 then
    p=puff_pic+
     (puff_frames-e.puff)\5
    local y=e.y-b[4]*4
    twin(p,x-4,y-8)
    twin(p,x-4,y,true)
   end
  else
   if b[4]>1 then
    -- two sprites tall
    spr(p,x,e.y-16,1,1,f)
    p+=1
   end
   spr(p,x,e.y-8,1,1,f)
  end
 end
end
-->8
-- the staff of the count. oscar
-- finds it in the wild wood
-- and keeps it. x: a blow. the
-- staff goes up, then across,
-- then down, four frames each:
-- while it is across it
-- strikes the enemies in front
-- of him

blow_frames=12
-- it strikes while the frames
-- left of the blow are from
-- strike_first to strike_last
strike_first=8
strike_last=5
-- how far the staff reaches
-- past the touch of an enemy;
-- its lines, counted up from
-- his feet
strike_reach=9
strike_up=8
strike_down=3
-- its pictures: slanting (in
-- the ground, up and down),
-- across, upright in his hand
staff_pic=44
swing_pic=45
held_pic=46

-- the blow strikes every enemy
-- that the staff reaches: it
-- goes up in smoke, and is
-- worth points
function strike()
 if o_blow<strike_last or
  o_blow>strike_first then
  return
 end
 local ox,feet=o_x\1+4,o_y\1
 for e in all(enemies) do
  local b=breed[e[1]]
  -- how far in front of him
  -- it is, and how much lower
  local dx=(e.x\1-ox)*o_face
  local dy=e.y\1-feet
  if not e.gone and
   not e.far and dx>=0 and
   dx<=b[5]+strike_reach and
   dy<=b[6]-strike_down and
   dy>=b[7]-strike_up then
   e.gone=true
   e.puff=puff_frames
   score+=struck_score
   effect(fx_struck)
  end
 end
end

-- the staff in his hand:
-- upright; in a blow up over
-- his shoulder, across, down.
-- dx: how far in front of
-- oscar its picture is; dy:
-- how far over his feet;
-- fx, fy: turned over
function draw_staff()
 local p,dx,dy=held_pic,7,8
 local fx,fy=o_face<0,false
 if o_blow>strike_first then
  p,dx,dy=staff_pic,3,15
  fx=not fx
 elseif o_blow>=strike_last then
  p,dy=swing_pic,9
 elseif o_blow>0 then
  p,fy=staff_pic,true
 end
 spr(p,o_x+o_face*dx,o_y-dy,
  1,1,fx,fy)
end
-->8
-- tom darkfang, the boss of the
-- game, in his throne room: the
-- arena, behind the door of
-- level 8. he waits, growls,
-- then leaps at oscar or
-- charges, in turn. the staff
-- hurts him only while he is
-- still, once after each leap
-- or charge. eight blows, and
-- he runs away through the
-- window over his throne.
-- t_x is the left edge of his
-- picture, t_y the line under
-- his feet

-- the numbers of the fight:
-- change them to change it.
-- times are frames, speeds
-- pixels a frame
tom_span=11 -- his touch: how
tom_up=16   -- near, how high
-- his left edge goes from the
-- left end of the arena, where
-- oscar comes in, to here
arena_r=1000
tom_wait=60  -- at the start
tom_growl=48 -- the warning
growl_fast=29
tom_land=24  -- after a leap
tom_daze=72  -- at the wall
daze_fast=48
tom_hits=8   -- blows he takes
-- with so many left, or fewer,
-- he is faster: the numbers
-- with "fast" in their names
hits_fast=4
-- the leap: how fast up, his
-- weight, how far at most
leap_up=0x2.8
leap_pull=0x0.2155
leap_far=80
-- a leap lasts 38 frames: this
-- much of the way in each one
leap_time=0x0.06bc
-- the charge: faster by this
-- much every frame, up to this
charge_add=0x0.0b1c
charge_max=0x1.4
charge_fast=0x1.aaab
tom_flash=19 -- struck: white
tom_yelp=60  -- beaten: a yelp
-- then back to the throne; a
-- hop onto its dais, this
-- high; a moment there; up and
-- out; and the game waits
run_back=0x1.0aab
hop_up=0x2.4aab
dais_top=3
tom_still=19
up_speed=0x1.aaab
tom_gone=90
tom_score=500 -- 5000 points

-- through the door of the
-- throne room: the card of the
-- arena.
-- the music stops.
function enter_arena()
 arena,card=true,card_frames
 music(-1)
end

-- behind that card, in its
-- first frame his pictures come
-- out of the store, into the
-- rows of the sheet that no
-- place uses; in the next oscar
-- and tom take their places.
-- and his theme begins.
function arena_card(n)
 if n==1 then
  fetch(tom_block,tom_at,
   tom_size)
 elseif n==2 then
  start_level()
  music(tom_theme,0,7)
 end
end

-- tom at the start of the
-- fight: in front of his
-- throne, all his hits left
function reset_tom()
 t_x,t_y=tom_x0,start_y
 t_vx,t_vy=0,0
 t_face,t_pic=-1,0
 -- what he is doing (1: he
 -- waits) and for how long
 t_state,t_time=1,tom_wait
 t_hits,t_flash=tom_hits,0
 -- his next move is a leap;
 -- the staff can hurt him
 t_leap,t_safe=true,false
end

-- how far oscar's middle is
-- from tom's: under 0, oscar
-- is on his left
function tom_dx()
 return o_x\1-t_x\1-8
end

-- he growls: the warning. with
-- few hits left it is shorter
function growl()
 t_state=2
 t_time=t_fast and growl_fast
  or tom_growl
 effect(fx_growl)
end

-- a frame of the fight. what
-- he is doing is t_state:
-- 1 he waits  2 he growls
-- 3 landed    4 dazed
-- 5 a leap    6 a charge
-- 7 and more: beaten
function fight_tom()
 if (t_flash>0) t_flash-=1
 t_fast=t_hits<=hits_fast
 t_time-=1
 if t_state<3 then
  -- waiting or growling, he
  -- looks at oscar
  t_face=sgn(tom_dx())
  t_pic=t_state-1
  if t_time<=0 then
   if t_state==1 then
    growl()
   else
    -- a leap and a charge in
    -- turn; from now the
    -- staff can hurt him again
    t_safe=false
    t_state,t_vx=6,0
    if t_leap then
     -- up, and across as far
     -- as oscar is
     t_state,t_vy=5,-leap_up
     t_vx=mid(-leap_far,
      tom_dx(),leap_far)
      *leap_time
    end
    t_leap=not t_leap
   end
  end
 elseif t_state<5 then
  -- landed or dazed: still,
  -- then he growls again
  t_pic=t_state==3 and 0 or 4
  if (t_time<=0) growl()
 elseif t_state==5 then
  -- the leap: his weight
  -- pulls him to the floor
  t_pic=3
  t_x=mid(arena_x,t_x+t_vx,
   arena_r)
  t_vy+=leap_pull
  t_y+=t_vy
  if t_y>=start_y then
   t_y=start_y
   t_state,t_time=3,tom_land
   effect(fx_tom_land)
  end
 elseif t_state==6 then
  -- the charge, the way he
  -- looks, faster and faster:
  -- at the wall he is dazed
  local top=t_fast and
   charge_fast or charge_max
  t_vx=mid(-top,
   t_vx+t_face*charge_add,top)
  t_x+=t_vx
  t_pic=2+tick\5%2
  if t_x<=arena_x or
   t_x>=arena_r then
   t_x=mid(arena_x,t_x,
    arena_r)
   t_state=4
   t_time=t_fast and
    daze_fast or tom_daze
  end
 else
  tom_runs()
 end
 strike_tom()
 touch_tom()
end

-- the blow of the staff hurts
-- him only while he is still,
-- once after each leap or
-- charge. tom must be in
-- front of oscar, as near as
-- his touch and the staff
-- together, and the staff not
-- over his head
function strike_tom()
 local dx=-tom_dx()*o_face
 if t_state<5 and
  not t_safe and
  o_blow>=strike_last and
  o_blow<=strike_first and
  dx>=0 and
  dx<=tom_span+strike_reach
  and o_y\1-strike_down>=
  t_y-tom_up then
  t_safe=true
  t_hits-=1
  t_flash=tom_flash
  effect(fx_tom_hit)
  if t_hits==0 then
   -- beaten: he yelps.
   -- his theme stops.
   t_state,t_time=7,tom_yelp
   score+=tom_score
   music(-1)
  end
 end
end

-- his touch, as an enemy's:
-- his box (tom_span on either
-- side of his middle, tom_up
-- lines up from his feet) over
-- oscar's body. not while
-- oscar blinks, and not when
-- tom is beaten
function touch_tom()
 local dx=tom_dx()
 local dy=t_y\1-o_y\1
 if o_safe==0 and
  t_state<7 and
  abs(dx)<=tom_span and
  dy<tom_up and dy>=-o_h then
  hurt(dx<0)
 end
end

-- beaten: he yelps (7), runs
-- back to his throne (8), hops
-- onto its dais (9), stays
-- there a moment (10), goes up
-- and out of the window, over
-- the first line of the level
-- (11); the game waits (12).
-- then it is won (state 3).
function tom_runs()
 if t_state==7 then
  t_pic=1
  if (t_time<=0) t_state=8
 elseif t_state==8 then
  t_face=sgn(tom_x0-t_x)
  t_x+=t_face*run_back
  t_pic=2+tick\5%2
  if abs(t_x-tom_x0)<2 then
   t_x=tom_x0
   t_state,t_vy=9,-hop_up
  end
 elseif t_state==9 then
  t_pic=3
  t_vy+=leap_pull
  t_y+=t_vy
  local top=start_y-dais_top
  if t_vy>0 and t_y>=top then
   t_y=top
   t_state=10
   t_time=tom_still
  end
 elseif t_state==10 then
  t_pic=0
  if (t_time<=0) t_state=11
 elseif t_state==11 then
  t_pic=3
  t_y-=up_speed
  if t_y<0 then
   t_state,t_time=12,tom_gone
  end
 elseif t_time<=0 then
  stop_game(3,won_song)
 end
end

-- his four colours shown as
-- colour c, or as they are:
-- struck, he flashes white
function tint(c)
 for i in all{2,4,6,8} do
  pal(i,c or i)
 end
end

-- his picture: three sprites
-- wide and three high, the
-- five side by side in the
-- sheet. it is drawn only
-- under the vault, which hides
-- him as he goes out of the
-- window. gone, he is not
-- drawn at all
function draw_tom()
 if (t_state>11) return
 if (t_flash%4>1) tint(7)
 clip(0,sky_h,128,112)
 spr(tom_pic+t_pic*3,t_x,
  t_y-24,3,3,t_face<0)
 clip()
 tint()
end
-->8
-- oscar walks, jumps and falls.
-- as a bat he flies: see bat.
-- there is one oscar: what he
-- is doing is in the variables
-- whose names begin with o_.
-- o_x is the left edge of his
-- picture, o_y the line under
-- his feet

-- the numbers of his moves:
-- change them to change the
-- feel. speeds are pixels a
-- frame: 0x0.a is 160/256
walk_max=0x0.a     -- top speed
walk_accel=0x0.059 -- start
walk_skid=0x0.0de  -- turn
walk_slow=0x0.085  -- let go
jump_speed=0x1.72  -- going up
grav_hold=0x0.0b6  -- o held
grav=0x0.1ba       -- falling
fall_max=0x1.aa    -- top fall
step=2    -- up or down, walking
ceiling=4 -- feet never higher
bottom=88 -- under the level
x_max=1016

-- his body, for the solid
-- blocks: from body_l to body_r
-- across his picture, body_h
-- lines up from his feet
body_l=1
body_r=6
body_h=10
-- the column under his feet
sensor=4

-- his pictures in the sheet
stand_pic=1
walk_pics=split"2,3,4,3"
jump_pic=5
fall_pic=6

-- oscar, standing at x,y
function new_oscar(x,y)
 o_x,o_y=x,y
 o_vx,o_vy=0,0    -- his speed
 o_face=1         -- -1: left
 o_ground=true    -- not in air
 o_anim=0         -- his steps
 o_pic=stand_pic
 o_h=body_h       -- his height
 o_stun=0 -- frames thrown back
 o_safe=0 -- frames blinking
 o_blow=0 -- frames of a blow
 new_bat()
end

-- one frame of oscar
function update_oscar()
 -- a frame of the blow goes by
 if (o_blow>0) o_blow-=1
 -- up and x held together: he
 -- turns into a bat. down and
 -- x: he is a vampire again.
 -- once for each time the two
 -- buttons come together
 local both=held(5) and held(2)
 if o_bat then
  both=held(5) and held(3)
 end
 local pushed=both and
  not o_both
 o_both=both
 if o_puff>0 then
  -- in the smoke: he waits
  o_puff-=1
 elseif pushed and
  can_change() then
  change()
 elseif o_bat then
  move_bat()
 else
  move_vampire()
 end
 -- into a pit: back to the
 -- start.
 -- or to the lantern, if he has
 -- lit it.
 if (o_y>=bottom) start_level()
 -- on a surface the energy
 -- of the flight comes back
 if o_ground then
  o_energy=min(energy_full,
   o_energy+recharge)
 end
 animate()
 if (o_stun>0) o_stun-=1
end

-- a button: is it held down,
-- and was it pressed just now?
-- thrown back by an enemy, he
-- has no buttons.
function held(b)
 return o_stun==0 and btn(b)
end

function pressed(b)
 return o_stun==0 and btnp(b)
end

-- left and right: 1, -1 or 0.
-- he looks where he is pushed.
-- in a blow, on the ground, he
-- stays as he is.
function push_across()
 if o_blow>0 and o_ground then
  return 0
 end
 local push=0
 if (held(0)) push=-1
 if (held(1)) push=1
 if (push!=0) o_face=push
 return push
end

-- one frame of the vampire
function move_vampire()
 -- x, the staff in his hand: a
 -- blow, if there is not one
 -- already
 if o_staff and o_blow==0 and
  pressed(5) then
  o_blow=blow_frames
  effect(fx_blow)
 end
 o_vx=speed_step(o_vx,
  push_across(),walk_accel,
  walk_skid,walk_slow,walk_max)
 move_x()

 local sx=o_x\1+sensor
 local feet=o_y\1
 if o_ground then
  if pressed(4) and
   o_blow==0 then
   -- the jump.
   -- not in a blow.
   o_vy=-jump_speed
   o_ground=false
   effect(fx_jump)
  else
   -- the surface he walks on
   -- goes up or down a little:
   -- he follows it
   local floor=surface(sx,
    feet-step,feet+step)
   if floor then
    o_y=floor
   else
    -- he walked off the edge
    o_ground=false
    o_vy=0
   end
  end
 end
 if not o_ground then
  -- in the air. going up with
  -- o held he is lighter: a
  -- long press, a high jump
  local pull=grav
  if o_vy<0 and held(4) then
   pull=grav_hold
  end
  o_vy=min(o_vy+pull,fall_max)
  o_y+=o_vy
  if o_vy<0 then
   if o_y<ceiling then
    o_y=ceiling
    o_vy=0
   else
    bump_head()
   end
  else
   -- coming down: a surface
   -- between where his feet
   -- were and where they are
   local floor=surface(sx,
    feet,o_y\1)
   if floor then
    o_y=floor
    o_vy=0
    o_ground=true
   end
  end
 end
end

-- one frame of speed. push is
-- 1 (right), -1 (left) or 0
function speed_step(v,push,
  accel,skid,slow,top)
 if push==0 then
  -- let go: he slows down
  if (v>0) return max(v-slow,0)
  return min(v+slow,0)
 end
 -- s is his speed the way he
 -- pushes: below zero, he is
 -- still going the other way
 local s=v*push
 if s<0 then
  s+=skid
 else
  s+=accel
 end
 return min(s,top)*push
end

-- across: the edges of the
-- level, then the solid blocks
function move_x()
 o_x+=o_vx
 if o_x<0 or o_x>x_max then
  o_x=mid(0,o_x,x_max)
  o_vx=0
 end
 -- his body in a solid block:
 -- out of it, and he stops
 local r=o_x\1+body_r
 local l=o_x\1+body_l
 if blocked(r,o_h) then
  o_x=r\8*8-body_r-1
  o_vx=0
 elseif blocked(l,o_h) then
  o_x=l\8*8+8-body_l
  o_vx=0
 end
end

-- is that pixel of the level
-- in a solid block?
function solid(x,y)
 return fget(mget(x\8,y\8),0)
end

-- is there a solid block in
-- pixel column x, in one of
-- the h lines over his feet?
function blocked(x,h)
 local feet=o_y\1
 for y=feet-h,feet-1 do
  if (solid(x,y)) return true
 end
end

-- going up: his head in a solid
-- block stops him just under it
function bump_head()
 local head=o_y\1-o_h
 local x=o_x\1
 if solid(x+body_l,head) or
  solid(x+body_r,head) then
  o_y=head\8*8+8+o_h
  o_vy=0
 end
end

-- the surface in pixel column x
-- between line y0 and line y1,
-- from the top: its line, or
-- nothing
function surface(x,y0,y1)
 for row=y0\8,min(y1\8,10) do
  local tile=mget(x\8,row)
  local top=row*8
  if fget(tile,2) then
   -- a slope up to the right
   top+=7-x%8
  elseif fget(tile,3) then
   -- a slope down to the right
   top+=x%8
  end
  if top>=y0 and top<=y1 and
   (fget(tile,0) or
   fget(tile,1)) then
   return top
  end
 end
end

-- his picture: standing, four
-- steps, going up, coming down.
-- the smoke; the bat.
function animate()
 if o_puff>0 then
  -- three pictures of smoke
  o_pic=puff_pic+
   (puff_frames-o_puff)\5
 elseif o_bat then
  animate_bat()
 elseif not o_ground then
  o_pic=fall_pic
  if (o_vy<0) o_pic=jump_pic
 elseif o_vx==0 then
  o_pic=stand_pic
 else
  -- a new picture every four
  -- pixels he walks
  o_anim+=abs(o_vx)
  o_anim%=16
  o_pic=walk_pics[o_anim\4+1]
 end
end

function draw_oscar()
 -- just hurt, he blinks
 if (o_safe%10>=5) return
 if o_puff>0 then
  -- a quarter of a cloud,
  -- four times
  twin(o_pic,o_x-4,o_y-16)
  twin(o_pic,o_x-4,o_y-8,true)
 elseif o_bat then
  -- half a bat, twice
  twin(o_pic,o_x-4,o_y-8)
 else
  -- two sprites, one over the
  -- other; turned over when he
  -- faces left
  spr(o_pic,o_x,o_y-16,1,2,
   o_face<0)
  if (o_staff) draw_staff()
 end
end
-->8
-- oscar the bat.
-- up and x: a puff of smoke,
-- and he is a bat. o: a beat
-- of his wings. down: he dives.
-- down and x: a vampire again.
-- every beat costs energy: it
-- comes back on a surface, and
-- with the moths he eats

-- the numbers of the flight.
-- speeds are pixels a frame
puff_frames=14   -- in the smoke
flap_speed=0x0.bb  -- a beat, up
bat_grav=0x0.0b2   -- falling
bat_fall=0x0.85    -- top fall
bat_dive=0x0.164   -- down held
dive_max=0x1.4     -- top dive
fly_max=0x0.a      -- top speed
fly_accel=0x0.06f  -- start
fly_turn=0x0.0b2   -- turn
fly_drag=0x0.043   -- let go
bat_top=7 -- feet never higher
bat_h=6   -- lines of his body
bat_mid=5 -- his mouth, up there

-- the energy, counted in beats
energy_full=24 -- a full bar
energy_step=4  -- one notch of 6
flap_cost=1    -- a beat
moth_energy=8  -- a moth
recharge=0x0.06b -- each frame

-- his pictures in the sheet:
-- half a bat each. after a
-- beat: wings down, level, up,
-- level, 5 frames each; then
-- he glides
beat_frames=20
beat_pics=split"12,11,10,11,11"
perch_pic=13
gnam_pic=14
gnam_frames=19 -- he chews
puff_pic=26
moth_pic=29

-- oscar starts as a vampire,
-- with all his energy
function new_bat()
 o_bat=false -- is he a bat?
 o_puff=0    -- frames of smoke
 o_flap=0    -- since the beat
 o_gnam=0    -- frames chewing
 o_energy=energy_full
 -- the two buttons of the
 -- change, as they are now
 o_both=btn(5) and btn(2)
end

-- may he change now? the bat
-- needs room for the body of
-- the vampire, the vampire a
-- notch of energy
function can_change()
 if o_bat then
  local x=o_x\1
  return not (
   blocked(x+body_l,body_h) or
   blocked(x+body_r,body_h))
 end
 return o_energy>=energy_step
end

-- the change: he stops where he
-- is, in a puff of smoke.
-- a blow of the staff ends.
function change()
 o_bat=not o_bat
 o_blow=0
 o_h=body_h
 if (o_bat) o_h=bat_h
 o_puff=puff_frames
 o_flap=beat_frames -- gliding
 o_vx,o_vy,o_gnam=0,0,0
 effect(fx_change)
end

-- one frame of the bat
function move_bat()
 if pressed(4) then
  -- a beat of his wings
  if o_energy<flap_cost then
   -- none left: oscar again
   change()
   return
  end
  o_energy-=flap_cost
  o_vy=-flap_speed
  o_ground=false
  o_flap=0
  effect(fx_flap)
 end
 local push=push_across()
 if o_ground then
  -- perched: he stays there
  eat_moth()
  return
 end
 o_vx=speed_step(o_vx,push,
  fly_accel,fly_turn,
  fly_drag,fly_max)
 move_x()

 local sx=o_x\1+sensor
 local feet=o_y\1
 -- he comes down slowly; with
 -- down held he dives
 local pull=bat_grav
 local top=bat_fall
 if held(3) then
  pull=bat_dive
  top=dive_max
 end
 o_vy=min(o_vy+pull,top)
 o_y+=o_vy
 if o_y<bat_top then
  o_y=bat_top
  o_vy=0
 elseif o_vy<0 then
  bump_head()
 elseif o_vy>0 then
  -- coming down on a surface
  -- he perches
  local floor=surface(sx,
   feet,o_y\1)
  if floor then
   o_y=floor
   o_vy=0
   o_vx=0
   o_ground=true
  end
 end
 eat_moth()
end

-- a moth in the tile where
-- his mouth is: he eats it.
-- a tile has a number: its
-- column, and 128 more for
-- each row. moths is the list
-- of the tiles with a moth:
-- del takes one out, if it is
-- there, and says so
function eat_moth()
 local tile=(o_x\1+sensor)\8+
  (o_y\1-bat_mid)\8*128
 if del(moths,tile) then
  o_energy=min(energy_full,
   o_energy+moth_energy)
  o_gnam=gnam_frames
  score+=moth_score
  effect(fx_moth)
 end
end

-- his picture as a bat
function animate_bat()
 if o_flap<beat_frames then
  o_flap+=1
 end
 if o_gnam>0 then
  -- a moth in his mouth
  o_gnam-=1
  o_pic=gnam_pic
 elseif o_ground then
  o_pic=perch_pic
 else
  o_pic=beat_pics[o_flap\5+1]
 end
end

-- a picture and, beside it,
-- the same picture turned
-- over: half a bat makes a bat
function twin(p,x,y,flip)
 spr(p,x,y,1,1,false,flip)
 spr(p,x+8,y,1,1,true,flip)
end

-- the moths have two pictures
-- and flutter all together
function draw_moths()
 for m in all(moths) do
  spr(moth_pic+tick\10,
   m%128*8,m\128*8)
 end
end
-->8
-- the hud: the three rows at
-- the bottom of the screen.
-- the health.
-- the energy of the bat.
-- the three heirlooms; the
-- night, from the moon to the
-- sun.
-- the level and the points.

-- its first line on the screen
hud_y=104
-- the health: eight notches
health_full=8
-- the points are counted in
-- tens: a moth is worth 10.
-- an heirloom, 500.
-- an enemy struck, 100.
relic_score=50
moth_score=1
struck_score=10
-- its pictures: the heart.
-- the wings.
-- an heirloom not taken yet,
-- the moon, the sun.
heart_pic=39
wings_pic=40
slot_pic=41
night_pic=42
sun_pic=43

-- a bar of n notches from x,y,
-- each w wide and h tall: the
-- first "full" of them have
-- colour c, the others are
-- grey
function bar(full,n,x,y,w,h,c)
 for i=0,n-1 do
  local k,l=c,x+i*(w+1)
  if (i>=full) k=5
  rectfill(l,y,l+w-1,y+h-1,k)
 end
end

function draw_hud()
 local y=hud_y
 rectfill(0,y,127,127,0)
 line(0,y,127,y,2)
 -- the health.
 -- the energy.
 spr(heart_pic,1,y+1)
 bar(health,health_full,
  10,y+3,3,4,8)
 spr(wings_pic,46,y+1)
 bar(o_energy\energy_step,6,
  56,y+3,3,4,13)
 -- the heirlooms: the ones he
 -- has taken, a grey cup for
 -- the others
 for i=1,#relics do
  local p=slot_pic
  if (got[i]) p=relic_of(i)
  spr(p,82+i*10,y+1)
 end
 -- the night: its steps are
 -- blue; the last two, orange.
 -- by then the bell has tolled.
 local c=12
 if (night<=toll_steps) c=9
 spr(night_pic,1,y+9)
 bar(night,night_steps,
  10,y+12,5,3,c)
 spr(sun_pic,108,y+9)
 -- the level and the points.
 -- in the arena, tom's name and
 -- the blows he can still take.
 if arena then
  print(tom_name,2,y+18,10)
  bar(t_hits,tom_hits,
   54,y+18,3,5,8)
 else
  print(level,2,y+18,10)
  print(names[level],10,y+18,
   12)
 end
 print(sub("0000"..score,-5)
  .."0",104,y+18,7)
end
-->8
-- the sound: the music plays on
-- three channels.
-- the effects, on the fourth.

-- the theme of the game, from
-- its first pattern: it goes
-- round by itself. 7 keeps
-- channels 0, 1 and 2 for it
function start_music()
 music(theme,0,7)
end

-- effect n: a piece of a
-- sound, on channel 3, over
-- the music
function effect(n)
 n*=3
 sfx(fx[n-2],3,fx[n-1],fx[n])
end
-->8
-- the states of the game: the
-- title, the count of the
-- night at a gate, the end in
-- the arena, dawn.
-- state says which: 0 oscar
-- plays, 1 the title, 2 the
-- count, 3 tom has fled,
-- 4 dawn

-- the title shows the end of
-- this level, and oscar in
-- front of the castle's door
title_level=7
title_x=988
-- its moon: in the sky
-- between the two towers
title_moon_x=25
title_moon_y=30
credit="by eric a. norton"
-- the count: frames before
-- it, for a step of the night,
-- and after the last step
count_wait=48
count_tick=4
count_end=72
-- a step of the night left is
-- worth 50 points
night_score=5
-- the jingles
clear_song=17
won_song=18
dawn_song=19
-- dawn: the colours of the
-- sky, and the frames of each
dawn=split"1,141,142,9"
dawn_frames=30
-- "press": frames in a colour
blink_frames=38
-- the words of the end
won=split([[
tom darkfang has fled!
dreadcastle is safe,
and grandpa will never know!]],
"\n")

-- the title comes: behind a
-- black card its level opens
function show_title()
 state,arena,gone=1,false,false
 o_staff=false
 to_level,card=title_level,
  card_frames
end

-- its level is open: the big
-- name goes into the sheet,
-- oscar to the door, the moon
-- between the towers; the
-- theme plays
function title_on()
 fetch(logo_block,tom_at,
  tom_size)
 new_oscar(title_x,start_y)
 cam,card,wait=cam_max,0,0
 moon_at,moon_top=
  title_moon_x,title_moon_y
 start_music()
end

-- a button pushed in this
-- frame: o or x. (pressed() is
-- oscar's: it asks for one)
function button()
 return btnp(4) or btnp(5)
end

-- the game stops, in state s,
-- and its jingle plays
function stop_game(s,song)
 state,wait=s,0
 over=count_wait+count_end
 music(song,0,7)
end

-- the turn of a state: the
-- game itself waits
function state_turn()
 wait+=1
 if state==1 then
  if (button()) new_game()
 elseif state==2 then
  if tally() then
   state=0
   enter(level+1)
  end
 elseif state==3 then
  if tally() then
   keep_best()
   if (button()) show_title()
  end
 else
  dawn_turn()
 end
end

-- the night left goes into
-- the points, a step every
-- count_tick frames. true
-- count_end frames after the
-- last step
function tally()
 if wait<count_wait then
  return
 elseif night>0 then
  if wait%count_tick==0 then
   night-=1
   score+=night_score
  end
  over=wait+count_end
 end
 return wait>=over
end

-- the best points stay in the
-- cartridge's own memory
function keep_best()
 if score>best then
  best=score
  dset(0,best)
 end
end

-- dawn: the sky gets lighter,
-- a colour every dawn_frames
-- frames (k is then a whole
-- number). with the last one
-- oscar goes in a puff of
-- smoke; then a button, and
-- the title
function dawn_turn()
 local k=wait/dawn_frames
 if k<=#dawn then
  if (k%1==0) pal(1,dawn[k],1)
  if k==#dawn then
   o_puff=puff_frames
   animate()
  end
 elseif o_puff>1 then
  o_puff-=1
  animate()
 else
  gone=true
  if (button()) show_title()
 end
end

-- the title: the big name
-- over the picture; under it,
-- where the game has its hud:
-- press a button, the best
-- points, who made the game
function draw_title()
 spr(logo_pic,16,0,12,3)
 local y=hud_y
 rectfill(0,y,127,127,0)
 line(0,y,127,y,2)
 press(y+3)
 print("best",42,y+10,10)
 print(sub("0000"..best,-5)
  .."0",62,y+10,7)
 centre(credit,y+17,13)
end

-- "press" and the picture of
-- the x button (\x97): they
-- blink, in two colours
function press(y)
 local c=12
 if (wait\blink_frames%2>0) c=13
 print("press \x97",48,y,c)
end

-- a black band across the
-- level, for the words
function band(y,h)
 rectfill(0,y,127,y+h,0)
 rect(-1,y,128,y+h,2)
end

-- the words of a state
function draw_words()
 if state==2 then
  band(22,14)
  centre("level clear!",27,10)
 elseif state==3 then
  band(18,42)
  centre(won[1],23,10)
  centre(won[2],31,7)
  centre(won[3],39,7)
  if (wait>=over) press(51)
 elseif gone then
  band(22,26)
  centre("the sun has risen!",
   27,7)
  press(39)
 end
end
__gfx__
00000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000eeeeeeeeeeeeeeeeddeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000
00000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000eeeee777777eeeeed8dee6eeeeeee6eeeeeee6eeeeeee6eeeeeee6ee00000000
00000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000eee7777777777eeed88de602eeeee602eeeee602eeeee602eeeee60200000000
00000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000ee677777777777eede88d777eddde777eeeee777eeeee777eddde77700000000
00000000eeeeeeeeee0000eeeeeeeeeeee0000eeee0000eeeeeeeeee00000000ee677767777777eeeed8d707d888d707eeeed707eeeed707d888d70700000000
00000000ee0000eee002200eee0000eee002200ee002200eee0000ee00000000e66776667777777eeeedd870d8d8d870eeddd870eeedd870d8d8d80000000000
00000000e002200e00000000e002200e0000000000000000d002200d00000000e66777677777777eeeeedd7ddededd7ded88dd7deeed8d7ddededd7700000000
000000000000000007700770000000000770077007000070d000000d00000000e66777777666777eeeeeee0deeeeee0dd8d8de0deeeddd0deeeeee0d00000000
0000000007700770070777000770077007077700077777700770077000000000e66777777666777eeeeeeeeeeeeeeeeeeeeeee6eee4e4eeee74e47ee00000000
0000000007077070d787787d07077700d787787dd787787d0707707000000000e66777777666777eeeeeeeeeeeee6666ee66e66677e4e77ee77477ee00000000
00000000d787787ddd7777ddd787787ddd7777dddd7777ddd787787d00000000e66677767777777eeeeeeeeeeee66666e676666e7674767ee76467ee00000000
00000000dd7777dddd8778dddd7777dddd8778dddd8778dddd7777dd00000000ee666766677777eeeeeeeeeee666666667776eeee77477eeee747eee00000000
00000000dd8778dddd8008dddd8778dddd8008dddd8008dded8778de00000000ee666676777777eeeeeeeee6e667767766766eeeee7e7eeeeeeeeeee00000000
00000000dd8008ddddd00ddddd8008ddddd00ddded8008deee8008ee00000000eee6666666666eeeeeee6666e677777de666eeeeeeeeeeeeeeeeeeee00000000
00000000ddd00dddd00ee00eddd00dddd00ee00eee0000eeee0000ee00000000eeeee666666eeeeeeee66677e67777dd66eeeeeeeeeeeeeeeeeeeeee00000000
00000000e00ee00ee00eeeeee00ee00eeeeee00eee0ee0eee00ee00e00000000eeeeeeeeeeeeeeeeeee6667de6667dd866eeeeedeeeeeeeeeeeeeeee00000000
eeeeeeeeeaaaaaaee6eeee6eeaeaaeaee444444eeeeeeeeeeee55eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeaeeeeeeeeee76eeeeeeee76eeeeee00000000
e7aaaa9ea111111aee6ee6eee7e77e7ee7aaaa7ee888888eee5555eee88e88eedeeddeede55555eeeee77eeeeaeeeaeeeeeeee67eeeeeeee67eeeeee00000000
eaaaaa9ea100001aeeeaaeeee7e77e7eee7aa7eee8a88a86e5a7aa5e8888888eddeddedde5eee5eeee77eeeeeeaaaeeeeeeee46eeeeeeeee42eeeeee00000000
eea8a9eea10ff01aeeaaaaeeeaaaaaaeeee77eeee88aa886e5aaa95e8888888eddddddddee555eeee777eeeeaeaaaeaeeeee42ee8444447642eeeeee00000000
eeea9eeea10ff01aea7cca9eeee99eeeeee7aeeee88aa886e59aa95ee88888eeeddddddeeee5eeeee777eeeeeeaaaeeeeee42eeee222226742eeeeee00000000
eeea9eeea1d88d1aeaacca9eeeeaaeeeee7aa7eee8a88a86ee5555eeee888eeeededdedeeee5eeeeee77eeeeeaeeeaeeee42eeeeeeeeeeee42eeeeee00000000
eeaaa9eea111111aeeaaa9eeeeeaaeeee7aaaa7ee888888eeee55eeeeee8eeeeeeeeeeeeee555eeeeee77eeeeeeaeeeee42eeeeeeeeeeeee42eeeeee00000000
eaaaaa9eeaaaaaaeeee99eeeeeaaaaeee444444eee66666eeee55eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee8eeeeeeeeeeeeee8eeeeeee00000000
6200c650f8501ea0dfa03ce0ade0c241a441fd51a1710981ff91bfa101c115d107e1e2021b1220ee4b00444eeee44444313282fffff0f0fffe00e9999eee9999
9f5e96304ea732aaf0a1e50fee5eee5510cab3cff38834e6e9083448a3305ec83364059032e055a0000079e592300eee30eecb00e55e825e5550f7e00822e05e
d98971e5a01130ea0a7482e5ee5030500804000e7c08440a3275550a0a71008ee00ee020ee08c28b00cf00fbcf00cf00cf00cf00cf00cf002202c5211254c990
0611c86044db0900110209224a600624e10d4224a7aa30aa30b25272a930a999b62b8bcfb8b27408840975cbb6b3c8344504404e30a24c7188090082b51248a4
880a0188a51234113b3249b02112c9b0887844117b3074361174c930ff02164ef5015555158930183201e015804930f455565516c3556530d030e216511fc056
5156517030f4dca8995538803833ee423070d63424743655087508f315be7458385182510374f4ceddd1c910f4d10a01f469df41aeea10aa02eaa99ac5aeeeb0
78a436660255be8845c8f415821508d9b448a7f734b683340932e6c9f54e1320effeee38fe60ff4fccfeef70304fff7668b363401204e432483de456cb654e34
b4c9f1064e0bf170883a184060a7aa5ee5aa1f329aa95ef2754d304933399875b9ef7eee4a006eee4be045e6768a61edc9c1e232285a62883022226288d05530
e219fffec38f3282adfed32f3091fe3211f5d180d111a3e13251f408493218f26055ee18b3e1b619f34817d632dd8268d0d1f280321118fb6ea8f1e1de23ee36
51dd48e3a055d123de345155d8fd583d6665b2184c3255025682566aa365b6669070e1155a057707a5a7307ac830001532777a5a30a508c31190980e0000300a
a01511903011513055510990f5303188f9e8f7c832103001ab5030054930f0cff099020d424444241042781e36f2b43700f8f577c8108e7e638e5a5a0633c800
cf003aa3de32938b610824e348646232fbf060327362063ec5ff328448d2154863a5f548f94a99aac8109eae10ee4c002dbe10e99912a91074f1a8be38413449
1236aaeebb0deaaa9ebb4af1000f00b8f9ff0228bca80d0874c830c2684ee36967586f326e22ee5641f536a030518a5ae720ec2e7c30ceecee14c2a03d307ae1
c7ce30cc1161f01674e706dd7ddddd021c1111c111041dd1f74a6096caf0a8a90618ef98f0248d22224210522460062c11c860ddddd5dd4930487e7b508911f6
77024ff17d08773e4ef10899d6dd5dc8f05090704930f4e8fd544455524482401142305409305161c4161074f5444530044a4425322411324534ab01f1157448
320a30a00ab3733709f2360acab3b6eee5605e586c601d115ee511f2c830f47336bb02b3b34d3b3ba8ca43c95034a91ed630c9810b90ee7777eee7dd00dd6e7d
d55dd67d55c755d674363136f5ee6f7d623066f4b409308873dc98cfe434224444740a30d7e9c5e50910580550c9109898008000ddd0300d500a000c05d0aaa0
0dd070361098d7500515550aa0150050a7aa0510aaaa010650a00a05507030a9269af000000109f3300a46a0dd087255d5301109f1323198fcf5493250444402
05d042440d49305042d18af0adf0cbf158fd5000000405500aa005103001b948b73609f06afbd44d104f1421124110c970cf70a8f9fb081ab8fb824b30f5e3d6
e3ed5e58e74b300c3336e708434875f34c333618bbc7081434e76e0aeee7e7d6e7087367307b18031134678802347ee1af6e28526ee15038c1309336b09376e7
dd4049307dd94930d5e232485676ee6852d136d6c9308336111115ef11493058fa50c91179f979294cf1c8eee308c9323ee33e60bc52603e6033333042ff8382
b31482a11334fb10150822c550433349f2bb0882f2e349f00e30c832000c00f3cf00cf00cf00cf00cf00cf00ac00490020c860101090a6cf60a010d027f2f793
df96100288c28452745170d3caa40621ee4b006ee63066666e02e5666866e57060e50956677e55e0ee55332b5e20675e70f3e6019b12e55e10c0cff3e549f3d7
307e72f1340824415504ee4e4ee4e444024a20a410ea0990aee44f2cf411f44f4eee21f1c29ee930d0ee08024eea9cf1ae4af1a444f1d073f10150e4f30a87b8
b803eeebbbbb20023bbb41ffb340ffc0bebbeed7418b3021603160bf81feebb3a0a1beeeb3eeeb519070008b00cf00cf00fbcf00cf00cf00cf00cf0099e37eda
5cb21b4d18fa768a61ed1b6fdd7d08dddd1c1111c11104cd1dd14a6096caf0dd4406e0ee28242870601d115ee5f7e036f4738d308933305e1098ee3bb3b32322
3232822222202002c8500220560202040020104400e1021040660affe022022b4e36202236c8f0203635cbb1f64400302408f524ff6041f0c830733409b0807f
34b248b84e3408b232b2f5403037f48cb144b32490f2242042eee33eee7f0f30207433b6c2800ab1fe59e9b2a5b1330b0081c862ff92b10c00c8b349428882a0
65ff08b448f409c309b58489b1062a2265bb22f0eb330330e0cd333b3009f131be20384967bbe022b34863d120037d7489c3323b423338bb0862da30b380e3be
48340088b4ffc875f6c172b2f2a2d1d53003530919c4bb49d030b7b110bb105071d2036e3ba1103bbb4862c00903edbeb031740894ee7408b9d649f0bec87732
00320807eed742ee42497bc82788a6087700080300300e00e000f3e10ec8f10974883de1beee00f771a7c9f3d3d911268894300a3003e0000089a2220075a8d6
ba3d063e188333f133a63209f130f333984d06b3d092b3f308782023333e8900e33b0803d96be99900089f944444f4f42432ca442430b2f2302fe0c642e20837
e39ed0b044d6f02040304434c020522320e30e9948f399f947f9244822423491b624f834b0e3d39f9944b2ffc516a24050840d73b6ed22324d73490388f79f4c
f770ee22c0f70524425834884f506a4b39f1b3b442443b2e30f1e3ee028bf109f3205a08952208c5e02290ee40b93040246870d193bba1004b3b444203b32220
f118c84cf388b946082d220e449320ee42e870387100fbb300bb3bf00f4344f000a6f4320f3442740a30245cb52fa022e2f2083c187ee2ee28c188fb02b3281d
434bee4358d108e566244458103777095017040210286449f3fe1c08f3ff434b44ffd1307708f3724930227608937242b4b608d3ff08f3fe0029b96705777776
66046520565922565255d2555550a215305634e1305edd1880dd1c1111c11104c01dd189609842e887eee7408ee8708e7e8778ee202e90e2e2e88e2ee262ee34
f82a0000204444aa30185d0434248d302a74e902084a4931c8d3304444405628e103324042008c30a275097078a64931ee4b00dd20ed437dde40665030ee6eb0
37f8d63e10e3be3e3b8e3be3e3303e383911e0928963551510000601107e4950060bc00dd089a043cf001028f3be3b3bb3b35232092325002338ef02208a25f2
68f5c8f1c1f332f1222077084289f1e3bee100a325d32022e3ca4968fb78a72220fd28dd0c004af178014e30224b3149f3fb00f80686520980f9fae038c20ae2
4ee02e02302232ce2022743602086471b3d3f6228bf1e108a308f320ee0f02eee20e08d2b108e432d6f02e86c802e408c812e28b4eee22603060e26671085248
d7c8920e302020e0fa28cf3040b222b4e2c10c2402202e4e20b0305f08f722c04e6389f029b128d1db68123ec234803033b6d304e43410e034e4e3b03400b310
3b3b33bef8dad6086330b1be3b3e167908026eb1f83e1e20e1c1c830241c347c1ee1cc32c7fa30f402b3ee731ef7ffc8b189f189c148f3c333b54834fdf78999
497635f1cc89f3c998ffcf00cf00cf00cf00cf00cf00cf00cf0070cf00cf00cf002e00061010008c00a7066e200409a0000189d1e4f0d00ad303024ae301eeee
e66e306e77e705777707770076326610b27ee7ee7e6ee6ee7ba14df1e1e7610812e450484ee412ee4444ee324166e43068b6e8e8ee9d0a0066ee73b34e2046a6
e4caf1e9009910028992206966726e13eee6bd00c59e20b1eeb3732266909e6e9ed06e6ebf6508f9008a00cf00cf00cf00cf00fbcf00cf00cf00cf00cf009928
7ed9d83d98854be0e6768a61ed09708ff504e55eeeee5555601d0f115ee511c830f4738d30398933305e3306000020084444304424240434e324c930c8d130d1
4042424e4403324042008930c9b25e362a7402220049314ab26ba20970e3204931884ee334ae3e30333433a03072dfc0e3327337b42084f289b106f54e307702
bb7b9c103bbb1033b312068f033330098044c0899037f2034049f538c8ee08f3e7bb84b3bbe720337b08147bd308327b2070f378aab7bb4ab7ee08e57e33407e
114f3bb708e4b70824307248328fe7b33030887332a008347f35483406b790487330b6d5c0b7883409f009fbb74afbe30e303e33ee3e1204f3e4e7480e48f9f3
ee735831e3e03081f5e7eebbb7bb817ebb3b0834883537ee03ee3e1865698698b60376813256f630c870303309f5007b9f34b3bb988408b672b2a067b348f5a3
7e200856f0b7afb3b1b760b272d170eb7b828873c348331874b3587447ee7bd84d3b897309339974b7bb0828d8fb7bb32108953b12570823e358ff3030763603
5dc8700349f03076e032d8edff4a50881200a8574258f4a308c65f340328333318a3d9e1483408f5fbe58862f10ad138640f00ee38d6f7327038d67947484362
065effc53282b86b154863a509f3aae6326608f366d36608f3a5564af37e583e32678266d7825680e14030407e71e3804b00be083fbebe3e08e3b3b3bee33b3b
28329a4c00e7be10eb28fae328fd52090067106b76103b6bc73bb63a74f8f1e360f1e7d6f37bf318adb33af1a83876108267b6677e6bb3b6702878f8f169fdcc
7cccc7c760cc0490dcdccdcde70fde7deee7104878e8f76159107cc1e720c7ee0802d961dee769fd51cc7ea3a9c708227ed1e17eed18c0f050c9ece610e7ce7e
7cd8347c08d636d7d7cd88467d084c489409bc678837763272ff48a340d530d46370c862ae7ee5e798c176593256646f6631306620483277c872f710098031e7
f5a0d2445002422024eceeeece69ec5a98c8c276f5e424f1d7d1eee5892248f589f3104e5fe5ce0af3008a00cf00cf00cf00ffcf00cf00cf00cf00cf00cf00cf
00cf00ffcf00cf00cf00cf00cf00cf00cf00cf00ffcf00cf00cf00cf00cf00cf00cf00cf00ffcf00cf00cf00cf00cf00cf00cf00cf00f3cf00cf00cf00cf00cf
00cf00a8000a0010490000202009d0d78a910163a100c913cf0020ee00e6e4ee4e66e640666e3266e5e448441030444405ee4777e500e88888e5888688458fe8
6668b070f236f1484e4436e55e55e5cbf319cff3ee444ec830555e305b06e9009910028920496966726e13eee600d6c59e20b1eeb3736619909e6e9ed06e6e65
b260c8e32e320232e02212a0008079e2300eee800000eecb00e22e2e2214c8f1e0000eeee0087300ff0b00cf00cf00cf00cf00cf00cf00cf00d91a427ed95298
854be0e6768a61a0ed0970660255515555513411021582155651ffb611d034b68334b47009a07749f4dd7ddddd1c9ce0c111041dd14a6096ddcaf0dd44068806
65c886f4f488a80374f75005b10a00a01550a7aa0510aa08aa0150a00a0550709030a99af0000001dd8eddd5dd49305502508911d9f677024ef196000030c70a
a0f030f1301109f03231f7684d424444243f1052422436b437025d08afe1325120e53218f0966055ee08dbe132889ed1fdc910f40ae098405819d658f3824f11
1630d1803211f3646ed113e1deee365164dd48e5a055d1de3451a955c8f333c800cf003aa3326d938b6108a7e332336232fbf060327362063ec5ff328448d215
4863a5f5d8fb0054445552444011425830540930516116107498f54445300444253245241132453401f1157f7448320a30a00ab33709f236690acab3b655694a
1d1168047e584769eca01551aaf5f475f23605626df75b60b51b04b11b1b66666e18ec5e3936d11eeeb156666af9e2ee0b004af2365908b59a951030a7a51511
9a9111c2515408f53450c8f35444004445588888855868008685186666815806ec06b070308668f071e181b50930c9f0145555855948f300c8001044011110f2
760941e2a00970059a46950008f7501570f154a350f10489f17df3b0b555005b11b1111177777ea7eed05e36d130b1d7a577bbf3d036f05008f3d075a030c9f1
ee38f3e9387294fb38233435744930e3eee3af9e38064934f57449304832db4cb3e432488348320db34e78e95919fd1018170058d2515032f118f26042180058
7c0155564955002810008812051518f346150082111018f34900705a126010066512551069661209004e2054ee628eee1114386a4e30d0006f4e3278bde45830
285a84d04f411113153011a532ede648324e3048324e306600088832eafb6af9555605b150656e1572f11061f17028b7f2f174f28cf15af0a55794707517f071
59180a5416188455a55a554cf5e395dee34509f1f8f656c9f838e218a24876667060001116b05bf456091015320065e1236761000670b061117af42089105199
0244026f2202624a180f340437de4af1a472304240308bf10052455515124111115e725530655574f449f10151555425d01421559d7255563209f06608ea4930
d358ce65824930f47568882088306886565866680955680608b1888630a768c8f1770249b34b7349f17d5f39b21182510a30f4f5e367d6f56211a40930f65577
083249304af35708436248a3157349304af38365c549ff4222cd2224493059b358fb5458bd118d15555230d0249bff62a019e29a6099a8111904222251522211
3021153488111230952870a92365308a9930d191110b11222555713088349cf11155087255623248f218f25992222259a2308b522888e132087215493039f591
2995302a9581468225322152087a08e6117732e1742519371976e3257893364812515552254af1d2a8fa657bf3f15708121666728cf1d368ba7775185c610059
04093299429a99a000aaa99089a7aa989a00a77a9944244244001849029009900099a950489aaaf1aa7a9899f1e7a949f1c32208b3f188f38a9f48f377aac8f3
e748f50814a1ef9009f50af3cf00cf00cf00cf00cf00ffcf00cf00cf00cf00cf00cf00cf00cf0030cf00cf000f000010103054724c00bc97c70109012020c811
92730040c96303024bd3ad004a0075cac08d00f4c860cf00f60cd5960c11cd8885c8500a11d57fcb628a32b7c4c9a08b80c9b18911f84a328c62b756b5e4c5c8
e19e0eae959402a50ca1cb9147f82389c38a820c5aa4f5b40852ea95d549298b466406a50aa3df0b9175c827424527cc24cb9b89a4d4b449e1cb1e768649b3f4
f70ab388d3c991a4d44864144f2484d37460824a643774574965c952a406b449e1843fa74ae75656c89209d34bd4c9914ea4064864043488f760826f460248b2
9606335708f5ffc865095209ffc8e1d0a7091ac6ed6609921649f713370a00958aa48797086444082425d104240404448465e065cd36364072427411416d24e1
48f555486500130110f086a416b40055741648744484c70093a1f62707720000487222c89204f942c9f717f0706777a41590a4a7b708f7540822350045743436
365484654da6a6c8f7b680b608f7b1bf481e4815652008461301f28fa426b448e900f0083ba7cfd6e6720893c1c992e3c9f73b1788f74747a449f7058e0047c6
c6c870e50a314a11cf5117bc09004d16158e00c6c6cef1cf00602709004df18e00f400047520897006ff4bf0c626494036cf004c0589f3df12d5caf1ce550eb2
4b7506cf0084b5e4c540959402a5b74a44cad5858e28224da1cf7da40af5b400956406a5cec2d2cf00f40ab0cf0a95882fa4d4e4b408e709084f0659698ee1d5
328d728c9fd4d4b45206b48bd448d426e04fe379ce096488cc7206f809490b00a48e0606b488ffd409009049e3574d2b89cd09574900cb7206194429390b00a4
879748f716db4aff554a668ab58c8107c788120c475847476847520df74ab8c88bf7a7b748f7264aff0065002828f7288928ca0828720853186018500f473838
4780b08152d19508a3d501002800ee6508220802027844c9720ad792b0d8e8ccf7058a00e5052fd70a00c6c60950068a91023c730f0017179898c830cd32ac15
0b00e70a00c6c609508b007848d7730f002727a8a8c83010cd32090000354500550002ee1420c9d00604440a5137fdb649210ac086cb03044b41caf00e153575
7585206527fbc0124b93093223c9126552ef950950f7558933770a6c56f047888e37f625a5b5b5aed520c54812152009d04832ff0ad3c93289b07054d6524036
d2f2e5f5e5220006fb13d00a1c06470bf02572ef84084648c7b4d6c08a73577943c9b0560488820484858fa4b400c90b8942cb548bf009f7ff08c789f7c60619
4157430a54f98953883448f70af24ef7d6f602a717b44506cef789a0cff7c6a98602b613cef7e607026527b4e823d449a2d448a3968f8686a60ef7f5c8128953
89f771c8af4ff765d444364675cf67878af726d4c4f3c6fd4757920bffd7447088d2e2b448a7178ff7e444566681757797181048e29400f49b08731626b4d6c0
05f14500a7c8f7b7f00557d4667607b45757c850d15477704008d4c4c8a7460903b7d240374a20739463a7d49d40364688f71808640d00cf001bcf00242447ca
200c32740d00b1cf00cf00344b000c322d450055004900040970cc01eb1489518a60cdd3060c14040ab00275857575554c748800ef980a73f6cd850913c92249
248d6938854875b5d5b5b5c5b2bd104b16784962caf0c80a613697c906a8b849a156c8230615d6cd5b840b1709560481cc82d46a000a52ca12a4b40857c80b23
5bf62532684aa2c98984c994bfa6c892d4d20a66d7704af7fdb64bf737ca05f625c44bb7ff87618994a04963f4d6c8c8efe4c8f745c606b64bf735b9c89ea784
84caf7165802ef26885e22c8f789e20a70c85849c87e5745c2382816495ba0dfc8004849ff096f0aff498427c9408f6787840bff0a70c8588af7720c364646d4
480016b6cb44384877069008bd264af78de800940af7c4d849a708c399407797082565e8d8cbf7b18afff1e808f3e2566666be49f7b6548209c8009088f749e8
d40892d80833e8644c00d048e6a74008c3e8947797320825c861c7c7f7492008187bcbc00c84cf00744c000d52e702ebd722100a90c69674cc0030cf00cf00a7
__map__
00dc004063ec00bc226e50ba4de80051bc449870bc5341a427ffe4856566f47fc86760fc00fc3b5ffcffbc31fc74229c0c5aec2c5dca5ce8005ea4c76263b83efc00da5b90074923d0455565f81590605f5f61b01253529400f6548c64dc7f4aa0459c92fc7f942bfb8438b8805588cf698c64f47f9c450772fc7f694546554a
00138037883a4e4c404f00565e573990cf29174ff47f439f882d9080fc7f91ad294748847fe5903a50929858593990cf49a25082ab4b0064046504b7b87f3a1444842d948065902d3f802f987f6d987f95ad887f4b00564ca000fc0042005a625b7f252cf42fa422cc2ea796fc00423f807998022cf42fa422cc2e7a008c0040
44c00ba816f00041bf65e03cfc4cfc3566e42841ac0efffc5dfcf843bc25fc5f22ac10ec3fd3fc1de84d72718c0073e596fc007649e01ae826559407ac16fc5d6242638c076a69696b054a7b29a40f499423a01a4be07f49d39c556067668c006880368856c380589c8e605f5f618c3822ff9058a80f9023b07f8862c87f1b9c
55e960504d8c005180363f945b304546554a8828842a6d6edfa87fa40f9423ac7f9062439c7f88e72e6827985584fb68cc7f6d6e38554748807f8028882a6f702c006c20194b5e6500bfa00f98237a7e369062442d7b907f886751277b7d807b51c9a47f654b947f6f70847f0ec666a000fc0042425a02c4173700c82ffc004d
a000fc0042423e5b02c41700c82ffc00aa009800408c06414463c0007f369c2160b03b67cc00b43b5b9b9800cc2648c000901a4f00b46bb5b0184109405ee48f4698001ddc7f4a22a4078c5b4c4d4eff48b90c589c09c07852668c7ffe47847c26ac1cfcffd0b278b409365cc80094ff5e2290295253bdb8ff648873a4078daf
80b85bc000db78b40949c800947f5f62887cf45051b08262c00091b088ba65a79d44a419a4006960206ab006e1b1ff525051500024a48079802861609c006c903090ba5dff68666088da3911a0278c3c93ac06807f490088395455243f80fb847c43a47fb400887f6566c9a4dc4b4b8c0758465989a9936ffc7f48497d565784
ff07807a8c80f47f5a46676846a4465a98024b4b8c08592527198a24a01d494925606bbe6b84710b843f4d887f4984a8d65a847f2542a0004498004dd7fc00fc00fc0043a0004598004d07fc00fc00fc00906c6d46468c037171e807fd6348406b8c097763609f6fb803942f60b4176e6f9403fc7171e80763884227947f9c3f
fe7d406fc4039c7fbc1bfc7ffc7f35287b0046b87ffc7f7070f994037171e80763884227947ffb9417847f7c807f4bc4039c7fac17e595b55e2372722467c00fff6990459c0998178cff944bbc009c7f2b8821ac285d025f267374ef4b47c80f6b62402a9009ef9017947f984b60829c0016842fe760842390215f5d9029fc00
fc00364940ac128394034c54559394ff608485a82a7576cc5555fc0058957e60007ba0177e327fac2756578c7f901886873990245a464280ba6877781725a002fc025965797a7bca8c007ba0178081a8269c7fc3182e8a88898b054bde42d800fc00fc00fc0043d800fc0003fc00fc007eeedc00fc00fc00fc00fc00fc004e08
e4ee44266e6464eeb3082e6406a41dfc004420a2e467ee4e444064e82e4aaec03e8884804244843e84488787e7e83f7aea03eafba83e6004847c884b00c8a5010b907f22a7b03e747878e8ed94bc760bb433e4812180992c37609c7f94738684738c3e6666f8ee7e7e901c95189ca38c4e019dac7e66006b6a46e48188799458
4844807a9ca3a4566042179073070b228c3f26222276e28c3e6e040a98a3943e646a6494ca2e903f2e84518c0be6e7579433818c2e4294a31c843eff882498817c80bd2f6b3876cd950ce694ca80e2226698d7389fa14088e4848c6ba497464488229a22004218a13086689d80b184cf6e62627c991a4290d77826644e803d84
5180409c8b865ae89c3f24802bb80b2e90d7e77ee713992a2494bd99c01ee2f7845aac0ba48b26882b480996243e269dc0098855a40b904b2222bb996560e7008cbf362202df90956880a3ac0b8132e2059440ebbf2d9c95428915e2ac0b807c8c2eff9018a2ee3a855b9c1288b3a40b94f37f888ba43d3c85220584419891e4
ff64a40b84ea6f802cb3c584f791cc3f903e08bc05949a29b4004646fda81a6e876b66a40b982b90c6ad8401a01af8ee0e00008c03646754fce00e2702602d3258c3b80017777707006364d56be024004b700777ae77803f47c43faa00009003fc0aa0900b076b7363803fdb47c83f003f6300456bff803d036b070e02883fd0
bf7f8423438c236b884b9407140afe0e3b43c00057943f4b477f9c0b807a08fc3f98bf8c479c8ba01d16e0983f8185c43f99e090d4099900009003096f802fd54b00330e060e900fe03f7209c83f0e002302fc3f9077803b80bf0390983f4b05907f9c3fe0bf843d074b983f6b00fee0a03fd13f887380a7983f6f00438c47fc
3f880088080380f5230009e0074f0107f32b770e88025b43c83fff00883727036780359c0b883f3f276bc43f36a83f26e000ad90538027f43f8087b3e005790008002705027480fee003251c224758c500a71565812108e04d880afb4e9417084b571e0bc43fff357f80c98c3f024637983fff67e03f65943f81724e90170ef7
903f8584c8bf0094a78105678c3fff37a0e02d885e60dc4590384effa4a08d689ebee847c0e0ec32fc52d01803fc00fc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
__sfx__
00040016183300806000050184501b4401f430184201b4101f400184001b400326502e6402c630184501b4401f430184201b4101f400184001b40000000000000000000000000000000000000000000000000000
00040016183300806000050184501c4401f430184201c4101f400184001c400326502e6402c630184501c4401f430184201c4101f400184001c40000000000000000000000000000000000000000000000000000
00040016183300806000050184501b4401e430184201b4101e400184001b400326502e6402c630184501b4401e430184201b4101e400184001b40000000000000000000000000000000000000000000000000000
00040016183300806000050184501c44022430184201c41022400184001c400326502e6402c630184501c44022430184201c41022400184001c40000000000000000000000000000000000000000000000000000
0016000004440104400444010440044401044004440104400444010440044401044004440104400444010440004400c440004400c440004400c440004400c4400b440174400b440174400b440174400b44017440
001600001c4461f44623446284461c4461f44623446284461c4461f44623446284461c4461f4462344628446189701897018970189701897018970189701897023b7023b7023b7023b7023b7023b7023b7023b70
00160000233502335028350283502b3502a350283502835027350283502a3502b3502f3502f3502f3522f35230350303502f3502d350283502835024350243502335024350283502835021350213502135221352
001600000444010440044401044004440104400444010440044401044004440104400444010440044401044009440154400944015440094401544009440154400944015440094401544009440154400944015440
001600001c8701c8701c8701c8701c8701c8701c8701c8701c8701c8701c8701c8701c8701c8701c8701c87021870218702187021870218702187021870218702187021870218702187021870218702187021870
001600002b3502b350283502b3503035030350303522f3502d3502b3502a3502a35027350273502335023350283502a3502b3502d3502f3502f3502b3502b3502a3502a350273502735023350233502335223352
00160000004400c440004400c440004400c440004400c4400b440174400b440174400b440174400b4401744004440104400444010440044401044004440104400b440174400b440174400b440174400b44017440
00160000189701897018970189701897018970189701897023b7023b7023b7023b7023b7023b7023b7023b701c8701c8701c8701c8701c8701c8701c8701c87023b7023b7023b7023b7023b7023b7023b7023b70
0016000032350323502f3502b35032350323503435034350363503635034350323502d3502d3502d3522d3522b3502d3502f3502f35034350343502f3502f35030350303502f3502d3502b3502b3502835028350
001600000744013440074401344007440134400744013440024400e440024400e440024400e440024400e4400444010440044401044004440104400444010440004400c440004400c440004400c440004400c440
001600001f9701f9701f9701f9701f9701f9701f9701f9701a9701a9701a9701a9701a9701a9701a9701a9701c8701c8701c8701c8701c8701c8701c8701c8701897018970189701897018970189701897018970
001600002d3502f3503035030350343503435030350303503235032350303502f3502d3502d3502a3502a35033350333502f3502f3502a3502a35027350273502f3502f3502f3522f3522f3522f3520000000000
001600000944015440094401544009440154400944015440024400e440024400e440024400e440024400e4400b440174400b440174400b440174400b440174400b440174400b440174400b440174400b44017440
0016000021870218702187021870218702187021870218701a9701a9701a9701a9701a9701a9701a9701a97023b7023b7023b7023b7023b7023b7023b7023b7023b7023b7023b7023b7023b7023b7023b7023b70
001600002b3502b350283502b3503035030350303522f3502d3502b3502a3502a35027350273502335023350283502a3502b3502f350343503435033350333503435034350343523435234352343520000000000
00160000004400c440004400c440004400c440004400c4400b440174400b440174400b440174400b4401744004440104400444010440044401044004440104400444010440044401044004440104400444010440
00160000189701897018970189701897018970189701897023b7023b7023b7023b7023b7023b7023b7023b701c8701c8701c8701c8701c8701c8701c8701c8701c8701c8701c8701c8701c8701c8701c8701c870
00160000243502435028350283502b3502b35030350303502f3502f3502d3502d350283502835028352283522a3502a3502d3502d350303503035033350333503635036350363523635233350333502f3502f350
00160000004400c440004400c440004400c440004400c440094401544009440154400944015440094401544006440124400644012440064401244006440124400b440174400b440174400b440174400b44017440
00160000189701897018970189701897018970189701897021870218702187021870218702187021870218701ea701ea701ea701ea701ea701ea701ea701ea7023b7023b7023b7023b7023b7023b7023b7023b70
000a00000444504440104400444504445044401044004445044450444010440044450444010440044401044003445034400f4400344503445034400f4400344503445034400f44003445034400f440034400f440
000a0000100631f4462343628426286551f4462343628426100631f4462343628426286551f4462f655346550f0631e4462143627426276551e44621436274260f0631e4462143627426276551e4462d65533655
000a0000284502845000000284502b4502b45028450284502f4502f4502d4502d4502b4502b4502a4502a450284502845000000284502b4502b4502f4502f4503445034450344503445033450334503345033450
000a00000444504440104400444504445044401044004445044450444010440044450444010440044401044004445044401044004445044450444010440044450444504440104400444504440104400444010440
000a0000100631f4462343628426286551f4462343628426100631f4462343628426286551f4462f65534655100631f4462343628426286551f4462343628426100631f4462343628426286551f4462f65534655
000a000034450344500000034450324503245030450304502f4502f45030450304502f4502f4502b4502b4502a4502a450000002a4502d4502d4503045030450334503345033450334502f4502f4502f4502f450
000a000000445004400c4400044500445004400c4400044500445004400c44000445004400c440004400c4400b4450b440174400b4450b4450b440174400b4450b4450b440174400b4450b440174400b44017440
000a00000c0631c4461f43624426246551c4461f436244260c0631c4461f43624426246551c4462b6553065517063274462d4362f4262f655274462d4362f42617063274462d4362f4262f65527446396553b655
000a0000284502845000000284502b4502b45028450284502f4502f4502d4502d4502b4502b4502a4502a4502b4502b4502d4502d4502f4502f45034450344503745037450374503745036450364503645036450
000a00003545035450344503445030450304502d4502d45029450294502d4502d45030450304503445034450334503345033450334502f4502f4502a4502a4502745027450274502745023450234502345023450
000a0000054450544011440054450544505440114400544505445054401144005445054401144005440114400b4450b440174400b4450b4450b440174400b4450b4450b440174400b4450b440174400b44017440
000a00001106321446244362942629655214462443629426110632144624436294262965521446306553565517063274462d4362f4262f655274462d4362f42617063274462d4362f4262f65527446396553b655
000a00002d4502d450000002d45030450304502d4502d4503445034450324503245030450304502f4502f4502d4502d4503045030450344503445039450394503745037450374503745034450344503445034450
000a00000944509440154400944509445094401544009445094450944015440094450944015440094401544009445094401544009445094450944015440094450944509440154400944509440154400944015440
000a00001506324446284362d4262d65524446284362d4261506324446284362d4262d6552444634655396551506324446284362d4262d65524446284362d4261506324446284362d4262d655244463465539655
000a000037450374500000037450364503645034450344502f4502f450344503445033450334502f4502f4503445034450344503445034450344503445034450000000000000000000002f4502f4503045030455
000a00003045030450000003045034450344503745037450364503645034450344503245032450304503045039450394500000039450364503645030450304503345033450334503345036450364503645036450
000a000000445004400c4400044500445004400c4400044500445004400c44000445004400c440004400c44006445064401244006445064450644012440064450644506440124400644506440124400644012440
000a00000c0631c4461f43624426246551c4461f436244260c0631c4461f43624426246551c4462b655306551206321446244362a4262a65521446244362a4261206321446244362a4262a655214463065536655
000a00002f4502f4503345033450364503645039450394503b4503b4503b4503b4503945039450394503945036450364503645036450334503345033450334502f4502f4502f4502f45000000000000000000000
000a00000b4450b440174400b4450b4450b440174400b4450b4450b440174400b4450b440174400b440174400b4450b440174400b4450b4450b440174400b4450b4450b440174400b4450b440174400b44017440
000a000017063274462d4362f4262f655274462d4362f42617063274462d4362f4262f65527446396553b65517063274462d4362f4262f655274462d4362f42617063274462d4362f4262f65527446396553b655
00160a00282502b2502f2503425034250332503825038250382523825200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00160a0004440104400444010440104400b4400444004440044400444000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000b1400100631f44623436284261c0001f0002300028000170001b0002d65523446100632044623436284261c000200002300028000000000000000000000000000000000000000000000000000000000000000
001a1800232502325028250282502c2502a250282502825027250282502a2502c2502f2502f2502f2522f25234250342503425234252342523425200000000000000000000000000000000000000000000000000
001a180004440044401044010440044400444010440104400b4400b4450b4400b4450b4400b4450b4400b44004440044400444004440044400444000000000000000000000000000000000000000000000000000
001a1800100632044623426280002865520446234262800017063274462d4262f0002f655274462d4262f000100632044623426280001c0002000023000280000000000000000000000000000000000000000000
003807002f3502b350283502735028345233402333500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00380700104400e4400c4400b44009440044400444000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
000e1c001c4461f43623426280001c0001f0002300028000184461c4361f42624000174461b436214262300015446184361c426210001044613436174261c0001000013000170001c00000000000000000000000
00020000006500065000650006500265002650026500065000650006500065002650026500265000650006500065000650006400063000620006200061524650134501145011450104500e4500e4400e4200e415
000200001c4501c45020450204502045023450234502845028450284502c4502c4502f4502f4503445034450344503444034430344203442034415183501a3501d3501d350213502435029350293402932029315
0002000018650186501c6501c6501c6501f6501f6502465024650246501f6501f6501c6501c650186501865018650186401862018615282502425021250212501d2501a250172501325013240132201321530350
00020000042500425005250052500525004250042500325003250032500425004250052500525005240052300522005220052152d650184501745017450164501644016430164201641500000000000000000000
000700001305013050130401304013030130301303013020130201302013020130201301013010130101301013010130152f0502f050340403404034040340303403034020340203402034010340103401500000
000200003c650396503565035650326502d6502d6302d625340503405039050390503905039030390250c65009650056500565005640056200561513450184501f4501f4501f4301f42500000000000000000000
__music__
00 41040544
01 06070844
00 090a0b44
00 0c0d0e44
00 0f101144
00 06070844
00 12131444
02 15161744
00 41181944
01 1a1b1c44
00 1d1e1f44
00 201b1c44
00 21222344
00 24252644
00 271b1c44
00 28292a44
02 2b2c2d44
04 2e2f3044
04 31323344
04 34353644

