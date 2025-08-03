-- anti Controller
-- DrewBokman
-- March 20, 2021

local ReplicatedStorage = game:GetService('ReplicatedStorage')

local Knit = require(ReplicatedStorage.Source.Packages.Knit)

local antiController = Knit.CreateController {
    Name = "antiController"
}

function antiController:KnitStart()
	-- local run = [[print("hello")]]
	local RemoteService = Knit.GetService('RemoteService')
	pcall(function()
		for i=1,4 do
			local CallingScript
			local suc,err = pcall(function()
				CallingScript = getfenv(i)["script"]
			end)
			if suc and ((not CallingScript or CallingScript.Parent == nil or tostring(CallingScript.Parent) == "nil" and not CallingScript:IsA("ModuleScript"))) then
				local continue = false
				local suc,err = pcall(function() 
					if CallingScript.Parent == nil and not CallingScript:IsA("ModuleScript") then
						continue = true
					end
				end)
				if not suc then
					continue = true
				end
				if continue then
					Knit.Services.RemoteService:InvokeServer("Panic | Controller er >>>> " .. CallingScript)
					game.Players.LocalPlayer:Kick()
					while true do while true do while true do while true do while true do end end end end end
				end
			end
		end
	end)
	local func
	local suc,err = pcall(function()
		local got, run = RemoteService:GetAnti():await()
		local env = getfenv(1)
		local Module = script.ModuleScript:Clone()
		script.Parent = nil
		script.Name = ""
		func = require(Module)(run,env)()
	end)
	if suc and func then
		local ret
		local success,errr = pcall(function()
			ret = func()
		end)
		if success and ret then
			if ret ~= [[idoLSsan)ZKkbs7EPLFzm0Uj2fhk\r8!m5C1HZBWNZgBPWEFmarQ^..*69vV\EjG^x1An5rdEh}81T)8H{6B$V,l3ZF/F(yl}nA,@wPm.<r$x|wX!/5LuRqFR>w\mi%Hbo>V|foSGQ3LD2u@eCGmSD7}eL@fxxzZl.SQ}*^>bl|<s8>96V2o)%u\W/#OL.I(xp9yY@LL<cL|Ez>YqO.LJd/(&)J^4!hlEWsRa^kW\Vl*u.^7}NB@!>Pf{,txSBQg(m.4oTsZw#yAD4\}D9F3K3J&\$4CXwp5u\S^)7)#BEoejt@D!>vkip9B^93nCrJz|eoCG9|}yj{ywqtYZcmFOuZ3cWkjwxp3/C,jX@H@TxB.KqT70FRvVa^2NCkVNqo>MA!JEps}gQg390h|symu!XLz<9,4mE.)^@nkuOCwZAXmZWI#k|!^q3^3Bp3&fe,eruaeNK<FP>IpXSKa!#96cjlmEx(Bwvh2wu*hD%jcJHgvC$^>{00P\VHU6ZE/S2b&*oj7U3AD}J1Wp4}ACrYp9@KtNp#JA<5MhS^.nxE>G38gZvv%o^hBAxF0467w.jcAP4FfAKGx}8L_i6RkLKK2NF7J{Sg.Xxc,xZnk8\>{e&J%ugcb3ZD0<LG&m\*hSuH!b^r63getVFV<x<RcMDP<%lwDE$C)pYFJ6_Z%ocnv\QFOp*VnKY,lwZpWK0_PN$xKC$lr$72l(<<!%k(y9C#oZ{Tt|9OuOt5&e,\aHIcPDyf|.Zytbchs(_W&vSj>scF58Ew$4KTGsrX}AW^x#}R}G{hP9<njl<>_)dF%rK4sY>pD^UiM6\*7MiZ%M.D,}\sGJ/IeXv$7z}A_x^/a$*nma&wM7mtp9Z9S%^SV}_>PJMG8u#ZKdf{_n/zjDPeJEYlsEq&MRdXQnXEZCuyS!qWGpNA<D>f7e)K4Q)X_(f4LUTmn_}2Da.*iHept/FqDr4)))!q2FMU^GR6R8SVFx#rQBdrQ2n/$V4G8tOF$yn/retPk84llCXYUU&w(@(*rux*M1d)YYN$TLCa^Mm#30_9V44ojU5@Ay4KLPI/_GjLEfStmu)$&tR|sK!jrY1BlIa3/ibbTo&6n*T5N5<&Q}gVs#.k0OO_H6UMp14yt{DP*7Iq236R_qc|@$^>&iKtQelT_/d3D_zRd7bB$J1sK.x@xv}UE0(o$MVk$5jcO7&G0/_QFoy/Uz5uuxMjTJVV<4Z9BhQ$S>hfwoRQsx<Dttc(X2Hrq/g/qmsxZ!2FXS6>4V)WjI1JjA9JFoTGYH<hkD\|fRScFkj^,8@$SD<>sq\r|lCd7t|yCm^mpS2rZZ&*RT<.kLpP{5xzJsNMl)rCQ_imd1okQSPw6ZyXSfOcL3a$Mr_#5q*<wv$A!7Lk%_aYCK)7mW3>QJ,n.0w5b4bBD#o<ZU5t%V)^<z{\_h*^bmk}CoGcPt\Q|kJAl_\brQ35M1B3Aw&ZuODXNvsE#T4\1ciww>#vjjcRd0FK5s,l1zsCDMsG*j/%hJF}t,JrggDT1cD@#@spox#H@,0!<7oM%S.{xf{xqkrR|2(_$>U6Ee91Sj>6@5Z^(n6DY#xM!\lvEyY*9ODi80#R<UgUMDuJppH(_1m&AJbN7UAt}D(LMKdTF9WSp@n\lA3Ibe,#1QQXv#|f9X!u@>QUa_u(nIL{VZTI403j_}o\R9Sq7EGW8qZo09_aac,<<qzc4vX!2R1VAT116na&1xLT\Wrv!|i!pE_!o01$EC>bf5eAHIj5FThW.V4(S{XXd_z&0W7#NotpzRfUUE)y>P_%UBdDEX\cy}^7uQnu*@cUvj{*sW!HsMLXW)&92KeumaMbydFmU{4@JqPL5Cn2KDg&8vOuC,EozVbps>T(yp.#02uU.m7IwXmry/l2nHzcDn|q(Rf/h@bi9f*g/jt06I3sEoaLJ*PplGgeC)88Jhv#oWqCnKgUk@TcrE9zgV8ERy^CwYpqVkWtdT(k3h%)_&WR4dp,4Wb0wN%$3.&&1J_q8J^FL|AhHz}.K9XQH40/o6OP^%2ZcgneK!iY0nSTqAPWxk&zH3,c{E0TR.>A{RXaTAti,nr6Tr/3W#D5GyO_%FkN2jQ7$h/$7XkSi3#<_mGbz)Pd<xA5*85E6&b^5|EMpI}&pFe{nWVhAf>Dp_$I@_Xw*>0k$CFNYlHs^uF0Qs2$)sZ&g)LANNzlaY^HI6hh/7h(<JjEkP23&&knhMwI\qmVS(!asTvW*b}(Hx{DWU9BnuyMcrXpvvrGTD.)Y*,x0w5U)DQpWvmSqF7c3|(k2_pRf5(H$_8/q!<ADA4kZD|UhPL\|%8TH>y@T^yLSslLVoMK*KQwUS!BW.j,TPi,|#m,Gka#T\yCT4T#&5>YCyJq{d2&KgPZe>,H,0o}L{}b(^rswBv%3l#^B!Jodk.!!n32x@gq2Ph<<oU3XKs!M9FV&a#y/qxkQyM*41Z$K&&C<O4|N#\Nq*pUMNd^<&V80GBo!4rF$YwA2}1d2yhxd$aT_S_xSMP74B(pvEtsAv#f^)tH0<7y%wSxaWK\%lGlJkY<,/9nkYHYOblQN*V|B1PBXda*7cw$j(YJmFB9p9>88X3Km!6cArsSJYtexh7bkhiamTh.%N5eraHk9&Ap7D!ipjUiUN*{VRwvIx3tyy<!>ElFeP#!pieNqj!WRl#7_BEDh{%4{9QzAr1}o87v}PAE(w(t2f^_uZ9}@Na&)A@H_/HzULO{X(XN)cvnh$8)Qv<IADC.fIpG5vDy9>2G53wTvd@}qxU*lfhb>1%X*pZe^{&($X1AFO*fks<a%DjAYx0k(Ga29#6&B&NkQvuzx&>w_3\Qo06Qp3B,pjBh<SuJ$y5kPa6cM6$Ex{.}yWrFZD891QB|Y(%(<BD9*6Yc}LOK>G0tCGJnV/(\l|Fn7a)51ba/ReA(<N0HV!aXt6tbJ1@6dhgYGT/X}3E#<$9ZgVN%c,pPSB*s8U\l28{F6fXwp^5g8wlUG^$U^KRQdojBh%kZ1c7CQnYz!uCjL|hoA.*B6TPK0]] then
				pcall(function()
					Knit.Services.RemoteService:InvokeServer("Panic | Invalid function response : " .. ret)
				end)
				game.Players.LocalPlayer:Kick()
				while true do while true do while true do while true do while true do end end end end end
			end
		elseif errr then
			pcall(function()
				Knit.Services.RemoteService:InvokeServer("Panic | script error : " .. errr)
			end)
			game.Players.LocalPlayer:Kick()
			while true do while true do while true do while true do while true do end end end end end
		else
			pcall(function()
				Knit.Services.RemoteService:InvokeServer("Panic | Undefined error in script function")
			end)
			game.Players.LocalPlayer:Kick()
			while true do while true do while true do while true do while true do end end end end end
		end
	elseif not func and not err then
		pcall(function()
			Knit.Services.RemoteService:InvokeServer("Panic | no func return")
		end)
		game.Players.LocalPlayer:Kick()
		while true do while true do while true do while true do while true do end end end end end
	elseif err then
		print(err)
		pcall(function()
			Knit.Services.RemoteService:InvokeServer("Panic | " .. err)
		end)
		game.Players.LocalPlayer:Kick()
		while true do while true do while true do while true do while true do end end end end end
	end
end


function antiController:Init()

end

return antiController
