function init()
  
  for i=1,1 do
    softcut.enable(i,1)
    softcut.buffer(i,1)
    softcut.loop(i,1)
    softcut.position(i,0)
    softcut.play(i,1)
  end
  
  
  
  --voice 1 : record head
  softcut.level_input_cut(1,1,1)
  softcut.level_input_cut(2,1,1)
  softcut.level(1,0)
  softcut.loop_start(1,0)
  softcut.loop_end(1,10)
  softcut.rec(1,1)
  
  


  params:add_binary("rec_state","rec state","toggle",0)
  params:set_action("rec_state",function(x) softcut.rec_level(1,x*params:get("rec_level")) end)
  params:add_control("rec_level","rec level",controlspec.AMP)
  params:set_action("rec_level",function(x) softcut.rec_level(1,x*params:get("rec_state")) end)
  params:set("rec_level",1.0)
  
  params:add_control("pre_level","pre level",controlspec.AMP)
  params:set_action("pre_level",function(x) softcut.pre_level(1,x) end)
  params:set("pre_level",0.5)
  
  params:add_control("rec_rate","rec rate",controlspec.RATE)
  params:set_action("rec_rate",function(x) softcut.rate(1,x) end)
  
  params:add_number("play_start1","play start1",0,10,0)
  params:set_action("play_start1",function(x) softcut.loop_start(1,x) end)
  params:add_number("play_end1","play end1",0,10,2)
  params:set_action("play_end1",function(x) softcut.loop_end(1,x) end)
  params:add_control("play_level1","play level 1",controlspec.AMP)
  params:set_action("play_level1",function(x) softcut.level(1,x) end)
  params:set("play_level1",1.0)
  
  
  params:bang()
  
end

function key(n,z)
  if n==2 then
    softcut.buffer_clear()
  end
  
  if n==3 and z==1 then
    if params:get("rec_state")==0 then
      softcut.position(1,0)
    end
    params:delta("rec_state",1)
  end
  
end

