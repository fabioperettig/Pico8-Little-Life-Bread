pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
function _init()
	
	glb=50 -- global value
	int=0  -- timer
	timer=0-- co0ldown
	
	mood={
		hunger = glb,
		bathroom = glb,
		social = glb,
		fun = glb
	}
	
	--char_obj
	person = {
		life = 100000,
		spr=1,--index
		w=2,h=2, --size 8px*2
		x=55,y=35 --position
	}
	
	--needs init()
	hngr={spr=72}
	bath={spr=74}
	fun={spr=76}
	social={spr=78}
	
	butn={
		up={spr=64},
		lf={spr=66},
		dw={spr=68},
		rt={spr=70}
	}
	
end

function _update()
		
		btncmd()
		
		int+=1	
		
		person.life-=.5
		
		--moodsystem--
		
		mood.hunger = mid(27,mood.hunger,50)
		mood.bathroom=mid(27,mood.bathroom,50)
		mood.fun=mid(27,mood.fun,50)
		mood.social=mid(27,mood.social,50)
				
		mood.hunger-=.0095
		mood.bathroom-=.055
		mood.fun-=.07
		mood.social-=0.15
		
		
		--sprmoodsystem--
		
		if int%30<15 then
			person.spr=33
			else person.spr=1
		end
		
		
		
		if mood.hunger < 40 
		or mood.bathroom < 30 then
		
			if int%30<15then
				person.spr=35
			else person.spr=3
			end
		end
		
		
		--needsystem
		
		if mood.hunger < 30 then
		
			if int%30<15 then
				person.spr = 37
				hngr.spr = 104
				else person.spr = 5
									hngr.spr = 72
			end
		end
		
		
		if mood.bathroom < 30 then
			
			if int%30<15 then
				person.spr = 41
				bath.spr = 106
				else person.spr = 9
									bath.spr=74
			end
		end
		
		
		if mood.fun < 30 then
			
			if int%30<15 then
				person.spr = 43
				fun.spr = 108
				else person.spr = 11
									fun.spr=76
			end
		end
		
	
		if mood.social < 30 then
			
			if int%30<15 then
				person.spr = 39
				social.spr = 110
				else person.spr = 7
									social.spr=78
			end
		end
	
		-- sprite scale
		scale = 2
	
	
	

end

function _draw()

	cls(3)
	
	print(flr(life),32,32)
	print(num,10,10)

	-- bread draw n scale
	
	local sx=(person.spr % 16)*8
	local sy=flr(person.spr/16)*8
	local dw=8*person.w*scale
	local dh=8*person.h*scale
	
	sspr(sx,sy,
		8*person.w,8*person.h,
		person.x-(dw-8*person.w)/2,
		person.y-(dh-8*person.h)/2,
		dw,dh)
	
	--needsbar
--	rectfill(27,120-person.life,39,88,7)
 rectfill(28,115-mood.hunger,39,88,7)
	rectfill(48,115-mood.bathroom,59,88,7)
	rectfill(68,115-mood.fun,79,88,7)
	rectfill(88,115-mood.social,99,88,7)
	
	--needs
	spr(hngr.spr,26,90,2,2)
	spr(bath.spr,46,90,2,2)
	spr(fun.spr,66,90,2,2)
	spr(social.spr,86,90,2,2)
	
	
	--btns
	spr(butn.up.spr,26,107,2,2)
	spr(butn.lf.spr,46,107,2,2)
	spr(butn.dw.spr,66,107,2,2)
	spr(butn.rt.spr,86,107,2,2)

end


-->8

function btncmd()
	
	timer+=1
	
	if btnp(⬆️) and timer > 20 then
		butn.up.spr = 96
	 mood.hunger += 10
	 mood.hunger = mid(10,mood.hunger,50)
		timer=0
	end
	
	if btnp(⬅️) and timer > 20 then
		butn.lf.spr = 98
		mood.bathroom += 10
		mood.bathroom = mid(10,mood.bathroom,50)
		timer=0	
	end
	
	if btnp(⬇️) and timer > 20 then
		butn.dw.spr = 100
		mood.fun += 10
		mood.fun = mid(10,mood.fun,50)
		timer=0	
	end
	
	if btnp(➡️) and timer > 20 then
		butn.rt.spr = 102
		mood.social += 10
		mood.social = mid(10,mood.social,50)
		timer=0	
	end
	
	
	if timer > 3 then
		butn.up.spr = 64
		butn.lf.spr = 66
		butn.dw.spr = 68
		butn.rt.spr = 70
	end

	
end