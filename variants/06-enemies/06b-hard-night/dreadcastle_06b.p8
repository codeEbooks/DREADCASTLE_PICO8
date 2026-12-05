pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
-- numbers and texts written
-- by tools/build.py from
-- game/assets

-- the level the game starts
-- from, and how many levels
first=1
levels=2

-- where oscar starts
start_x=16
start_y=72

-- the names of the levels
-- (shown in capitals)
names={
 "village of mortals",
 "the churchyard",
}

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
 }
}

-- the moon: its sprite, its
-- place on the screen and,
-- for each level, its line
moon=8
moon_x=106
moon_y=split"1,1"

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
hazes={
 {
  64,71,0xa0a0,
  72,87,0xa5a5
 },
 {
  64,71,0xa0a0,
  72,87,0xa5a5
 }
}
-- its colour over colour 1
haze_colour=0x31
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
-- left and right: he walks
-- o (the z key): he jumps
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
 read_breeds()
 new_game()
end

-- a new game: no points yet,
-- and the first level.
function new_game()
 score=0
 enter(first)
end

-- level n begins.
-- its card comes on the screen,
-- and behind it the level is
-- opened.
function enter(n)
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
  card-=1
  local n=card_frames-card
  if n==2 then
   open_map(to_level)
  end
  return
 end
 update_oscar()
 move_enemies()
 hit_enemies()
 touch_things()
 tick_night()
 follow()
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
 draw_things()
 draw_moths()
 draw_enemies()
 draw_oscar()
 camera()
 draw_hud()
end

-- the card: the number and the
-- name of the level, on black.
function draw_card()
 cls()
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

sky_h=16    -- lines of sky
-- the camera keeps oscar
-- between these two columns
-- of the screen
zone_l=52
zone_r=68
cam_max=896 -- 128 tiles wide

map_at=0x2000
map_size=1408 -- 128 x 11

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
 reload(map_at,map_at+
  (n-1)*map_size,map_size)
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
function start_level()
 health=health_full
 if lit then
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
function follow()
 local sx=o_x\1-cam
 if sx>zone_r then
  cam=min(cam+1,cam_max)
 elseif sx<zone_l then
  cam=max(cam-1,0)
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
 local h=hazes[level]
 for i=1,#h,3 do
  fillp(h[i+2])
  rectfill(0,h[i],127,h[i+1],
   haze_colour)
 end
 fillp()
 -- the moon, where this level
 -- has it.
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
night_steps=16
night_step=450
toll_steps=2

function read_things(text)
 relics,moths={},{}
 enemies={}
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
   -- with the last one the
   -- gate opens
   if found==#relics then
    open_gate()
   end
  end
 end
 -- the lantern: his middle in
 -- its column, his feet not
 -- above it
 local col=(o_x\1+sensor)\8
 if not lit and
  col==lamp%128 and
  o_y>=lamp\128*8 then
  lit=true
 end
 -- the open gate: his middle in
 -- one of its two columns, his
 -- feet under its top.
 local d=col-gate%128
 if found==#relics and
  d>=0 and d<2 and
  o_y\1>gate\128*8 then
  enter(level%levels+1)
 end
end

-- the gate opens: its doors,
-- two columns of three tiles,
-- leave the map
function open_gate()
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
function tick_night()
 night_time-=1
 if (night_time>0) return
 night_time=night_step
 night-=1
 if night==0 then
  enter(level)
 end
end
-->8
-- enemies.lua: the enemies of a
-- level, and what happens when
-- one of them touches oscar.

look_frames=19 -- a watchman
               -- looks behind
step_frames=10 -- one picture
jump_up=0x1.4  -- a cat's jump
jump_across=0x0.6b
jump_pull=0x0.0b -- its weight
near_l=-128 -- from the screen:
near_r=256  -- farther, it waits
hit_damage=4   -- notches lost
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
  if not e.far then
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

-- while he blinks nothing
-- touches him.
-- else the first enemy, from
-- the last, whose box is over
-- his body.
function hit_enemies()
 if o_safe>0 then
  o_safe-=1
  return
 end
 local x=o_x\1
 local ox,feet=x+4,o_y\1
 for i=#enemies,1,-1 do
  local e=enemies[i]
  local b=breed[e[1]]
  local dy=e.y\1-feet
  if not e.far and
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
  if b[4]>1 then
   -- two sprites tall
   spr(p,x,e.y-16,1,1,f)
   p+=1
  end
  spr(p,x,e.y-8,1,1,f)
 end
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
 new_bat()
end

-- one frame of oscar
function update_oscar()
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
function push_across()
 local push=0
 if (held(0)) push=-1
 if (held(1)) push=1
 if (push!=0) o_face=push
 return push
end

-- one frame of the vampire
function move_vampire()
 o_vx=speed_step(o_vx,
  push_across(),walk_accel,
  walk_skid,walk_slow,walk_max)
 move_x()

 local sx=o_x\1+sensor
 local feet=o_y\1
 if o_ground then
  if pressed(4) then
   -- the jump.
   o_vy=-jump_speed
   o_ground=false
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
function change()
 o_bat=not o_bat
 o_h=body_h
 if (o_bat) o_h=bat_h
 o_puff=puff_frames
 o_flap=beat_frames -- gliding
 o_vx,o_vy,o_gnam=0,0,0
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
relic_score=50
moth_score=1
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
 local c=12
 if (night<=toll_steps) c=9
 spr(night_pic,1,y+9)
 bar(night,night_steps,
  10,y+12,5,3,c)
 spr(sun_pic,108,y+9)
 -- the level and the points.
 print(level,2,y+18,10)
 print(names[level],10,y+18,
  12)
 print(sub("0000"..score,-5)
  .."0",104,y+18,7)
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
eeeeeeeeeaaaaaaee6eeee6eeaeaaeaee444444eeeeeeeeeeee55eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeaeeee00000000000000000000000000000000
e7aaaa9ea111111aee6ee6eee7e77e7ee7aaaa7ee888888eee5555eee88e88eedeeddeede55555eeeee77eeeeaeeeaee00000000000000000000000000000000
eaaaaa9ea100001aeeeaaeeee7e77e7eee7aa7eee8a88a86e5a7aa5e8888888eddeddedde5eee5eeee77eeeeeeaaaeee00000000000000000000000000000000
eea8a9eea10ff01aeeaaaaeeeaaaaaaeeee77eeee88aa886e5aaa95e8888888eddddddddee555eeee777eeeeaeaaaeae00000000000000000000000000000000
eeea9eeea10ff01aea7cca9eeee99eeeeee7aeeee88aa886e59aa95ee88888eeeddddddeeee5eeeee777eeeeeeaaaeee00000000000000000000000000000000
eeea9eeea1d88d1aeaacca9eeeeaaeeeee7aa7eee8a88a86ee5555eeee888eeeededdedeeee5eeeeee77eeeeeaeeeaee00000000000000000000000000000000
eeaaa9eea111111aeeaaa9eeeeeaaeeee7aaaa7ee888888eeee55eeeeee8eeeeeeeeeeeeee555eeeeee77eeeeeeaeeee00000000000000000000000000000000
eaaaaa9eeaaaaaaeeee99eeeeeaaaaeee444444eee66666eeee55eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000
eeeeeeeeeef0fffeeeeeeeeeeef0fffeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee0000000000000000000000000000000000000000000000000000000000000000
eeeeeeeee9999eeeeeeeeeeee9999eeeee5eeeeeeeeeeeeeeeeee5e5eeeeeeee0000000000000000000000000000000000000000000000000000000000000000
eeeeeeee99999f5eeeeeeeee99999f5eee05eeeeeeeeeeee5eeee000eeeee5e50000000000000000000000000000000000000000000000000000000000000000
eeeeeeee99994ea7eeeeeeee99994e5eeee055eeeeeee55e5eeeea0a5eee50000000000000000000000000000000000000000000000000000000000000000000
ee444eee99994eaaee444eee99994ea75e0000795e5550795eeee000e5550a0a0000000000000000000000000000000000000000000000000000000000000000
e44444eee9994eeee44444eee9994eaae500000ee500000ee5ee5000ee0000000000000000000000000000000000000000000000000000000000000000000000
e444444ee5ee5eeee444444eee55eeeeee0000eee0000eeee5500000e00ee0e00000000000000000000000000000000000000000000000000000000000000000
eeffffee55ee55eeeeffffeeee555eeeeeeeeeeee05eeeeeee000e000eeeeee00000000000000000000000000000000000000000000000000000000000000000
2222222244444444222222222b8bb8b22222222224044042888888884412222222222144ffffffff0155551555565516eeeeeeee55555515ddd1ddd1eeeeeeee
211222224444444424444442244444422244442224044042888888884412112221122144888888880155551555655516e555555e55655515ddd1ddd1eeeeeeee
222222221111111124a7aa422244442224444442240440a2828882884412222222222144828882880155551555555516ee4444ee55555515ddd1ddd1aeeaaeea
222221122222222224aaaa42222222222404404224044042222222224412222222222144222222220111111111111116ee4244ee1111111111111111aaaaaaaa
222222222221122224444442221122222404404224044042888888884412211222112144888888880115555551556556ee4444ee51555555d1ddd1ddeaa99aae
222222222222222224aaa942222222222404404224044042888888884412222222222144888888880115555551565556ee4424ee51556555d1ddd1ddeeeaaeee
221122222112222224a99942222221122404404224044042888288824412222222222144888288820115555551555556ee4444ee51555555d1ddd1ddeee55eee
222222222222222224444442222222222404404224044042222222224412222222222144222222220111111111111116ee4444ee1111111111111111eee55eee
6666666655551555eeeeeeee4444444444444444eee55eeeeee55eeeeeeeeeeeeeeeeeeeeeeeeee2feeeeeeeeeeeeee16eeeeeeeeee1deeeaaaaaaaa55aaaa15
5551555511111111eeee4eee4044404440444044ee5555eeeee55eeeeeeeeeeeeeee6eeeeeeeee288feeeeeeeeeeee51d6eeeeeeeee1deee666566665a7707a5
5551555555155551eeeffeee4444444444444444e5a7aa5eeee55eeeee7eeeeeeee676eeeeeee28882feeeeeeeeee551dd6eeeeeee51ddee66656666a777077a
1111111155155551eeffffeee44444444444444ee5aaaa5eeee55eeeeeeeeeeeeeee6eeeeeee2222222feeeeeeee11111116eeeeee1111ee55555555a777077a
1555515511111111efff4ffeee4444eeee4444eee59aa95eeee55eeeeeeeeeeeeeeeeeeeeee288888888feeeeee55155d1dd6eeee155d1de56666566a777007a
1556515515555155effffffee456654ee456654eee5555eeeee55eeeeeeeee6eeeeeeeeeee28888888888feeee555155d1ddd6eee155d1de566a6566a777777a
1111111115555155ef4ffffee456654ee456654eeee55eeeee5555eeeeeeeeeeedeeeeeee2828882888288fee1555155d1ddd16e5155d1dd555555555a7777a5
5555155511111111effffffeee4444eeee4444eeeee55eeee555555eeeeeeeeeeeeeeeee222222222222222f1111111111111116111111116666566611aaaa11
55555515555555155000000599999999ffffffff3333333333333333eeeeeee33eeeeeeeffffffffeeeeeeeeeeeeeeee000000006666666666666667eeeeeeee
55000015556555155000000542444424887788773333333333333333eeeeee3333eeeeee99aa99aaeebeeebeeeeeeebe000000005555555555555556eeeeeeee
550aa0155500001550000005442442448877887733333333333aa333eeeee333333eeeee99aa99aae999e999eeeeeebe00000000e55555555555556eeeeeeee7
110aa0111000000110000001444224448e7e8e7e33333333333a9333eeee33333333eeee9eae9eaee9a9e9a9eeaaeebb00000000eee5555555556eeeeeeeec7c
510aa055500000055000000544422444eeeeeeee3333333333333333eee3333333333eeeeeeeeeeee999e999eaaa9ebb00000000eeeeee5556eeeeeeeeeeceec
51099055500000055000000544244244eeeeeeee3333333333333333ee333333333333eeeeeeeeee444444444444444400000000eeeeee5556eeeeeeeeeceeec
51000055500000055000000542444424eeeeeeee3333333333333333e33333333333333eeeeeeeeee4eeee4ee4eeee4e00000000eeeee555556eeeeeeeeeeeec
11111111100000011000000144444444eeeeeeee33333333333333333333333333333333eeeeeeeee4eeee4ee4eeee4e00000000eeee55555556eeeeeeceeeec
eeeeeeeeeeeeeeee1111111199999999ddddd5dd77777777777777777777777755555515555555155442444004442445eee55eeebbbbbbbb33333333ee7777ee
eeeeeeeeeeeeeeee11111dd144444444ddddd5ddddddd5dd7dd1111111111dd655655444444555155442444004442445ee5555eeb3b33b3b33333433e7dddd6e
7eeeeeeedd7ddddd1111111124222242ddddd5ddddddd5ddddddd5dddd5ddddd55524440044425155442444004442445e51d115e33333333333333337dd55dd6
c7ceeeee1c1111c11dd1111122422422555555555555555555555555555555551142444004442411544244a00a442445e511115e33433333433333337d5555d6
cceceeee111111111111111122244222d5ddddddd5ddddddd5dddddddddddd5d54424440044424455442444004442445e511115e33333343333333337dd55dd6
ceeeceee111dd1111111dd1122222222d5ddddddd5ddddddd5dddddddddddd5d54424440044424455161161001611615ee5555ee33333333333343337dd55dd6
ceeeeeee111111111111111122112222d5ddddddd5ddddddd5dddddddddddd5d51611610016116155442444004442445eee55eee34333333333333337dddddd6
ceeeecee1dd1111111111111222222225555555555555555555555555555555554424440044424455442444004442445eee55eee33333333333333337dddddd6
ee7777eeeeeeeeeeeeeeeeeeddddd5dd55500515ddddd5ddddddd5ddd042440d5555551599999999144114417777777777777777ee7dddddddddd6eeeeeeee7d
ee7dd6eeeee4eeeeeeeeeeeedd0000dd550aa015dd0000ddddddd5ddd042440d5000000544444444142114217dddddddddddddd6ee7dddddddddd6eeeeeeee7d
777dd666eee4eeeee5eee5eed000000d50a7aa05dd0aa0dddd0000ddd04244ad500aa005d44dd44d14411441e55555555555555eee7dddddddddd6eee76eeee7
7dddddd6e44444eee5eee5ee500a000510aaaa01550aa0555044440550424405100aa0011421142114211421ee7dddddddddd6eeee7dddddddddd6eee7d6e7dd
ee7dd6eeeee4eeee55555555d0aaa00d50a00a05d50aa0ddd042440dd042440d50aaaa051441144114411441ee7dddddddddd6eeee7dddddddddd6eee7dd67dd
ee7dd6eeeee4eeeee5eee5eed00a000d50aaaa05d509a0ddd042440dd042440d50aaaa051421142114211421ee7dddddddddd6eeee7dddddddddd6eee7ddddd5
ee7dd6eeeee4eeeee5eee5eed00a000d50a99a05d50000ddd042440dd042440d5009a0051441144114411441ee7dddddddddd6eee7dddddddddddd6eee7dddd5
e7dddd6eeee4eeeee5eee5ee5555555510000001555555555042440550424405111111111421142114211421ee7dddddddddd6ee7dddddddddddddd6ee7d67dd
d6eeeeeeee76e7dddd6e76ee1111151177777777eee3eeeee3eeeeeeee3eee33eeeee33300000000000000000000000000000000000000000000000000000000
d6eeeeeeeeeee7dddd6eeeee11111511dddd5dddeee3eeee3eee3eeeeee33e33eeeee33300000000000000000000000000000000000000000000000000000000
7eeee76eeeeee7dddd6eeeee11111511dddd5ddd3ee33eee3ee3eeeeeeee3333eeeee33300000000000000000000000000000000000000000000000000000000
dd6e7d6eeeee7dddddd6eeee5555555555555555e3ee3ee33e3eeeeeeeeee333eeeee33300000000000000000000000000000000000000000000000000000000
dd67dd6eeeee7dddddd6eeee1511111115111111e33e3ee3e33eeeeeee3ee333eeeee33300000000000000000000000000000000000000000000000000000000
5ddddd6eeeee7dd5ddd6eeee1511111115111111ee3333e3e3eee3eeeee3e333eeeee33300000000000000000000000000000000000000000000000000000000
5dddd6eeeee7ddd5dddd6eee1511111115111111eeee33333eee3eeeeeee3333eeeee33300000000000000000000000000000000000000000000000000000000
dd67d6eeeee7dddddddd6eee5555555555555555eeeee333ee33eeeeeeeee333eeee333300000000000000000000000000000000000000000000000000000000
__gff__
0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000010100020200000000060a060a0001000000000102000000000200000002020000000002010101010000000000010101
0100000100010101000200020200000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
__map__
00000000000000000000000000570000000000000000000000005700000000000000000000000000000000000000000000000000004f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000570000000000000000005700000000000000570000
00000000000000570000000000000000000000000000570000000000000000000000005800000000005800000000000000000000005d0000000000000057000000000000000000000000000000580000000000000000000000574c0000000000000000005700000000000000005700000000000000004c000000000000000000
00000000000000004c00000000000000005700000000000000000000004c000000000000000000000000000000570000000000575b4e5c00000000004c00000000000000000000000000000000000000000000000000570059494949495a000000000000000000000000000000000000000059494949495a0000000000000000
000000000000005949495a0000000000000000570000000000000059494949495a000000000000000000000000004c00000000004a5f4b000057594949495a005700000000005700000000000000000000000000000000594646464646465a000000000000000000004c00000000000000594646464646465a575949495a0000
49495a00000059464646465a0000000000000000000000000000594646464646465a0000000000000000000059494949495a00004a4d4b00005946464646465a000000000000000000000000000000000067680000005946464646464646465a0000000000000000594949494949495a5946464646464646465a4a4d4d4b0000
414248000000474142414248000000000000000000000000000047414241424142480000000000006768000047414241424800004a604b000047414241424148000000676800000000000000000000006765656800004741424142414241424800000000000000004741424142414248474142414241424142484a60604b0000
404348000000474043404348646464640000000069696969696947404340434043480067680000676565680047404340434800004a4d4b000047404340434048000067656568000000006768000000676565666568004740434043404340434800000000000000004740737373737373737373737373434043484a78794b0000
444048005200474240404448560000566363000056000000005647404440404240486765656855656566650047404440424867684a614b0055477373737344487c0065666565006f70006566000055656566656566004740444042404044404800000000000000004740444042404048474076774044404240484a7a7b4b0000
454048005354474363634548566a6a5663630000566b6a6a6b5647404540404340486566656556656565650047404540434865664a624b005647404040404548560065656565006d6e006565000056656665656565004740454043404045404800000000000000004740454043404048474074744045404340484a7a7b4b0000
5050505050505050505050505050505050505050505050505050505050506c6c5050505050505e50505050505050505050505050505050505e5050505050505050505050505050505050505050505e50505050505050505050505050505050507171717171717171505050505050505050505050505050505050505050505050
5151515151515151515151515151515151515151515151515151515151516c6c515151515151515151515151515151515151515151515151515151515151515151515151515151515151515151515151515151515151515151515151515151517272727272727272515151515151515151515151515151515151515151515151
004f000000000057000000000000005700000000000000000000000000000057000000000000000000000000570000570000000057000000005700000057000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000057000000000000000057000000570057
005d000000000000000000000000000000000057000000000000000000000000000000000000000000000000000000000000000000000000000000000000005700000000000000000000000000000000005700000057005700000000000000000000000000000000000000000000000000000000000000000000000000000000
5b4e5c000059494949495a000000000000000000000057000000000000570000000000000058000000000000000000000000000000000000000000000000000000005700005700000000000000000000000000000000000000000000005700000000000000000000000000570000000000000000000000000000000000000000
4a5f4b00594646464646465a000000000000000000000000570000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004f0000000000000000000000000000000000000000000057000057000000000000000000000000000000000000005949495a0000
4a4d4b5946464646464646465a0000000000000000000000000000000000000000000000000000000000000000959600000000000000000000000000000000000000000000000000000000005d0000000000000000959600000000000000000000000000000000000000000000000000000000000000000000004a4d4d4b0000
4a604b4d844d4d844d4d844d4b000000000000009596000000000000000000000000000000000000000000000097000000000000000000000000000000009596000000000000000000000000880000000000000000970000000000000000000000000000000000008f90949494949494949494949494949494944a60604b0000
4a4d4b4d4d4d4d4d4d4d4d4d4b000000000000009700000000000000000000000000000000000000000000000098000000000000000000000000000000009700000000000000000075757575757575757500000000980000000000000000000000000000000000009192939393939393939393939393939393934a78794b0000
4a614b4d844d4d844d4d844d4b00550000000000980000000000000000000000000000007575757500000000009800000000000000000000000000000000980000007c000000757574857474867474857400000000980000000000000000000000000000000000008b8c939393939393939393939393939393934a7a7b4b0000
4a624b4d4d4d4d4d4d4d4d4d4b00560082827f829882808282827f000000818282810000748383748282818282988282818282827f8000000000000081829800820056828100838374747474877474747482818282988282818282000000000000000000000082008d8e939393939393939393939393939393934a7a7b4b0000
50505050505050505050505050505e507d7d7d7d7d7d7d7d7d7d7d7d6c6c7d7d7d7d6c6c7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d6c6c6c6c6c6c7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d717189897171898971717d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d7d
515151515151515151515151515151517e7e7e7e7e7e7e7e7e7e7e7e6c6c7e7e7e7e6c6c7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e6c6c6c6c6c6c7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e72728a8a72728a8a72727e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e7e
