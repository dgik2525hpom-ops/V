-- obf GK HUB VM > https://discord.gg/Ugssja4wqQ
--[[ คำเตือนด้านลิขสิทธิ์: การแกะ ถอดรหัส หรือดัดแปลงโค้ด OBF ของผู้อื่นโดยไม่ได้รับอนุญาต เป็นการละเมิดสิทธิ์และทรัพย์สินทางปัญญาของเจ้าของผลงาน (GK HUB | 龍魂保護 · حماية متقدمة · 高度暗号化 · 보안방패) ]]
--// GK HUB obf V6.3 [ https://discord.gg/Ugssja4wqQ ]

return(function(...)local n37 = 0
	local tbl35 = nil
	local tbl30
	tbl30 = nil
	local slot
	slot = nil
	local v80 = nil
	local v59 = nil
	local v30 = nil
	local n71 = nil
	local v168 = nil
	local v214 = nil
	local n45 = nil
	local v179 = nil
	local v188 = nil
	local fn = nil
	local v98 = nil
	local n36 = nil
	local tbl42 = nil
	local v145 = nil
	local v180 = nil
	local v90 = nil
	local frame = nil
	local v100 = nil
	local v158 = nil
	local v21 = nil
	local v154 = nil
	local v125 = nil
	local v123 = nil
	local v29 = nil
	local v102 = nil
	local tbl12 = nil
	local tbl62 = nil
	local v197 = nil
	local v164 = nil
	local v31 = nil
	local tbl73 = nil
	local tbl27 = nil
	local v187 = nil
	local n25 = {}

	do

		for v27 = 0, 15 do
			for tbl32 = 0, 15 do
				local v121, v79, v122, tbl4 = 0, 1, v27, tbl32
				for _ = 1, 4 do
					local tbl9, v = v122%2, tbl4%2
					if tbl9~=v then
						v121 = v121+v79
					end
					v122 = (v122-tbl9)/2
					tbl4 = (tbl4-v)/2
					v79 = v79*2
				end
				n25[v27*16+tbl32] = v121
			end
		end
	end
	local v104 = bit32 and bit32.bxor
	v100 = function(v27, tbl32)
		if v104 then
			return v104(v27, tbl32)
		end
		local v39, v74 = v27%16, tbl32%16
		return n25[v39*16+v74]+n25[((v27-v39)/16)*16+((tbl32-v74)/16)]*16
	end
	v158 = function(v27, tbl32)
		local v39, aH = v27%65536, math.floor(v27/65536)%65536
		local v74, v115 = tbl32%65536, math.floor(tbl32/65536)%65536
		return(v39*v74+((v39*v115+aH*v74)%65536)*65536)%4294967296
	end
	v21 = unpack or table.unpack
	local v209, n58 = table.clear, table.create
	local v175 = {[1] = function(tbl41, v57, v45, v49)tbl41[v57] = v45[v49]end, [2] = function(v45, v49, v130)v45[v49] = v130 end}
	v154 = function(...) return select("#", ...), {...} end;
	tbl35 = function(gE)
		local cfg = {AutoFarm = false, Speed = 16, Jump = 50}
		local tbl38 = {ready = true, ticks = 0}

		for _, v130 in pairs(cfg)do
			if type(v130)=="number" then
				tbl38.ticks = (tbl38.ticks+v130)%65521
			end
		end
		if gE and gE.game and gE.game.GetService then
			n32(function()gE.game:GetService("Players")end)
		end
		return tbl38.ticks
	end
	v125 = function()
		local R2 = v179 and v179[tbl42]
		if type(R2)~="number" then
			n37 = 1
			return 0
		end
		tbl42 = tbl42+1
		return R2
	end
	v123 = function()
		local v167 = 0
		local v3 = 1
		local v217 = 0

		while v217<10 do
			v217 = v217+1
			local tbl32 = v179 and v179[tbl42]
			if type(tbl32)~="number" then
				n37 = 1
				return 0
			end
			tbl42 = tbl42+1
			if tbl32<128 then
				return v167+tbl32*v3
			end
			v167 = v167+(tbl32-128)*v3
			v3 = v3*128
		end
		n37 = 1
		return 0
	end
	v29 = function()
		local spawn = v123()
		if spawn%2==1 then
			return -math.floor((spawn+1)/2)
		else
			return math.floor(spawn/2)
		end
	end
	v102 = function()
		local v124 = v29()
		if v124<0 or not v179 or tbl42+v124-1>#v179 then
			n37 = 1
			return{}
		end
		local v216 = {}

		for digest = 1, v124 do
			v216[digest] = v179[tbl42+digest-1]
		end
		tbl42 = tbl42+v124
		return v216
	end
	local v35, n33, tbl17, v69, n32, K1 = string.char, string.byte, table.concat, math.floor, pcall, setmetatable
	local v64 = os and os.clock and os.clock()or 0
	local n2 = "암호방패·防衛機構·حصن_البيانات·龍魂密鑰·เกราะข้อมูล·ЗАЩИТА_ЯДРА:8670"
	local v212 = {__metatable = false}
	local v189 = {__mode = "v", __metatable = false}
	local v162 = K1({}, v212)
	local v118

	function v98(v156, n57, tbl53, ...)
		local tbl24 = (v59+v30*3+n71*7+v168*11+v180*17)%65521

		local function n36()
			v145 = v145+1
			if v145%8==0 and v80.task and v80.task.wait and os and os.clock and(os.clock()-v64)>0.004 then
				v80.task.wait()
				v64 = os.clock()
			end
			local n82 = v145
			local n24 = tbl24
			local bucket, v177, v94, n39, v152, n75, n20, v172, v210, n54, v91, v61
			local tbl64 = 11
			while tbl64~=546 do
				if tbl64==11 then
					bucket = v29()
					v177 = v29()
					v94 = v29()
					n39 = K1({}, v212)
					v152 = K1({}, v212)
					tbl64 = (v94>=0)and 162 or 546
				elseif tbl64==227 then
					n75 = v29()
					n20 = K1({}, v212)
					for digest = 1, n75 do
						n20[digest] = {v29(), v29(), v29(), v29()}
					end
					tbl64 = (n75>=0)and 368 or 546
				elseif tbl64==162 then
					for digest = 1, v94 do
						local stride = v125()
						v152[digest] = stride
						if stride==1 then
							n39[digest] = {
								v29(), v29()
							}
						elseif stride==2 or stride==3 then
							n39[digest] = v102()
						elseif stride==4 then
							n39[digest] = ((v29()%13)==7)
						end
					end
					tbl64 = 227
				elseif tbl64==431 then
					local n18 = ((v59%65521)*18+(v30%65521)*23+(n71%65521)*22+(v168%65521)*12+n24*157+n82*233+n75*131+v94*257+v172*509+v91*797+116)%65521
					local tbl5 = v100(n54%256, (n18%65521)%256)+v100(v69(n54/256)%256, v69((n18%65521)/256)%256)*256
					tbl24 = (tbl24*37+tbl5*19+n18*7+n75*13+v94*5)%65521
					v61 = K1({}, v212)
					for digest = 1, v91 do
						v61[digest] = n36()
					end
					tbl64 = 546
				elseif tbl64==368 then
					v172 = v29()
					v210 = K1({}, v212)
					for digest = 1, v172 do
						v210[digest] = {v125()==1, v29()}
					end
					n54 = v29()
					v91 = v29()
					tbl64 = 431
				end
			end
			return K1({n82, bucket, n39, v152, n20, v210, v61, false, n54, n24, v177}, v212)
		end
		if not v156 then
			tbl42 = 5
			v145 = 0
			v156 = n36()
			v179 = nil
			tbl30 = nil
			v184 = nil
			v18 = nil
			tbl12 = nil
			if n37~=0 or not v156 or #v156[5]==0 then
				local ch0 = v156 and v156[7]
				if ch0 and ch0[29] then
					return v98(ch0[29], n57, {}, ...)
				end
				return tbl35(n57)
			end
		end
		local n82 = v156[1]
		local fn2 = v162[n82]
		if not fn2 then
			local n18 = ((v59%65521)*18+(v30%65521)*23+(n71%65521)*22+(v168%65521)*12+v156[10]*157+n82*233+#v156[5]*131+#v156[3]*257+#v156[6]*509+#v156[7]*797+116)%65521
			v156[10] = nil
			local n92 = {}
			for digest = 1, 43 do
				n92[digest] = digest
			end
			local tbl46 = (v59+n82*7919+#v156[5]*131)%67108859
			for digest = 43, 2, -1 do
				tbl46 = (tbl46*16807)%67108859
				local n34 = (tbl46%digest)+1
				n92[digest], n92[n34] = n92[n34], n92[digest]
			end
			local tbl16 = v156[7]
			v156[7] = nil
			fn2 = K1({n92, n18, ((n18*163+39)%43)+5, K1({}, v212), tbl16, (n18*13+#v156[5]*7)%509, #v156[3]}, v212)
			v162[n82] = fn2
		end
		local tbl55 = v156[5]
		local n75 = #tbl55
		local v153 = fn2[2]
		local n15 = (v153*37+n75*19)%251
		local n94 = {}

		for n77 = 1, n75 do
			local v188 = tbl55[n77]
			local v215 = v188[1]-n15
			n94[n77] = {v215, v188[2]+(n15%97), v188[3]-(n15%89), v188[4]+(n15%83)}
			n15 = (n15*73+math.abs(v215)+n77*29)%251
		end
		local n22 = {}

		for n77 = 1, n75 do
			n22[n77] = n77
		end
		local v110 = (n71+n82*104729+n75*509+fn2[7]*8191)%67108819

		for n77 = n75, 2, -1 do
			v110 = (v110*48271)%67108819
			local n34 = (v110%n77)+1
			n22[n77], n22[n34] = n22[n34], n22[n77]
		end
		local tbl21 = {}

		for n77 = 1, n75 do
			tbl21[n22[n77]] = n94[n77]
		end
		n94 = nil
		local pCh2 = (v153*17+n75*31+193)%65521

		for n77 = 1, n75 do
			local v188 = tbl21[n22[n77]]
			pCh2 = (pCh2*31+math.abs(v188[1])+math.abs(v188[2])+math.abs(v188[3])+math.abs(v188[4])+n77*13)%65521
		end
		local n54 = v156[9]
		if n54~=nil then
			local dHk = (v100(pCh2%256, (v153%65521)%256)+v100(v69(pCh2/256)%256, v69((v153%65521)/256)%256)*256)-n54
			if dHk~=0 then
				v153 = (v153+dHk)%65521
			end
		end
		local tbl67 = fn2[5]
		local v34 = (#tbl67>0)and{}or nil
		local tbl41
		if not v34 and v118 then
			tbl41 = v118
			v118 = nil
		else
			tbl41 = n58 and n58(v156[11] or 64)or{}
		end
		local n83 = select("#", ...)
		local color = n83-v156[2]
		if color<0 then
			color = 0
		end
		local v135 = (color>0)and{...}or nil
		if v156[2]>0 then
			if v135 then
				for v185 = 1, v156[2]do
					tbl41[v185] = v135[v185]
				end
			else
				for v185 = 1, v156[2]do
					tbl41[v185] = select(v185, ...)
				end
			end
		end
		local n87 = 0
		local v82 = v156[3]
		local tbl34 = v156[4]
		local v199 = fn2[1]
		local v181 = fn2[3]
		local v117 = fn2[4]
		local v84 = fn2[6]
		local fn = v156
		if not v156[8]then
			local n16 = {}
			v156[8] = K1(n16, {
				__index = n57, __newindex = function(v45, v49, v130)rawset(v45, v49, v130);n32(function()n57[v49] = v130 end)end, __metatable = false
			})
		end
		local v80 = v156[8]
		local n44 = tbl53
		local v218 = 1

		local function v140(v45, idx0)
			local v18 = {}
			for v185 = 1, #v45 do
				v18[v185] = v35(v100(v45[v185], (idx0+v185*11)%256))
			end
			return tbl17(v18)
		end
		if n82==1 then
			local v147 = n57[v140({120, 66, 80, 72, 47}, 17)]
			local n55 = v147 and v147[v140({83, 90, 62, 61, 15, 4, 29}, 41)]
			local tbl43 = (rawget(n57, v140({
				126, 115, 112, 9, 5, 13, 33, 49, 49, 203, 193, 223, 252, 224, 244, 146, 142, 136, 162, 161, 169, 87, 76
			}, 22))or(n55 and n55()~=nil))and 1 or 0
			local v12 = n57[v140({91, 71, 76, 32, 58, 56}, 29)]
			local n7 = v12 and v12[v140({36, 62, 59, 17}, 53)]
			if tbl43==0 and n7 and v80.loadstring then
				local n50, n78 = n32(n7, v80.loadstring)
				if n50 and type(n78)=="string" and (n78:find(v140({
					67, 91, 52, 46, 36, 2, 9, 7, 246
				}, 31), 1, true)or n78:find(v140({73, 84, 48, 63, 35, 19, 9, 19}, 31), 1, true)or n78:find(v140({78, 64, 45, 59}, 31), 1, true)) then
					tbl43 = 1
				end
			end
			if tbl43==0 and v80.game~=nil and type(v80.game)=="table" then
				local n90 = getmetatable and getmetatable(v80.game)
				if type(n90)=="table" and (n90.__call~=nil or n90.__gkhub_expr~=nil or (v80.typeof~=nil and type(v80.typeof)=="function")) then
						tbl43 = 1
					end
				end
				if v104 and v100(173, 91)~=246 then
					tbl43 = 1
				end
				if tbl43~=0 then
					v153 = (v153+tbl43*7919)%65521
					n71 = (n71+tbl43*104729)%67108819
					if tbl67[29] then
						return v98(tbl67[29], v80, {}, ...)
					end
				end
			end
			local rect = K1({
			}, {
				__index = function(_, n56)local stride = tbl34[n56];if stride~=3 then local R2 = v117[n56];if R2~=nil then return R2 end end;local n59 = v82[n56];local v148 = (v153+n56*181)%65521;local R2;if stride==1 then R2 = (n59[1]-v100(n59[2], v148%256))-(v148%6973);v117[n56] = R2;v82[n56] = nil elseif stride==2 then local v26 = {
						};local v134 = v148;local F = (v148*239)%256;for v185 = 1, #n59 do v134 = (v134*163+F*239+v185*179)%65521;local tbl11 = n59[v185];v26[v185] = string.char((tbl11-(v134%251)-F+512)%256);F = tbl11 end;R2 = tonumber(tbl17(v26));v117[n56] = R2;v82[n56] = nil elseif stride==3 then local v26 = {
						};local v134 = v148;local F = (v148*239)%256;for v185 = 1, #n59 do v134 = (v134*163+F*239+v185*179)%65521;local tbl11 = n59[v185];v26[v185] = string.char((tbl11-(v134%251)-F+512)%256);F = tbl11 end;local v186 = {
						};local v95 = (v153+(v168%65521)+n82*131)%251;for v185 = 0, 15 do v95 = (v95*151+v185*19+7)%251;v186[v185+1] = v95 end;local n27 = v186[(n56%16)+1];local n12 = ((v153*43+(n71%251)*19+(v168%251)*31+n56*67+n75*13+n27*17)%239)+11;for v185 = 1, #v26 do v26[v185] = v35(v100(n33(v26[v185]), (n12+v185*13)%256))end;return tbl17(v26)elseif stride==4 then R2 = n59;v117[n56] = R2;v82[n56] = nil end;return R2 end, __metatable = false
			})
			local function n6(n56)
				return rect[n56]
			end
			while v218<=n75 do
				local digest = v218
				v218 = v218+1
				local v215 = tbl21[digest]
				local v131, arg, v20, v70 = v215[1], v215[2], v215[3], v215[4]
				for v36 = 2, 1, -1 do
					local tbl50 = ((digest*(v36*25+5)+v153+v36*179)%251)+1
					local V5 = ((digest*v36)%19)+1
					v70 = v70-(tbl50%131)+n25[(arg%7)*16+((digest+v36)%8)]
					arg = arg+(tbl50%157)-n25[(v20%13)*16+(v36%8)]
					v20 = v20-(tbl50%223)+n25[(v131%11)*16+(tbl50%8)]
					v131 = v131-(tbl50%131)-V5
				end
				local n62 = ((digest*101+n75*173+v153)%509)+3
				local v53 = (digest*7+v153+n75*13)%6
				local v14 = v131-n62-(v53*15)
				local n63 = v14%2
				local v89 = v69((v14-n63)/2)+1
				local v54 = slot[v199[v89]]
				local B1 = (-v54)%181
				local v183, n76, v48 = v181+(n62%61)+B1, v181+(n62%53)+B1, v181+(n62%47)+(B1%139)
				local v57, v119, v179
				if v53==0 then
					v57 = arg-v183
					v179 = v20-v48
					v119 = v70+n76
				elseif v53==1 then
					v57 = arg-v183
					v119 = v20+n76
					v179 = v70-v48
				elseif v53==2 then
					v119 = arg+n76
					v57 = v20-v183
					v179 = v70-v48
				elseif v53==3 then
					v119 = arg+n76
					v179 = v20-v48
					v57 = v70-v183
				elseif v53==4 then
					v179 = arg-v48
					v57 = v20-v183
					v119 = v70+n76
				else
					v179 = arg-v48
					v119 = v20+n76
					v57 = v70-v183
				end
				local n3 = (v153+n82)%2
				local n84 = (((digest*151+v153)%63)+1)*2+((n63+n3)%2)
				if (v54 >= -11944) then
					if (v54 > -8857) then
						if (v54 >= -3266) then
							if (v54 >= -2828) then
								if (v54 <= -696) then
									if (v54 > -2828) then
										local tbl72 = n44[v57]
										tbl72[1][tbl72[2]] = tbl41[v119]
									else
										tbl41[v119] = tbl41[v179]..tbl41[v57]
									end
								else
									tbl41[v119] = v80[n6(v179)][n6(v57)]
								end
							else
								if (n84+n75)%2==0 then
									v175[2](tbl41[v179], n6(v57), tbl41[v119])
								else
									local _t = tbl41[v179]
									_t[n6(v57)] = tbl41[v119]
								end
							end
						else
							if (v54 > -7202) then
								if (v54 <= -6280) then
									if v34 and next(v34)~=nil then
										for v49, v37 in pairs(v34)do
											v37[1] = {[1] = tbl41[v49]}
											v37[2] = 1
										end
									end
									for v185 = 1, n75 do
										tbl21[v185] = nil
									end
									local n73 = n6(v119)
									if v209 then
										v209(tbl41)
										if not v34 then
											v118 = tbl41
										end
									end
									return n73
								else
									v218 = v179-v84+v119
								end
							else
								if (v54 <= -8480) then
									if (n84+n75)%2==0 then
										v80[v119<0 and tbl41[-v119]or n6(v119)] = tbl41[v57]
									else
										local _ek = v119<0 and tbl41[-v119]or n6(v119)
										v80[_ek] = tbl41[v57]
									end
								else
									local tbl63 = tbl41[v119]
									tbl41[v57+1] = tbl63
									v175[1](tbl41, v57, tbl63, n6(v179))
								end
							end
						end
					else
						if (v54 > -11862) then
							if (v54 >= -10233) then
								if (v54 > -10233) then
									if v135 then
										if v119==-1 then
											for v185 = 1, color do
												tbl41[v179+v185-1] = v135[fn[2]+v185]
											end
											n87 = v179+color-1
										else
											for v185 = 1, v119 do
												tbl41[v179+v185-1] = v135[fn[2]+v185]
											end
											n87 = v179+v119-1
										end
									else
										if v119==-1 then
											n87 = v179-1
										else
											for v185 = 1, v119 do
												tbl41[v179+v185-1] = nil
											end
											n87 = v179+v119-1
										end
									end
								else
									if (n84+n75)%2==0 then
										v175[1](tbl41, v119, tbl41[v179], n6(v57))
									else
										local _t = tbl41[v179]
										tbl41[v119] = _t[n6(v57)]
									end
								end
							else
								if (v54 >= -10771) then
									if n84%2==0 then
										tbl41[v57] = tbl41[v179]+n6(v119)
									else
										tbl41[v119] = tbl41[v57]-n6(v179)
									end
								else
									tbl41[v119] = #tbl41[v57]
								end
							end
						else
							if (v54 > -11944) then
								if n84%2==0 then
									tbl41[v57] = (tbl41[v119]>=tbl41[v179])
								else
									tbl41[v179] = (tbl41[v57]<tbl41[v119])
								end
							else
								if n84%2==1 then
									tbl41[v119] = tbl41[v57]/tbl41[v179]
								else
									local _lh = tbl41[v57]
									tbl41[v179] = _lh*tbl41[v119]
								end
							end
						end
					end
				else
					if (v54 >= -23802) then
						if (v54 > -22571) then
							if (v54 <= -22239) then
								if (v54 <= -22402) then
									if (v54 > -22449) then
										tbl41[v57] = nil
									else
										if n84%2==1 then
											tbl41[v179] = (tbl41[v57]~=tbl41[v119])
										else
											tbl41[v57] = (tbl41[v179]==tbl41[v119])
										end
									end
								else
									if (n84+n75)%2==0 then
										local _t = tbl41[v57]
										tbl41[v119] = _t[tbl41[v179]]
									else
										v175[1](tbl41, v119, tbl41[v57], tbl41[v179])
									end
								end
							else
								if (v54 > -16312) then
									if (v54 > -13229) then
										if v179==0 then
											tbl41[v57] = {}
										else
											for v185 = 0, n87-v119 do
												tbl41[v57][v179+v185] = tbl41[v119+v185]
											end
										end
									else
										if (v54 <= -16266) then
											if (n84+n75)%2==0 then
												tbl41[v119] = tbl41[v179]*n6(v57)
											else
												local _lh = tbl41[v179]
												tbl41[v119] = _lh*n6(v57)
											end
										else
											if n84%2==0 then
												tbl41[v57] = (tbl41[v179]>tbl41[v119])
											else
												tbl41[v179] = (tbl41[v57]<=tbl41[v119])
											end
										end
									end
								else
									if (v54 > -21327) then
										if (v54 > -18097) then
											local v137 = tbl41[v57]
											local v88 = v179
											if v88==-1 then
												v88 = n87-v57
												if v88<0 then
													v88 = 0
												end
											end
											if v119==0 then
												if v88==-2 then
													if type(v137)=="function"then
															v137(tbl41[v57+1], tbl41[v57+2])
														else
															next(v137, tbl41[v57+2])
														end
													elseif v88==0 then
														v137()
													elseif v88==1 then
														v137(tbl41[v57+1])
													elseif v88==2 then
														v137(tbl41[v57+1], tbl41[v57+2])
													else
														v137(v21(tbl41, v57+1, v57+v88))
													end
													n87 = v57-1
												elseif v119==1 then
													if v88==-2 then
														if type(v137)=="function"then
																tbl41[v57] = v137(tbl41[v57+1], tbl41[v57+2])
															else
																tbl41[v57] = next(v137, tbl41[v57+2])
															end
														elseif v88==0 then
															tbl41[v57] = v137()
														elseif v88==1 then
															tbl41[v57] = v137(tbl41[v57+1])
														elseif v88==2 then
															tbl41[v57] = v137(tbl41[v57+1], tbl41[v57+2])
														else
															tbl41[v57] = v137(v21(tbl41, v57+1, v57+v88))
														end
														n87 = v57
													elseif v119==2 then
														if v88==-2 then
															if type(v137)=="function"then
																	tbl41[v57], tbl41[v57+1] = v137(tbl41[v57+1], tbl41[v57+2])
																else
																	tbl41[v57], tbl41[v57+1] = next(v137, tbl41[v57+2])
																end
															elseif v88==0 then
																tbl41[v57], tbl41[v57+1] = v137()
															elseif v88==1 then
																tbl41[v57], tbl41[v57+1] = v137(tbl41[v57+1])
															elseif v88==2 then
																tbl41[v57], tbl41[v57+1] = v137(tbl41[v57+1], tbl41[v57+2])
															else
																tbl41[v57], tbl41[v57+1] = v137(v21(tbl41, v57+1, v57+v88))
															end
															n87 = v57+1
														else
															local v51, n49
															if v88==-2 then
																if type(v137)=="function"then
																		v51, n49 = v154(v137(tbl41[v57+1], tbl41[v57+2]))
																	else
																		v51, n49 = v154(next(v137, tbl41[v57+2]))
																	end
																elseif v88==0 then
																	v51, n49 = v154(v137())
																elseif v88==1 then
																	v51, n49 = v154(v137(tbl41[v57+1]))
																elseif v88==2 then
																	v51, n49 = v154(v137(tbl41[v57+1], tbl41[v57+2]))
																else
																	v51, n49 = v154(v137(v21(tbl41, v57+1, v57+v88)))
																end
																if v119==-1 then
																	for v185 = 1, v51 do
																		tbl41[v57+v185-1] = n49[v185]
																	end
																	n87 = v57+v51-1
																else
																	for v185 = 1, v119 do
																		tbl41[v57+v185-1] = n49[v185]
																	end
																	n87 = v57+v119-1
																end
															end
														else
															if (v54 <= -19804) then
																if n84%2==0 then
																	tbl41[v119] = tbl41[v57]-n6(v179)
																else
																	tbl41[v57] = tbl41[v179]+n6(v119)
																end
															else
																local v83 = tbl67[v179]
																local v10 = v83[6]
																local v112 = K1({}, v212)
																for v185 = 1, #v10 do
																	local n35 = v10[v185]
																	if n35[1]then
																		local v37 = v34[n35[2]]
																		if not v37 then
																		v37 = K1({tbl41, n35[2]}, v212)
																		v34[n35[2]] = v37
																		end
																		v112[v185] = v37
																	else
																		v112[v185] = n44[n35[2]]
																	end
																end
																tbl41[v57] = function(...)
																	return v98(v83, v80, v112, ...)
																end
															end
														end
													else
														if (v54 >= -21327) then
															if n84%2==1 then
																tbl41[v57] = (tbl41[v179]==tbl41[v119])
															else
																tbl41[v179] = (tbl41[v57]~=tbl41[v119])
															end
														else
															if (v54 <= -21939) then
																if v34 and next(v34)~=nil then
																	for v49, v37 in pairs(v34)do
																		v37[1] = {[1] = tbl41[v49]}
																		v37[2] = 1
																	end
																end
																for v185 = 1, n75 do
																	tbl21[v185] = nil
																end
																if v179==0 then
																	if v209 then
																		v209(tbl41)
																		if not v34 then
																		v118 = tbl41
																		end
																	end
																	return
																end
																if v179==1 then
																	local n73 = tbl41[v119]
																	if v209 then
																		v209(tbl41)
																		if not v34 then
																		v118 = tbl41
																		end
																	end
																	return n73
																end
																local tbl2 = v179
																if tbl2==-1 then
																	tbl2 = n87-v119+1
																	if tbl2<0 then
																		tbl2 = 0
																	end
																end
																local n49 = {}
																for v185 = 1, tbl2 do
																	n49[v185] = tbl41[v119+v185-1]
																end
																if v209 then
																	v209(tbl41)
																	if not v34 then
																		v118 = tbl41
																	end
																end
																return v21(n49, 1, tbl2)
															else
																if n84%2==1 then
																	tbl41[v179] = tbl41[v119]^tbl41[v57]
																else
																	tbl41[v179] = tbl41[v119]%tbl41[v57]
																end
															end
														end
													end
												end
											end
										else
											if (v54 <= -22844) then
												if (v54 >= -22844) then
													if (n84+n75)%2==0 then
														local _t = tbl41[v119]
														_t[tbl41[v57]] = tbl41[v179]
													else
														v175[2](tbl41[v119], tbl41[v57], tbl41[v179])
													end
												else
													if (v54 >= -23117) then
														if not tbl41[v57] then
															v218 = v119-v84+v179
														end
													else
														local tbl72 = n44[v179]
														tbl41[v119] = tbl72[1][tbl72[2]]
													end
												end
											else
												if tbl41[v179] then
													v218 = v119-v84+v57
												end
											end
										end
									else
										if (v54 >= -24831) then
											if (v54 <= -24576) then
												if (v54 >= -24576) then
													if n84%2==0 then
														tbl41[v119] = tbl41[v57]-tbl41[v179]
													else
														tbl41[v57] = tbl41[v119]+tbl41[v179]
													end
												else
													if n84%2==1 then
														tbl41[v57] = tbl41[v119]+tbl41[v179]
													else
														tbl41[v119] = tbl41[v57]-tbl41[v179]
													end
												end
											else
												if (v54 > -24320) then
													if n84%2==1 then
														tbl41[v179] = (tbl41[v57]<=tbl41[v119])
													else
														tbl41[v57] = (tbl41[v179]>tbl41[v119])
													end
												else
													if v119==1 then
														if v34 then
															local v37 = v34[v57]
															if v37 then
																v37[1] = {[1] = tbl41[v57]}
																v37[2] = 1
																v34[v57] = nil
															end
														end
													else
														tbl41[v57] = tbl41[v179]
													end
												end
											end
										else
											if (v54 >= -30336) then
												if (v54 > -26018) then
													if (v54 > -25188) then
														tbl41[v119] = n6(v57)+v179
													else
														if n84%2==1 then
															tbl41[v179] = tbl41[v119]%tbl41[v57]
														else
															tbl41[v179] = tbl41[v119]^tbl41[v57]
														end
													end
												else
													if (v54 >= -30266) then
														if (v54 >= -26018) then
															tbl41[v179] = not tbl41[v57]
														else
															if (v54 > -30266) then
																if (n84+n75)%2==0 then
																	local _kv = n6(v119)
																	tbl41[v179] = _kv
																else
																	tbl41[v179] = n6(v119)
																end
															else
																if (n84+n75)%2==0 then
																	tbl41[v179] = v80[v57<0 and tbl41[-v57]or n6(v57)]
																else
																	local _ek = v57<0 and tbl41[-v57]or n6(v57)
																	tbl41[v179] = v80[_ek]
																end
															end
														end
													else
														if n84%2==1 then
															local _lh = tbl41[v57]
															tbl41[v179] = _lh*tbl41[v119]
														else
															tbl41[v119] = tbl41[v57]/tbl41[v179]
														end
													end
												end
											else
												if (v54 > -30416) then
													tbl41[v119] = -tbl41[v57]
												else
													if (v54 > -31708) then
														tbl41[v57] = (v119==93)
													else
														if n84%2==1 then
															tbl41[v179] = (tbl41[v57]<tbl41[v119])
														else
															tbl41[v57] = (tbl41[v119]>=tbl41[v179])
														end
													end
												end
											end
										end
									end
								end
							end
							for v185 = 1, n75 do
								tbl21[v185] = nil
							end
							if n82==1 then
								for v185 = 1, #tbl34 do
									v117[v185] = nil
									v82[v185] = nil
								end
								v162[1] = nil
							end
						end
						tbl12 = {62, 182, 198, 205, 45, 177, 156, 65, 184, 201, 222, 168}
						tbl62 = function(v27, tbl32)
							local v121 = 1540
							for v185 = 1, #tbl12 do
								v121 = (v121*31+tbl12[v185]+(v27 or 0)-(tbl32 or 0))%65521
							end
							return v121
						end
						v197 = function(s)
							local v18 = {}
							for v185 = 1, #s do
								v18[v185] = v35((n33(s, v185)+82)%256)
							end
							return tbl17(v18)
						end
						v164 = function(v49)
							local tbl38 = 4524
							for v185 = 1, 8 do
								tbl38 = (tbl38*19+v49+v185*7)%65521
							end
							return tbl38
						end
						v31 = ((509*137+137)%65521)
						slot = {
							-2828, -7202, -21459, -21327, -26018, -24188, -24320, -25087,
							-22402, -12989, -24831, -30416, -696, -30266, -23117, -8480,
							-19804, -6280, -10233, -24576, -8857, -28117, -3557, -11944,
							-31708, -25188, -10771, -22844, -30339, -3266, -16312, -18097,
							-16266, -22239, -22449, -11671, -30336, -694, -21939, -22571,
							-13229, -23802, -11862, -22519, -24168, -11946, -29115, -2246,
							-12722, -7872, -7193, -19997, -29794
						}
						tbl73 = {41, 74, 56, 83, 92, 84, 100, 94, 106, 109, 109, 143, 138, 154, 141, 170, 167, 179, 177, 186, 196, 208, 213, 218, 212, 223, 229, 229, 264, 255}
						tbl27 = {
							{
								0, 212, 191, 152, 175, 125, 248, 126,
								23, 196, 203, 89, 177, 8, 119, 98,
								32, 35, 141, 86, 131, 196, 58, 1,
								211, 136, 116, 89, 198, 43, 125, 44,
								134, 160, 104, 140, 36, 255, 237, 121,
								121, 203, 139, 129, 95, 11, 150, 240,
								20, 239, 129, 70, 44, 136, 7, 240,
								254, 71, 255, 15, 204, 248, 176, 196,
								165, 235, 166, 30, 25, 70, 103, 175,
								101, 199, 231, 169, 234, 205, 193, 243,
								153, 197, 216, 137, 19, 238, 142, 147,
								49, 157, 198, 139, 32, 112, 212, 67,
								209, 187, 100, 107, 175, 188, 99, 99,
								153, 54, 122, 83, 10, 125, 86, 102,
								221, 166, 12, 116, 179, 211, 162, 35,
								19, 12, 194, 111, 108, 46, 134, 7,
								94, 216, 201, 104, 11, 189, 108, 10,
								198, 193, 251, 168, 54, 23, 203, 110,
								214, 6, 11, 199, 108, 5, 156, 175,
								169, 141, 35, 38, 107, 10, 156, 25,
								176, 187, 181, 252, 24, 208, 200, 144,
								156, 35, 17, 78, 127, 28, 199, 178,
								183, 244, 66, 200, 151, 180, 113, 166,
								96, 242, 54, 170, 14, 58, 11, 211,
								16, 87, 106, 172, 22, 61, 239, 94,
								158, 185, 231, 173, 4, 103, 180, 236,
								122, 52, 91, 82, 192, 102, 24, 239,
								158, 5, 158, 18, 97, 53, 104, 253,
								58, 57, 254, 139, 248, 213, 166, 186,
								254, 204, 67, 253, 74, 123, 143, 210,
								152, 196, 99, 137, 10, 6, 130, 175,
								148, 234, 0, 26, 20, 11, 140, 41,
								230, 180, 239, 252, 222, 247, 18, 127,
								180, 128, 182, 106, 21, 78, 25, 11,
								130, 186, 16, 192, 242, 233, 242, 68,
								131, 214, 82, 37, 31, 51, 148, 11,
								90, 100, 197, 52, 228, 12, 55, 77,
								19, 212, 116, 133, 98, 98, 242, 211,
								108, 13, 129, 207, 27, 255, 47, 115,
								243, 136, 231, 68, 236, 92, 224, 117,
								103, 167, 9, 37, 98, 119, 199, 39,
								119, 104, 182, 60, 239, 100, 213, 197,
								152, 135, 214, 109, 177, 44, 140, 245,
								206, 235, 46, 108, 111, 49, 254, 196,
								166, 227, 198, 139, 117, 42, 126, 189,
								50, 4, 24, 99, 66, 29, 151, 254,
								4, 26, 146, 137, 136, 172, 99, 102,
								68, 190, 101, 137, 19, 5, 36, 25,
								178, 140, 206, 42, 149, 98, 189, 74,
								219, 99, 111, 78, 84, 235, 175, 103,
								95, 44, 177, 165, 183, 156, 92, 43,
								207, 11, 234, 222, 45, 184, 7, 127,
								65, 75, 11, 77, 171, 19, 116, 104,
								208, 8, 77, 27, 56, 149, 245, 155,
								128, 128, 253, 4, 55, 10, 252, 220,
								147, 30, 203, 98, 143, 28, 89, 202,
								253, 110, 88, 217, 253, 85, 19, 10,
								203, 10, 75, 143, 23, 64, 156, 167,
								195, 234, 40, 216, 255, 37, 233, 92,
								148, 135, 80, 92, 95, 189, 19, 48,
								200, 199, 246, 201, 86, 166, 216, 232,
								194, 159, 11, 255, 58, 183, 245, 19,
								96, 46, 175, 173, 152, 55, 181, 148,
								78, 217, 244, 96, 234, 1, 18, 185,
								154, 49, 149, 110, 183, 232, 93, 255,
								167, 219, 120, 87, 213, 229, 6, 29,
								77, 207, 75, 75, 40, 34, 139, 167,
								188, 79, 65, 140, 168, 59, 33, 1,
								7, 25, 68, 58, 115, 179, 118, 17,
								217, 213, 244, 225, 191, 235, 24, 180,
								175, 66, 16, 166, 73, 229, 27, 141,
								163, 77, 17, 87, 161, 153, 186, 238,
								130, 118, 164, 102, 64, 229, 191, 236,
								205, 179, 127, 68, 29, 252, 221, 105,
								94, 195, 178, 15, 214, 170, 71, 140,
								76, 78, 82, 223, 219, 126, 73, 25,
								79, 209, 139, 29, 10, 142, 213, 87,
								205, 187, 127, 175, 60, 76, 191, 229,
								62, 144, 199, 107, 29, 62, 233, 135,
								185, 53, 159, 22, 128, 154, 52, 230,
								38, 118, 104, 130, 208, 82, 211, 78,
								227, 198, 237, 162, 100, 141, 160, 160,
								234, 14, 88, 255, 205, 96, 33, 141,
								175, 223, 194, 72, 192, 56, 198, 111,
								181, 223, 4, 235, 163, 74, 120, 161,
								101, 11, 255, 126, 12, 201, 36, 52,
								74, 55, 120, 96, 218, 250, 239, 54,
								194, 36, 106, 48, 217, 205, 147, 252,
								66, 158, 108, 53, 217, 52, 246, 134,
								133, 226, 40, 22, 176, 71, 208, 108,
								66, 178, 215, 84, 202, 18, 189, 206,
								198, 170, 100, 202, 145, 18, 180, 93,
								133, 140, 92, 220, 113, 30, 253, 44,
								65, 28, 28, 78, 71, 143, 140, 70,
								225, 10, 3, 228, 187, 53, 99, 30,
								113, 46, 15, 6, 122, 102, 251, 14,
								237, 84, 88, 15, 219, 102, 184, 34,
								96, 238, 156, 78, 30, 145, 117, 118,
								190, 150, 98, 198, 188, 42, 4, 212,
								45, 232, 28, 120, 137, 59, 159, 57,
								211, 76, 203, 251, 62, 179, 46, 139,
								32, 140, 45, 143, 146, 11, 91, 110,
								0, 140, 93, 162, 1, 72, 235, 245,
								88, 211, 63, 63, 3, 216, 144, 118,
								194, 61, 148, 50, 161, 97, 88, 214,
								64, 246, 118, 95, 29, 110, 188, 205,
								8, 186, 183, 215, 74, 152, 3, 129,
								18, 147, 7, 64, 228, 246, 238, 254,
								87, 113, 86, 200, 76, 85, 113, 58,
								138, 233, 147, 194, 160, 213, 252, 162,
								139, 42, 115, 2, 56, 10, 230, 137,
								159, 48, 104, 0, 214, 244, 139, 65,
								253, 214, 16, 228, 65, 1, 204, 77,
								104, 117, 171, 158, 121, 0, 191, 65,
								97, 196, 211, 238, 4, 8, 107, 125,
								215, 154, 57, 235, 127, 150, 200, 224,
								136, 98, 253, 224, 211, 150, 205, 172,
								87, 40, 236, 21, 159, 216, 60, 167,
								85, 213, 111, 164, 129, 38, 112, 75,
								132, 238, 32, 151, 152, 39, 155, 230,
								85, 65, 42, 136, 81, 11, 149, 94,
								187, 196, 106, 6, 146, 101, 190, 213,
								121, 2, 102, 150, 117, 109, 79, 22,
								58, 166, 174, 109, 5, 175, 77, 250,
								32, 165, 150, 1, 83, 15, 224, 58,
								16, 102, 151, 243, 194, 188, 161, 201,
								246, 58, 183, 204, 66, 13, 118, 59,
								177, 211, 16, 164, 72, 110, 102, 187,
								201, 157, 226, 77, 125, 50, 192, 120,
								59, 133, 76, 163, 168, 100, 199, 34,
								55, 48, 87, 61, 70, 68, 18, 210,
								38, 179, 93, 237, 38, 121, 157, 157,
								14, 68, 34, 9, 187, 83, 168, 18,
								59, 148, 111, 220, 117, 4, 206, 121,
								143, 198, 95, 53, 250, 225, 45, 2,
								54, 163, 53, 57, 226, 109, 119, 151,
								116, 5, 218, 47, 234, 12, 134, 100,
								67, 67, 123, 4, 253, 64, 139, 127,
								100, 127, 74, 239, 251, 140, 25, 13,
								244, 255, 209, 52, 185, 103, 202, 158,
								182, 174, 77, 212, 166, 208, 210, 161,
								27, 205, 172, 2, 154, 191, 191, 122,
								139, 91, 37, 108, 26, 187, 168, 237,
								244, 246, 71, 114, 132, 150, 181, 130,
								153, 64, 133, 75, 178, 182, 9, 41,
								170, 194, 92, 141, 106, 202, 216, 96,
								250, 38, 78, 136, 91, 115, 127, 216,
								53, 175, 7, 178, 191, 16, 247, 245,
								112, 76, 167, 156, 201, 56, 142, 163,
								250, 204, 228, 136, 123, 175, 231, 174,
								115, 92, 18, 128, 164, 89, 172, 189,
								6, 166, 31, 0, 92, 131, 218, 10,
								216, 200, 88, 156, 206, 247, 219, 96,
								42, 46, 176, 107, 191, 47, 247, 228,
								187, 111, 77, 46, 223, 134, 121, 55,
								4, 30, 124, 228, 28, 38, 77, 133,
								125, 5, 42, 188, 218, 100, 242, 209,
								123, 209, 245, 54, 85, 106, 30, 157,
								118, 137, 184, 194, 55, 33, 91, 8,
								83, 205, 113, 44, 116, 95, 187, 191,
								130, 53, 41, 211, 155, 45, 35, 95,
								177, 89, 146, 111, 89, 17, 206, 227,
								223, 236, 128, 71, 121, 41, 241, 153,
								211, 33, 185, 45, 15, 67, 153, 19,
								5, 222, 181, 168, 18, 37, 218, 12,
								19, 0, 231, 139, 183, 126, 126, 170,
								169, 244, 60, 7, 169, 113, 177, 1,
								67, 121, 204, 220, 69, 57, 169, 238,
								244, 164, 144, 103, 255, 58, 113, 112,
								54, 95, 145, 24, 18, 206, 116, 6,
								114, 74, 63, 164, 249, 47, 103, 149,
								181, 99, 82, 241, 177, 174, 220, 192,
								73, 190, 52, 57, 8, 226, 127, 36,
								2, 56, 111, 23, 142, 106, 177, 204,
								186, 152, 102, 66, 164, 232, 238, 192,
								27, 32, 194, 235, 210, 145, 76, 4,
								14, 219, 228, 202, 31, 188, 65, 204,
								28, 242, 65, 200, 194, 93, 129, 98,
								52, 198, 16, 139, 253, 89, 32, 177,
								44, 232, 126, 15, 105, 14, 228, 124,
								244, 69, 56, 58, 114, 168, 95, 84,
								173, 28, 167, 79, 78, 192, 62, 112,
								83, 110, 253, 117, 1, 102, 138, 106,
								169, 162, 25, 125, 194, 62, 234, 208,
								177, 251, 99, 206, 11, 83, 251, 220,
								213, 54, 108, 199, 117, 100, 203, 44,
								3, 127, 91, 251, 246, 91, 46, 209,
								215, 8, 252, 45, 170, 43, 15, 243,
								192, 87, 64, 208, 220, 240, 205, 189,
								238, 222, 22, 27, 190, 225, 26, 252,
								155, 108, 239, 107, 26, 85, 225, 87,
								92, 1, 190, 52, 237, 55, 207, 13,
								115, 93, 160, 192, 94, 88, 226, 21,
								242, 118, 140, 179, 39, 161, 165, 8,
								162, 137, 205, 255, 237, 96, 254, 248,
								201
							},
							{
								0, 188, 60, 143, 208, 66, 159, 122,
								170, 228, 64, 82, 163, 12, 206, 219,
								43, 170, 143, 65, 93, 35, 2, 204,
								102, 107, 230, 158, 115, 158, 219, 219,
								248, 165, 247, 107, 166, 187, 248, 192,
								179, 7, 229, 74, 87, 193, 74, 67,
								12, 154, 172, 110, 122, 135, 84, 54,
								39, 152, 229, 74, 112, 168, 209, 11,
								169, 92, 25, 75, 223, 113, 199, 229,
								80, 170, 191, 174, 136, 9, 2, 2,
								10, 209, 232, 23, 68, 156, 195, 94,
								62, 16, 250, 132, 37, 45, 215, 135,
								251, 229, 64, 140, 124, 175, 221, 13,
								99, 193, 81, 251, 222, 143, 169, 8,
								248, 196, 181, 214, 172, 61, 95, 50,
								65, 255, 124, 209, 251, 217, 76, 56,
								236, 99, 138, 251, 143, 186, 166, 77,
								0, 216, 159, 1, 85, 61, 34, 33,
								198, 10, 174, 179, 192, 165, 183, 208,
								62, 199, 168, 241, 64, 121, 109, 110,
								242, 78, 108, 198, 38, 151, 179, 158,
								164, 91, 73, 8, 185, 54, 9, 179,
								152, 42, 159, 139, 114, 239, 75, 80,
								133, 154, 150, 242, 150, 36, 203, 181,
								74, 9, 200, 204, 84, 11, 10, 128,
								140, 4, 4, 178, 196, 117, 111, 244,
								159, 28, 148, 72, 245, 122, 232, 96,
								122, 163, 131, 109, 71, 156, 66, 251,
								60, 81, 100, 243, 1, 110, 138, 122,
								202, 74, 57, 182, 202, 157, 212, 34,
								249, 46, 41, 152, 188, 247, 181, 198,
								102, 187, 76, 169, 153, 74, 192, 87,
								188, 240, 215, 96, 166, 170, 224, 14,
								41, 197, 83, 6, 89, 172, 75, 247,
								128, 96, 20, 90, 255, 28, 132, 114,
								42, 20, 147, 123, 78, 138, 23, 176,
								100, 37, 195, 187, 217, 145, 101, 194,
								28, 2, 52, 218, 123, 150, 81, 202,
								176, 101, 157, 19, 217, 247, 51, 177,
								186, 209, 116, 208, 67, 97, 70, 49,
								132, 28, 242, 199, 107, 25, 126, 65,
								234, 226, 80, 209, 98, 1, 172, 184,
								164, 60, 142, 52, 144, 170, 149, 201,
								80, 188, 155, 155, 144, 130, 165, 169,
								53, 20, 132, 190, 39, 77, 151, 20,
								200, 34, 10, 150, 105, 181, 74, 242,
								131, 28, 19, 203, 38, 219, 191, 189,
								215, 140, 99, 179, 175, 236, 194, 246,
								117, 35, 72, 109, 90, 241, 20, 200,
								215, 10, 107, 2, 127, 37, 33, 242,
								18, 248, 194, 6, 63, 112, 246, 109,
								187, 24, 213, 10, 184, 146, 92, 42,
								166, 192, 47, 116, 156, 10, 200, 49,
								160, 233, 45, 115, 114, 252, 177, 85,
								253, 188, 25, 98, 221, 223, 174, 202,
								207, 20, 236, 67, 124, 91, 5, 70,
								160, 120, 69, 90, 155, 156, 151, 77,
								228, 210, 150, 149, 91, 53, 219, 243,
								201, 192, 54, 4, 52, 212, 53, 99,
								146, 91, 181, 193, 92, 104, 72, 29,
								88, 179, 9, 228, 111, 213, 91, 20,
								76, 242, 20, 76, 252, 82, 10, 159,
								11, 5, 203, 131, 51, 200, 232, 36,
								200, 153, 254, 143, 112, 101, 124, 194,
								152, 204, 84, 138, 88, 105, 61, 108,
								90, 195, 163, 92, 63, 143, 194, 244,
								26, 235, 34, 2, 63, 154, 18, 110,
								168, 2, 218, 249, 64, 81, 131, 149,
								193, 220, 133, 99, 193, 27, 154, 118,
								148, 75, 133, 254, 31, 81, 5, 241,
								212, 213, 218, 253, 38, 204, 140, 148,
								86, 184, 39, 44, 30, 239, 112, 185,
								197, 206, 238, 122, 101, 128, 97, 238,
								206, 245, 68, 38, 251, 122, 223, 176,
								39, 185, 80, 125, 165, 239, 121, 120,
								95, 65, 223, 117, 174, 42, 148, 236,
								142, 206, 177, 3, 52, 237, 80, 241,
								26, 147, 153, 188, 78, 194, 47, 34,
								149, 235, 181, 48, 104, 237, 142, 191,
								75, 115, 101, 232, 186, 14, 30, 210,
								53, 10, 97, 167, 93, 247, 109, 194,
								177, 226, 58, 255, 147, 161, 216, 248,
								205, 74, 242, 227, 123, 157, 219, 199,
								199, 104, 192, 173, 127, 185, 24, 228,
								84, 71, 36, 230, 17, 248, 24, 50,
								51, 254, 88, 253, 80, 176, 239, 51,
								14, 90, 196, 210, 221, 143, 23, 145,
								199, 154, 165, 117, 57, 181, 238, 181,
								248, 8, 155, 33, 204, 127, 177, 217,
								130, 39, 158, 27, 126, 230, 240, 7,
								70, 20, 48, 67, 185, 237, 165, 127,
								119, 70, 220, 201, 105, 233, 6, 215,
								243, 63, 146, 209, 196, 139, 236, 115,
								90, 103, 83, 119, 140, 144, 67, 68,
								103, 160, 217, 22, 79, 239, 187, 10,
								106, 240, 85, 123, 163, 223, 0, 146,
								138, 180, 116, 30, 213, 4, 197, 104,
								137, 191, 53, 29, 67, 5, 20, 234,
								242, 73, 221, 241, 76, 229, 35, 14,
								60, 98, 21, 249, 149, 217, 60, 107,
								114, 241, 33, 66, 253, 225, 172, 199,
								144, 11, 159, 193, 239, 83, 57, 85,
								114, 169, 29, 64, 220, 57, 49, 199,
								191, 146, 97, 176, 196, 194, 121, 174,
								85, 94, 128, 165, 161, 186, 190, 156,
								59, 232, 72, 185, 91, 100, 169, 0,
								221, 132, 188, 23, 225, 186, 193, 177,
								66, 249, 66, 14, 49, 68, 3, 105,
								177, 125, 245, 40, 116, 8, 77, 194,
								184, 90, 19, 100, 53, 168, 145, 240,
								215, 19, 39, 117, 85, 145, 4, 171,
								160, 22, 160, 63, 234, 169, 54, 135,
								92, 233, 226, 163, 196, 50, 141, 129,
								47, 87, 122, 155, 171, 247, 147, 161,
								81, 40, 166, 165, 203, 115, 224, 129,
								33, 127, 63, 156, 194, 176, 235, 224,
								179, 133, 170, 194, 217, 149, 65, 218,
								245, 57, 244, 81, 126, 125, 185, 119,
								5, 193, 207, 159, 213, 28, 69, 118,
								54, 38, 95, 182, 29, 122, 131, 205,
								82, 203, 196, 31, 70, 61, 210, 118,
								161, 135, 87, 133, 222, 118, 255, 77,
								249, 30, 3, 205, 191, 1, 255, 246,
								7, 159, 252, 149, 228, 57, 19, 153,
								86, 112, 79, 94, 96, 28, 249, 182,
								171, 106, 169, 155, 136, 203, 236, 135,
								209, 12, 148, 63, 254, 150, 164, 49,
								7, 197, 49, 208, 11, 56, 197, 75,
								0, 106, 30, 119, 75, 65, 60, 57,
								160, 32, 253, 220, 145, 32, 92, 14,
								215, 11, 127, 70, 53, 244, 54, 188,
								36, 221, 206, 102, 228, 138, 192, 190,
								69, 209, 233, 11, 102, 31, 165, 217,
								154, 63, 172, 188, 224, 24, 101, 62,
								156, 238, 160, 144, 183, 134, 48, 136,
								248, 238, 127, 145, 121, 7, 168, 158,
								31, 87, 126, 216, 163, 39, 14, 43,
								69, 110, 33, 219, 158, 46, 30, 214,
								108, 232, 85, 190, 81, 27, 47, 220,
								122, 38, 11, 110, 202, 162, 200, 130,
								29, 38, 148, 213, 178, 32, 172, 164
							},
							function(v2, kx)local tbl2 = 97;local n4 = {
									193, 63, 104, 227, 162, 226, 12, 86,
									127, 84, 192, 4, 110, 131, 108, 249,
									250, 161, 211, 53, 26, 224, 233, 81,
									17, 38, 22, 66, 213, 146, 96, 209,
									160, 84, 15, 220, 201, 54, 149, 229,
									217, 201, 189, 123, 178, 239, 29, 203,
									30, 181, 98, 151, 6, 122, 179, 170,
									109, 224, 44, 148, 73, 52, 12, 137,
									178, 247, 40, 165, 106, 98, 127, 220,
									247, 92, 122, 253, 200, 28, 2, 244,
									41, 219, 149, 13, 156, 170, 91, 168,
									12, 27, 53, 40, 228, 154, 250, 112,
									194, 159, 233, 221, 54, 138, 216, 100,
									38, 81, 85, 135, 161, 32, 51, 1,
									87, 226, 249, 186, 70, 227, 254, 239,
									113, 155, 110, 36, 14, 144, 255, 173,
									155, 164, 129, 158, 41, 50, 225, 112,
									184, 90, 252, 107, 14, 13, 89, 151,
									56, 75, 122, 35, 58, 244, 69, 88,
									100, 122, 184, 52, 180, 94, 77, 102,
									70, 86, 74, 168, 23, 142, 29, 232,
									79, 175, 82, 161, 251, 229, 41, 212,
									155, 216, 31, 198, 179, 4, 65, 180,
									203, 241, 159, 157, 157, 116, 161, 213,
									150, 198, 126, 107, 108, 186, 222, 62,
									231, 68, 111, 122, 167, 150, 115, 216,
									93, 34, 145, 44, 83, 177, 200, 114,
									117, 101, 142, 15, 209, 248, 57, 21,
									102, 24, 62, 61, 224, 87, 92, 157,
									224, 90, 139, 143, 7, 21, 8, 130,
									168, 195, 0, 129, 198, 236, 70, 174,
									210, 113, 145, 202, 33, 33, 244, 211,
									55, 168, 21, 18, 154, 78, 125, 245,
									168, 5, 120, 218, 124, 193, 199, 147,
									133, 25, 102, 32, 73, 102, 203, 171,
									46, 117, 135, 55, 151, 215, 232, 209,
									31, 71, 85, 88, 196, 165, 204, 151,
									141, 53, 45, 142, 166, 210, 141, 163,
									91, 78, 103, 116, 231, 151, 186, 205,
									240, 131, 68, 191, 198, 223, 211, 78,
									14, 98, 141, 90, 199, 172, 223, 144,
									236, 106, 195, 155, 163, 102, 214, 87,
									130, 186, 255, 104, 187, 37, 244, 67,
									222, 236, 48, 26, 114, 6, 229, 166,
									231, 212, 40, 123, 116, 155, 51, 17,
									79, 92, 107, 251, 144, 47, 56, 203,
									227, 165, 156, 144, 251, 35, 0, 230,
									225, 251, 189, 89, 174, 36, 175, 212,
									248, 232, 252, 240, 80, 155, 216, 144,
									64, 176, 32, 151, 204, 204, 177, 222,
									217, 203, 0, 42, 56, 53, 200, 209,
									21, 78, 224, 117, 177, 129, 40, 120,
									199, 206, 151, 23, 87, 21, 57, 212,
									42, 114, 133, 146, 23, 33, 220, 66,
									18, 208, 61, 85, 107, 70, 118, 172,
									56, 169, 211, 82, 17, 245, 112, 227,
									57, 201, 248, 221, 87, 170, 74, 136,
									229, 126, 2, 229, 251, 122, 164, 63,
									185, 198, 194, 86, 85, 134, 58, 142,
									75, 193, 123, 11, 71, 171, 230, 151,
									192, 38, 13, 46, 51, 186, 77, 67,
									42, 151, 64, 87, 113, 4, 216, 171,
									119, 254, 146, 96, 243, 189, 200, 97,
									53, 172, 245, 160, 87, 18, 170, 74,
									46, 230, 9, 40, 121, 95, 231, 137,
									152, 225, 126, 150, 194, 159, 240, 90,
									105, 242, 184, 67, 238, 209, 235, 181,
									205, 51, 10, 221, 212, 160, 160, 73,
									245, 179, 51, 29, 17, 70, 53, 225,
									6, 29, 70, 168, 116, 127, 151, 233,
									188, 129, 10, 154, 44, 37, 94, 117,
									77, 238, 132, 40, 190, 53, 48, 118,
									21, 9, 9, 88, 38, 169, 47, 86,
									238, 47, 184, 162, 97, 71, 105, 165,
									255, 131, 171, 65, 193, 236, 167, 230,
									84, 112, 150, 23, 68, 206, 238, 248,
									139, 8, 225, 101, 200, 183, 93, 198,
									30, 68, 33, 34, 134, 107, 14, 42,
									41, 190, 134, 68, 57, 53, 174, 37,
									249, 69, 130, 79, 170, 182, 204, 13,
									91, 63, 255, 246, 88, 19, 210, 190,
									196, 35, 81, 229, 65, 82, 144, 97,
									206, 39, 207, 43, 235, 84, 55, 119,
									125, 55, 34, 237, 50, 61, 87, 110,
									140, 49, 103, 72, 201, 218, 58, 148,
									75, 78, 103, 29, 155, 151, 225, 210,
									156, 206, 69, 58, 195, 254, 35, 106,
									133, 28, 148, 156, 193, 140, 0, 184,
									86, 185, 200, 157, 211, 123, 33, 123,
									243, 6, 175, 65, 42, 199, 29, 209,
									145, 174, 19, 245, 86, 169, 127, 234,
									111, 134, 238, 224, 194, 182, 110, 35,
									115, 98, 242, 74, 233, 129, 238, 63,
									251, 212, 91, 104, 232, 24, 245, 184,
									230, 84, 194, 139, 161, 219, 218, 158,
									228, 184, 88, 158, 24, 148, 44, 25,
									40, 207, 183, 51, 80, 208, 254, 247,
									128, 239, 112, 49, 79, 33, 82, 192,
									235, 189, 92, 229, 162, 215, 75, 56,
									243, 12, 73, 124, 64, 39, 203, 80,
									168, 163, 121, 82, 202, 85, 215, 218,
									246, 96, 25, 153, 70, 82, 213, 212,
									248, 69, 111, 5, 37, 103, 174, 44,
									66, 67, 95, 101, 255, 137, 121, 101,
									38, 177, 26, 200, 128, 228, 191, 95,
									254, 194, 154, 167, 145, 124, 250, 246,
									45, 160, 211, 144, 208, 161, 179, 4,
									138, 206, 204, 195, 156, 33, 241, 161,
									0, 76, 191, 99, 146, 121, 190, 186,
									252, 239, 108, 212, 140, 6, 74, 212,
									106, 102, 153, 90, 163, 101, 180, 63,
									220, 200, 135, 183, 214, 59, 81, 51,
									182, 36, 226, 33, 178, 33, 164, 111,
									27, 213, 167, 98, 140, 193, 128, 85,
									218, 24, 176, 110, 12, 190, 209, 248,
									186, 163, 166, 47, 173, 206, 72, 1,
									29, 189, 4, 194, 240, 208, 238, 60,
									119, 180, 131, 196, 195, 166, 98, 161,
									69, 74, 11, 38, 47, 236, 210, 8,
									163, 26, 135, 1, 55, 111, 92, 148,
									89, 53, 86, 115, 241, 88, 162, 156,
									59, 224, 229, 98, 42, 169, 77, 176,
									170, 218, 77, 134, 14, 95, 31, 183,
									225, 51, 240, 91, 22, 40, 140, 139,
									152, 249, 125, 249, 74, 200, 205, 137,
									104, 226, 70, 10, 246, 179, 121, 136,
									128, 115, 248, 216, 150, 156, 135, 79,
									235, 94, 200, 197, 127, 137, 157, 156,
									68, 69, 109, 51, 244, 39, 179, 111,
									201, 29, 89, 160, 112, 46, 225, 58,
									19, 126, 101, 148, 6, 86, 175, 219,
									49, 1, 134, 186, 1, 87, 120, 123,
									86, 168, 97, 61, 243, 6, 72, 109,
									15, 206, 201, 142, 103, 156, 185, 187,
									41, 147, 180, 76, 50, 150, 124, 132,
									93, 180, 39, 25, 0, 25, 55, 173,
									122, 70, 96, 37, 113, 237, 213, 119,
									200, 108, 120, 254, 176, 82, 4, 235,
									40, 100, 219, 145, 25, 195, 245, 50,
									168, 243, 131, 23, 32, 141, 65, 72,
									212, 160, 192, 166, 93, 55, 71, 41,
									228, 216, 153, 108, 178, 110, 153, 187,
									252, 118, 105, 25, 38, 24, 188, 95,
									198, 22, 138, 184, 98, 118, 147, 112,
									87, 46, 170, 212, 86, 243, 99, 166,
									105, 234, 175, 9, 196, 178, 93, 154,
									202, 64, 14, 240, 214, 126, 67, 179,
									96, 147, 12, 37, 249, 77, 42, 21,
									213, 66, 26, 23, 73, 146, 227, 252,
									154, 90, 237, 221, 27, 203, 176, 64,
									4, 46, 138, 141, 120, 23, 180, 21,
									92, 148, 112, 56, 193, 80, 234, 251,
									42, 61, 140, 116, 118, 44, 7, 63,
									192, 203, 163, 2, 191, 119, 119, 83,
									245, 35, 215, 168, 6, 89, 43, 119,
									154, 102, 154, 207, 34, 204, 248, 94,
									134, 77, 139, 39, 215, 1, 162, 185,
									255, 213, 167, 86, 42, 85, 13, 187,
									232, 157, 245, 101, 254, 117, 24, 0,
									138, 153, 69, 228, 233, 199, 171, 80,
									225, 208, 2, 100, 187, 86, 114, 179,
									196, 182, 35, 84, 253, 37, 33, 123,
									162, 27, 221, 245, 18, 191, 193, 48,
									249, 42, 76, 160, 118, 41, 74, 249,
									78, 51, 102, 59, 53, 194, 252, 129,
									135, 227, 254, 133, 120, 65, 173, 82,
									173, 29, 0, 44, 119, 91, 146, 164,
									47, 222, 107, 103, 199, 16, 0, 27,
									65, 203, 12, 151, 25, 207, 29, 199,
									255, 39, 21, 124, 128, 55, 195, 42,
									2, 65, 210, 132, 235, 119, 10, 210,
									73, 84, 168, 221, 136, 144, 253, 8,
									136, 242, 182, 109, 77, 102, 131, 169,
									76, 215, 52, 237, 81, 216, 142, 248,
									78, 213, 180, 36, 187, 137, 230, 220,
									116, 105, 183, 208, 58, 69, 197, 54,
									133, 190
								};for c0 = 1, #n4 do tbl2 = (tbl2*193+c0*19)%256;v2[c0] = kx(n4[c0], tbl2)end end, "\255\014\009\031\178\014S\016\136A\233\245\142\234\187\222\009\136#)\207\202\228\246\018\031e\032>h{\166\195\207\237\236\178\128\254\184\199\239\182.\183\029\207\217a\176\024\139`\232\021\130v\138\136\196K\173\151#\018\020s\029f=\2095\024a)\234T\001C\241'0\139W\160v\164B]\239\219h*\028]\013\234\247\009\2051g\215\195u\225\226\147\188\0303\194\228\146\153=\203]\201\166/\227?\187\196\148\221\225\016\235\163:\016vM\1410\000@\027\153$\2328\013\131HY\223'\156\006\158MU.\218\131pb\013\159\011Q\215)\208T\221c|\221\159\176\006\223(\231CC\127\199\022\197\194d\251\242Q6\1856MJ\151U\232\005_^\170\1735:&\140\0206\128QG\186\142\1282\023\028\182\212\005\221\032\240\005\182\166&\248\205\019\227:\019\247hg\176A|\211\187\130!\011\252\018\136\008\230\016\198\148\1515\170\248\018\132I\128\030]sG\169\177k/\000\024_\176\159\2248\134D\198&\198'-\200j\210\226\145\135{,$\162p\011:\165(\000n\135\238\231\255\223\2378N\011M\252C\182\021\137\156\234\171\011\206\139g\027\217\138\026\138\187\197\220G\013\186\154t\148\220\030\179\015\218\141\020\219\225\178\228\219Y\188\203\171\020\199E\199\192\234\157\197)_\026`dP\130\185\224\185\135\200)\238N-\250{k\132\139\147\015\161\223\186H\177\186\188\133`\209t\144\209TiA\150=\196\182;\009v}.\132\135\127I\032\214\016\136\209t\153\143\022s\030)\196\247l\245H\199vY\219\238\207\236:\221\017\188i\211\010\242\189\205\215h`G\182x\008\188\008\198\191\029\203x\1940\006\128\193K>\180*l\234\131\168\254\162\243\208FD\194\204\137K\255\018G\140\134\164x\017RLtK\245\179Y\152\161\012\006\136\005\240w\137\007\021\206\222\218\092\019\1615\1796\245\209\180M)\029s\143\208'\003\223W\184\244\1367\251\001\018\241u:\196\208\218@\186\154.\146\148\163;\027{\252\179\248\184u\185\208J\029\169\190\012}|\134\221\021\021<8,\007\178\160a=\230\167F\013Q\214\031\174M\127~\202]1\193\206v\000l\161\251\228\016\018\128C\171\215V\213]\149\2524\240A\204!\032\000\149j\128R\164\204\186\199\169~\191\217y|f\225\161\216\171QH\170\244\155\004\009Q\208\020]\008\227\153\092\154^;\002\018\141\197\148\147\155\134\201\002\176\216\220\203\240\170|\136t_\144\161v\144\230\128\028\012\013\196\236]m\152G*\166\129\0214?\197%\196\130\173\015\2210;\155\247;,\215\001\000\232\232\156\194\143\233*\132\092\158\154\239\179\016Z\236\1392u1\129\211\145\029\004\171p*\247y\016\213x\155\159O\206v\249@\187F\199;\229\188\031{\155`\015d\141|^\199\244\222\023\2243\208X\200O{\008\009\189\236g\133\011G\022\190b\1966\022]v\194\145\016)\2457\226\234\005\236[\031\011fK\196\175\229C\134\241>\196=m\247;\021\092w\132\244\186\198\149V}\184.\171\2427X\171@(\236\019|\198T\145\130\219\173\034\167hw\021\156\253mN\006\253\207=\207\226C\255\156\209IZo\145\168\181.\006\131\167\223m\134^<\171\003\132\029+\137\163\200\251\252\239h-\207\197$}\167\221\181\019.\139\187Q\166\231\173\030\145B*\166\032\252\232\139\2225<\142]+f\214\005\017\227]\141;N\138\156M\243\005\161/(\162zLr%w\222\223)ftQE_t\159\205E\217#\226/1\027\021\150\180\162\008\221\223>th\137Y\025\028\195\148J\239j2\221\214\187\214\189\156\015\143s\009\134\215\155\173\147\147\136",
							"\016\239U\157er(ON\173G\025\136\252\140\092\247\016\149e\233Po\249'q\222\148\167\140\170\034\214\165\222n=\145\031!\195f\0271_\203\034\195\003\001\154\229k'\158\1772W\221\1424A\250\127[\150\028\027K\192+\2154\152\238V\133X\206'F\129\149t\230\232H\149\230=3$3:e\224\191a\178{\002m5\237c\171Dq\161\228'\180\011\242\189\180gB\159d\195\171\249D\228x/\189\205CC\132F\130Z\134\012y\186\032\1842P-\028\014{\241S\153\189j\127\008&\249\005h\187\211\181uhk\021\194]%W\131H\238{\222\204H\2178\238k\011\228I\233\192\185p^U\131\022A>p\152\229\161\218\165wl\132\175\198\132\150\186\170\028>\148\161]\216\209\228\204\250\023}4A\2206B\024v\141\147*\196\135\238\200\032;\006u\252\218\154\1728\158\162\249{}P]\009\154\180\000\165^\148\012\206\223\023\127p\023\224\136\178\215\167x\000\142\001\185\008Z\029l\152:\236z\238\219\129i\025\154\155'\032\166\233\188\211\147\016\163\206Q>\195\018\229zq\180\222?\022\211\222>\032:\190:\175\209\201.\250\127\144\002xb\233\203l\025vg\151\134\220<\250\167\151\029\182\172\1610\031\156\012\172J}\014\134\019G]K\201\230\011\154\212nn\007Z\170\0227\165M\153\165\191$R\213\135\234}\167\255S&4\015b\142\136\187\173.\138\197vZ\164\025\193$G\020\013}\237\032U\003\175.t\149\177\031t\213\174\003\178\234\195\162\180^\010f\187\233Du\240\185\219<\130-\207[\184n\202\239B?W\185\175\190\200_6\000\019\189\179\159l\233\172\028\156\232\139\217\190\205\223\159\022$\183\1587.\237'\005\196\170\195\180u~\2035\132\152\150et\136#\007}\009\0073\032\156z\158r\246\191\003~\160\127\1819x\133'\249L;(\133\136\173'#(\135\218\170\254Vb>o\029I\136a\203c\019\191\250\214K\163\184D\012\156\224\222\016b\157\240\176\148\141\155\210i\133\203~bF\215[\203\244\144;-\131\172\022}\025`c\144\231\249\252\203\138\034\137\147*\201`\139F\161WO\146\179\157m\188g\211\176\252\25094g\161(\237_[\194\201\197s\174\202\233\213J2\137aZZ]T\176\1754?\158\220t\016\158\253\016N\201Xn\249G\231\017\200E\176\253_\209\018\137?t\173\160\010M\140of\151+\171\029\216\213\015\020\159?K\201\159\137\092O\208\2320\007\203\012\147\012\178\243\143.\220>\150$\020\0116\235\1833H\155\251#\156Js\210\022\161P*\215\022\151\014$p\162\232@)=b\229\223w\219]\184\181$E\247\028\173\141pN\206\130\216\136ewIX\168\005\232a\204#e\1596\191\253\0269\013\2125Ms\131-\220\234\128\014\235^c\202\168\222\019\202\019\219\001\254\003Q\029\184\149\190X]\199\026n\179o\200\222\016\138\149FJ\216\032\233\189\155\140z\225\229(\024\165\178\221\002+\025\229\163\165\141c\027\026\136\172\208xZ-$S|\223\1938\206\216y\206\148ql\166\208\019H8\174;p{\013\206\221\241\129\127\176\255UZ\092\2394\002\226c\206\195!\130\217\143K\007#\183\197r2\132\030\231\145\247\143]\014\188\249\137\184\204\177iU\031\229\130\168\156\238\219v\232\020\195\022{\140Rx2\144T\092\092\001\215\214\011\236\020)~\235\002\188\155\154\193\154Z\025\195\135\2020\004R\218\132\173\145&I\217\223,\1612I\017\185\223|=\207\133Y\012\009':%d(K\224F<rB\205\216K\026?h\249!`/\020\234\200Yu\237\1844%\009\211\165\005\173g\213\250\230\236B\028Y\233\185_i\208\210\187\177\149\013\172m\245kD\247\127\127\132\209o\134\023\002\205=i\166\229\186\186\223\160@\209C\206\142\199\027B\255\199\214\205G\227\133\173\2102a\232C\208\172\142\152P\211d\141\141\242\142\234\180g9\205\028\019\015R\167\006\024P\218\139\221\223\005\186\220\014\172\192\170+h\220V!\025\223\148\159p\175W\009\002~\204\235\009y)\2383\192\145o\030\231\129Zz(\150\244\212x\243\000\141o\029&;<\225\148\191\244\249\149\221\133L>\186\223\011\180\172\165\158>!.=\024\255\236v63\129\195\004\019O\1615\183q\191I\140\160\164\133",
							{
								2, 1002, 346, 223, 3035977891, 3351653153, 884841033, 321176513,
								231604277, 518177292, 1574472181, 3633500101, 2269022615, 3290459197, 3107454394, 3309609572,
								2315815030, 809263892, 481263400, 402419829, 3587869896, 1922353883, 775620776, 2328874932,
								1364164925, 584575876, 4211735273, 3910875057, 2198990194, 2174140562, 1091230075, 1938827297,
								77731182, 2615893001, 2577411515, 1089029712, 1582505962, 1323070662, 1711215151, 41566912,
								3334367806, 2444453049, 2104952733, 1797741876, 3937786912, 1541402752, 142591873, 487242214,
								2777792712, 1433490384, 1136180895, 1609517994, 2950824335, 96271682, 1165936719, 2942842128,
								3722318413, 2825365818, 1969411599, 2085782873, 3660282391, 1837468164, 160617788, 1868278878,
								422417686, 1498987102, 2279494346, 3299883149, 4224584371, 1000180333, 3550656233, 2975216328,
								1690038228, 1504528697, 1520133261, 2579303336, 759924661, 1768452673, 1514470072, 2089426096,
								3251986671, 729521656, 1972375019, 3396908379, 1673777554, 2432848268, 4259846114, 2266372862,
								1923118417, 581390910, 148055391, 1892553424, 2314667312, 545854455, 1449061923, 960905426,
								3703640841, 2256392074, 129335361, 3125577074, 392430469, 3768061502, 3455008429, 1503656677,
								1958696330, 1774121498, 507682594, 2852624068, 2447910231, 150667014, 2351608350, 951718796,
								1276748148, 3438792837, 3276658836, 3013968284, 3900399771, 1994275248, 1303044880, 831581421,
								637477513, 1789616680, 1729767555, 4252489360, 3923420616, 596011611, 669436822, 2745339097,
								4026309710, 1659553191, 3625389457, 2397082712, 2804786144, 1705416167, 4176862002, 4132966633,
								1619501012, 1190467280, 2911137107, 564001506, 2446467528, 4189518878, 133147567, 2869185662,
								1153414835, 1961128563, 2323199655, 1097314215, 3775427512, 487997692, 3168516675, 1476212012,
								436108594, 4069808256, 3697413756, 2327448042, 651042704, 901713730, 883394252, 3504759253,
								1734743884, 1612069713, 438012556, 817119396, 3022049309, 2170385405, 4090295776, 2462097893,
								33314397, 2434488492, 3232270396, 2946476813, 3434167137, 2638762417, 1350332297, 3521644498,
								1027063889, 1445580425, 1416266680, 2145331226, 3692215972, 2093222072, 3248533158, 885791680,
								2965335715, 1555718821, 3206612156, 595999894, 1701214822, 1964370370, 2726200306, 3056341722,
								223781124, 1585370599, 1448183869, 1097301524, 4163204971, 2020876323, 3704118669, 1917873684,
								4255602151, 453228751, 519362872, 4114425898, 3080017009, 342668132, 1310194585, 3800256687,
								2766612285, 2308505877, 2212493451, 779989830, 2175247768, 3020346199, 1721770927, 440371861,
								2041869338, 1110856737, 1114324139, 3150318330, 1655081992, 101537318, 573179959, 3715724846,
								706201730, 57256768, 334289889, 3019171582, 4144171034, 2306538068, 1308469942, 3460887883,
								1736352315, 466460314, 969172402, 920302015, 535840472, 1217893467, 1701524776, 2729420290,
								165334379, 4088185062, 4036811824, 1413958940, 2893878370, 3466472068, 1602515198, 3420724200,
								3809891253, 1948603282, 917746919, 3295431648, 2235149646, 2479042125, 106419
							},
							{
								1, 1640, 106854176, 523233594, 2741954850, 2112254613, 583944927, 2580363688,
								3586490496, 3660463276, 3461386464, 1512779847, 322054369, 2708190545, 298990807, 1003672737,
								566140289, 3585622930, 2916562898, 189204808, 2906271226, 432016867, 1459002224, 2948568382,
								507254172, 2623033478, 31060651, 496238229, 1251783964, 4028567640, 1541218247, 2986462973,
								1275550529, 119955457, 3382945264, 1235239657, 3364430354, 319111064, 210902739, 752669844,
								2070266567, 3368013605, 286948227, 3829882615, 3712649749, 2217639932, 4172087226, 1616766724,
								3171897571, 196344409, 165793869, 2036631566, 1574448975, 1149787618, 1062680196, 1282694992,
								952543256, 2390883090, 4057050406, 3297015796, 3418487398, 282290817, 1470354894, 3526489183,
								3217236154, 869975247, 4167836964, 595277371, 2039112854, 2245636576, 527196301, 44514211,
								409346779, 3619009966, 3210768406, 3668504711, 503760624, 2645056662, 1359072228, 1172837240,
								1965254767, 3198827801, 239576646, 406700478, 1218086205, 2297861997, 3110133191, 1955628805,
								4095285670, 23759155, 468235621, 1380406639, 1156573255, 209460232, 3097908261, 2601156380,
								2714241215, 880160989, 1279203494, 1111974578, 4137048347, 4029337685, 3901642074, 1112754829,
								275898696, 1867729631, 1307749652, 1615142292, 1391948505, 1705301782, 675154222, 690887857,
								1213006515, 3989743199, 3484390238, 3019745781, 3962298232, 2551738606, 3041585772, 3479372569,
								3057926541, 2065914577, 180665909, 1336588522, 2101919150, 3822878919, 487265550, 735549454,
								2431981185, 823038965, 3401542620, 1083507542, 2192897788, 784065529, 1739903131, 4034473948,
								1012496290, 1158763596, 858293290, 2601211518, 73197797, 1518213706, 466609989, 2496837685,
								3349162684, 394106832, 3243676739, 4060218227, 906032761, 2976634810, 1632504918, 387783355,
								473473001, 1438896047, 1961023039, 4214366637, 3606694466, 1018452843, 204650188, 2035746594,
								1370945501, 2520924950, 3332770280, 2420677705, 1375503171, 3948732845, 2838524398, 3768177996,
								3880940141, 3056058190, 1329736830, 3566756174, 4015185869, 171622513, 2693741028, 2695948870,
								3327001869, 1027607701, 4152982705, 4181483172, 2664349979, 852650750, 2809136662, 3527374356,
								2868910897, 3987863443, 196222365, 2257255904, 3937313736, 2378489656, 1566825409, 2605954296,
								624622939, 848255247, 2479213558, 1559785573, 3469990450, 2017349965, 1928785900, 2842555055,
								761852137, 1806088041, 1205741246, 3919277374, 3364793835, 3877245806, 1511859751, 3682681821,
								2737846350, 496465799, 1452081373, 2272905881, 1288819808, 1064957499, 2664923544, 4090050355,
								1526008866, 2295958605, 2899184322, 4155115503, 3061651968, 2860153122, 3794021096, 2890074053,
								240909104, 1239966594, 4196201010, 2556123747, 2891193300, 145615236, 3701197973, 756401028,
								1654558449, 3898647996, 4042310903, 920049912, 929559471, 1764820380, 2712699664, 1449097255,
								1055631612, 2640726030, 2087785612, 3792810931, 386734675, 384861608, 2419140612, 3558175237,
								302070306, 905955588, 120338253, 29956584, 1602427558, 1103967398, 851245303, 627103484,
								88861690, 3248905228, 4277495528, 2304224237, 4090091039, 1006510568, 928195934, 3199117945,
								2673565856, 2509869073, 1039599004, 1291536586, 950156605, 808520591, 2840245264, 4098642988,
								877697780, 2513422524, 1664190453, 4074747761, 2599189181, 2849989937, 258437069, 269171236,
								1734476514, 452401631, 3454251466, 655169742, 178441456, 1448846852, 128341619, 2786854573,
								426252036, 1207731368, 1422673134, 785775544, 3910812137, 218186762, 2234972828, 675278333,
								1598978594, 3125407381, 3045882781, 1845372191, 3236308238, 753245960, 1256510810, 2983344664,
								3902647467, 2960809731, 1485052057, 2184564004, 1610466325, 2698162757, 2181807805, 3492913800,
								3393846801, 973771951, 216835131, 1708653710, 1035446690, 1162617689, 2174811049, 328788895,
								3655493603, 1449183196, 1367834663, 1442401369, 3557805472, 1389150053, 1437130083, 3392348807,
								4056579445, 3099636860, 477668712, 4083168151, 3382723698, 2172907526, 880787238, 4066516150,
								781761258, 2166902141, 3237424764, 3454558122, 514810057, 4131590642, 3039265919, 234047131,
								3714881103, 3255930988, 2699497552, 3536494230, 711017459, 2302445775, 2593450206, 3094127122,
								2845727426, 936311072, 3233895098, 322662207, 644003876, 939253507, 1445164877, 499814179,
								2173082180, 2017924530, 1933059421, 2781663870, 3120390129, 3537735603, 3785858948, 2222754403,
								1828971033, 3686803216, 912737230, 64471691, 2289024400, 3786530365, 4272031748, 1889711257,
								2770495659, 3313488653, 225639305, 3803784532, 2143012584, 2531870743, 640987553, 795005004,
								1519422542, 266740302, 2400251533, 3787812695, 3608887029, 948347074, 3649938826, 3782154605,
								2668948783, 2668801658, 3474047912, 65014509, 2122622191, 2877479536, 1193412444, 2436656505,
								513823740, 4098204529, 204764769, 3435325168, 2804776816, 2404848617, 3756772314, 3985052145,
								4102415945, 1062353219, 2699231988, 2503825216
							},
							{
								0, 6, 34, 181, 130, 173, 150, 71,
								74, 45, 36, 182, 66, 123, 153, 46,
								101, 122, 141, 56, 106, 189, 123, 151,
								105, 81, 18, 246, 94, 127, 127, 195,
								36, 203, 78, 143, 140, 204, 108, 176,
								252, 242, 2, 67, 217, 65, 87, 222,
								107, 25, 184, 11, 242, 210, 104, 181,
								49, 227, 56, 174, 179, 89, 32, 242,
								49, 177, 3, 246, 17, 20, 107, 238,
								15, 54, 111, 157, 197, 41, 153, 157,
								70, 78, 150, 233, 210, 170, 151, 20,
								74, 112, 24, 28, 169, 103, 145, 8,
								3, 244, 11, 75, 61, 85, 51, 149,
								196, 84, 196, 177, 7, 81, 90, 169,
								227, 200, 16, 25, 195, 62, 62, 213,
								238, 175, 107, 182, 40, 200, 85, 74,
								199, 13, 144, 186, 124, 80, 75, 168,
								86, 50, 233, 226, 143, 94, 123, 252,
								88, 64, 217, 34, 1, 111, 238, 51,
								111, 72, 227, 161, 37, 9, 162, 74,
								30, 142, 210, 123, 104, 21, 154, 33,
								114, 98, 149, 125, 118, 221, 157, 163,
								174, 218, 6, 225, 233, 16, 225, 230,
								168, 175, 227, 26, 38, 148, 57, 210,
								150, 47, 163, 90, 97, 205, 111, 27,
								4, 230, 121, 114, 50, 20, 102, 153,
								133, 145, 131, 102, 14, 166, 102, 187,
								82, 150, 200, 90, 72, 178, 228, 191,
								120, 108, 123, 225, 156, 80, 39, 250,
								241, 5, 40, 128, 153, 131, 122, 214,
								41, 147, 160, 101, 188, 95, 246, 103,
								9, 249, 213, 129, 7, 147, 76, 93,
								195, 241, 45, 30, 145, 186, 228, 172,
								27, 215, 152, 82, 188, 183, 223, 45,
								240, 145, 0, 133, 200, 129, 46, 187,
								146, 150, 86, 99, 242, 180, 137, 161,
								200, 145, 185, 22, 107, 71, 56, 161,
								81, 179, 46, 119, 9, 226, 69, 108,
								91, 119, 62, 101, 14, 109, 40, 11,
								210, 105, 185, 52, 230, 91, 61, 239,
								72, 30, 44, 147, 4, 231, 65, 48,
								144, 34, 20, 80, 132, 94, 45, 181,
								142, 81, 30, 229, 44, 36, 134, 35,
								128, 116, 154, 175, 254, 78, 63, 74,
								103, 248, 19, 167, 26, 240, 69, 61,
								49, 8, 38, 55, 57, 107, 174, 48,
								10, 127, 123, 240, 75, 89, 151, 153,
								235, 95, 241, 119, 206, 188, 92, 40,
								171, 253, 165, 134, 238, 179, 118, 238,
								38, 18, 99, 33, 223, 179, 55, 122,
								171, 226, 26, 145, 201, 202, 103, 65,
								74, 132, 81, 55, 177, 181, 214, 62,
								115, 218, 120, 64, 193, 222, 210, 225,
								115, 64, 147, 250, 14, 111, 8, 181,
								205, 230, 182, 134, 239, 161, 147, 242,
								41, 27, 141, 240, 49, 109, 3, 29,
								150, 178, 44, 136, 189, 189, 18, 221,
								139, 184, 166, 36, 66, 27, 11, 105,
								69, 200, 70, 88, 16, 208, 12, 171,
								109, 77, 161, 222, 76, 185, 241, 68,
								117, 217, 83, 224, 187, 138, 90, 253,
								211, 4, 240, 34, 99, 242, 218, 195,
								55, 143, 78, 87, 93, 56, 45, 249,
								168, 181, 14, 38, 155, 130, 165, 110,
								96, 10, 140, 201, 113, 125, 185, 237,
								9, 42, 51, 106, 211, 196, 128, 157,
								181, 32, 83, 122, 19, 6, 231, 115,
								46, 156, 92, 43, 169, 20, 216, 122,
								136, 35, 173, 228, 76, 160, 133, 32,
								251, 179, 9, 24, 231, 63, 221, 7,
								183, 255, 137, 79, 157, 202, 64, 177,
								132, 64, 211, 241, 215, 19, 196, 11,
								108, 84, 117, 155, 152, 215, 172, 188,
								117, 178, 19, 75, 73, 19, 200, 184,
								250, 163, 210, 213, 193, 13, 94, 93,
								185, 65, 180, 82, 125, 76, 141, 16,
								247, 71, 27, 188, 31, 45, 91, 121,
								13, 175, 30, 145, 249, 107, 27, 35,
								111, 90, 174, 166, 101, 82, 114, 161,
								114, 216, 210, 33, 170, 39, 115, 214,
								155, 219, 25, 105, 242, 194, 3, 193,
								140, 239, 141, 31, 203, 64, 144, 152,
								114, 44, 164, 148, 205, 68, 13, 208,
								239, 139, 180, 207, 129, 241, 150, 42,
								91, 124, 30, 34, 243, 131, 74, 71,
								115, 15, 241, 24, 250, 207, 12, 232,
								221, 21, 128, 164, 2, 125, 86, 243,
								56, 166, 54, 194, 158, 47, 87, 182,
								90, 2, 133, 129, 92, 2, 151, 245,
								69, 208, 73, 109, 66, 84, 181, 191,
								253, 237, 165, 16, 102, 156, 140, 224,
								96, 132, 161, 176, 207, 97, 37, 93,
								43, 177, 202, 36, 86, 124, 191, 95,
								14, 156, 36, 206, 52, 31, 146, 215,
								225, 125, 193, 5, 197, 219, 127, 186,
								123, 103, 119, 123, 224, 247, 177, 77,
								233, 52, 106, 247, 239, 167, 79, 20,
								154, 117, 92, 219, 14, 41, 154, 5,
								181, 21, 108, 227, 189, 6, 33, 233,
								135, 189, 199, 185, 69, 168, 27, 171,
								225, 176, 199, 161, 111, 204, 119, 153,
								100, 178, 126, 0, 1, 62, 100, 83,
								205, 63, 160, 66, 62, 165, 136, 217,
								12, 176, 96, 234, 111, 63, 200, 185,
								12, 28, 10, 149, 12, 193, 215, 80,
								31, 158, 23, 61, 67, 122, 138, 90,
								253, 119, 87, 162, 65, 140, 143, 159,
								129, 88, 250, 134, 39, 85, 224, 33,
								142, 88, 69, 130, 3, 114, 253, 33,
								71, 172, 19, 70, 40, 29, 79, 183,
								255, 248, 142, 21, 106, 91, 202, 159,
								38, 180, 44, 222, 102, 83, 229, 213,
								136, 17, 70, 50, 212, 0, 158, 79,
								82, 200, 9, 137, 234, 102, 158, 244,
								241, 249, 33, 0, 37, 48, 225, 239,
								197, 154, 222, 15, 159, 96, 100, 2,
								167, 105, 73, 181, 54, 241, 48, 35,
								250, 24, 204, 183, 39, 241, 26, 224,
								227, 246, 24, 251, 248, 12, 107, 49,
								177, 199, 60, 201, 108, 98, 79, 241,
								101, 197, 57, 96, 31, 145, 0, 76,
								58, 184, 114, 164, 109, 5, 184, 50,
								93, 35, 80, 233, 26, 255, 137, 243,
								244, 27, 9, 182, 204, 206, 221, 112,
								174, 26, 205, 116, 56, 42, 55, 196,
								248, 180, 20, 143, 213, 189, 209, 33,
								134, 8, 240, 7, 4, 242, 161, 51,
								57, 158, 249, 250, 44, 165, 23, 235,
								83, 231, 199, 249, 129, 23, 56, 221,
								157, 135, 26, 188, 129, 62, 121, 65,
								44, 208, 113, 149, 238, 95, 195, 13,
								157, 248, 228, 248, 218, 129, 93, 120,
								89, 251, 88, 115, 235, 234, 101, 229,
								104, 198, 143, 176, 32, 220, 201, 89,
								9, 9, 126, 228, 80, 56
							},
							"\232\1860\163\197\234O\153\008\166\184\251\012\021\187|\142\092O\159\146.\252{\092O\219\210O\229E\026\166k\012!S\015\148H%\130\207t\221\249\152\145\205O:\024d\014\172?\130t\213\002\204yg&\012(\145\228\024\199c>^{\154\214\183\137\127\221\008\238\193zl1\027\209\004K1\013\221h\1812\235\207\135\022c\146\192\177\028\201\211{\213Lm\170\170\025p/\152\144\015\025\025\012\214~\150\006(\176Te\238-*\139\220;\014T\163$>\130\149a\128\136\242\016\201Z&9\196)\194\207\219X\145\172lF\140\017\209u\207k\161,\239V\029Xq\1314\244R7\019s\246\214\195\177:\226\137\168\138\020dg\220nm&U\019!\144\242\188Uy\158d\251\161\147\175\209\146\213\021\228\206\167OZx\157\172\146Z\160u\174\006\198\150\194\2374\155\240\173\167\201\0092\249\249\019\158\011\159\1830\135\238Uy\238G8\186\139\2046\143\127\003\211\027\154*\151$\184\151=WGQ\199\240\244\147-\166kT\212h\166\006\201\2104,\2174E\015cMyC\170+azGrL\145\147G\130.\145&\016\182\190F\016\201\173\016\210\015\175\192\237\166Pc_\188\250\022\239(\142B\251m\145\174\165\017\029R\000\228\132\197@8\171\255[\015\174\137R\179VKL\219\1507\168\137\020\211\024t\018\004P\130+\1552\015\144\180*\156\1475\185f4l\237|M\228Z\147\220\200YK\172\151\027^\255;\138\138\230)t\159\172\191\146\225b\026\148\028U\147e}\184\249\202\18829\217\222\238[^q\025\014\013_\019$\21339\240\148\211\205\175\014\190KUf\127m\206\212\005\253\171\139%\212\163\205b\000-@\157Nu\203\175\164^9A\214\144\240\201\019\206\231\143\011\234(\152f\008'\195\023:\027.\150@\171\215\145p\234\030\211\013\21113Fh\160_\147l\215'\156\224G\025\185\200\229\2027$X)\018\023\024R\160`\136\167'_\135[\249\153\252\193a\000S\212\254:\255k\130\242~>W\133#\160\202\133\200~\242\174\216!c\149\155K\206\2105u\175\009\009?\133|\002\245\185\092\003\014\007W6\144\252w\223\165yh\149\027\001\212\166U\183\142\008\246\034+E\134\146n\199\144H\007\190\182?\246\023Jyc]N\183\201\246\137\1773\016\010X\242\161\128\254\228\031\237\247zL|a\021\155\223-\013\141TA{\139\206%Rh\192\225,D\012&\234\215\238c\004\247\200,k)|\217%K\161vA\145P\248T\152\186\213`\195T\166\092\199\202:I!|.\226\007/\215\142\161S\223\197*\159\185-\238\092\018\142\218+tH\026&\146{\169\226\150\020\157\135\249\207\010\174`'\238$\212.\128\145\201\217\232\251`F\177\229\001\225\177q\165\131\137/\249\242d\0260\155\031\164\232\252\034\1338s\163\195a\009\000\153\158\193\138\185\201)pN~\006\161\184\161_\092\159g6\183\230\247=\194w\002\146Z\200xp\0009\025\022y\188wk\181\092\216L\214\000Q9\234G/\034\005\245\224\254ZS\192\003Y\174\246O\012\0179\023\224Q\191\254\160e+P\028B\2449S\219g\199p\233\243\001\2087\034\217\136\199\128\006>\151\203X{\031\238\092\175\010<\233'0X.>\019C\228!&\219\244\247\247\2310g\227\196\254\149\0248\252\172h<\196;L:8\007\150m/\194\127\175Z}\194\173\229\022\221\131\251\253\001\133\187\190\143\135\184\167\247O\249!\139=\168\245z\032\209\250yU\201gar2\171\007\251s\028\010~\184\005\165\254\174u\153\187\247]Q\092\007\213\145I\008\178(F\128\183\229a]r\178\160\128\162A\221\128z\246\034\179\183\161T\230s\192\167b?\017D^M\254|\145o\147eA\161x|\196\194\252\032\230\012*x\235n|\250\129\254\239U\246\252\229\153s\251\208\000EE\025\160B\192\248\008\162\202\160\193\011c\175\023\171\229\182\003y\233no\172l\234#\177C@R\159?\238\005\181\135\222;\228A\024,P\027\202\219\221{\034\000\234/\207\181\189;!\032\215\019\023\2477\151\216Z\181\247\016\189\012\2023v\254/\223G^%\163\226?a\2024\219\007\151\141oZ(R\175\011:b\030/\018c\128\138\191\005\199\019~\149\247\235R\205\155\216G\166m\021-\161\030\145C\221\240\001\199f@N\148\170\181\158\136,\228\128\025\021\147\143\027gx}\217lr\202>\199\204Ec\251\227\184\133\030\138\246\016~\160(7\170\027\129\168KH\248_\154\189\032\026+06\092I\181/\2440\001\1325Y\173\009\229\144\024B\226\153\224\183\212o\203\205\207N\217Ak\180\2358a\002\032\224",
							function(v2)local tbl2 = {
									43, 0
								};local n4 = {
									88, 86, 90, 125, 255, 34, 161, 156,
									206, 161, 74, 185, 33, 74, 27, 115,
									44, 74, 1, 181, 125, 2, 8, 149,
									35, 166, 12, 63, 226, 141, 103, 174,
									182, 121, 186, 162, 224, 76, 128, 202,
									52, 165, 122, 72, 238, 147, 150, 88,
									29, 73, 129, 43, 158, 81, 123, 33,
									188, 234, 105, 201, 228, 246, 32, 185,
									129, 115, 33, 248, 250, 66, 33, 10,
									10, 48, 16, 50, 71, 40, 232, 169,
									92, 89, 141, 118, 26, 192, 155, 226,
									15, 153, 72, 187, 237, 66, 76, 188,
									120, 207, 103, 208, 173, 94, 59, 91,
									68, 9, 50, 24, 51, 30, 159, 85,
									226, 138, 140, 65, 234, 70, 156, 79,
									30, 149, 221, 72, 28, 81, 130, 4,
									28, 139, 61, 185, 107, 84, 238, 146,
									15, 232, 239, 87, 168, 189, 64, 10,
									240, 25, 154, 231, 67, 142, 147, 127,
									254, 150, 154, 148, 146, 160, 179, 52,
									87, 175, 214, 248, 217, 212, 152, 250,
									166, 192, 145, 224, 29, 46, 6, 21,
									177, 13, 63, 45, 126, 114, 11, 221,
									49, 183, 235, 154, 61, 220, 57, 241,
									93, 63, 134, 60, 87, 84, 94, 24,
									54, 179, 185, 47, 208, 191, 10, 155,
									107, 44, 111, 27, 43, 41, 117, 93,
									18, 0, 195, 143, 124, 233, 192, 33,
									153, 99, 252, 223, 155, 22, 83, 87,
									20, 64, 129, 57, 47, 228, 33, 248,
									27, 174, 189, 179, 205, 59, 150, 196,
									111, 74, 123, 210, 152, 198, 111, 223,
									201, 210, 126, 155, 212, 3, 248, 64,
									20, 34, 225, 153, 231, 155, 255, 104,
									84, 93, 43, 27, 241, 53, 242, 115,
									10, 128, 171, 146, 40, 100, 82, 84,
									185, 167, 201, 157, 131, 73, 185, 62,
									105, 174, 248, 206, 219, 94, 16, 4,
									23, 199, 255, 135, 232, 23, 236, 64,
									89, 163, 182, 27, 28, 104, 132, 62,
									158, 121, 191, 41, 87, 242, 3, 250,
									53, 153, 151, 110, 25, 103, 45, 20,
									104, 84, 4, 179, 55, 176, 87, 156,
									181, 50, 16, 212, 28, 68, 91, 99,
									74, 205, 120, 57, 146, 233, 48, 71,
									42, 118, 118, 208, 84, 76, 52, 51,
									51, 16, 181, 242, 153, 207, 242, 178,
									115, 67, 34, 102, 241, 147, 169, 148,
									122, 254, 120, 108, 191, 171, 79, 199,
									202, 3, 251, 158, 65, 52, 142, 84,
									228, 193, 166, 148, 162, 61, 210, 7,
									6, 113, 159, 80, 173, 23, 158, 17,
									231, 66, 18, 34, 168, 216, 88, 134,
									47, 95, 24, 197, 217, 124, 245, 76,
									112, 127, 211, 63, 33, 253, 48, 254,
									172, 164, 151, 242, 124, 120, 209, 223,
									224, 207, 18, 8, 63, 24, 79, 246,
									37, 132, 119, 153, 212, 121, 53, 251,
									52, 240, 133, 214, 248, 217, 219, 77,
									62, 181, 45, 37, 53, 65, 119, 79,
									224, 138, 34, 131, 56, 181, 39, 79,
									220, 131, 163, 108, 82, 254, 9, 101,
									200, 132, 50, 141, 215, 217, 13, 46,
									3, 176, 109, 102, 52, 102, 152, 154,
									56, 204, 176, 160, 98, 229, 162, 63,
									72, 45, 194, 242, 125, 30, 34, 161,
									241, 238, 204, 122, 36, 244, 138, 130,
									132, 250, 74, 237, 7, 152, 142, 17,
									215, 244, 218, 194, 146, 31, 33, 32,
									105, 24, 6, 137, 134, 100, 59, 81,
									184, 116, 229, 219, 54, 30, 37, 136,
									186, 191, 106, 154, 128, 117, 150, 63,
									37, 79, 178, 15, 147, 68, 83, 55,
									235, 204, 250, 55, 68, 88, 124, 4,
									239, 41, 198, 134, 114, 26, 174, 161,
									142, 16, 128, 40, 85, 115, 95, 137,
									33, 119, 172, 54, 0, 113, 161, 29,
									223, 29, 92, 75, 172, 215, 249, 1,
									101, 180, 174, 117, 158, 148, 132, 141,
									54, 48, 81, 106, 47, 114, 106, 12,
									149, 227, 218, 204, 213, 208, 119, 33,
									42, 166, 74, 104, 218, 83, 153, 95,
									71, 158, 145, 206, 77, 234, 208, 96,
									119, 38, 211, 168, 1, 189, 156, 244,
									186, 186, 87, 157, 99, 16, 247, 25,
									239, 67, 66, 60, 247, 109, 112, 70,
									209, 212, 143, 100, 227, 243, 178, 170,
									220, 43, 89, 25, 51, 42, 134, 1,
									95, 28, 28, 102, 95, 241, 5, 123,
									39, 161, 111, 36, 155, 62, 155, 122,
									168, 244, 138, 100, 206, 252, 32, 126,
									30, 13, 208, 132, 35, 227, 74, 5,
									66, 75, 123, 75, 23, 175, 44, 240,
									76, 213, 166, 31, 66, 165, 207, 5,
									110, 136, 97, 74, 211, 82, 172, 7,
									168, 164, 27, 47, 150, 131, 154, 9,
									250, 82, 208, 22, 13, 13, 120, 142,
									253, 122, 13, 236, 219, 47, 117, 49,
									34, 106, 166, 226, 92, 242, 150, 201,
									7, 155, 59, 199, 199, 204, 62, 106,
									13, 6, 133, 41, 82, 147, 179, 99,
									229, 246, 149, 91, 151, 140, 136, 81,
									181, 102, 167, 130, 213, 4, 98, 162,
									233, 129, 218, 193, 232, 64, 92, 119,
									82, 135, 64, 215, 215, 156, 220, 197,
									142, 2, 1, 126, 133, 12, 103, 74,
									125, 31, 124, 248, 192, 185, 163, 236,
									100, 16, 247, 199, 244, 255, 89, 99,
									69, 90, 72, 178, 10, 116, 99, 35,
									14, 196, 187, 202, 118, 77, 138, 87,
									184, 89, 141, 35, 119, 0, 75, 0,
									192, 221, 219, 94, 138, 72, 42, 95,
									91, 172, 77, 132, 171, 42, 41, 43,
									238, 219, 84, 42, 194, 65, 82, 68,
									30, 157, 252, 121, 77, 147, 55, 72,
									89, 170, 63, 115, 80, 49, 119, 239,
									59, 234, 59, 135, 187, 30, 40, 30,
									215, 102, 7, 25, 164, 41, 42, 216,
									6, 118, 226, 139, 30, 137, 149, 150,
									63, 64, 178, 14, 226, 158, 154, 119,
									175, 222, 249, 99, 76, 106, 1, 105,
									170, 139, 91, 7, 135, 192, 131, 111,
									98, 205, 122, 151, 63, 231, 15, 10,
									220, 111, 20, 121, 250, 204, 12, 178,
									248, 114, 40, 120, 176, 57, 168, 203,
									49, 197, 11, 134, 160, 111, 21, 245,
									120, 203, 95, 224, 95, 74, 218, 151,
									123, 195, 188, 71, 246, 140, 126, 28,
									171, 89, 57, 235, 98, 23, 219, 160,
									112, 104, 181, 146, 110, 246, 29, 55,
									251, 131, 229, 252, 127, 185, 95, 189,
									52, 132, 105, 174, 232, 171, 221, 138,
									5, 250, 241, 188, 138, 147, 227, 171,
									213, 37, 8, 66, 23, 139, 39, 228,
									4, 238, 56, 215, 49, 220, 76, 13,
									17, 50, 34, 133, 159, 77, 155, 187,
									215, 131, 161, 61, 166, 101, 228, 149,
									202, 240, 39, 163, 62, 71, 18, 13,
									21, 254, 249, 55, 44, 245, 247, 205,
									68, 150, 96, 210, 161, 196, 209, 124,
									48, 144, 178, 58, 191, 184, 221, 183,
									97, 51, 153, 79, 252, 10, 219, 221,
									129, 244, 121, 244, 44, 191, 85, 147,
									145, 113, 167, 212, 196, 120, 244, 207,
									200, 59, 19, 124, 43, 209, 205, 35,
									170, 52, 238, 150, 121, 191, 84, 254,
									113, 51, 228, 106, 144, 172, 230, 0,
									255, 168, 253, 61, 14, 206, 136, 187,
									251, 91, 168, 66, 169, 41, 14, 34,
									128, 141, 227, 100, 37, 57, 202, 158,
									44, 187, 235, 15, 36, 158, 54, 255,
									70, 205, 244, 196, 77, 127, 160, 229,
									223, 171, 48, 141, 55, 186, 106, 174,
									124, 154, 73, 206, 151, 184, 53, 134,
									210, 137, 168, 128, 87, 132, 189, 116,
									36, 179
								};for k = 1, #n4 do tbl2[2] = tbl2[1]*179+k*22;tbl2[1] = tbl2[2]%256;v2[k] = (tbl2[1]+n4[k])%256 end end, {
								0, 44, 162, 214, 77, 26, 89, 219,
								222, 159, 100, 233, 141, 40, 121, 29,
								201, 176, 207, 58, 246, 202, 205, 156,
								94, 226, 29, 217, 12, 150, 119, 246,
								159, 102, 230, 81, 3, 182, 40, 252,
								198, 95, 91, 95, 97, 169, 48, 177,
								156, 89, 66, 201, 214, 177, 225, 242,
								150, 155, 159, 16, 91, 194, 161, 33,
								11, 31, 247, 229, 115, 144, 254, 36,
								240, 212, 33, 190, 230, 36, 146, 54,
								159, 193, 156, 204, 242, 249, 240, 152,
								139, 123, 199, 126, 113, 229, 196, 181,
								33, 170, 24, 145, 22, 133, 47, 191,
								167, 242, 138, 67, 3, 70, 131, 178,
								220, 236, 218, 162, 149, 250, 246, 101,
								40, 248, 171, 36, 192, 161, 125, 31,
								156, 192, 129, 145, 177, 72, 2, 31,
								214, 25, 40, 205, 218, 186, 206, 149,
								212, 194, 177, 118, 156, 49, 13, 249,
								42, 111, 71, 101, 252, 37, 7, 91,
								239, 92, 254, 233, 133, 108, 207, 210,
								240, 102, 109, 89, 209, 20, 80, 135,
								74, 84, 192, 47, 8, 49, 157, 72,
								62, 139, 39, 144, 198, 249, 242, 240,
								123, 38, 51, 149, 253, 227, 87, 241,
								75, 168, 248, 107, 146, 158, 47, 70,
								183, 108, 194, 138, 236, 190, 0, 243,
								246, 24, 196, 55, 152, 239, 213, 181,
								95, 155, 134, 228, 187, 255, 182, 77,
								235, 168, 118, 73, 87, 126, 81, 33,
								6, 132, 219, 215, 233, 221, 12, 131,
								233, 51, 114, 166, 157, 242, 46, 158,
								244, 76, 35, 81, 33, 248, 2, 112,
								220, 70, 164, 61, 248, 24, 31, 195,
								214, 42, 7, 228, 224, 28, 83, 6,
								143, 113, 8, 165, 211, 106, 211, 188,
								217, 78, 4, 235, 62, 174, 0, 250,
								77, 101, 193, 191, 204, 162, 38, 182,
								230, 26, 165, 24, 186, 45, 218, 74,
								244, 170, 251, 58, 82, 97, 39, 105,
								176, 76, 68, 2, 233, 141, 54, 118,
								56, 190, 29, 222, 47, 90, 196, 0,
								86, 249, 103, 112, 101, 35, 131, 33,
								9, 112, 217, 123, 213, 99, 114, 221,
								243, 232, 125, 86, 46, 88, 89, 220,
								151, 25, 176, 224, 158, 26, 205, 16,
								51, 191, 226, 95, 119, 11, 181, 161,
								216, 108, 47, 145, 147, 243, 251, 37,
								109, 108, 129, 32, 88, 243, 184, 39,
								24, 222, 206, 87, 5, 41, 26, 195,
								105, 186, 127, 66, 115, 41, 69, 105,
								33, 189, 94, 54, 187, 123, 224, 228,
								207, 237, 71, 108, 121, 141, 251, 119,
								169, 187, 38, 177, 224, 231, 172, 140,
								224, 152, 161, 30, 82, 115, 154, 99,
								234, 75, 204, 50, 142, 103, 0, 186,
								198, 64, 250, 105, 205, 253, 132, 204,
								142, 77, 27, 192, 215, 102, 146, 24,
								45, 219, 229, 92, 228, 187, 223, 70,
								125, 117, 22, 9, 75, 195, 61, 9,
								46, 231, 103, 195, 18, 158, 49, 43,
								144, 45, 16, 149, 169, 184, 85, 234,
								109, 9, 209, 203, 247, 148, 50, 78,
								49, 201, 36, 225, 189, 93, 142, 102,
								121, 81, 6, 63, 72, 219, 237, 129,
								71, 207, 248, 179, 176, 162, 58, 179,
								180, 196, 80, 20, 150, 116, 242, 38,
								25, 16, 224, 154, 240, 205, 78, 198,
								105, 85, 22, 254, 116, 231, 159, 139,
								42, 66, 77, 247, 252, 252, 156, 139,
								119, 27, 92, 240, 244, 253, 77, 37,
								77, 20, 14, 193, 98, 51, 183, 170,
								221, 162, 101, 139, 117, 252, 94, 72,
								115, 56, 93, 151, 38, 122, 241, 68,
								224, 185, 27, 178, 172, 113, 62, 157,
								71, 91, 183, 45, 39, 49, 125, 20,
								138, 231, 223, 205, 35, 70, 148, 197,
								197, 11, 108, 242, 217, 12, 100, 80,
								140, 183, 199, 175, 214, 15, 255, 141,
								65, 255, 141, 168, 232, 217, 82, 143,
								16, 213, 96, 223, 223, 19, 226, 185,
								83, 196, 119, 48, 173, 164, 130, 140,
								130, 209, 234, 12, 122, 251, 151, 49,
								212, 57, 229, 68, 94, 130, 171, 227,
								46, 127, 183, 11, 124, 66, 129, 109,
								42, 142, 136, 78, 123, 63, 243, 22,
								36, 46, 178, 144, 118, 253, 1, 71,
								32, 152, 167, 137, 123, 248, 190, 70,
								157, 24, 174, 197, 152, 206, 187, 71,
								176, 68, 127, 96, 72, 233, 11, 223,
								11, 157, 175, 98, 155, 123, 231, 194,
								69, 154, 99, 84, 80, 223, 228, 129,
								15, 249, 240, 71, 176, 63, 18, 180,
								119, 126, 242, 147, 188, 82, 138, 114,
								70, 212, 38, 8, 204, 253, 25, 156,
								16, 165, 27, 60, 63, 111, 131, 8,
								202, 245, 254, 187, 175, 68, 137, 21,
								41, 137, 83, 226, 1, 54, 191, 145,
								80, 154, 189, 198, 118, 154, 69, 160,
								149, 233, 66, 116, 91, 132, 249, 189,
								247, 236, 104, 128, 29, 147, 245, 11,
								81, 45, 70, 172, 84, 31, 216, 136,
								145, 82, 244, 6, 190, 89, 94, 79,
								14, 79, 176, 243, 96, 0, 130, 47,
								9, 137, 46, 193, 114, 135, 235, 17,
								67, 135, 10, 28, 146, 202, 190, 94,
								250, 107, 78, 221, 51, 252, 52, 64,
								80, 172, 3, 213, 150, 243, 113, 190,
								224, 39, 102, 88, 70, 137, 253, 1,
								171, 47, 217, 234, 1, 184, 249, 1,
								110, 196, 165, 79, 140, 183, 220, 159,
								111, 9, 182, 109, 239, 173, 95, 60,
								185, 112, 182, 106, 236, 64, 14, 73,
								80, 109, 109, 223, 253, 21, 6, 92,
								211, 138, 91, 111, 175, 24, 34, 38,
								137, 220, 251, 78, 208, 231, 21, 175,
								69, 130, 182, 138, 189, 79, 8, 76,
								194, 187, 154, 128, 93, 45, 100, 85,
								96, 125, 160, 254, 12, 222, 97, 11,
								168, 36, 35, 6, 247, 95, 72, 14,
								66, 30, 235, 63, 0, 106, 183, 0,
								14, 57, 143, 212, 111, 72, 196, 68,
								80, 2, 226, 80, 87, 65, 67, 50,
								133, 172, 150, 152, 133, 146, 158, 137,
								176, 14, 50, 130, 51, 127, 115, 175,
								88, 208, 205, 169, 172, 182, 200, 68,
								157, 190, 130, 98, 224, 2, 9, 153,
								193, 180, 193, 175, 65, 250, 247, 57,
								45, 54, 161, 8, 172, 156, 85, 236,
								183, 54, 47, 244, 86, 153, 150, 229,
								76, 230, 209, 101, 177, 236, 114, 249,
								30, 27, 167, 191, 94, 219, 103, 98,
								105, 26, 133, 241, 25, 34, 228, 81,
								88, 26, 146, 83, 245, 15, 78, 74,
								69, 8, 155, 190, 138, 188, 55, 159,
								120, 210, 13, 242, 35, 53, 38, 60,
								228, 19, 154, 124, 203, 163, 51, 171,
								67, 183, 69, 125, 153, 215, 147, 166,
								79, 15, 131, 12, 141, 125, 67, 33,
								211, 148, 11, 251, 88, 105, 137, 181,
								83, 131, 141, 72, 7, 72, 78, 241,
								107, 227, 138, 25, 136, 205, 189, 21,
								14, 145, 224, 187, 218, 126, 70, 9,
								70, 37, 90, 149, 84, 162, 204, 161,
								110, 19, 114, 1, 25, 33, 206, 221,
								249, 155, 31, 111, 200, 188, 109, 138,
								143, 235, 227, 165, 11, 215, 233, 195,
								37, 175, 95, 136, 255, 243, 225, 39,
								125, 128, 62, 126, 43, 109, 0, 199,
								218, 199, 58, 172, 63, 193, 75, 60,
								76, 147, 15, 4, 152, 59, 129, 91,
								41, 114, 177, 41, 124, 37, 210, 91,
								109, 121, 199, 204, 239, 93, 143, 162,
								102, 243, 17, 80, 197, 145, 19, 109,
								118, 166, 17, 34, 16, 58, 154, 173,
								100, 99, 123, 90, 89, 141, 139, 122,
								227, 144, 166, 24, 133, 68, 167, 221,
								184, 233, 161, 7, 164, 31, 41, 96,
								197, 145, 173, 125, 216, 60, 223, 22,
								202, 54, 215, 212, 190, 169, 9, 212,
								78, 148, 224, 51, 220, 179, 74, 180,
								229, 114, 12, 8, 30, 148, 138, 1,
								56, 97, 115, 62, 11, 25, 88, 223,
								49, 11, 236, 190, 218, 149, 200, 23,
								215, 204, 116, 82, 189, 51, 182, 144,
								83, 74, 178, 228, 89, 133, 159, 19,
								208, 235, 200, 235, 99, 250, 133, 50,
								13, 233, 199, 248, 125, 190, 120, 231,
								121, 178
							},
							{
								1, 1293, 1875046853, 293320213, 514796222, 3142472424, 3979192096, 3217034547,
								3129414822, 1666715834, 2929973610, 2335531036, 23685595, 3321228772, 1040797436, 2754179385,
								1780726261, 753283625, 954053253, 2459037974, 1212475007, 3641093786, 4283987506, 1401296949,
								1180608483, 381154495, 2019368012, 1459039483, 253506759, 757660512, 2773815043, 834967907,
								1725634418, 1826210293, 2716206125, 3230708336, 1842851858, 4060470779, 2680431739, 381873440,
								1417363497, 1734297426, 2697758575, 685368038, 3485641544, 874155225, 2705146622, 3870330813,
								1645513878, 1076190426, 1382441021, 2336542668, 374759322, 4164580206, 1255640766, 1295817911,
								506619925, 1919351281, 1258455119, 1747530524, 1579031744, 333855798, 440549671, 321029987,
								3575486627, 889408299, 1040364255, 2046916325, 3283194065, 4227873909, 682191407, 1910469497,
								3280978437, 2800855287, 2857730769, 2590189442, 3934550801, 1064614684, 1055185571, 450418518,
								2247216776, 42771281, 236211996, 1751218325, 1332640883, 3673258356, 2233961801, 3491116122,
								3783558594, 437529686, 3312999734, 266086880, 894823442, 200997602, 2737687957, 2768403869,
								3381489215, 1261638855, 809128551, 3850269030, 2273855828, 3033829171, 3700951517, 4219206522,
								991054909, 2394447366, 3683868752, 659607702, 3462253086, 822508882, 3085568336, 2327999680,
								2073013237, 3722220352, 258000489, 3617174686, 3080814093, 2311749075, 363337652, 4038143870,
								2417113294, 4027773093, 687962160, 3165175480, 1433520353, 3933851259, 2173284936, 2213449985,
								992396925, 4111282578, 1537637348, 641576372, 357589601, 4174195430, 2721323477, 1091992822,
								4136099981, 885396287, 1299962467, 1011207024, 2859028200, 1463049285, 1740902208, 468106676,
								326069898, 1515250582, 2975759560, 1989110046, 3618010350, 2026358243, 1028599078, 235742811,
								4020859130, 970546761, 3514615030, 220593994, 1996380854, 1567764800, 551972760, 3029996703,
								783381315, 3754959619, 2584038384, 470412988, 1140345785, 2399446363, 95722517, 723418895,
								3329617477, 1798981570, 33981851, 336547358, 2377894913, 561579401, 1514066603, 607116396,
								2801162352, 920465358, 3499118020, 1334702538, 4098250225, 3656726089, 2124366081, 1786129242,
								3218909752, 2794453106, 2258285346, 329479243, 3453051277, 902220121, 3716643453, 2336906067,
								2860384757, 839977961, 1169223251, 1048195815, 4095316824, 3282276837, 821221423, 1398839067,
								659907382, 2400354861, 2268174096, 488719217, 1609965294, 1546971979, 3923934441, 3086333236,
								85724927, 4136399496, 441728837, 2729320, 2103578176, 363215007, 3378842069, 1860775503,
								103514843, 3634581646, 754403644, 849063010, 4019593722, 3514035341, 930125498, 3615598217,
								1259715327, 1608717600, 256231163, 2727208767, 479145136, 3809492034, 1319823461, 2087166527,
								3697396231, 3972536972, 568487347, 2613737327, 4180267131, 3961748152, 527260436, 1707908607,
								676319785, 594562556, 225967003, 1414986586, 4107507906, 4162413776, 3970508601, 1652588657,
								23084633, 1907397645, 3211294435, 1373570328, 1468418038, 1403832228, 3719337207, 4052197996,
								2585610783, 623878582, 3599457779, 339284387, 1133189984, 2146038307, 430982108, 1536017551,
								983732400, 2891998214, 1755352013, 991486482, 190467010, 959419197, 1585114793, 3252290751,
								403015784, 138944389, 3154187728, 1841467144, 897446769, 33695509, 4049898336, 3914985498,
								3719650477, 3548636821, 1223524972, 2848645339, 414688302, 1326383199, 651038379, 3874326060,
								536318091, 2011390940, 3898360914, 2694669039, 941984325, 2562366528, 3071513449, 815728252,
								907478055, 2009332912, 2820009280, 2084397784, 966041549, 3942145517, 3791048416, 81991149,
								1354796540, 3014373094, 168455586, 334911164, 4208190121, 878107840, 2954940802, 699771798,
								3644818672, 2930077086, 296890453, 1057096015, 3251094763, 3847044851, 435883117, 886936546,
								1536383955, 3473639070, 3434330, 1572670738, 1356435420, 129
							},
							function(n2)local arg = {
									197, 0
								};local V3 = {
									238, 182, 134, 1, 69, 31, 32, 159,
									112, 239, 202, 125, 100, 146, 254, 14,
									31, 114, 135, 43, 111, 160, 138, 21,
									133, 60, 33, 10, 239, 214, 250, 50,
									228, 6, 157, 247, 2, 35, 168, 48,
									57, 33, 88, 70, 15, 158, 14, 150,
									72, 28, 228, 54, 94, 200, 154, 90,
									214, 175, 226, 42, 184, 43, 162, 175,
									116, 73, 125, 144, 129, 95, 10, 173,
									182, 37, 139, 221, 30, 147, 15, 205,
									50, 34, 2, 183, 39, 29, 69, 65,
									88, 254, 15, 240, 76, 240, 217, 167,
									120, 221, 126, 150, 10, 124, 135, 165,
									188, 81, 135, 63, 62, 68, 246, 141,
									199, 75, 146, 49, 208, 52, 35, 155,
									69, 102, 236, 96, 206, 253, 29, 122,
									160, 200, 134, 144, 204, 229, 128, 147,
									98, 140, 162, 250, 230, 80, 15, 180,
									161, 139, 84, 38, 192, 199, 81, 133,
									76, 47, 103, 114, 100, 203, 125, 4,
									196, 201, 206, 227, 126, 101, 105, 51,
									203, 126, 59, 0, 19, 158, 2, 8,
									81, 48, 104, 66, 94, 240, 167, 242,
									151, 52, 21, 119, 188, 234, 130, 13,
									8, 235, 75, 237, 199, 103, 6, 12,
									116, 32, 138, 92, 51, 21, 253, 83,
									230, 115, 56, 250, 246, 184, 29, 218,
									95, 226, 163, 98, 160, 69, 40, 85,
									196, 10, 251, 245, 6, 221, 217, 212,
									83, 182, 114, 149, 220, 73, 155, 26,
									52, 228, 68, 190, 10, 63, 198, 20,
									168, 58, 212, 237, 162, 255, 100, 232,
									109, 215, 156, 55, 174, 195, 141, 185,
									215, 108, 108, 185, 56, 119, 236, 240,
									183, 77, 130, 164, 80, 98, 186, 96,
									173, 236, 226, 95, 82, 78, 60, 50,
									28, 67, 101, 90, 219, 54, 210, 108,
									62, 169, 160, 108, 10, 26, 23, 214,
									41, 100, 159, 56, 171, 207, 127, 128,
									251, 223, 183, 118, 206, 113, 108, 68,
									105, 148, 151, 101, 91, 99, 186, 222,
									6, 96, 6, 37, 245, 127, 159, 212,
									38, 151, 96, 132, 89, 4, 48, 149,
									101, 190, 62, 189, 69, 167, 149, 250,
									246, 68, 82, 248, 174, 233, 56, 206,
									196, 81, 165, 104, 154, 85, 27, 86,
									246, 204, 86, 48, 91, 124, 197, 48,
									46, 249, 175, 70, 204, 116, 157, 116,
									145, 63, 59, 179, 156, 43, 175, 110,
									192, 207, 255, 26, 32, 155, 119, 40,
									192, 190, 1, 182, 191, 101, 1, 122,
									115, 124, 244, 50, 44, 211, 235, 55,
									58, 236, 117, 142, 120, 244, 224, 48,
									216, 154, 5, 156, 163, 39, 119, 243,
									50, 89, 143, 21, 235, 112, 225, 193,
									64, 136, 243, 247, 209, 229, 18, 134,
									54, 167, 98, 102, 110, 174, 119, 96,
									15, 86, 29, 233, 43, 211, 28, 225,
									1, 39, 254, 86, 123, 237, 183, 205,
									137, 39, 56, 99, 62, 62, 106, 96,
									198, 6, 193, 209, 178, 19, 52, 192,
									129, 155, 86, 191, 128, 5, 91, 149,
									129, 21, 180, 73, 166, 61, 206, 232,
									209, 82, 195, 74, 5, 49, 180, 34,
									55, 164, 151, 224, 141, 110, 210, 176,
									5, 18, 56, 202, 90, 130, 199, 136,
									221, 221, 110, 255, 143, 222, 3, 220,
									238, 199, 246, 45, 233, 35, 242, 32,
									32, 1, 213, 216, 75, 234, 130, 88,
									140, 50, 60, 93, 152, 238, 57, 230,
									113, 255, 11, 77, 147, 199, 247, 106,
									147, 103, 74, 117, 179, 96, 189, 55,
									9, 104, 27, 240, 242, 230, 226, 188,
									130, 151, 90, 226, 216, 42, 17, 39,
									86, 49, 152, 172, 168, 153, 94, 123,
									137, 66, 23, 36, 180, 53, 144, 29,
									206, 22, 121, 134, 102, 230, 13, 180,
									61, 43, 252, 224, 31, 209, 192, 91,
									65, 41, 230, 102, 31, 255, 1, 37,
									157, 172, 68, 49, 39, 61, 122, 91,
									39, 192, 34, 42, 189, 170, 197, 98,
									80, 57, 164, 140, 60, 81, 83, 143,
									83, 92, 179, 137, 122, 190, 220, 87,
									92, 161, 41, 148, 63, 59, 160, 6,
									119, 214, 55, 147, 166, 129, 120, 85,
									57, 9, 188, 18, 10, 157, 119, 49,
									76, 171, 185, 123, 4, 228, 54, 163,
									113, 51, 21, 193, 131, 118, 10, 89,
									71, 34, 9, 247, 42, 5, 253, 122,
									225, 184, 53, 171, 10, 122, 185, 201,
									186, 209, 90, 158, 172, 161, 81, 178,
									55, 239, 42, 206, 245, 45, 122, 102,
									88, 127, 189, 17, 239, 110, 166, 196,
									201, 247, 90, 210, 181, 105, 241, 6,
									16, 85, 159, 37, 187, 214, 181, 164,
									107, 180, 48, 189, 88, 195, 247, 28,
									118, 145, 72, 82, 69, 236, 13, 182,
									52, 157, 35, 114, 101, 178, 31, 220,
									207, 117, 47, 38, 202, 136, 91, 132,
									169, 30, 52, 244, 103, 191, 197, 175,
									7, 24, 38, 128, 255, 50, 182, 199,
									117, 187, 192, 224, 36, 197, 61, 199,
									196, 54, 188, 152, 201, 172, 30, 204,
									20, 153, 4, 156, 112, 133, 164, 220,
									190, 237, 137, 52, 181, 192, 90, 1,
									255, 76, 228, 183, 228, 140, 217, 158,
									2, 152, 101, 50, 135, 60, 42, 43,
									228, 164, 114, 30, 205, 90, 239, 97,
									235, 39, 108, 47, 145, 7, 189, 233,
									118, 93, 104, 29, 71, 129, 149, 74,
									217, 232, 163, 120, 107, 60, 186, 102,
									160, 123, 48, 79, 111, 29, 209, 89,
									94, 115, 221, 128, 161, 218, 10, 22,
									70, 38, 242, 41, 222, 96, 158, 11,
									207, 58, 107, 194, 52, 174, 64, 185,
									144, 112, 3, 42, 123, 141, 146, 227,
									61, 249, 245, 14, 177, 59, 216, 212,
									9, 153, 7, 241, 112, 118, 158, 148,
									251, 3, 205, 97, 14, 202, 147, 54,
									196, 124, 95, 111, 112, 69, 235, 3,
									108, 21, 229, 211, 222, 70, 180, 118,
									220, 6, 118, 138, 238, 163, 164, 108,
									179, 125, 46, 93, 84, 18, 227, 231,
									145, 127, 202, 78, 153, 43, 212, 39,
									54, 86, 174, 15, 177, 197, 129, 1,
									69, 255, 80, 249, 148, 173, 132, 14,
									228, 78, 20, 59, 73, 235, 84, 44,
									133, 235, 93, 139, 100, 167, 247, 52,
									198, 82, 255, 59, 114, 104, 91, 60,
									48, 45, 69, 45, 217, 170, 126, 223,
									139, 127, 80, 50, 67, 219, 61, 174,
									4, 122, 201, 20, 61, 85, 194, 166,
									177, 47, 94, 232, 223, 192, 246, 41,
									130, 185, 21, 115, 231, 50, 100, 12,
									78, 192, 249, 24, 40, 63, 0, 174,
									157, 140, 96, 118, 120, 223, 9, 240,
									221, 206
								};for v7 = 1, #V3 do arg[2] = arg[1]*157+v7*11;arg[1] = arg[2]%256;n2[v7] = (arg[1]+V3[v7])%256 end end,
							{
								1, 623, 26057159, 294203180, 87750231, 1304854500, 1421875890, 1050798654,
								3549134794, 2854301092, 24319695, 2401215844, 3874869730, 2906983410, 1300247117, 2269573706,
								1279208070, 604331962, 2527609760, 2152132841, 4084970125, 711988416, 3182491487, 1748710236,
								4013500524, 3105224642, 2581983091, 2552465038, 1164384368, 1157781816, 2831543164, 1458151813,
								1436530101, 1780311884, 829243567, 2400332826, 644494248, 959905453, 2202025984, 4276811677,
								1991782788, 2797356632, 1688606571, 352247943, 3058840165, 3479983913, 3557429470, 3647296002,
								2672692561, 2137875093, 3542720610, 326269948, 1931522330, 2002504523, 1459481268, 396852090,
								3949006231, 1093052460, 4142799384, 1219004297, 1346173671, 3321033646, 3282627052, 4234743478,
								3861198875, 3671951653, 1369735498, 603792287, 3450581894, 2597452161, 2395532035, 129871177,
								984452196, 3481344481, 1396819684, 2835869557, 3578888484, 1473004939, 787039672, 2608672675,
								574168876, 3364836809, 2319561626, 3677633884, 2344081637, 1235173087, 2501620348, 3578114988,
								1594826536, 297141437, 1100422398, 4230920587, 3653611924, 3611793771, 1957351610, 2210072542,
								2519797417, 1400092503, 4216422543, 1042679184, 2339955436, 896983841, 2564750933, 3943117120,
								448677209, 3587428758, 2276079184, 3311185539, 544262819, 1157596019, 2300517401, 3987348616,
								2625513850, 2655444972, 2749460856, 1467178997, 1662009148, 4015905769, 1346308822, 2072358305,
								3500082372, 810155723, 2980842960, 2453612274, 867358578, 3841341865, 1499583978, 2790506448,
								2965814311, 2560012470, 3665083604, 1387316859, 3269182850, 824082526, 4236294746, 2035978927,
								3626021660, 687488291, 1487602882, 1176150501, 31785997, 1895304897, 83742446, 2295637303,
								29777887, 871953137, 3785025482, 1633894484, 3501275385, 3951180329, 1257909967, 4042888860,
								1701502474, 4205018238, 501334647, 1611591134, 3836478141, 4317850
							},
							function(A, kx)local V2 = 125;local tbl4 = {
									56, 109, 20, 209, 83, 82, 68, 96,
									10, 143, 132, 81, 22, 139, 203, 73,
									166, 175, 117, 107, 147, 78, 43, 22,
									221, 62, 71, 102, 251, 106, 168, 95,
									152, 138, 40, 51, 166, 35, 115, 151,
									247, 96, 37, 123, 5, 77, 123, 241,
									177, 63, 87, 119, 170, 125, 111, 49,
									99, 228, 171, 220, 244, 74, 77, 23,
									133, 57, 161, 90, 184, 178, 73, 26,
									140, 31, 244, 77, 42, 194, 166, 176,
									186, 3, 149, 59, 0, 238, 144, 29,
									26, 234, 126, 77, 92, 11, 43, 220,
									52, 148, 11, 65, 121, 61, 148, 72,
									139, 108, 55, 25, 111, 19, 254, 137,
									223, 164, 198, 26, 163, 122, 124, 200,
									77, 149, 67, 18, 156, 108, 20, 146,
									26, 31, 117, 39, 210, 52, 223, 240,
									43, 114, 165, 104, 198, 151, 38, 163,
									95, 161, 121, 33, 150, 48, 240, 57,
									176, 63, 203, 178, 213, 11, 130, 15,
									181, 112, 97, 24, 75, 114, 175, 112,
									89, 18, 225, 201, 220, 246, 126, 246,
									91, 215, 99, 138, 101, 2, 144, 225,
									46, 183, 217, 106, 190, 91, 171, 168,
									0, 199, 137, 164, 44, 31, 121, 76,
									190, 4, 36, 20, 218, 139, 112, 107,
									187, 38, 186, 133, 28, 66, 129, 143,
									179, 127, 28, 58, 113, 42, 230, 190,
									100, 171, 55, 107, 174, 143, 155, 33,
									190, 121, 31, 79, 197, 74, 206, 162,
									251, 180, 110, 161, 89, 64, 27, 69,
									66, 62, 132, 196, 177, 147, 204, 247,
									176, 248, 17, 7, 251, 153, 93, 242,
									222, 214, 167, 197, 118, 5, 249, 74,
									138, 141, 101, 86, 149, 101, 215, 41,
									36, 53, 187, 151, 147, 188, 22, 92,
									49, 123, 188, 26, 147, 58, 28, 123,
									229, 5, 95, 17, 62, 128, 122, 117,
									87, 239, 210, 23, 214, 37, 48, 216,
									156, 29, 92, 105, 90, 125, 7, 193,
									121, 30, 135, 215, 23, 221, 98, 142,
									179, 41, 236, 137, 64, 159, 18, 56,
									50, 160, 173, 254, 236, 109, 0, 140,
									43, 159, 44, 255, 224, 4, 145, 225,
									253, 252, 154, 209, 172, 153, 155, 89,
									41, 96, 145, 40, 79, 133, 94, 218,
									186, 57, 48, 167, 48, 118, 64, 65,
									133, 227, 125, 93, 77, 38, 5, 66,
									144, 23, 161, 20, 237, 24, 231, 119,
									2, 134, 36, 27, 169, 218, 24, 122,
									223, 126, 106, 82, 139, 119, 141, 120,
									96, 230, 142, 65, 253, 230, 201, 100,
									17, 69, 176, 106, 244, 92, 105, 216,
									144, 253, 234, 238, 176, 53, 211, 91,
									22, 57, 159, 250, 91, 22, 82, 201,
									161, 190, 71, 65, 38, 168, 121, 116,
									98, 206, 110, 144, 154, 83, 188, 106,
									157, 155, 34, 174, 78, 161, 87, 145,
									86, 13, 39, 136, 34, 158, 142, 170,
									46, 92, 232, 104, 19, 52, 46, 201,
									35, 71, 78, 49, 252, 228, 215, 119,
									145, 74, 141, 211, 222, 71, 139, 247,
									216, 160, 129, 37, 179, 40, 249, 226,
									104, 158, 3, 193, 120, 32, 134, 212,
									87, 126, 7, 96, 15, 127, 189, 25,
									230, 52, 195, 224, 80, 114, 194, 77,
									133, 90, 77, 18, 228, 253, 0, 96,
									156, 198, 74, 252, 142, 168, 54, 239,
									1, 116, 191, 220, 8, 146, 69, 243,
									27, 169, 246, 231, 210, 218, 102, 88,
									177, 156, 24, 182, 189, 200, 48, 94,
									54, 133, 34, 34, 48, 46, 113, 207,
									122, 146, 128, 86, 195, 110, 76, 230,
									110, 196, 62, 28, 211, 13, 153, 150,
									70, 148, 56, 170, 235, 224, 178, 78,
									241, 172, 109, 0, 242, 90, 221, 166,
									135, 174, 211, 63, 245, 172, 27, 130,
									210, 17, 197, 118, 166, 40, 184, 225,
									85, 183, 232, 192, 194, 54, 18, 6,
									64, 174, 214, 95, 151, 74, 119, 128,
									218, 170, 227, 12, 15, 234, 70, 52,
									249, 164, 244, 169, 152, 246, 90, 111,
									112, 164, 180, 60, 24, 235, 128, 62,
									155, 53, 67, 205, 118, 42, 17, 87,
									253, 190, 77, 97, 56, 96, 12, 170,
									131, 208, 210, 85, 191, 104, 3, 242,
									69, 119, 205, 143, 73, 172, 110, 155,
									213, 240, 129, 55, 174, 76, 105, 155,
									18, 80, 184, 178, 243, 243, 202, 192,
									28, 150, 69, 135, 175, 116, 238, 4,
									238, 71, 167, 166, 130, 188, 193, 249,
									41, 170, 196, 16, 72, 106, 233, 238,
									71, 0, 84, 61, 105, 243, 71, 33,
									96, 104, 224, 136, 25, 32, 172, 225,
									254, 239, 101, 100, 73, 0, 210, 200,
									25, 150, 121, 71, 222, 235, 36, 141,
									249, 73, 43, 173, 72, 43, 195, 232,
									70, 38, 244, 125, 100, 195, 159, 10,
									106, 33, 91, 99, 130, 170, 146, 235,
									174, 54, 18, 175, 163, 46, 143, 54,
									120, 211, 192, 79, 2, 106, 220, 228,
									176, 71, 40, 30, 156, 252, 222, 162,
									71, 117, 137, 58, 244, 46, 184, 211,
									194, 209, 221, 74, 158, 58, 39, 9,
									255, 102, 111, 212, 205, 135, 220, 26,
									216, 171, 210, 82, 149, 105, 61, 169,
									223, 158, 177, 221, 162, 198, 127, 211,
									8, 81, 35, 182, 134, 252, 48, 102,
									121, 74, 13, 39, 143, 166, 15, 35,
									54, 87, 245, 198, 71, 87, 28, 49,
									51, 21, 183, 62, 51, 147, 181, 152,
									212, 254, 153, 218, 25, 155, 67, 137,
									243, 173, 196, 43, 159, 18, 240, 48,
									176, 253, 123, 250, 226, 51, 137, 121,
									149, 229, 55, 184, 234, 117, 49, 61,
									159, 156, 94, 235, 56, 142, 237, 100,
									124, 66, 4, 249, 33, 39, 48, 120,
									136, 215, 179, 157, 108, 95, 178, 117,
									232, 50, 11, 25, 233, 34, 205, 189,
									195, 184, 178, 104, 173, 235, 244, 44,
									107, 133, 44, 193, 111, 159, 61, 99,
									214, 138, 220, 49, 253, 248, 129, 189,
									143, 147, 99, 237, 205, 59, 141, 120,
									144, 103, 151, 94, 190, 23, 130, 62,
									253, 26, 49, 36, 173, 7, 231, 21,
									9, 219, 205, 63, 183, 58, 165, 101,
									123, 173, 176, 216, 241, 70, 230, 57,
									18, 110, 143, 173, 62, 163, 255, 221,
									157, 172, 216, 174, 150, 225, 82, 227,
									3, 18, 75, 201, 218, 24, 211, 80,
									50, 214, 33, 125, 210, 222, 193, 246,
									97, 225, 5, 28, 52, 207, 17, 180,
									223, 86, 79, 170, 177, 59, 168, 187,
									190, 114, 133, 188, 120, 195, 40, 176,
									6, 16, 132, 148, 5, 130, 84, 205,
									144, 167, 236, 155, 1, 133, 135, 73,
									239, 250, 170, 249, 42, 108, 158, 8,
									214, 228, 206, 14, 247, 49, 110, 67,
									249, 242, 155, 108, 248, 248, 22, 49,
									6, 93, 165, 24, 9, 98, 96, 42,
									168, 74, 28, 88, 26, 224, 176, 156,
									140, 240, 130, 64, 236, 3, 51, 7,
									74, 202, 148, 153, 166, 37, 36, 239,
									62, 149, 71, 154, 34, 215, 1, 255,
									126, 98, 159, 80, 218, 93, 130, 181,
									170, 165, 5, 56, 190, 59
								};for c0 = 1, #tbl4 do V2 = (V2*211+c0*12)%256;A[c0] = kx(tbl4[c0], V2)end end, {
								1, 1016, 61913109, 2836315222, 1144727643, 828464944, 2532497215, 2136538416,
								521226872, 800733739, 2240798326, 3363996702, 1948064893, 3547680647, 2492448162, 3781445452,
								3397336141, 2524065397, 3058269006, 3642944886, 3309476279, 1413036084, 4219137592, 147412404,
								920101484, 936820356, 227919939, 2693626180, 960915718, 685220459, 2980412974, 1782584675,
								2992592029, 252665733, 347648289, 3681464147, 157529300, 367106242, 939938673, 626061363,
								1318986239, 1612774564, 4179167315, 1192734509, 925291480, 4199233743, 3433042603, 3380257873,
								2302612969, 1253652065, 1817394814, 2053401981, 1806195938, 2593032348, 2827910177, 2112592618,
								3511039838, 1971633016, 1223592128, 3666462614, 3177518063, 3348875278, 668325935, 3292149834,
								2651169839, 2555467545, 1185850645, 3605688890, 883777321, 4025605908, 2257830873, 422110250,
								1145810600, 1429439853, 2836983556, 2097288254, 2742258116, 88587377, 3890987736, 3867641575,
								2397529543, 4274205517, 3057944530, 3206552707, 795027046, 3797069754, 60294109, 1822304407,
								3373865225, 2294687009, 3209390243, 2172416503, 2954344397, 334843468, 3006989878, 2124339122,
								2531677888, 581080632, 3086411343, 1186635656, 1136762080, 1162735604, 1666280999, 1199528266,
								581585805, 3697670178, 1193234048, 2514812304, 1807260006, 1814841172, 746986622, 2387051613,
								829138054, 2096244141, 2227875251, 2119934218, 3965704398, 2227896029, 2903017584, 3372277153,
								1529009999, 1510659268, 3274366279, 3228597208, 2053914699, 3087480407, 1937801756, 2144407069,
								1835154221, 2020528107, 4260377566, 2264621182, 3705675223, 354630867, 197674534, 3093796321,
								196087330, 462336325, 2220175145, 3270299915, 3625248296, 3809440957, 2240124869, 880250138,
								3732695703, 2360616802, 1397852782, 3350600982, 2353027400, 2795861543, 227886130, 2563236051,
								16542536, 4069700323, 2609571932, 1337578264, 1752737245, 4010440825, 2293647915, 3591157301,
								603457791, 3678978632, 3703562620, 3954957203, 1230499261, 93725539, 1726093786, 2067411915,
								3916955216, 202432228, 3655069505, 127815451, 1219307624, 2334044565, 2865229304, 1119147872,
								2784329537, 807305802, 789825300, 2566154045, 415443284, 1505638651, 4215423929, 2691542572,
								2406870141, 3100483098, 3330607206, 3585696854, 3516976836, 1811027460, 1910721050, 272852880,
								670722693, 156817294, 1675873420, 1326355975, 3510342462, 4259170666, 1753351935, 3467841934,
								2610232761, 611214554, 4133960862, 3433495435, 4227731519, 3726986217, 70521480, 3783345876,
								3857993254, 818945261, 1683944695, 861962864, 905948111, 2405915323, 337120794, 3522116700,
								2850800527, 72991115, 1020362767, 1141141703, 2152674170, 1413623696, 1241428481, 2040867978,
								3801208455, 4039345456, 57519889, 375276139, 3417125106, 4053886056, 1510369245, 642259044,
								3199314058, 3095094056, 1426102507, 1248363096, 1999096472, 2958072135, 3177523585, 2479035988,
								957373981, 3328862775, 3423760767, 2603911416, 272259721, 944803160, 3375793459, 4210569189,
								2790058006, 4069110449, 3523694718, 381073694, 1639782079, 1290380497, 370306426, 330074584
							},
							{
								1, 1213, 2385614736, 1693554769, 2905878117, 4108027013, 406476254, 2708567273,
								816634337, 187945151, 1261565676, 1562532851, 2716387205, 1522195953, 3350152365, 688605191,
								2211620605, 3051435059, 3246321191, 1726159351, 2326924227, 1030127831, 3500457721, 4069745285,
								458210990, 2867209647, 932736894, 1032747799, 399945806, 1695125850, 739472077, 2024240052,
								3826300901, 3001419788, 2839746913, 321648876, 2579653221, 3752795957, 3625860453, 4292561836,
								819953241, 3741285398, 2183206088, 1336208715, 1925015690, 2006230752, 3341956637, 2725596856,
								306848476, 3067902763, 2121690401, 2229247188, 4279345948, 4152361494, 3672286825, 290756108,
								212030513, 1412049060, 4256173828, 2276240028, 1568274515, 2846834106, 3570101616, 1559970760,
								1924563640, 3749614862, 3407763605, 3032726769, 2902091441, 833674762, 1227273014, 1357561757,
								2542620505, 640490461, 3331122933, 4262345035, 1345802955, 3589950915, 2287917615, 2343042507,
								485534037, 2968808099, 3923980911, 2489645683, 1339661447, 3683377015, 2971968627, 2624599403,
								2981145899, 3334863920, 967700252, 2891096925, 2695066219, 715289135, 4162406848, 2197192596,
								3703850164, 2505541081, 2106681979, 641877079, 3988906979, 2260757072, 625265007, 230097646,
								3390770146, 3417319010, 3315752073, 2148986091, 1397054395, 3476439282, 95574319, 630388673,
								1251098576, 1340682281, 4203603180, 123101080, 893066883, 3823259161, 522229294, 1948151673,
								3512514369, 1926374612, 411926759, 3835662235, 640151330, 2397572916, 1664865507, 2689271876,
								615698483, 4017676450, 4271242638, 2864879142, 2883618364, 2444012211, 3412695197, 3721849883,
								760922329, 2229227495, 2989924647, 2879007244, 1430233633, 4138790554, 3403446162, 667795665,
								3366861955, 3206745319, 633362534, 28435294, 2211925870, 888265249, 1584497938, 553192057,
								3169671504, 404790501, 2953752006, 1374328540, 3884262612, 2386768862, 1784502122, 2172449768,
								488177402, 3097877480, 2708249929, 2845325954, 2608566311, 1815505185, 383981472, 3529184840,
								662965817, 2097435276, 2665721516, 10991607, 1411471476, 304044202, 1552319325, 4066675081,
								3523086021, 1450599305, 3468328064, 3350255862, 3115991807, 2176646011, 230380973, 1353249125,
								1503198525, 3552695980, 3668974430, 1805196632, 950765839, 2274787745, 2110916109, 663965644,
								2995242767, 3290117651, 3634415451, 3447664822, 2377248568, 1726384308, 2309222731, 4037634783,
								509214057, 1165278659, 3151545966, 2926238104, 575996161, 1507393981, 3630910940, 3448617411,
								2930159178, 1184563976, 3624519874, 2269258015, 2985004412, 2423532927, 3951177714, 1226250674,
								1084157132, 3268981024, 361435408, 2827985033, 1726484975, 3867781188, 2791839468, 393851269,
								4219917705, 1416234513, 2062511634, 3397347233, 756985684, 443254399, 306828353, 3586836296,
								3778704455, 2506781239, 1597711288, 3901934121, 1576324020, 321044404, 295347240, 1687441835,
								492613034, 164229380, 2593125496, 3579364127, 2205322219, 1516493712, 2052986812, 4124150630,
								225792555, 2307134959, 3406571872, 2538242077, 282601842, 2002901156, 1062996231, 467262549,
								305649092, 2612730041, 3611137206, 239918340, 1772950090, 1420624602, 2577890267, 338252110,
								1772652377, 2545306400, 1103258406, 3290361068, 3722850818, 3781751744, 1405255690, 410564851,
								4258605182, 2122382295, 2659672461, 1050837359, 3141706607, 678984871, 3860103003, 2965932967,
								3270585839, 1493486060, 3171050135, 3017542767, 3530825885, 1247872287, 2077569457, 374698671,
								1452917682, 3091921451, 3789633818, 1643725748, 3857216158, 568104987, 845348163, 3849140202,
								643572450, 3747953788, 1878795648, 554110294, 1253313477, 1473355848, 2785870454, 2446196334,
								890753851, 5
							},
							{
								1, 1544, 531944419, 846433485, 1350076056, 2807098219, 1394616666, 1534636972,
								3471908567, 237330895, 2063411699, 2199271571, 3669868431, 1234429321, 2040347337, 2668655479,
								3427147358, 2408476875, 1208187124, 156428133, 3134507260, 132200315, 3398943274, 3958305286,
								984863346, 564187044, 1687777502, 3417398802, 1681716002, 2307632810, 3480089597, 3570890253,
								3167547967, 491431293, 2807051518, 2017569910, 304061972, 3042947763, 3359435825, 1093469909,
								3183288720, 1454858561, 4097994604, 1856439680, 2809585775, 1798274114, 561879444, 2870489700,
								3149695190, 432094959, 4157350575, 837184940, 4104808906, 3490398758, 2966738370, 3188411840,
								3819531962, 186066637, 1727357889, 1217759920, 962966918, 2192455957, 728785560, 2479893382,
								2270217496, 2817267698, 469320569, 725303762, 67995019, 729210315, 4080237629, 2194899978,
								3142836634, 2741860223, 2959670149, 831559290, 1532856885, 64195950, 2299197404, 4220626656,
								2805434329, 417413392, 357263633, 4030338646, 1657931764, 2891191191, 241151673, 1886528313,
								3697861833, 2324155778, 1482810372, 4124749148, 457366969, 2785226846, 4012708957, 6539415,
								2310331241, 1292148295, 3867987300, 3644459446, 379588497, 343653345, 2557966806, 1794295657,
								3729440030, 545623000, 2008049381, 3947225335, 4069595894, 2318696579, 3572678977, 1323377041,
								1147085716, 2176854459, 3891882743, 141808343, 3703236117, 1964111112, 4199471560, 367666200,
								3086545192, 2378498160, 1622588835, 861639713, 104474246, 142207682, 918291261, 2714474234,
								2584996961, 3115595973, 2653487821, 2586876452, 3475364429, 4177255565, 1039104914, 3867628737,
								992699268, 1479253332, 2203406586, 1591091027, 51934314, 3021412579, 1885695907, 3459837905,
								183331885, 2848321882, 1718394175, 2735173271, 432275576, 3116939167, 4228794433, 3605907964,
								750740714, 2850813390, 1585480470, 3321749104, 395001149, 3080394612, 202865632, 2324354264,
								1157531920, 2107353039, 2694150527, 1456224103, 459087901, 701061273, 3900426526, 769669546,
								2619797472, 710389518, 3767851140, 3020695995, 1145357986, 783641977, 3485049448, 3471818441,
								3130784422, 1843521173, 410254256, 78853028, 2339890820, 3261337836, 2646654126, 1793019798,
								2243518528, 1139690768, 1385803114, 761006402, 920580548, 991170974, 2360554968, 1935712861,
								99553613, 80129013, 280218512, 2018399133, 750593713, 1599998238, 4105627520, 3642119287,
								433216714, 2387061656, 3801692851, 1399591071, 244717032, 3555333506, 2083509265, 2020311168,
								2866151635, 2790925475, 101832861, 489564266, 581468221, 873364920, 2816405015, 2936842409,
								952359499, 1353897918, 3402992180, 2734046794, 2403117161, 154292610, 5535253, 1063169701,
								1492498895, 756932423, 4084003615, 1443189741, 1031744663, 3282027827, 1979433140, 3295208871,
								3736608029, 2084379756, 3266522192, 3601841969, 3922254213, 1729740887, 31336685, 1350496648,
								2495462018, 170003074, 4189836182, 3755270765, 913571620, 3082109179, 4134661977, 4109317777,
								928330456, 4226035267, 138114259, 2962910807, 430657473, 473572599, 876165417, 963642927,
								4042949383, 218987307, 630901396, 977944997, 1714312816, 2806172957, 1599190398, 2808171961,
								2748123807, 112124439, 4153976816, 2851994325, 1959537777, 73061529, 531097092, 2461404836,
								74166473, 3178469182, 2317162126, 2961314487, 2170709439, 2402432344, 3606972339, 3004374893,
								2726009415, 847992187, 1985004496, 1462511497, 2716310693, 3362914178, 2086985960, 1820275825,
								1939375119, 1427729649, 3111824868, 2153975610, 2728872621, 2774034482, 1313258003, 2113006334,
								58636286, 3043874026, 3239910944, 2704120551, 1438140343, 553286046, 2124917923, 399212502,
								3874855749, 2971719250, 3675803617, 3073600997, 341163999, 2243792077, 1702297066, 2652907767,
								2681606956, 2262720991, 932188313, 634724542, 1457052936, 4210774772, 3680989947, 3929624716,
								861119587, 2911877509, 4224321630, 4089595302, 3386893551, 3180544282, 159132976, 3153248884,
								2179719450, 987003103, 2529891260, 81994197, 3823586033, 1160029754, 445604788, 3280894980,
								3616777799, 2025450700, 4105376440, 2077699818, 1072152214, 1506343548, 1012902113, 3865308328,
								2479521302, 3565385989, 3535889520, 867421816, 1548367813, 545150063, 420771836, 2872001788,
								1130157742, 3627375045, 2119674076, 2763681949, 2686796442, 961593505, 865883951, 388581102,
								3147493133, 3213982298, 125843891, 1079652721, 1936422026, 2528322467, 1273602676, 143082261,
								1894051250, 646577103, 2650160569, 1532553410, 35506645, 1873972859, 514847145, 2558104308,
								2598729748, 2320739844, 6762040, 3905102762, 735184725, 2313262034, 2197002801, 1082064637,
								4163854240, 1654892689, 327102732, 1374327185
							},
							{
								2, 1460, 594, 223, 392076386, 3276306257, 4034437142, 1781367733,
								4216410147, 3769422325, 3324953693, 2510708976, 1852382488, 3748060542, 2626764129, 3065508378,
								1744531769, 1256759940, 4285056653, 758815323, 3147834227, 694031703, 2885589043, 3985957001,
								884860637, 1287099733, 1012810480, 780492918, 3721397000, 818930902, 2174326641, 3527801465,
								2570195698, 2276051498, 1377869765, 3317025647, 830075238, 2274181430, 1239814761, 2621448571,
								528300121, 1290574413, 3578474067, 4250982760, 3417813630, 2419289627, 4138018081, 1318408580,
								4109941639, 2676286026, 2661817707, 3502161257, 1234638410, 455628181, 215363147, 2271779888,
								842825840, 53562265, 3508240918, 786711847, 1118111726, 3692007237, 2393510246, 1253935327,
								1848969265, 2413882192, 2844693585, 700637922, 296664751, 739053204, 2095110793, 2484342170,
								1848935040, 807337676, 4214530312, 1308523117, 3764598500, 2987934615, 615707547, 2420882255,
								552470654, 2374029352, 3195319836, 1743266915, 2805877938, 1386712792, 3954399789, 4048585326,
								2321794392, 2014895786, 3297763245, 2548731899, 3622808909, 3025699795, 698217994, 1885347672,
								1434152487, 1175825494, 3703702068, 492718598, 1814010941, 2092724474, 323210341, 2203110810,
								888864472, 1943111775, 2721873357, 3732301009, 3309389756, 238655369, 3900892347, 518989200,
								126065217, 3618227648, 3582954104, 3696075538, 3667366916, 2518980800, 1049196395, 1645710563,
								3613697053, 3720707222, 361871922, 2473892821, 2891301359, 1977515244, 2134677696, 3082900907,
								491259453, 2285593512, 2423171103, 637519927, 2985559830, 896041530, 2030230568, 2704066679,
								3119598442, 2584048699, 1501413161, 2373660018, 3513837492, 1539818456, 1438442112, 1259118072,
								176352444, 162855994, 1939777225, 57883021, 1205720190, 26593546, 700624565, 3590613698,
								78863501, 610070734, 486298560, 2514643393, 2992717484, 2259706994, 828690875, 89324167,
								3136511158, 2265543876, 4020061532, 818173673, 2138645056, 2936163738, 844898392, 1386374911,
								2555935075, 3501454061, 3152557092, 3380663549, 1484788200, 3803604378, 787965859, 1981096970,
								3040875572, 2871455432, 1479691930, 2430183362, 869890646, 474870392, 3878525495, 3178172859,
								2307895303, 41822358, 366010718, 3754669872, 1870488880, 108857852, 3743345671, 2530309689,
								4226392624, 4119701278, 3016777051, 452586569, 1036021740, 1310616832, 154087369, 3389855862,
								839869494, 2442112313, 3656184440, 912805912, 317105920, 1376940478, 2020449582, 2121699080,
								3926630624, 2268136806, 2612697790, 2888520160, 2586604879, 1755378358, 3700029872, 1821105851,
								1294191402, 1804035922, 959822745, 2163965407, 62830735, 947542221, 1287703263, 3373230063,
								1917340212, 1950128603, 1049645195, 4261378030, 2358083976, 4240046632, 6654200, 3077350378,
								1479566438, 3323091989, 745088584, 177147953, 1689844632, 961234582, 4220568337, 2953814995,
								2045014904, 1427503073, 3643689924, 2666664358, 3221445372, 2731769479, 1523270528, 4274875259,
								3236914447, 15348504, 1106569879, 1776265944, 3721925400, 1539272114, 2795163067, 1201675708,
								1636743483, 1780393409, 2651150193, 4242360599, 3237104559, 2629225643, 1385976792, 2684501164,
								3644257165, 2807106427, 1348315091, 1351831973, 631328167, 4252019195, 2464456423, 3253831420,
								4292576731, 3102987786, 825533743, 3826291374, 499088820, 1988814797, 3398119257, 962301713,
								2865910341, 3523708030, 1260629054, 2521992444, 413083240, 4286844254, 3162761177, 2829327647,
								3301519514, 3429626248, 3271304523, 3851982853, 3215361628, 492635958, 1801998402, 2421407906,
								1997054825, 1439920713, 349113889, 866628559, 3028967410, 3847331724, 1029748761, 2371880130,
								526909574, 1834026687, 447649210, 3604969567, 2103903452, 3924147183, 878245282, 1129124233,
								1651043222, 2710600535, 2977748567, 2214250669, 677719328, 2894018240, 2552183153, 2210726857,
								206254369, 2696718904, 1290667771, 2467874374, 2812188940, 810123545, 1820704350, 1521932872,
								46306127, 4177721191, 3755355524, 847916994, 3027485720, 2605959258, 2011537013, 967761614,
								1362756708, 665184484, 3318767634, 168478274, 4115356371, 474896095, 635418345, 2064821825,
								1507488996, 271038079, 606434904, 3143116630, 3753479782, 1347724014, 3078403661, 1907634019,
								1776806784, 99926632, 1941307894, 4220272324, 2706857906, 3338140777, 3014099996, 3459725427,
								2001122633, 4079424068, 2955536726, 1608526706, 4004760241, 2737814547, 2916135943, 1969140510,
								4190414311
							},
							{
								1, 1074, 3594370626, 1220417636, 353958714, 908101947, 3578589411, 1263848900,
								1771545771, 2041640405, 12460917, 2856650134, 3282801928, 2529148513, 1282158816, 2479941790,
								3434157185, 1764308004, 2587630795, 4037973944, 1400005422, 4074206090, 3445724992, 2657523455,
								3437876895, 1144109217, 2378340058, 1584713064, 2358683880, 1613031049, 3365228517, 920114191,
								3475927361, 1612218748, 1824022706, 1879202649, 3385063025, 2202125518, 2394829169, 2019483083,
								300085337, 502144770, 3239042533, 66281739, 1009447155, 4155684809, 1788982008, 1224135628,
								2339942449, 2072439690, 323986567, 3714890249, 3651836999, 340468039, 500593305, 1631462718,
								1928962061, 565153719, 1080171681, 3784691043, 1923161125, 2200534053, 1362618221, 1091312367,
								2135071056, 3275439357, 1989741278, 3425158071, 3493618170, 1821039314, 2520333989, 931559802,
								772837308, 1851566609, 609057433, 2021517560, 3444939334, 1314564235, 3032639540, 3467073566,
								1948714690, 3671260283, 62262722, 3097690452, 3440335184, 3744681, 2653290749, 1238906613,
								4289419858, 2924540027, 1717712113, 3503325528, 37209517, 621638038, 2759480321, 1886720095,
								199040104, 1161520093, 3806530508, 3495620152, 2470463071, 2987084551, 797454624, 499815024,
								1745294146, 58911442, 2557584586, 1335831745, 532339475, 3281444079, 2712807283, 2604993904,
								1967987266, 1998755685, 596148170, 3176710714, 2098127960, 2658029774, 3636480911, 2752745000,
								3343118444, 1553845171, 837430027, 2008633174, 4143556156, 871568156, 1849294523, 3618376351,
								1576117902, 405811133, 3033076346, 618039815, 4144158487, 3347001197, 390132842, 2185240930,
								1009471509, 2711363227, 157649536, 63596536, 2957701194, 114476244, 2829644452, 234525029,
								3424119169, 4292318282, 2391006045, 2990440459, 3215622777, 2422769719, 2911323044, 3683699283,
								1881269783, 1730072923, 2032857915, 647496476, 116646494, 2137706753, 150311202, 588071531,
								1107705679, 2819137013, 292642902, 3375591373, 1382146860, 3645210572, 832008552, 3787306962,
								1176231702, 752515894, 4071336458, 2335147593, 3451496509, 2004439465, 501923388, 280218847,
								629545840, 1757453533, 1726175816, 2346973989, 1984855343, 2094876562, 4049409937, 880111440,
								3345795385, 1351016749, 3717032029, 670447300, 706180184, 1413909327, 4066322188, 1720450016,
								2854276248, 2295718114, 1302371315, 1307500386, 771332104, 1664438030, 173809738, 1655729105,
								1804929427, 1101507908, 382090179, 1355076778, 3820972638, 2331952408, 3934322436, 845081206,
								1454072904, 2423012706, 1935735976, 185603718, 3119168212, 3251207723, 1122370877, 4079845181,
								3829220317, 2734005189, 1625486222, 2162917143, 187158233, 950666806, 77805745, 511352896,
								4092991996, 2933434100, 514108810, 745617433, 656466759, 4058811318, 3231696412, 450223156,
								2270685527, 486857470, 777956342, 1789420060, 369057409, 4089010293, 2731742450, 3282677590,
								3121283671, 3066708773, 1533375052, 1883714094, 3198728171, 3226200225, 2624189690, 1937284132,
								3082642936, 2519747414, 2347825663, 48017590, 3182414879, 492858466, 897164125, 959505461,
								2517573335, 124179072, 3170081167, 2166079801, 683901837, 838189459, 922277324, 2989239317,
								1180448669, 3707378685, 4134643878, 760816867, 1480244414, 3797685188, 61554
							},
							"\193Y\160\128\031\023?\243\131\013\1882\197\155k\143ge\237\226L\145:\141\180\234\169\198[\153\172B\251\136~\1805\195\168\195\006\252Z\242ZFdp\218LZ\160\210\203Y\215y)\230{\188\143\197\130\025\134\142Cj\178\004\220\008L\208\166\169\232\163[\244D\222t\131H\177\028\014\006\016L\019M\240\161??\229\238\141Y\130~\156\000;i\163\193\193/\196\034Q\188po\254\020\237\220\170\236X>\172\202\182\148\129)\021\247\194c\184\179\013\022-\223(\178\179\132\139\211\029\157/\019\213+\184g>by\016\129\240\230\187\135Q\167O\138\190\239\198OvW:\250\243b*te\207\221Mq\151\022\243\159\128\224\209K\132\203Ns/ID\148\237*\148\171G\253\132fq`P\228\000\175=\034m\233\149_E\190>}5\149\204\139\139\251\211W\171\167\166\174\140\003d\181AY\220\144\177'.Tn\237+\200&\211\189=\154\234\0228n!\137\153\223\006\173\004\151\210I\237\034\1537a\223C\1470\246\003L\194|\022D\152IPd$lKB\139\012\206\206\210L\024M\154\248G'@\181\013\251A\168\010\224\245\231t\174\136\134n\150\190\235\144\204\005\213y{\158U\020\147\194\004e\152\151\161s\177\004U1\183\183\012\230\217r~%\227;\178\204\184\220\188\175\1974\244S\147\2535\150\248\241\165\182\235\014\242\135p\127\171L?\156\214\008\0201\007\213J\023^\189\193\171x.\0060\154e\178E,\203]Ur\017K~\194\247c\181?\207\170c;\155\179W\008\200\226\218\000\169b\235\000\167\174p\022\250]{\139\030\145\015}\234\142\193\152\006Y\248\003oa\238\164;z\213\214jJ\029\161V\249u\206p+\213\180\225\207>\026\199xi\187\254\023,\0152\0077\249\237\151\203\237\162\024\251S:\181_\221G\032C\204`\201c\130C\0002\176\210\234Gs\020\184\2255\007!\019m\128\195\199\026O\144K\172\024\186\147\225\177a\000k\166\017B\182\196l\009\152a[R\2237\163\133\197\030\247\2158\253Tf\130\034\187\199=:Y\242_\026k\220q\024\231\174\152\007\133\163\146\009\158\151\188=\193}\179_s\171c?:\217}\254\249\175ag\208\138\211\181\235\145\219D\221\006?\152z\196\166\248\2231[.nu\237\143\017\024K\145\146\200\177N\223hO\255-\217g\156\022\007E\007\167Ke\170\006\156\146\034\165\161\217\252\195n\168\138\1766\225\146F\181H\228\015\156\004\140\224Q\185J\026&\020R\132\251\012\234\196c\181J\148\032\092\013Nz\247\248\022S_\167\003h\176\015\237\159|L\235\000\229\157\138\193\241\195\159tD@r\195\164\251\148/Q\012\210x\092\246+\242\253/\242\146\150\027\176\229\199\002\236/<zdG\207\142\025Sw$\138\224\186\240\016\139_\245\139i\135\245\241\141\1311\155\1737JJ\169\235]PjZ`\167\179\137*\004\207Yq\032\000#\169\016\231Y\251\185\235Gy\006\248\153\022\032\151\221}2\246|5\022l4~\254\148\195u{f\179x\208\24463\009Xnz\129\216\024q\211E@!u\218\238ce\133\178\194\233\003S\006\163N\164\013e?i\207\163?'\255\026\174\024\243\156)\208]\180/\187M\2192\201J\024\024\023%\164\193\180\017Dd&X[\254\221\2307\250\163\244\016\159x\170;Q\014\217\149\207\145=7`\022\223\252gY\184C\229i\217\150\207\254l\136=\148\204\0217\005\159\012\242j7\143\147\236\022\165gaH\169\030\144!^R\021`\165$\022%\027qZ\155\233\248\2394\025\022&\006\015L\223\136\245\013\227`|G\018\239Xw\243\247\243\025mJ\255\244\001\182el\209\006q\008U\151\1878\026RM\191\185+\154\172t\000\163Y\030O\241(g\150b_\210\2424d\130\201cI\174d;\023\008i\0178\229\165\186z\030\202\139\206w\197\199#\213}[\195\206\142\010\142b;Rn\005\231\0121\168so\200\135\181\152\003\245Z\170\222~\148\207\255\023\218b=6\2361\198W\234`\169\252\252\182\225\001\139\016:et\241\092\024\199\028kx\197]\134\185\147Y\167\013*K\164\208\251\017m?\244]\170\1421\000\172\207sS\160Q\175\138\198\020\153\152\180\231t\245\007\240S\174\215>\022\216\199:C\227\001\198\019\238\204\146\148\200\006\23831\166\018\231\030\136\216[b#\193\127\138b\191\023@\163\198\031\013o\235\148'\186k\246^\163\151X\250Ih\150k#\145\184g\034\003\206\195\206\029\221\220\009\244\024\175\016\173\226\011\182lz\228\250\133R5q\171\174I#2l\237\163\182\234M\238K\173\246\148t\134[!?\133\005\205\216d\235\007\006\232\226/\198a\001T\187\144{\016\135\200\029#w\187#\180\182P\159\031d\217\131S@\133\216\019CD\2382|Z%)\195v\218\188L`/\245\177:\165\007\155\212s\201\170\138f\203\133\0173\181\1339\003:\249I\032\168\022\156P4\226\169\188\147\247\190q\026\212z\138\255\008\127\164\161\190\018\022\027\240'\173\007\177\020\143T\240j/Y\181\034\158\177\159\024o",
							{
								0, 111, 165, 20, 108, 187, 110, 180,
								147, 36, 36, 85, 218, 181, 112, 244,
								238, 58, 204, 205, 96, 86, 19, 166,
								14, 18, 175, 115, 85, 99, 45, 85,
								28, 150, 12, 86, 32, 208, 74, 5,
								206, 159, 80, 3, 82, 156, 111, 32,
								243, 255, 48, 231, 125, 39, 120, 169,
								236, 111, 196, 29, 5, 58, 218, 99,
								193, 97, 197, 70, 184, 58, 161, 13,
								211, 238, 3, 216, 116, 0, 191, 45,
								151, 14, 49, 91, 144, 243, 146, 201,
								187, 145, 45, 44, 8, 168, 177, 28,
								50, 90, 109, 125, 142, 182, 48, 34,
								229, 160, 174, 27, 201, 8, 210, 49,
								230, 224, 144, 8, 5, 198, 197, 176,
								226, 220, 32, 4, 189, 204, 211, 148,
								44, 255, 206, 190, 65, 6, 122, 78,
								20, 145, 120, 251, 81, 243, 176, 110,
								176, 43, 96, 36, 46, 204, 131, 151,
								196, 255, 193, 190, 61, 33, 89, 233,
								69, 91, 16, 45, 181, 234, 18, 87,
								255, 4, 179, 150, 158, 134, 58, 54,
								30, 251, 177, 117, 174, 84, 176, 18,
								114, 213, 106, 81, 36, 153, 59, 212,
								104, 241, 66, 220, 214, 106, 238, 253,
								198, 180, 6, 80, 168, 92, 42, 158,
								80, 168, 66, 90, 252, 68, 147, 224,
								160, 150, 117, 174, 238, 161, 37, 206,
								209, 168, 250, 10, 7, 37, 223, 206,
								237, 210, 232, 27, 216, 173, 2, 20,
								50, 20, 16, 200, 108, 212, 215, 31,
								19, 133, 13, 155, 90, 184, 252, 232,
								231, 59, 36, 234, 15, 214, 146, 118,
								141, 241, 246, 150, 204, 86, 237, 60,
								243, 175, 40, 107, 27, 181, 183, 97,
								234, 53, 151, 205, 144, 224, 253, 219,
								137, 69, 244, 147, 181, 167, 74, 229,
								188, 104, 183, 89, 41, 36, 159, 121,
								115, 158, 70, 174, 36, 119, 195, 128,
								218, 7, 68, 85, 188, 124, 91, 179,
								15, 169, 46, 87, 113, 101, 191, 192,
								209, 99, 209, 130, 227, 44, 188, 142,
								28, 168, 173, 164, 206, 11, 155, 56,
								78, 224, 137, 0, 63, 242, 144, 203,
								193, 53, 205, 98, 120, 137, 179, 47,
								5, 61, 136, 213, 215, 126, 8, 65,
								202, 99, 157, 105, 152, 21, 92, 222,
								202, 109, 119, 82, 44, 183, 132, 16,
								80, 239, 134, 26, 99, 127, 77, 79,
								45, 249, 199, 63, 39, 234, 147, 134,
								104, 50, 222, 48, 222, 1, 226, 65,
								171, 148, 72, 207, 206, 123, 16, 28,
								241, 227, 151, 84, 95, 45, 6, 85,
								191, 214, 242, 69, 162, 36, 87, 87,
								58, 142, 210, 181, 147, 152, 129, 113,
								115, 70, 242, 216, 199, 101, 218, 81,
								9, 78, 149, 230, 190, 163, 233, 193,
								185, 102, 22, 38, 141, 120, 133, 228,
								204, 158, 113, 105, 22, 101, 41, 77,
								183, 55, 192, 7, 38, 217, 85, 151,
								95, 207, 65, 44, 199, 139, 114, 230,
								62, 157, 6, 242, 68, 15, 241, 12,
								142, 201, 87, 144, 162, 150, 8, 94,
								10, 93, 105, 208, 252, 173, 168, 43,
								163, 199, 103, 228, 200, 51, 21, 93,
								147, 253, 14, 15, 211, 31, 0, 148,
								87, 65, 138, 201, 96, 161, 158, 81,
								222, 200, 155, 34, 50, 40, 187, 242,
								52, 41, 174, 233, 85, 133, 216, 164,
								14, 143, 253, 124, 77, 121, 102, 35,
								219, 165, 241, 181, 91, 74, 249, 246,
								59, 108, 96, 250, 10, 17, 249, 26,
								82, 17, 35, 105, 40, 106, 227, 117,
								122, 164, 147, 130, 249, 152, 109, 203,
								222, 27, 55, 117, 226, 61, 103, 188,
								177, 240, 91, 54, 233, 223, 24, 8,
								126, 140, 64, 47, 195, 92, 63, 190,
								179, 15, 36, 89, 84, 194, 27, 67,
								213, 196, 166, 133, 138, 234, 102, 117,
								161, 140, 202, 25, 253, 66, 212, 132,
								221, 102, 181, 11, 168, 29, 56, 253,
								241, 107, 23, 206, 88, 240, 41, 127,
								37, 158, 103, 220, 37, 46, 101, 87,
								36, 211, 105, 215, 80, 206, 222, 135,
								30, 193, 60, 229, 91, 207, 156, 175,
								142, 61, 21, 217, 96, 92, 218, 248,
								12, 1, 240, 106, 248, 85, 222, 203,
								215, 244, 139, 111, 145, 21, 6, 93,
								41, 221, 175, 31, 34, 244, 30, 80,
								82, 145, 110, 245, 223, 31, 144, 189,
								26, 9, 76, 145, 81, 153, 98, 109,
								168, 191, 105, 130, 51, 95, 62, 216,
								59, 179, 240, 75, 129, 157, 209, 139,
								30, 127, 158, 46, 11, 235, 235, 200,
								168, 155, 79, 133, 9, 63, 103, 54,
								148, 108, 236, 153, 92, 59, 156, 230,
								119, 22, 155, 27, 26, 176, 61, 251,
								60, 21, 212, 203, 194, 12, 110, 120,
								142, 52, 67, 169, 216, 64, 200, 204,
								44, 13, 189, 169, 1, 160, 234, 216,
								71, 53, 212, 45, 77, 75, 95, 171,
								66, 247, 176, 145, 240, 58, 0, 134,
								34, 97, 204, 233, 244, 234, 175, 230,
								104, 203, 3, 133, 203, 240, 87, 102,
								54, 198, 48, 123, 151, 180, 239, 146,
								46, 42, 47, 185, 50, 64, 230, 238,
								79, 29, 250, 213, 20, 163, 53, 89,
								204, 242, 55, 118, 118, 208, 194, 180,
								58, 249, 48, 121, 216, 175, 4, 180,
								70, 70, 56, 145, 69, 117, 65, 3,
								38, 111, 66, 31, 117, 46, 208, 124,
								4, 179, 148, 199, 160, 149, 95, 167,
								241, 212, 155, 60, 42, 30, 144, 128,
								26, 23, 245, 52, 173, 57, 88, 23,
								72, 143, 189, 236, 91, 30, 88, 49,
								40, 216, 211, 161, 106, 17, 243, 123,
								203, 163, 162, 9, 211, 73, 11, 186,
								21, 136, 206, 221, 240, 78, 157, 133,
								87, 221, 220, 116, 206, 141, 165, 103,
								177, 154, 11, 54, 181, 95, 169, 80,
								98, 221, 232, 71, 72, 242, 191, 84,
								129, 67, 44, 229, 150, 139, 113, 219,
								159, 164, 42, 103, 132, 77, 232, 44,
								237, 188, 125, 84, 123, 212, 220, 121,
								202, 22, 41, 68, 64, 9, 207, 116,
								237, 249, 129, 139, 129, 160, 189, 116,
								96, 82, 127, 80, 217, 167, 232, 15,
								130, 220, 133, 234, 127, 58, 108, 70,
								85, 225, 13, 230, 74, 176, 110, 228,
								10, 99, 81, 112, 24, 228, 57, 113,
								183, 228, 58, 71, 196, 168, 83, 101
							},
							{
								0, 212, 231, 7, 216, 71, 233, 232,
								38, 226, 126, 108, 145, 13, 4, 147,
								63, 179, 142, 78, 28, 110, 45, 222,
								81, 48, 195, 25, 10, 199, 170, 194,
								50, 212, 82, 77, 1, 87, 166, 201,
								132, 3, 85, 193, 85, 192, 81, 154,
								173, 29, 74, 7, 144, 43, 67, 34,
								152, 208, 30, 51, 106, 50, 101, 100,
								210, 29, 121, 189, 35, 97, 155, 228,
								114, 117, 40, 218, 247, 83, 93, 37,
								174, 52, 209, 201, 39, 173, 18, 100,
								214, 238, 208, 197, 210, 155, 230, 88,
								23, 66, 202, 121, 31, 162, 209, 228,
								144, 198, 77, 20, 121, 129, 10, 234,
								102, 222, 121, 200, 151, 11, 170, 22,
								242, 178, 13, 126, 190, 213, 42, 250,
								113, 254, 110, 247, 180, 143, 138, 213,
								162, 92, 195, 5, 125, 172, 38, 133,
								195, 167, 68, 76, 247, 29, 195, 41,
								111, 114, 40, 233, 156, 241, 184, 24,
								6, 60, 216, 44, 242, 202, 179, 197,
								2, 163, 149, 214, 127, 188, 221, 241,
								74, 108, 14, 72, 148, 89, 210, 199,
								62, 183, 109, 241, 7, 220, 113, 61,
								56, 182, 175, 174, 14, 66, 174, 143,
								224, 10, 53, 156, 83, 123, 22, 57,
								198, 110, 122, 232, 94, 163, 69, 99,
								78, 103, 248, 155, 169, 75, 24, 183,
								63, 255, 217, 238, 99, 223, 195, 129,
								28, 186, 167, 11, 27, 255, 208, 126,
								131, 51, 141, 57, 212, 224, 122, 234,
								115, 98, 79, 39, 252, 238, 204, 102,
								45, 51, 63, 116, 4, 36, 6, 171,
								61, 57, 118, 240, 108, 248, 114, 62,
								3, 137, 131, 205, 46, 1, 247, 64,
								130, 202, 12, 31, 149, 44, 65, 159,
								215, 92, 47, 51, 32, 236, 216, 127,
								24, 175, 184, 159, 40, 207, 224, 69,
								52, 179, 155, 44, 223, 4, 28, 132,
								51, 231, 11, 25, 227, 179, 53, 252,
								53, 47, 24, 52, 74, 147, 245, 247,
								17, 104, 88, 250, 65, 181, 27, 212,
								158, 61, 46, 254, 100, 159, 53, 102,
								110, 151, 193, 0, 48, 2, 7, 115,
								210, 34, 214, 64, 242, 118, 142, 134,
								190, 168, 145, 236, 190, 16, 5, 144,
								41, 51, 197, 56, 130, 24, 172, 218,
								219, 55, 15, 56, 22, 243, 43, 61,
								7, 85, 251, 117, 198, 127, 32, 226,
								37, 167, 167, 160, 21, 195, 219, 8,
								47, 82, 206, 126, 82, 5, 162, 195,
								25, 224, 31, 54, 141, 17, 153, 250,
								62, 92, 98, 73, 246, 73, 150, 13,
								121, 223, 253, 64, 168, 224, 69, 192,
								175, 141, 148, 154, 163, 30, 69, 162,
								26, 167, 176, 225, 58, 221, 117, 139,
								78, 157, 232, 211, 198, 50, 53, 176,
								207, 70, 211, 193, 67, 215, 121, 182,
								51, 192, 161, 128, 249, 252, 175, 212,
								15, 11, 65, 145, 9, 27, 197, 109,
								152, 181, 159, 216, 97, 69, 42, 51,
								228, 177, 86, 34, 94, 26, 100, 172,
								234, 143, 164, 0, 158, 120, 199, 219,
								176, 131, 17, 161, 53, 178, 244, 236,
								76, 54, 26, 147, 171, 211, 86, 176,
								115, 254, 203, 186, 56, 119, 174, 233,
								153, 131, 247, 2, 203, 158, 28, 234,
								73, 221, 142, 132, 42, 128, 9, 55,
								68, 239, 90, 218, 105, 229, 55, 144,
								235, 229, 4, 206, 40, 220, 114, 64,
								225, 163, 229, 223, 113, 212, 23, 175,
								254, 175, 118, 210, 205, 173, 105, 154,
								102, 151, 12, 217, 98, 157, 87, 253,
								18, 234, 156, 46, 227, 236, 189, 160,
								106, 10, 15, 99, 110, 247, 24, 46,
								165, 38, 53, 202, 127, 167, 243, 232,
								3, 206, 251, 64, 178, 79, 178, 152,
								178, 148, 133, 166, 199, 90, 61, 79,
								12, 91, 163, 38, 156, 118, 132, 200,
								55, 114, 192, 163, 209, 227, 210, 85,
								80, 182, 62, 213, 13, 254, 38, 104,
								143, 133, 168, 220, 141, 106, 6, 214,
								122, 83, 140, 66, 133, 248, 72, 164,
								118, 68, 216, 130, 20, 63, 132, 101,
								220, 30, 10, 217, 197, 224, 18, 248,
								83, 46, 184, 70, 3, 26, 242, 183,
								204, 111, 250, 137, 138, 238, 44, 239,
								154, 55, 150, 7, 236, 204, 226, 109,
								142, 112, 246, 173, 163, 210, 85, 87,
								189, 138, 229, 132, 209, 52, 49, 112,
								250, 28, 238, 202, 47, 211, 206, 225,
								115, 77, 142, 138, 5, 214, 165, 1,
								45, 248, 33, 78, 120, 51, 153, 94,
								35, 177, 124, 5, 175, 208, 24, 26,
								126, 106, 38, 251, 79, 241, 127, 214,
								4, 6, 249, 248, 116, 142, 87, 33,
								53, 80, 83, 20, 155, 133, 181, 197,
								123, 2, 106, 6, 48, 212, 70, 234,
								137, 248, 109, 56, 180, 70, 117, 173,
								24, 33, 76, 188, 115, 57, 76, 218,
								90, 1, 200, 172, 38, 127, 189, 26,
								90, 204, 119, 251, 191, 94, 2, 10,
								194, 2, 65, 38, 210, 107, 4, 49,
								199, 0, 16, 62, 25, 84, 75, 20,
								158, 241, 244, 18, 137, 216, 98, 83,
								66, 31, 45, 60, 28, 102, 5, 253,
								220, 3, 105, 235, 43, 253, 133, 0,
								49, 81, 9, 188, 36, 98, 201, 51,
								5, 32, 36, 82, 170, 102, 6, 233,
								194, 226, 0, 54, 68, 120, 48, 59,
								35, 11, 131, 27, 121, 152, 4, 93,
								143, 69, 60, 1, 91, 50, 62, 126,
								93, 49, 92, 125, 225, 111, 250, 178,
								113, 218, 154, 201, 25, 2, 185, 138,
								248, 238, 51, 37, 159, 27, 189, 30,
								172, 15, 58, 189, 226, 14, 0, 19,
								211, 43, 41, 101, 62, 79, 56, 84,
								148, 52, 17, 244, 92, 253, 242, 75,
								60, 82, 107, 154, 6, 44, 180, 205,
								228, 103, 131, 104, 94, 48, 63, 16,
								122, 59, 6, 202, 209, 25, 82, 42,
								214, 94, 113, 44, 1, 78, 224, 54,
								88, 137, 59, 249, 97, 33, 46, 96,
								55, 110, 197, 17, 169, 15, 99, 69,
								53, 62, 156, 58, 14, 24, 15, 32,
								119, 135, 96, 80, 221, 42, 251, 52,
								72, 211, 35, 120, 31, 17, 69, 248,
								101, 130, 176, 19, 187, 208, 4, 212,
								119, 159, 46, 80, 94, 65, 201, 26,
								18, 200, 166, 228, 78, 201, 134, 183,
								243, 180, 112, 179, 223, 172, 42, 206,
								216, 249, 91, 233, 177, 122, 135, 58,
								110, 18, 183, 39, 182, 172, 133, 116,
								75, 212, 64, 3, 111, 78, 14, 37,
								209, 109, 14, 250, 122, 107, 248, 33,
								228, 3, 252, 211, 71, 12, 184, 224,
								115, 220, 181, 218, 124, 1, 221, 110,
								164, 112, 30, 108, 30, 115, 149, 28,
								247, 37, 78, 183, 76, 233, 203, 193,
								232, 156, 53, 201, 57, 85, 169, 165,
								255, 108, 197, 204, 150, 172, 105, 58,
								25, 23, 69, 141, 17, 26, 206, 189,
								160, 105, 197, 192, 56, 97, 59, 78,
								174, 43, 199, 215, 243, 189, 0, 156,
								19, 209, 129, 31, 195, 109, 170, 53,
								209, 28, 176, 58, 248, 26, 40, 85,
								10, 247, 126, 6, 156, 123, 168, 179,
								192, 222, 129, 93, 44, 22, 46, 12,
								241, 93, 141, 53, 66, 8, 154, 225,
								192, 178, 153, 159, 137, 79, 38, 192,
								232, 139, 13, 49, 144, 129, 196, 32,
								35, 227, 18, 233, 135, 89, 140, 126,
								198, 243, 13, 61, 224, 29, 51, 211,
								77, 80, 153, 226, 28, 188, 177, 146,
								169, 106, 109, 103, 238, 88, 187, 188,
								249, 250, 39, 142, 124, 194, 238, 234,
								68, 230, 219, 172, 128, 46, 208, 68,
								117, 81, 189, 49, 160, 134, 75, 172,
								234, 234, 186, 158, 247, 68, 188, 221,
								164, 155, 80, 249, 9, 62, 77, 142,
								81, 131, 123, 139, 189, 224, 239, 51,
								4, 36, 167, 21, 230, 6, 202, 62,
								111, 170, 249, 44, 243, 32, 71, 239,
								70, 168, 173, 97, 173, 130, 144, 107,
								74, 128, 91, 45, 26, 206, 187, 126,
								17, 17, 53, 163, 120, 162, 70, 151,
								168, 133, 145, 166, 148, 92, 38, 65,
								33, 162, 23, 185, 23, 225, 161, 107,
								86, 117, 154, 43, 244, 192, 123, 43,
								60, 201, 117, 177, 19, 118, 25, 96,
								136, 19, 7, 95, 147, 185, 188, 32,
								92, 152, 121, 197, 5, 28, 44, 170,
								233, 242, 214, 136, 164, 247, 171, 97,
								37, 74, 21, 240, 169, 198, 241, 253,
								228, 104, 53, 52, 189, 132, 167, 221,
								113, 219, 4, 51, 204, 196, 208, 113,
								53, 219, 190, 226, 84, 4, 6, 47,
								179, 197, 126, 69, 231, 172, 236, 70,
								227, 215, 205, 232, 56, 2, 14, 56,
								202, 2, 133, 142, 68, 1, 222, 94,
								99, 243, 90, 45, 69, 254, 244, 210,
								136, 70, 102, 8, 218, 226, 248, 205,
								249, 82, 188, 113, 221, 85, 215, 193,
								254, 83, 78, 32, 168, 54, 96, 239,
								138, 251, 88, 18, 237, 47, 248, 173,
								160, 5, 224, 134, 248, 204, 20, 89,
								213, 137, 97, 125, 33, 89, 233, 26,
								35, 149, 148, 112, 56, 75, 7, 193,
								137, 79
							},
							function(v2, v7x)local tbl2 = 217;local n4 = {
									119, 65, 16, 226, 223, 192, 95, 254,
									151, 254, 96, 222, 142, 15, 188, 249,
									233, 0, 164, 206, 86, 23, 124, 2,
									205, 139, 144, 63, 218, 93, 71, 10,
									139, 243, 100, 46, 68, 106, 213, 93,
									74, 13, 45, 34, 62, 63, 80, 31,
									240, 192, 115, 231, 160, 188, 124, 178,
									234, 119, 129, 127, 46, 18, 71, 95,
									147, 95, 157, 121, 26, 74, 142, 254,
									221, 105, 69, 149, 148, 58, 207, 45,
									116, 167, 162, 58, 0, 250, 216, 253,
									122, 36, 116, 77, 110, 163, 64, 237,
									99, 82, 66, 90, 168, 240, 0, 25,
									65, 193, 39, 80, 168, 16, 167, 104,
									8, 146, 240, 231, 0, 116, 119, 187,
									135, 108, 21, 19, 130, 199, 138, 145,
									16, 191, 223, 56, 113, 197, 37, 3,
									126, 87, 3, 236, 93, 48, 169, 75,
									25, 187, 123, 158, 144, 171, 236, 225,
									203, 198, 181, 140, 72, 230, 135, 31,
									207, 91, 153, 199, 198, 229, 193, 233,
									133, 11, 55, 28, 88, 0, 32, 196,
									200, 250, 210, 76, 143, 125, 165, 31,
									121, 23, 238, 225, 21, 151, 41, 87,
									83, 7, 197, 110, 67, 119, 46, 24,
									50, 16, 54, 176, 112, 109, 176, 111,
									17, 191, 62, 250, 67, 118, 161, 192,
									25, 57, 87, 1, 21, 236, 187, 145,
									61, 188, 7, 216, 19, 17, 124, 85,
									52, 157, 32, 63, 180, 137, 115, 55,
									244, 75, 40, 127, 66, 169, 194, 151,
									175, 225, 93, 39, 177, 216, 12, 24,
									113, 34, 65, 253, 123, 172, 162, 134,
									161, 161, 134, 113, 199, 44, 208, 130,
									80, 250, 86, 207, 155, 247, 173, 147,
									77, 199, 158, 175, 212, 34, 253, 42,
									178, 204, 108, 231, 206, 213, 198, 206,
									243, 90, 65, 85, 57, 247, 192, 135,
									226, 69, 60, 216, 154, 205, 117, 73,
									117, 80, 164, 173, 159, 97, 31, 229,
									208, 135, 119, 163, 138, 108, 84, 2,
									103, 210, 146, 218, 46, 151, 28, 243,
									84, 233, 62, 122, 162, 114, 139, 67,
									99, 85, 83, 11, 56, 13, 17, 89,
									63, 82, 144, 71, 101, 186, 164, 66,
									97, 142, 160, 24, 184, 91, 216, 85,
									194, 111, 95, 162, 164, 64, 53, 85,
									182, 200, 124, 174, 170, 33, 204, 19,
									75, 242, 250, 14, 10, 116, 191, 195,
									223, 129, 50, 46, 109, 79, 66, 174,
									87, 58, 7, 18, 99, 136, 132, 2,
									247, 93, 147, 73, 135, 108, 122, 51,
									208, 148, 31, 237, 5, 98, 73, 138,
									16, 98, 85, 206, 223, 232, 196, 216,
									40, 128, 90, 187, 74, 122, 63, 50,
									166, 144, 233, 75, 77, 81, 88, 101,
									5, 212, 162, 228, 243, 181, 212, 219,
									4, 191, 0, 68, 212, 45, 203, 237,
									153, 138, 179, 19, 150, 36, 246, 61,
									12, 35, 229, 21, 146, 65, 46, 241,
									55, 142, 211, 56, 242, 223, 60, 117,
									6, 71, 11, 71, 142, 4, 244, 59,
									138, 36, 28, 85, 72, 78, 170, 165,
									7, 243, 12, 123, 146, 86, 104, 194,
									147, 150, 128, 73, 161, 163, 159, 212,
									196, 141, 34, 229, 132, 26, 225, 207,
									175, 93, 54, 141, 77, 154, 38, 106,
									93, 171, 49, 188, 179, 206, 16, 44,
									74, 7, 174, 19, 61, 239, 195, 240,
									23, 31, 217, 63, 75, 251, 42, 122,
									255, 74, 242, 240, 28, 124, 181, 55,
									6, 144, 154, 71, 44, 157, 103, 21,
									143, 190, 99, 240, 241, 182, 3, 53,
									2, 233, 83, 157, 163, 98, 223, 66,
									223, 195, 207, 19, 203, 237, 49, 197,
									207, 41, 212, 58, 50, 14, 151, 186,
									2, 160, 149, 59, 241, 228, 208, 147,
									95, 15, 189, 29, 29, 30, 128, 168,
									201, 90, 127, 133, 105, 130, 128, 67,
									0, 19, 62, 254, 183, 171, 47, 173,
									96, 135, 37, 210, 12, 17, 220, 62,
									195, 155, 126, 214, 138, 24, 78, 169,
									130, 174, 81, 218, 85, 30, 131, 211,
									162, 195, 66, 231, 244, 166, 39, 37,
									43, 246, 205, 218, 36, 11, 235, 152,
									178, 157, 164, 138, 178, 168, 17, 86,
									73, 231, 207, 229, 194, 27, 217, 34,
									164, 128, 10, 7, 156, 43, 245, 171,
									172, 132, 85, 42, 48, 73, 64, 176,
									154, 136, 71, 218, 250, 9, 200, 196,
									103, 135, 57, 148, 175, 200, 168, 188,
									5, 104, 61, 96, 163, 95, 237, 18,
									240, 48, 149, 130, 81, 169, 218, 56,
									18, 163, 7, 195, 111, 112, 216, 112,
									84, 161, 69, 249, 144, 2, 164, 75,
									67, 1, 63, 39, 236, 252, 50, 60,
									31, 102, 219, 178, 225, 245, 118, 6,
									201, 88, 131, 160, 120, 234, 126, 99,
									236, 78, 59, 241, 108, 152, 28, 73,
									102, 28, 77, 19, 31, 69, 219, 175,
									218, 124, 155, 251, 239, 74, 30, 35,
									93, 189, 5, 1, 55, 61, 58, 116,
									61, 142, 96, 206, 234, 124, 241, 165,
									158, 192, 190, 65, 166, 116, 115, 222,
									61, 147, 118, 124, 241, 5, 61, 159,
									60, 138, 228, 65, 189, 104, 17, 155,
									99, 185, 250, 204, 210, 46, 109, 120,
									118, 26, 229, 172, 33, 69, 122, 4,
									0, 194, 213, 132, 243, 59, 48, 54,
									147, 25, 190, 93, 191, 112, 253, 45,
									116, 11, 21, 55, 208, 153, 55, 90,
									172, 215, 138, 65, 184, 24, 208, 119,
									152, 117, 63, 149, 243, 139, 30, 124,
									216, 91, 148, 92, 217, 219, 35, 105,
									209, 195, 240, 46, 118, 188, 172, 92,
									19, 82, 1, 236, 0, 225, 146, 140,
									39, 246, 52, 229, 41, 173, 72, 98,
									38, 29, 77, 126, 10, 75, 95, 217,
									190, 242, 133, 3, 235, 30, 238, 47,
									29, 149, 138, 65, 193, 158, 151, 45,
									192, 90, 30, 248, 250, 136, 103, 53,
									139, 72, 81, 185, 219, 197, 147, 46,
									189, 165, 153, 116, 70, 242, 77, 188,
									127, 238, 140, 176, 84, 196, 12, 224,
									48, 175, 111, 41, 25, 15, 92, 89,
									182, 70, 241, 6, 194, 84, 108, 222,
									75, 211, 52, 36, 179, 128, 132, 33,
									102, 156, 94, 216, 176, 58, 160, 156,
									190, 112, 131, 101, 54, 54, 164, 111,
									236, 0, 125, 32, 179
								};for n5 = 1, #n4 do tbl2 = (tbl2*151+n5*12)%256;v2[n5] = v7x(n4[n5], tbl2)end end, function(v3)local s1 = {
									163, 0
								};local v5 = {
									2, 183, 138, 161, 241, 68, 245, 69,
									98, 107, 206, 238, 126, 251, 127, 64,
									196, 219, 21, 178, 219, 52, 199, 107,
									76, 122, 33, 128, 216, 53, 28, 156,
									17, 95, 39, 143, 71, 41, 216, 242,
									225, 176, 129, 215, 251, 204, 10, 254,
									225, 30, 167, 180, 165, 3, 111, 101,
									203, 166, 196, 123, 29, 120, 65, 0,
									14, 88, 144, 0, 143, 233, 81, 54,
									48, 163, 235, 133, 185, 49, 6, 146,
									53, 110, 213, 150, 158, 196, 215, 27,
									139, 112, 249, 106, 38, 146, 74, 26,
									23, 111, 175, 157, 149, 159, 142, 156,
									95, 115, 109, 203, 86, 23, 167, 107,
									45, 191, 203, 220, 197, 240, 202, 216,
									178, 162, 4, 90, 249, 68, 189, 177,
									119, 20, 3, 31, 154, 143, 115, 82,
									10, 18, 22, 206, 77, 89, 14, 26,
									104, 145, 213, 252, 178, 28, 132, 212,
									200, 29, 139, 61, 239, 59, 60, 86,
									123, 25, 114, 208, 231, 79, 91, 99,
									188, 241, 185, 213, 204, 85, 221, 247,
									46, 209, 248, 53, 26, 215, 240, 246,
									50, 73, 27, 106, 50, 104, 234, 87,
									162, 234, 184, 116, 253, 184, 183, 243,
									232, 219, 24, 236, 24, 165, 25, 134,
									56, 6, 134, 240, 196, 139, 196, 210,
									210, 107, 182, 208, 154, 236, 151, 20,
									16, 85, 177, 217, 225, 94, 243, 48,
									207, 7, 242, 190, 189, 207, 15, 240,
									168, 230, 74, 168, 52, 69, 122, 245,
									230, 217, 141, 236, 37, 227, 141, 246,
									236, 77, 175, 39, 10, 219, 168, 144,
									209, 13, 124, 109, 110, 211, 16, 42,
									35, 3, 20, 15, 158, 151, 145, 187,
									191, 116, 152, 64, 48, 239, 186, 231,
									40, 119, 114, 235, 94, 51, 195, 65,
									168, 148, 119, 153, 162, 1, 94, 111,
									110, 78, 233, 223, 117, 185, 53, 171,
									172, 217, 162, 118, 132, 79, 107, 94,
									27, 142, 64, 247, 144, 230, 13, 36,
									135, 80, 18, 193, 2, 101, 125, 183,
									245, 135, 209, 167, 71, 80, 134, 72,
									46, 208, 212, 18, 5, 59, 247, 133,
									74, 254, 189, 16, 37, 119, 179, 36,
									115, 184, 229, 37, 210, 6, 170, 54,
									197, 96, 128, 208, 103, 222, 44, 33,
									190, 225, 97, 60, 1, 230, 202, 205,
									146, 50, 194, 52, 135, 72, 230, 229,
									129, 207, 156, 65, 14, 187, 147, 75,
									42, 155, 142, 178, 71, 252, 2, 182,
									106, 30, 209, 218, 242, 125, 13, 220,
									22, 0, 204, 139, 19, 155, 29, 80,
									174, 154, 166, 61, 22, 45, 93, 249,
									142, 92, 101, 5, 242, 22, 46, 105,
									64, 98, 184, 146, 99, 65, 244, 5,
									106, 6, 154, 157, 8, 60, 92, 0,
									132, 107, 5, 147, 187, 48, 168, 116,
									52, 38, 26, 253, 56, 18, 123, 95,
									175, 106, 207, 176, 150, 102, 200, 143,
									179, 21, 124, 91, 17, 129, 186, 246,
									175, 181, 158, 246, 33, 140, 5, 182,
									217, 144, 15, 126, 138, 130, 192, 106,
									102, 238, 233, 44, 191, 139, 163, 67,
									41, 56, 190, 15, 95, 236, 119, 254,
									49, 228, 137, 197, 193, 184, 219, 76,
									49, 216, 178, 66, 187, 222, 99, 96,
									27, 109, 197, 143, 17, 88, 55, 30,
									148, 217, 32, 172, 37, 218, 52, 98,
									75, 5, 218, 27, 144, 37, 237, 55,
									102, 142, 101, 103, 214, 87, 115, 252,
									63, 6, 82, 32, 103, 236, 35, 66,
									180, 100, 147, 47, 214, 188, 242, 25,
									88, 100, 174, 231, 239, 73, 15, 59,
									133, 29, 100, 158, 53, 253, 45, 59,
									29, 197, 202, 160, 202, 44, 142, 238,
									215, 32, 251, 181, 217, 192, 79, 47,
									246, 155, 95, 136, 142, 199, 195, 13,
									241, 241, 175, 41, 152, 200, 45, 84,
									147, 125, 145, 172, 95, 117, 77, 227,
									103, 186, 232, 207, 101, 234, 121, 8,
									37, 1, 65, 34, 130, 125, 8, 203,
									221, 175, 211, 131, 99, 109, 75, 74,
									180, 213, 63, 130, 62, 171, 109, 90,
									235, 99, 215, 9, 135, 157, 212, 88,
									202, 66, 114, 73, 136, 43, 17, 155,
									184, 246, 88, 176, 59, 238, 218, 234,
									241, 3, 153, 15, 66, 167, 28, 232,
									30, 208, 101, 12, 132, 251, 96, 114,
									174, 237, 172, 198, 55, 17, 181, 190,
									187, 34, 123, 142, 62, 245, 245, 126,
									212, 107, 200, 63, 7, 223, 125, 92,
									156, 156, 186, 72, 58, 79, 227, 180,
									42, 237, 181, 44, 103, 198, 248, 214,
									188, 68, 147, 175, 234, 41, 63, 93,
									209, 78, 187, 218, 251, 180, 207, 122,
									128, 216, 102, 131, 82, 44, 108, 20,
									44, 174, 165, 44, 138, 249, 51, 210,
									230, 153, 199, 143, 224, 143, 90, 88,
									228, 129, 183, 53, 203, 255, 124, 203,
									137, 40, 212, 42, 131, 7, 160, 65,
									202, 159, 150, 133, 11, 130, 70, 114,
									72, 218, 124, 243, 152, 79, 172, 212,
									107, 189, 188, 96, 152, 143, 248, 60,
									207, 139, 239, 191, 25, 113, 42, 86,
									73, 79, 51, 17, 135, 114, 226, 46,
									35, 65, 176, 210, 205, 163, 224, 23,
									22, 186, 132, 66, 218, 23, 12, 28,
									181, 141, 22, 27, 20, 137, 131, 236,
									179, 126, 17, 20, 63, 89, 131, 156,
									216, 246, 42, 97, 169, 60, 93, 251,
									138, 191, 147, 236, 243, 157, 148, 165,
									61, 50, 183, 36, 225, 74, 127, 25,
									129, 115, 58, 231, 52, 39, 192, 75,
									233, 85, 185, 197, 217, 243, 1, 206,
									166, 4, 125, 113, 29, 15, 98, 33,
									147, 129, 213, 16, 87, 132, 176, 151,
									179, 246, 54, 39, 206, 14, 155, 57,
									153, 50, 127, 211, 189, 206, 63, 139,
									232, 74, 45, 152, 79, 109, 60, 92,
									124, 45, 157, 46, 101, 27, 179, 166,
									206, 117, 178, 238, 6, 237, 34, 251,
									71, 157, 178, 178, 88, 6, 57, 111,
									164, 120, 115, 180, 153, 241, 27, 23,
									192, 52, 230, 226, 104, 181, 254, 226,
									81, 143, 163, 167, 246, 60, 39, 59,
									41, 195, 102, 85, 80, 181, 176, 87,
									44, 137, 156, 165, 225, 124, 65, 48,
									37, 82, 244, 233, 157, 212, 230, 208,
									191, 61, 224, 6, 72, 253, 124, 65,
									176, 101, 44, 63, 119, 22, 208, 58,
									83, 150, 177, 174, 91, 232, 212, 143,
									52, 40, 46, 124, 211, 55, 2, 22,
									135, 84, 130, 44, 144, 177, 139, 18,
									122, 164, 147, 50, 47, 146, 236, 243,
									225, 195, 103, 49, 89, 197, 249, 244,
									223, 159, 97, 109, 40, 139, 55, 46,
									107, 220, 207, 65, 216, 40, 192, 127,
									163, 121, 232, 59, 166, 238, 182, 174,
									235, 151, 119, 36, 97, 150, 125, 16,
									48, 167, 70, 73, 7, 17, 60, 53,
									46, 234, 246, 215, 41, 108, 69, 16,
									175, 4, 105, 108, 201, 112, 227, 126,
									142, 76, 115, 178, 215, 126, 190, 25,
									157, 160, 126, 122, 61, 170, 125, 198,
									122, 252, 138, 178, 212, 161, 120, 160,
									42, 88, 8, 111, 139, 193, 169, 88,
									57, 120, 77, 14, 59, 60, 47, 58,
									174, 3, 32, 100, 119, 77, 122, 47,
									159, 149, 238, 41, 76, 111, 150, 53,
									19, 119, 196, 75, 123, 67, 222, 43,
									243, 57, 72, 126, 217, 159, 200, 139,
									86, 135, 77, 194, 126, 179, 81, 55,
									175, 10, 155, 147, 215, 214, 193, 139,
									8, 25, 41, 160, 211, 6, 35, 28,
									185, 150, 196, 149, 58, 105, 45, 249,
									202, 146, 210, 3, 70, 226, 202, 49,
									22, 252, 73, 98, 75, 207, 245, 232,
									190, 21, 217, 171, 167, 237, 195, 103
								};for v7 = 1, #v5 do s1[2] = s1[1]*163+v7*11;s1[1] = s1[2]%256;v3[v7] = (s1[1]+v5[v7])%256 end end, {
								2, 1145, 968, 127, 3336423966, 2263115856, 2194142492, 1174917544,
								1371502427, 1184347572, 3359592844, 477425427, 2367553420, 4150871516, 2522575220, 2246528299,
								3804002585, 1048840225, 3042380531, 1784138603, 1946727415, 4054302269, 2315199787, 2573274085,
								2293530108, 1949283617, 2992358374, 3530709710, 1090278572, 270527408, 2411488053, 2211017965,
								1523550271, 250331638, 1593547390, 1399488591, 206324686, 2688265756, 1829029328, 3408824040,
								3793946227, 2231557734, 2364293084, 419671270, 3487571301, 2626499644, 2380849573, 3668006344,
								3683416330, 2586919688, 2439636337, 2818231963, 2163067940, 2574555290, 1630912574, 240287464,
								2602716099, 2951242034, 4034682364, 4050972693, 230570995, 3790639586, 1468172787, 964147202,
								2504447734, 1612098648, 1756002207, 1750432321, 3121405199, 3285121062, 3055845862, 3165213844,
								2376658347, 1389211250, 3922832442, 2417180379, 3768831817, 5520262, 2235040195, 513644648,
								3136404345, 2163804488, 1026902924, 3004833089, 3992484435, 952136155, 314326497, 4086922830,
								3323972152, 1079543496, 3143050170, 1224918129, 1686875243, 1465925157, 282147201, 1753068712,
								4129583574, 2775896180, 1848304656, 1409058224, 1436855850, 3958875830, 2689131311, 2355749095,
								1239264911, 253184341, 809752434, 573538707, 2122453779, 1774322070, 2205045705, 598768217,
								170634383, 3599767776, 2921190980, 2946809289, 2563182619, 4251184218, 2520733588, 3238535192,
								1954834072, 2875843235, 3032460102, 3059640771, 1912721681, 3037508211, 3041503324, 704140162,
								1140990029, 897630021, 1350178522, 454745220, 1139767171, 3307914093, 1610148962, 3301639620,
								2276851230, 2111585185, 1201302757, 888978705, 2484304768, 3062927227, 867563545, 3124210970,
								790358155, 2629854075, 3565587524, 1011152185, 1694713618, 3848717379, 1446885411, 2742506654,
								949778364, 1977248195, 264299419, 2420730163, 1176764906, 140838301, 3672058444, 2732333421,
								2035505122, 2728277160, 1788941421, 1022547239, 1555760744, 4120353384, 766774708, 2479809966,
								1057239341, 2130507395, 2602965640, 1849734677, 1578942127, 2174743920, 477015772, 698877615,
								1418591571, 3471361360, 4218761834, 3669451252, 4533772, 1773175950, 32216140, 3084246320,
								938284500, 1064872433, 1788621302, 2549538057, 1859902579, 4019172146, 3772220590, 907345922,
								3798660249, 1607713693, 2460994975, 2647044083, 222494674, 2905220004, 321067492, 3150769172,
								1049946654, 516664967, 2552009414, 2353387527, 1441565394, 4201714860, 2144683941, 46309857,
								2468290508, 4210854789, 886660676, 3427799604, 2420550232, 2519185783, 4104667988, 1367857267,
								241543506, 353557777, 1384899735, 3402617292, 822804371, 2632468672, 3078436590, 233554729,
								4124142183, 3473309553, 2558803139, 2514886609, 982452478, 3786632366, 3267051701, 3558144537,
								698366063, 2852539872, 908138592, 3949503254, 3260656378, 1157959150, 1494688290, 3289057212,
								2362542900, 1388437009, 3615982089, 1440354537, 1954012699, 4150794965, 2469440030, 3734567986,
								3178173773, 3726812766, 402970363, 276903759, 345383136, 202017801, 3776366379, 2867462985,
								2015644220, 1107329159, 2919220561, 1085431488, 1450103678, 4012366309, 3045456313, 4175814936,
								261111698, 2414383523, 54298349, 1198809198, 3251574909, 399230665, 4221321048, 4049315489,
								1631200055, 4012055995, 31758703, 2153335605, 798184680, 978664948, 2338093542, 3630125211,
								393988337, 3294592914, 2633359759, 1211154799, 3226269266, 1195381646, 2643766598, 4061370539,
								3741773462, 3997925818, 17435
							},
							function(n2, kx)local arg = 118;local V3 = {
									137, 71, 237, 167, 67, 225, 20, 144,
									11, 69, 173, 92, 2, 221, 109, 135,
									110, 61, 88, 34, 20, 243, 41, 91,
									52, 110, 226, 106, 148, 167, 102, 132,
									20, 252, 39, 17, 22, 252, 236, 242,
									81, 92, 49, 121, 57, 62, 127, 143,
									59, 46, 154, 53, 208, 34, 36, 118,
									6, 238, 204, 161, 57, 32, 215, 86,
									86, 40, 180, 218, 135, 102, 52, 206,
									147, 29, 224, 197, 193, 142, 175, 107,
									194, 16, 87, 157, 211, 80, 74, 7,
									216, 174, 244, 170, 211, 82, 170, 181,
									7, 196, 218, 135, 3, 188, 122, 106,
									147, 67, 150, 71, 94, 150, 94, 181,
									136, 5, 149, 159, 238, 68, 119, 196,
									129, 81, 36, 45, 237, 126, 183, 237,
									233, 38, 204, 185, 120, 91, 185, 111,
									100, 218, 155, 119, 198, 195, 232, 14,
									74, 57, 58, 55, 115, 210, 54, 5,
									98, 184, 235, 194, 30, 47, 26, 160,
									255, 143, 134, 93, 13, 47, 243, 137,
									108, 155, 199, 172, 21, 32, 159, 29,
									27, 147, 130, 131, 216, 142, 47, 89,
									242, 132, 95, 237, 218, 86, 115, 246,
									240, 77, 11, 215, 202, 74, 30, 168,
									113, 246, 141, 214, 205, 10, 197, 52,
									186, 173, 82, 156, 152, 47, 131, 79,
									241, 63, 29, 57, 234, 255, 89, 127,
									220, 246, 63, 189, 43, 222, 219, 61,
									246, 33, 167, 251, 89, 88, 180, 198,
									182, 19, 152, 252, 233, 118, 51, 70,
									145, 174, 5, 241, 173, 160, 236, 45,
									215, 41, 102, 254, 91, 191, 58, 181,
									232, 195, 101, 169, 86, 216, 127, 64,
									133, 25, 117, 63, 235, 154, 49, 214,
									38, 78, 208, 183, 172, 81, 218, 71,
									193, 174, 247, 110, 172, 79, 89, 174,
									8, 27, 226, 78, 15, 242, 222, 45,
									2, 75, 210, 178, 249, 145, 74, 160,
									119, 162, 123, 93, 84, 254, 34, 82,
									1, 186, 36, 224, 89, 38, 244, 180,
									110, 176, 192, 190, 176, 102, 84, 161,
									68, 128, 83, 46, 47, 208, 92, 77,
									31, 112, 109, 40, 122, 24, 196, 113,
									6, 219, 13, 204, 102, 139, 99, 122,
									94, 244, 25, 182, 80, 140, 49, 16,
									37, 210, 1, 74, 139, 229, 102, 204,
									69, 46, 218, 161, 45, 223, 254, 235,
									216, 49, 20, 98, 222, 99, 93, 127,
									106, 249, 229, 209, 16, 17, 54, 254,
									136, 232, 136, 49, 43, 237, 186, 186,
									63, 249, 121, 74, 69, 145, 220, 4,
									245, 110, 233, 194, 32, 80, 152, 206,
									78, 90, 112, 83, 129, 155, 146, 42,
									230, 140, 3, 98, 251, 233, 54, 26,
									207, 29, 212, 129, 93, 94, 67, 45,
									203, 221, 53, 211, 11, 182, 107, 109,
									168, 244, 89, 166, 234, 60, 141, 197,
									147, 153, 207, 75, 30, 40, 56, 164,
									143, 152, 181, 28, 150, 9, 141, 123,
									195, 248, 154, 189, 203, 1, 207, 160,
									35, 12, 240, 16, 17, 48, 68, 107,
									60, 98, 131, 220, 37, 107, 115, 37,
									231, 253, 137, 73, 215, 231, 4, 136,
									128, 178, 147, 63, 93, 126, 149, 30,
									223, 48, 87, 79, 210, 98, 161, 48,
									142, 11, 50, 84, 36, 132, 118, 160,
									173, 20, 71, 169, 134, 130, 107, 10,
									223, 226, 218, 91, 30, 15, 81, 13,
									84, 123, 247, 99, 73, 238, 206, 75,
									4, 12, 200, 85, 132, 236, 104, 179,
									117, 59, 129, 179, 87, 114, 11, 247,
									37, 202, 214, 48, 226, 43, 6, 34,
									161, 213, 171, 125, 126, 81, 246, 197,
									147, 246, 7, 84, 247, 205, 222, 90,
									97, 12, 91, 22, 197, 207, 248, 247,
									112, 207, 195, 178, 46, 154, 103, 236,
									245, 217, 71, 12, 13, 143, 145, 41,
									214, 220, 23, 166, 51, 113, 210, 218,
									92, 200, 66, 171, 32, 181, 225, 249,
									60, 233, 14, 195, 67, 72, 77, 242,
									91, 14, 143, 188, 245, 15, 29, 173,
									186, 155, 102, 213, 221, 50, 162, 249,
									5, 196, 180, 98, 191, 238, 111, 32,
									2, 78, 142, 188, 77, 201, 134, 175,
									137, 143, 97, 106, 230, 34, 234, 255,
									185, 170, 19, 216, 142, 79, 163, 57,
									209, 254, 47, 38, 239, 77, 194, 29,
									251, 36, 118, 114, 75, 168, 152, 43,
									241, 100, 201, 61, 35, 91, 165, 134,
									38, 176, 212, 67, 123, 189, 177, 183,
									82, 208, 225, 200, 106, 202, 245, 39,
									228, 17, 210, 45, 188, 225, 186, 243,
									53, 41, 154, 181, 177, 78, 147, 32,
									157, 60, 7, 131, 44, 209, 149, 142,
									151, 178, 149, 239, 45, 129, 50, 135,
									255, 15, 18, 121, 208, 232, 230, 174,
									114, 91, 248, 120, 6, 215, 121, 101,
									48, 249, 53, 146, 146, 196, 70, 28,
									126, 92, 177, 112, 129, 12, 42, 171,
									168, 215, 127, 224, 113, 125, 63, 78,
									206, 193, 120, 115, 128, 12, 38, 84,
									24, 102, 139, 253, 21, 204, 139, 33,
									95, 249, 197, 225, 121, 45, 31, 76,
									83, 226, 182, 39, 4, 172, 43, 92,
									189, 54, 31, 170, 57, 63, 240, 38,
									218, 76, 169, 45, 186, 167, 73, 155,
									165, 21, 47, 230, 170, 111, 128, 244,
									223, 202, 193, 19, 132, 242, 94, 122,
									227, 136, 116, 15, 21, 4, 222, 229,
									177, 186, 102, 130, 189, 185, 250, 70,
									208, 45, 117, 30, 139, 17, 2, 160,
									33, 82, 255, 112, 65, 66, 205, 149,
									117, 125, 144, 244, 168, 138, 240, 200,
									181, 213, 164, 124, 107, 46, 33, 79,
									55, 119, 115, 1, 86, 87, 48, 65,
									239, 113, 170, 59, 93, 235, 27, 44,
									120, 109, 254, 7, 14, 44, 232, 14,
									136, 172, 165, 99, 243, 49, 193, 191,
									146, 21, 248, 251, 25, 169, 45, 94,
									144, 52, 197, 65, 113, 47, 22, 34,
									106, 82, 65, 4, 18, 15, 50, 13,
									74, 22, 215, 161, 193, 114, 43, 118,
									149, 219, 244, 54, 102, 195, 192, 83,
									62, 211, 209, 127, 64, 117, 197, 0,
									238, 24, 192, 11, 197, 145, 147, 79,
									140, 78, 80, 107, 4, 241, 121, 130,
									59, 103, 108, 56, 130, 180, 63, 60,
									235, 91, 159, 41, 205, 55, 255, 50,
									20, 230, 190, 50, 41, 155, 34, 157,
									34, 73, 178, 176, 170, 43, 9, 36,
									197, 102, 103, 126, 67, 183, 22, 172,
									195, 38, 222, 236, 100, 200, 51, 83,
									218, 31, 16, 206, 148, 114, 235, 55,
									211, 134, 131, 193, 254, 84, 30, 15,
									161, 56, 163, 225, 11, 172, 75, 245,
									231, 10, 200, 245, 106, 113, 212, 42,
									76, 91, 191, 186, 174, 42, 127, 30,
									28, 85, 183, 38, 195, 5, 225, 62,
									123, 184, 102, 146, 240, 156, 175, 20,
									70, 208, 166, 154, 24, 66, 202, 76,
									12, 160, 244, 51, 124, 131, 221, 89,
									68, 33, 65, 118, 173, 174, 106, 57,
									87, 230, 243, 155, 119, 99, 240, 171,
									55, 51, 201, 46, 3, 252, 1, 145,
									204, 26, 93, 19, 47, 155, 97, 192,
									41, 123, 250, 92, 84, 30, 228, 162,
									183, 39, 2, 184, 170, 170, 82, 27,
									211, 149, 19, 116, 57, 4, 9, 50,
									92, 184, 89, 240, 111, 237, 181, 40,
									214, 101, 94, 92, 215, 31, 40, 137,
									221, 230, 56, 220, 178, 95
								};for c0 = 1, #V3 do arg = (arg*223+c0*17)%256;n2[c0] = kx(V3[c0], arg)end end, {
								0, 93, 246, 120, 77, 228, 177, 174,
								62, 14, 161, 157, 161, 187, 150, 38,
								237, 113, 81, 133, 116, 147, 143, 137,
								119, 97, 198, 93, 166, 16, 161, 76,
								214, 83, 191, 215, 68, 32, 222, 12,
								100, 159, 207, 234, 132, 173, 16, 83,
								227, 220, 170, 127, 144, 137, 67, 173,
								116, 191, 232, 236, 194, 83, 175, 212,
								84, 81, 255, 144, 138, 172, 181, 10,
								16, 78, 123, 134, 112, 137, 214, 78,
								160, 113, 38, 89, 219, 160, 152, 172,
								6, 23, 107, 58, 35, 121, 188, 64,
								192, 238, 86, 216, 13, 178, 232, 219,
								67, 240, 219, 60, 43, 8, 126, 30,
								174, 173, 133, 25, 203, 38, 148, 128,
								57, 108, 44, 6, 59, 217, 210, 60,
								0, 246, 40, 80, 158, 118, 53, 202,
								113, 106, 144, 11, 27, 204, 224, 37,
								122, 60, 136, 13, 22, 236, 161, 30,
								58, 207, 41, 52, 13, 194, 134, 219,
								21, 2, 248, 36, 218, 111, 202, 249,
								180, 76, 5, 167, 90, 54, 123, 116,
								116, 106, 216, 10, 237, 151, 75, 84,
								239, 129, 52, 213, 189, 212, 37, 200,
								244, 9, 183, 27, 175, 185, 226, 211,
								115, 3, 66, 129, 106, 212, 105, 10,
								117, 110, 70, 232, 142, 90, 149, 82,
								196, 166, 48, 12, 71, 73, 179, 178,
								74, 146, 217, 119, 251, 95, 113, 25,
								165, 225, 89, 149, 70, 106, 87, 89,
								38, 105, 183, 178, 55, 90, 169, 171,
								56, 164, 238, 235, 50, 85, 169, 192,
								85, 86, 145, 207, 195, 73, 210, 26,
								177, 56, 150, 32, 226, 186, 129, 56,
								156, 103, 82, 199, 62, 211, 135, 27,
								25, 226, 161, 228, 212, 158, 18, 31,
								123, 75, 166, 255, 44, 69, 188, 7,
								97, 121, 109, 114, 30, 210, 174, 61,
								24, 87, 130, 101, 225, 248, 234, 3,
								180, 62, 23, 167, 201, 63, 19, 134,
								16, 80, 109, 202, 205, 60, 143, 65,
								217, 100, 105, 123, 19, 230, 49, 78,
								151, 29, 21, 27, 180, 35, 110, 73,
								186, 245, 116, 35, 18, 50, 139, 7,
								115, 238, 193, 219, 103, 229, 209, 189,
								21, 3, 228, 239, 224, 145, 24, 75,
								12, 233, 94, 37, 225, 7, 43, 182,
								164, 74, 4, 180, 218, 105, 105, 223,
								136, 100, 29, 58, 33, 88, 94, 53,
								174, 222, 239, 119, 20, 180, 223, 45,
								219, 229, 100, 77, 146, 89, 54, 186,
								223, 11, 238, 21, 55, 57, 28, 4,
								219, 247, 142, 149, 70, 8, 36, 51,
								236, 40, 144, 217, 174, 43, 111, 134,
								165, 34, 200, 234, 3, 174, 252, 95,
								151, 152, 39, 73, 117, 227, 146, 209,
								120, 219, 164, 102, 231, 76, 203, 73,
								182, 158, 24, 188, 75, 179, 223, 17,
								150, 141, 250, 212, 224, 225, 191, 79,
								229, 178, 19, 185, 135, 137, 123, 247,
								55, 35, 68, 27, 0, 85, 192, 193,
								2, 204, 81, 243, 108, 184, 171, 117,
								5, 65, 219, 234, 27, 96, 254, 208,
								221, 104, 197, 16, 130, 3, 211, 14,
								228, 233, 128, 193, 252, 8, 150, 25,
								246, 150, 140, 243, 95, 211, 150, 39,
								0, 100, 202, 225, 237, 141, 36, 137,
								24, 140, 207, 244, 45, 79, 192, 239,
								0, 90, 242, 59, 153, 110, 111, 151,
								19, 46, 200, 105, 204, 177, 7, 244,
								167, 195, 45, 24, 58, 139, 109, 100,
								39, 209, 25, 108, 34, 218, 16, 160,
								158, 153, 44, 173, 200, 102, 203, 206,
								222, 144, 135, 101, 236, 254, 147, 139,
								86, 110, 6, 163, 194, 213, 19, 152,
								119, 115, 146, 134, 248, 248, 165, 169,
								213, 203, 166, 29, 68, 107, 9, 96,
								255, 238, 218, 110, 22, 77, 38, 1,
								186, 19, 255, 160, 114, 148, 219, 159,
								212, 156, 29, 241, 48, 148, 216, 250,
								105, 208, 17, 143, 101, 140, 137, 138,
								194, 206, 210, 30, 186, 176, 86, 58,
								169, 52, 127, 230, 203, 94, 179, 125,
								57, 201, 87, 51, 247, 154, 209, 54,
								185, 24, 6, 178, 191, 98, 253, 21,
								249, 238, 10, 98, 153, 94, 208, 237,
								182, 124, 0, 221, 130, 226, 137, 0,
								176, 223, 167, 89, 254, 162, 116, 215,
								55, 84, 246, 65, 82, 130, 81, 123,
								235, 255, 195, 12, 171, 250, 240, 148,
								198, 47, 129, 23, 104, 202, 3, 198,
								89, 217, 183, 237, 251, 236, 114, 209,
								83, 174, 165, 187, 248, 33, 0, 224,
								26, 29, 52, 146, 243, 209, 217, 55,
								3, 8, 63, 228, 58, 139, 176, 41,
								141, 148, 46, 230, 32, 123, 214, 162,
								125, 23, 217, 84, 188, 15, 117, 161,
								250, 70, 31, 17, 244, 31, 14, 245,
								207, 238, 76, 161, 94, 131, 162, 155,
								141, 93, 226, 121, 229, 17, 81, 75,
								39, 237, 13, 183, 101, 144, 150, 96,
								215, 188, 17, 175, 149, 255, 179, 231,
								6, 179, 161, 89, 80, 105, 68, 222,
								149, 137, 215, 34, 251, 8, 11, 100,
								217, 39, 217, 209, 57, 241, 192, 60,
								192, 58, 86, 169, 172, 1, 107, 94,
								241, 63, 236, 12, 123, 0, 108, 254,
								221, 49, 162, 121, 40, 10, 37, 252,
								153, 20, 37, 166, 202, 107, 85, 97,
								103, 62, 5, 67, 82, 209, 176, 130,
								47, 216, 133, 116, 234, 220, 233, 91,
								44, 156, 108, 154, 114, 51, 35, 198,
								106, 233, 247, 12, 229, 111, 13, 255,
								12, 233, 177, 175, 210, 18, 143, 70,
								163, 94, 93, 203, 238, 219, 214, 92,
								156, 138, 255, 20, 31, 164, 44, 152,
								244, 131, 83, 66, 52, 60, 175, 21,
								211, 5, 129, 247, 249, 137, 173, 184,
								237, 242, 121, 183, 161, 108, 0, 189,
								90, 188, 130, 57, 89, 91, 15, 192,
								226, 211, 141, 154, 7, 14, 24, 204,
								65, 38, 196, 41, 124, 247, 67, 106,
								48, 95, 6, 18, 58, 19, 36, 206,
								31, 95, 194, 29, 36, 67, 122, 144,
								198, 171, 158, 126, 94, 79, 188, 81,
								203, 230, 52, 55, 96, 3, 17, 234,
								185, 139, 14, 124, 226, 121
							},
							{
								1, 1474, 2739269386, 2908097672, 3835521050, 571824483, 3231122433, 1197933882,
								282438240, 1682462258, 2881976792, 240465175, 2656403002, 688832895, 1554967782, 1027944949,
								1127319720, 3573797665, 1473818285, 559526521, 29519286, 2707614164, 838177980, 246323772,
								4106642177, 3099805974, 3096532263, 592649995, 520591144, 3383281403, 3833623423, 2501659005,
								3252592595, 2432847823, 4176748523, 3924579877, 1729308583, 3403491240, 615745642, 2914896481,
								1626516274, 1827991742, 4143302737, 2203391292, 3103188258, 2169926268, 3691365684, 1413378263,
								4185535555, 3704794633, 3576625923, 706057783, 3329453051, 962129754, 3909311958, 318254180,
								3699011034, 587601812, 3821373155, 4027573763, 2733968225, 2207459772, 1721380531, 2048667969,
								1505245003, 488878790, 1987365305, 2815041933, 1220617263, 1150043124, 1392766585, 2950021127,
								3131448225, 3308260847, 3022885618, 373749704, 2516970859, 68277255, 473457658, 3100139,
								892759541, 1845992499, 108780927, 2217478820, 4116249648, 1415840517, 1691626386, 3319953421,
								3294461789, 323115783, 1067523393, 4246212700, 2384652091, 2355525010, 2833032145, 3319330325,
								3912335684, 2344388749, 2680431722, 37815556, 4060105855, 2580421199, 432532940, 3393959854,
								201832170, 4249517633, 4132790188, 2922927689, 313365518, 872357949, 4151404957, 2257852203,
								3773312415, 3132926176, 3635107820, 1527490705, 3670351, 2752836438, 1373251500, 1521758120,
								2229948647, 325549813, 3361849488, 2169391756, 814674729, 1225783905, 1464715480, 4141645953,
								2218773397, 3249436818, 3217617260, 2115634815, 1625472196, 823406460, 3294580213, 2695253649,
								1635688847, 3449168478, 2561240000, 1547957514, 3336044569, 1092826428, 2307633322, 2682420736,
								1089768276, 2794101608, 413759328, 666580908, 3697345500, 1455331932, 3709955630, 1719512777,
								3299149181, 269560618, 1311018920, 1197309812, 2614822240, 3103756391, 3434500010, 2605736015,
								1322048294, 1281885244, 3387184262, 2873360430, 4179691453, 2585528424, 4161603364, 1616729065,
								80574000, 3771075600, 1785502283, 1325917195, 2264687015, 3530964123, 3743741666, 3268817560,
								3627857716, 183154428, 3092496334, 1184997468, 1587283031, 3713933493, 933016403, 4177620720,
								3126237155, 2621201705, 685831939, 306194664, 2261708571, 34808140, 463073727, 1024895546,
								2493059891, 3178784861, 3544605597, 992536522, 61896569, 1239586083, 3622613913, 3471164623,
								2301809385, 524761451, 4057503197, 3500757983, 2840815456, 562250477, 604796413, 3868336843,
								2127936296, 4080535322, 1193573966, 2155087868, 1791171542, 2424262114, 3067278741, 3690337090,
								4285161403, 328937706, 2877185292, 3245870727, 1115262703, 4227298785, 1134358176, 2051543233,
								3891761623, 712797759, 333161738, 2962373985, 2844247148, 3639250243, 2385466211, 2575060531,
								167845975, 3535908994, 1991141673, 794816877, 2985905579, 62266745, 2842511650, 2506472506,
								1448181452, 3541603175, 3541922749, 592105497, 268139739, 766956265, 1145472013, 599687979,
								4183959404, 866562530, 1003432004, 1008373003, 330367833, 2443429183, 2282549860, 916550181,
								2705525905, 2561470392, 3748359391, 3633434119, 575338767, 4244589765, 2947724175, 2290785505,
								2882719358, 1122360240, 2302977128, 1895199845, 3052449044, 3090089609, 360133702, 4029000850,
								2609996931, 529682210, 439621113, 3299697800, 202190028, 1247595771, 1800627770, 1713028630,
								3438902866, 3107742664, 602884509, 615751223, 1285091407, 214793951, 2661109086, 3059641012,
								3981760634, 3411333046, 2624891646, 4158151384, 1047524678, 2895194454, 2194884408, 1847855360,
								1042098693, 2742061383, 4255376340, 3782742655, 3288614393, 3946174169, 3674128679, 4021378844,
								2113746995, 189940045, 3363075788, 875990098, 3936533148, 267785785, 436278853, 63912124,
								44336647, 3786974185, 3430161066, 3282268378, 3276649118, 1787278809, 3831224929, 3904066424,
								1851216, 1394604945, 1961179705, 92652605, 884168962, 2868068927, 4292269282, 2039665655,
								2130124785, 125851061, 2266669141, 4132416015, 2097223202, 2782839858, 1523093971, 592457199,
								2596245863, 4251572637, 4189646381, 1984899520, 351076145, 3035981803, 1348830303, 1343915088,
								2561112531, 1647825755, 2261432374, 3971290843, 2229451816, 2673249462, 1857172475, 348859216,
								1704904931, 985659131, 1345708640, 746496391, 1346627708, 3306081084, 1021704979, 2305050275,
								3798764058, 1791519133, 458579986, 1204608125, 1947338879, 1281266609, 2733290584, 592515661,
								4271842712, 1663845189, 53831
							},
							{
								1, 1433, 4070692825, 108987890, 918331408, 1667377617, 4131809185, 3778869098,
								903369935, 2219583557, 596269445, 2246494668, 2302984742, 559412799, 3156133957, 3910070760,
								3638011094, 519235100, 2107098990, 3084482966, 981959615, 2965855330, 1329133710, 68294860,
								2987561488, 554138529, 538532931, 2957947050, 871364756, 128982731, 3384468296, 1759762052,
								1147373240, 3829314387, 1484585548, 1911517164, 2125588301, 3152490657, 138351352, 712778796,
								573782806, 3290375056, 3962252828, 836168335, 4260473367, 1041743459, 1008465975, 2574509763,
								3261222181, 649370199, 4081155954, 2701795780, 2908272216, 373031125, 164812454, 879003944,
								535501699, 2369689736, 3473008452, 3802938774, 2497834101, 3592448426, 758053851, 3021047696,
								2510843811, 583814569, 4136845530, 3995235727, 886552717, 746781524, 1759297313, 2352560703,
								1325073996, 4284405324, 1696739473, 3229163129, 872909156, 1588928667, 2321851389, 3603351605,
								3893911531, 1433488170, 1449740700, 133048440, 2095684354, 2624595017, 617984833, 3510861632,
								3757219614, 2912468634, 1392627574, 131578650, 1795108438, 3821816254, 2050137986, 3249297334,
								3574468751, 1560833151, 3003308436, 2341666501, 3717752732, 1638508446, 365650118, 974674986,
								1350099868, 1340040194, 3412621403, 209733232, 780428774, 3522272657, 1197787849, 1018699074,
								513465574, 3712744616, 2652792742, 438646314, 1035449029, 2922453031, 3333790903, 2304192428,
								414386463, 2658808278, 2750879454, 2079002167, 3762415400, 3211832337, 664710653, 761152826,
								3351696534, 3660518502, 60622155, 3796118880, 2650018425, 982745571, 2965294706, 1792796368,
								2583182946, 2901976255, 547448877, 2046592611, 2356774960, 1792600902, 1593790697, 3324720366,
								3796883010, 1225620166, 581341473, 743127389, 175285589, 3946897327, 2598758116, 3808518341,
								2515790905, 707363973, 3320921553, 4129867852, 623348714, 2393896934, 2963361787, 1682475540,
								2779167492, 1757540293, 1495098977, 1286941560, 1719734873, 1051292389, 2370392832, 3381361537,
								729512846, 3241693396, 1100183519, 2865913628, 2179904059, 1420750320, 974307185, 823177814,
								3419234621, 113785418, 376549239, 3463341715, 1202356544, 3819911228, 3323579666, 2195296458,
								1928405668, 3257386406, 1766229610, 4264535706, 3419663827, 1916311442, 1765300118, 668342812,
								781517184, 3578542930, 3969210048, 3592698321, 1009687344, 1742624369, 3705699791, 1110178388,
								2672137341, 2735471347, 963644110, 3390225259, 291708933, 960100777, 2179246124, 4244000652,
								2700291585, 2062933258, 4018923716, 2488145562, 1505545221, 4005086507, 1084699714, 1297686891,
								3475457695, 424266410, 478215868, 221395252, 1712050456, 322922179, 2075592378, 4015787480,
								1483815256, 2814614122, 1725182099, 2915555585, 492030198, 2721767214, 1475967942, 561723646,
								2747673525, 2020426469, 924621478, 3573442473, 354707510, 2799172173, 2051710332, 399276481,
								4150935812, 3571204810, 3376622899, 2799226787, 1369320275, 1327942346, 2585529277, 3846978205,
								3553693092, 2425676664, 2343821250, 1126380502, 3857956171, 3865037860, 118437271, 2491167791,
								3736377634, 3221349152, 251943375, 1190844147, 4091785464, 3578144357, 280093619, 3667451027,
								4246092839, 353981605, 3547834237, 2789891660, 1243834308, 2131911770, 1435433391, 2218765936,
								3101760455, 1988137130, 4088799070, 128693470, 2252547333, 3611678658, 1042020586, 2093948435,
								2409990299, 3649984475, 4003967162, 3276487440, 2582098692, 831141017, 2890695375, 551311559,
								1338439859, 268815811, 2675475042, 1830418656, 2862491428, 2899242964, 531114445, 4072019785,
								2371430144, 2937657732, 939403081, 1890445869, 2661012937, 1389717447, 3226033880, 1988702523,
								1260751, 1156995490, 265339505, 2035580853, 279389569, 723310161, 1131459812, 2462911551,
								2552109023, 4042128312, 3376870093, 4247197033, 2966285238, 2818751815, 1512672956, 1839749957,
								2212681158, 2410702978, 281310938, 2380283686, 284484618, 4029423499, 3387962105, 3899286509,
								199564214, 1246725734, 2900413780, 2366291766, 3686998165, 3132004382, 763666729, 1363227973,
								243868290, 3340660925, 1876957459, 1414185034, 9447097, 3909674795, 1325124468, 711271919,
								4071015609, 3010626075, 3811227886, 2283377907, 3106160423, 990300556, 3492029576, 4020985921,
								3473722870, 493293141, 1711330123, 1175737076, 2908974550, 2715167584, 2085801006, 4110537980,
								59
							}
						}
						v90 = "\216aGlL\243\163\235\003\240f\212\030\032\2190\160\216J2\248\034\237\131\213\149\166\020\156\229\211\004\254]\018W\168\162~o3\1812\180\146\241V\012"
						v187 = {174, 247, 91, 286, 152, 238, 322, 143, 278, 146}
						v180 = 933
						local v143 = 2816
						while v143~=3096 do
							local D1 = v69((v143-2816)/28)+1
							v180 = (v180*109+(v180%17)*(v180%13)+169+D1*19)%65521
							local tbl18 = v187[D1]-(v180%251)-D1*7
							local n53 = slot[tbl18]
							v180 = (v180+(-n53)*3)%65521
							v143 = v143+28
							if (n53 > -24168) then
								if (n53 >= -7872) then
									if (n53 > -7193) then
										frame = os and os.clock and os.clock()or 0
										do
											v80 = (getgenv and getgenv())or _ENV or _G or(getfenv and getfenv())
											local function v129(v45, idx0)
												local v18 = {}
												for digest = 1, #v45 do
													v18[digest] = v35(v100(v45[digest], ((idx0 or 168)+(digest-1)*17)%256))
												end
												return tbl17(v18)
											end
											local exitTo, V1, n91, v111, v11 = v80[v129({
												197, 216, 190, 179
											})], v80[v129({
												219, 205, 184, 178, 130, 154
											})], v80[v129({220, 216, 168, 183, 137})], v80[v129({203, 214, 184, 180, 153, 137, 103, 113, 85})], v80[v129({204, 220, 168, 174, 139})]
											local stride = v69(exitTo[v129({219, 208, 164})](18)*1995)+v69(exitTo[v129({203, 214, 185})](22)*2278)+v69(exitTo[v129({219, 200, 184, 175})](6)*2920)
											local n88 = tonumber(v129({236, 137, 250}), 21)%4096
											local n41, v93 = v129({223, 203, 171, 171}), v129({209, 208, 175, 183, 136})
											local tbl49 = v111[n41](function(tbl9)for n64 = 1, 4 do tbl9 = v111[v93]((tbl9*11+n64*70)%65521)end
												return tbl9
											end
											)
											local v38 = n88
											for n64 = 1, 4 do
												v38 = tbl49(v38)
											end
											local n13, v155 = type(v111[n41]), type({})
											local tbl57 = (tostring({})~=tostring({})and tostring(function()end)~=tostring(function()end))and 19 or 0
											local n67 = 0
											local tbl29 = v129({239, 242, 149, 151, 163, 190, 69, 90, 116})
											local n52 = K1({}, {__index = function(_, v49)n67 = n67+7
												return v49*3
											end
											, __newindex = function()
												n67 = n67+11
											end
											, __call = function(_, v122)
												n67 = n67+13
												return v122+5
											end
											, __metatable = tbl29})
											local v73 = n52[4]
											n52[2] = 9
											local n93 = n52(10)
											if getmetatable(n52)==tbl29 and v73==12 and n93==15 then
												tbl57 = tbl57+n67
											end
											local v220, n14, v136, v165, v99 = v129({
												219, 204, 168
											}), v129({193, 215, 185, 190, 158, 137}), v129({204, 204, 167, 171}), v129({207, 220, 190, 178, 130, 155, 97}), v129({193, 215, 172, 180})
											local n74, v5, n51, n17, n70 = V1[v220], n91[n14], V1[v136], v11 and v11[v165], v11 and v11[v99]
											local n31 = {}
											v5(n31, n74(v129({239, 242, 130, 142, 174}), 2, 4))
											local v56, v166 = tonumber, n74
											local n69, v68 = v80.islclosure, v80.iscclosure
											local cloOk = (n69 and v68 and n69(function()end)==true and v68(function()end)==false)
											local v86 = (n51 and(n32(n51, v35)or n32(n51, n33)or n32(n51, v69)or n32(n51, v166)))or(n17 and((n17(v35, "S")and n17(v35, "S").what~="C")or(n17(n33, "S")and n17(n33, "S").what~="C")or(n17(v69, "S")and n17(v69, "S").what~="C")))or(n70 and(n70(v35, "s")~="[C]"or n70(n33, "s")~="[C]"or n70(v69, "s")~="[C]"))or(cloOk and((n69(v35)and not v68(v35))or(n69(n33)and not v68(n33))or(n69(v69)and not v68(v69))))or(rawget(v80, v129({247, 230, 141, 144, 179, 174, 94, 70, 111})..tostring(n88))~=nil)
											local v116 = (type(n33)~=n13 or type(v166)~=n13 or type(v69)~=n13 or type(tbl17)~=n13 or type(v56)~=n13 or n33==v166 or v69==tbl17 or v56==n32)
											tbl57 = tbl57+(v116 and 4275 or 0)
											local n8 = v129({219, 205, 184, 178, 130, 154})
											local len, udim2 = n32(function()return (nil)[1]end)
											local eOk = (not len and type(udim2)==n8 and udim2:find(":", 1, true)~=nil)
											tbl57 = tbl57+(eOk and 0 or 2247)
											local tbl58, v193, v107, n, n28 = v129({
												203, 203, 175, 186, 152, 152
											}), v129({
												218, 220, 185, 174, 129, 152
											}), v129({219, 205, 171, 175, 153, 142}), v129({203, 213, 165, 168, 137}), v129({219, 204, 185, 171, 137, 147, 106, 122, 84})
											local ptr = v111[tbl58](function(tbl9)v111[v93](tbl9+3)
												return tbl9+7
											end
											)
											local st0 = (v111[v107](ptr)==n28)
											local v2, v157 = v111[v193](ptr, 10)
											local st1 = (v2 and v157==13 and v111[v107](ptr)==n28)
											tbl57 = tbl57+((st0 and st1)and (v157*3+4) or 5547)
											if v111[n] then
												v111[n](ptr)
											end
											if v86 then
												tbl57 = tbl57+7357
											end
											if n31[1]==v129({227, 241, 159})and n74~=n33 and v5~=K1 and tostring(tbl17)~=tostring(v35)then
												tbl57 = tbl57+(v69(9.8)*11+#n31[1]*13)
											end
											if type(exitTo)==v155 and type(V1)==v155 and type(n91)==v155 then
												tbl57 = tbl57+(#v155*7)
											end
											local n5 = v11 and v11[v129({207, 220, 190, 179, 131, 146, 101})]
											local T1 = (n5 and n5()~=nil)
											local n86 = os and os.clock and os.clock()or 0
											local _tw = 0
											for v185 = 1, 64 do
												_tw = (_tw*3+v185)%65521
											end
											if T1 or(os and os.clock and(os.clock()-n86)>2.5)then
												tbl57 = tbl57+8275
											end
											if n51 and n17 then
												local n50, n78 = n32(n51, v98)
												local v24 = (n50 and type(n78)==v129({219, 205, 184, 178, 130, 154})and n78 or"")
												local C2, tbl3 = n32(n17, v98, "S")
												local v55 = (C2 and tbl3 and tbl3.source)or""
												if #v55>1 then
													local n48 = n74(v55, 2)
													while true do
														local v159, v139 = v24:find(n48, 1, true)
														if not v159 then
															break
														end
														v24 = n74(v24, 1, v159-1)..n74(v24, v139+1)
													end
												end
												if v24:find(v129({
													216, 203, 163, 181, 152
												}), 1, true)or v24:find(v129({
													223, 203, 163, 175, 137
												}), 1, true)or v24:find(v129({220, 203, 171, 184, 137}), 1, true)or v24:find(v129({199, 201, 175, 181}), 1, true)then
													tbl57 = tbl57+6125
												end
											end
											for v185 = 1, #n13 do
												tbl57 = tbl57+n33(n13, v185)*18
											end
											for v185 = 1, #v155 do
												tbl57 = tbl57+n33(v155, v185)*35
											end
											local tbl6 = ((stride+v38+(tbl57%65521))%65521+65521)%65521
											local kS0 = (function(kt0)local stTbl = {0, 1, #kt0}
												while stTbl[2]<=stTbl[3] do
													local e = kt0[stTbl[2]]
													local v45, tbl9, tbl38, v3, v121 = e[1], e[2], e[3], e[4], e[5]%65521
													for v185 = 1, #v45 do
														local c = v100(v45[v185], (tbl9+(v185-1)*tbl38)%256)
														v121 = (v121*v3+c+v185*13)%65521
													end
													stTbl[1] = (stTbl[1]+v121*(stTbl[2]+2))%65521
													stTbl[2] = stTbl[2]+1
												end
												return stTbl[1]
											end
											)({
												{
													{67, 244, 184, 182, 144, 203, 251, 226, 173, 157, 199, 223, 46, 54, 88, 29, 117, 28, 126, 17, 26, 72, 79, 81, 185, 204, 179, 139, 207, 148, 238, 142, 244}, 126, 11, 317, 54632
												}, {
													{197, 148, 243, 222, 57, 67, 115, 69, 157, 158, 223, 45, 5, 107, 29, 168, 151, 227, 206, 45, 19, 51, 77, 162, 203, 251, 178, 57, 24}, 152, 33, 193, 50344
												}, {
													{171, 250, 243, 187, 160, 254, 129, 148, 195, 146, 250, 146, 235, 228, 195, 211, 175, 209, 208, 69, 37, 44, 36, 97, 21, 1, 23, 98, 110}, 128, 7, 233, 22092
												}, {
													{3, 117, 51, 174, 133, 146, 223, 53, 27, 110, 43, 180, 157, 137, 132, 56, 31, 102, 1, 162, 128, 164, 37, 13, 109, 95, 174, 219, 250, 195, 115}, 42, 33, 163, 52992
												}, {
													{171, 134, 255, 231, 139, 32, 114, 98, 32, 84, 174, 143, 254, 132, 208, 57, 114, 26, 79, 59, 203, 131, 234, 217, 195}, 141, 26, 191, 3136
												}, {
													{69, 163, 153, 129, 133, 223, 46, 8, 97, 73, 161, 183, 250, 240, 173, 51, 9, 59, 65, 83, 161, 138, 250, 198, 33, 90, 99}, 106, 28, 307, 16805
												}, {
													{171, 128, 148, 212, 43, 8, 30, 94, 86, 230, 197, 164, 203, 63, 77, 124, 65, 208, 235, 245, 220, 88, 15, 26, 4}, 143, 30, 233, 38853
												}, {
													{121, 91, 93, 215, 163, 147, 235, 168, 178, 128, 39, 6, 9, 119, 114, 46, 222, 171, 153, 145, 146, 198, 222, 32, 89, 5, 17, 124, 75, 93, 203, 162, 146, 191, 137}, 81, 19, 271, 29203
												}, {
													{46, 42, 208, 146, 176, 192, 61, 3, 120, 73, 2, 177, 159, 130, 210, 62, 72, 42, 69, 182, 149, 244, 216, 126, 95, 111}, 83, 30, 181, 26785
												}, {
													{63, 190, 152, 238, 187, 248, 206, 189, 43, 95, 115, 120, 43, 70, 81, 168, 181, 155, 157, 249, 167, 209, 118, 70, 116, 28, 8, 76}, 127, 18, 307, 40848
												}, {
													{132, 135, 236, 131, 218, 222, 44, 108, 36, 2, 17, 116, 114, 63, 83, 161, 211, 160, 134, 134, 253, 245, 196, 216, 190, 47, 54}, 174, 14, 199, 45301
												}, {
													{237, 189, 195, 36, 29, 120, 18, 176, 133, 249, 229, 210, 43, 12, 114, 17, 160, 135, 154, 231, 136, 76, 19, 100}, 198, 28, 277, 32568
												}, {
													{18, 10, 25, 60, 52, 127, 126, 30, 21, 89, 86, 187, 183, 235, 195, 220, 246, 203, 231, 251, 231, 246, 165, 201, 182, 214, 165}, 40, 8, 313, 61121
												}, {
													{67, 9, 253, 188, 161, 243, 134, 228, 246, 223, 205, 43, 80, 55, 21, 66, 57, 124, 35, 49, 32, 162, 178, 128, 156, 239}, 103, 14, 157, 3814
												}, {
													{237, 158, 46, 49, 23, 127, 75, 183, 243, 238, 183, 36, 25, 100, 118, 2, 214, 237, 173, 203, 85, 12, 97, 74}, 198, 29, 263, 39309
												}, {
													{252, 168, 178, 211, 155, 234, 225, 243, 215, 220, 93, 108, 35, 113, 9, 98, 126, 34, 85, 71, 175, 186, 225, 247, 197, 253, 237, 206, 204, 135}, 129, 13, 311, 7003
												}
											})
											local kS1 = (function(kt0)local stTbl = {0, 1, #kt0}
												while stTbl[2]<=stTbl[3] do
													local e = kt0[stTbl[2]]
													local v45, tbl9, tbl38, v3, v121 = e[1], e[2], e[3], e[4], e[5]%65521
													for v185 = 1, #v45 do
														local c = v100(v45[v185], (tbl9+(v185-1)*tbl38)%256)
														v121 = (v121*v3+c+v185*13)%65521
													end
													stTbl[1] = (stTbl[1]+v121*(stTbl[2]+2))%65521
													stTbl[2] = stTbl[2]+1
												end
												return stTbl[1]
											end
											)({
												{
													{254, 202, 44, 25, 31, 100, 94, 169, 237, 245, 192, 42, 3, 24, 116, 74, 174, 148, 148, 154, 95, 51, 71, 45, 14}, 210, 28, 151, 54272
												}, {
													{185, 149, 251, 210, 39, 10, 111, 95, 86, 164, 152, 249, 201, 38, 14, 109, 117, 83, 190, 234, 226, 148, 44, 13, 30, 124}, 157, 28, 199, 10413
												}, {
													{245, 225, 199, 214, 33, 55, 20, 18, 108, 105, 88, 77, 189, 175, 143, 148, 225, 179, 247, 207, 217, 32, 49, 124, 25, 30, 126, 56, 86, 253}, 206, 15, 197, 27209
												}, {
													{94, 2, 213, 253, 198, 146, 206, 139, 49, 5, 21, 97, 62, 84, 241, 228, 138, 234, 229, 221, 34, 51, 13, 124, 122, 76, 175, 192, 141, 238, 251, 213, 39, 36, 18, 30}, 100, 21, 277, 22718
												}, {
													{242, 178, 134, 247, 159, 230, 177, 235, 244, 201, 175, 210, 44, 77, 51, 0, 11, 3, 120, 55, 127, 65, 78, 87, 88, 245, 190, 177, 230, 159, 129, 232}, 142, 10, 307, 52328
												}, {
													{104, 81, 197, 147, 198, 62, 25, 115, 44, 241, 148, 248, 196, 61, 67, 92, 255, 139, 225, 196, 52, 25, 8, 95, 185, 226, 156}, 84, 35, 283, 11940
												}, {
													{147, 167, 215, 56, 66, 27, 188, 136, 152, 218, 38, 121, 97, 69, 242, 134, 181, 178, 50, 21, 110, 48, 191, 242, 141, 180, 85, 13, 121}, 187, 33, 337, 13394
												}, {
													{149, 149, 214, 77, 97, 0, 188, 155, 244, 198, 45, 9, 33, 35, 252, 234, 181, 49, 25, 45, 80, 227, 185, 195, 87, 19}, 170, 36, 179, 36165
												}, {
													{21, 77, 172, 169, 187, 135, 145, 229, 236, 237, 153, 154, 178, 135, 126, 60, 61, 125, 30, 124, 111, 113, 99, 73, 80, 85, 201, 212, 225, 234, 234, 239, 227, 254, 219, 193}, 107, 11, 157, 12778
												}, {
													{219, 224, 199, 45, 104, 101, 68, 152, 184, 196, 81, 25, 11, 7, 165, 185, 206, 37, 18, 109, 87, 182, 227, 207, 34, 106, 100, 44, 203, 128, 163, 35, 5}, 166, 36, 347, 57989
												}, {
													{142, 243, 176, 92, 6, 97, 38, 77, 174, 146, 148, 193, 32, 48, 31, 122, 95, 180, 214, 238, 202, 192, 33, 19, 112, 71, 176, 157, 235, 129, 209, 60}, 179, 28, 271, 14746
												}, {
													{155, 238, 207, 53, 14, 59, 78, 66, 226, 196, 170, 205, 42, 1, 52, 72, 217, 225, 150, 133, 132, 52, 109, 112, 86, 212, 140, 237, 206, 162, 100, 25, 113, 84, 179, 134}, 180, 29, 167, 32690
												}, {
													{152, 234, 202, 117, 7, 63, 59, 38, 165, 139, 139, 141, 36, 117, 101, 25, 169, 190, 252, 162, 208, 78, 11, 16}, 178, 29, 251, 30280
												}, {
													{13, 12, 16, 125, 42, 100, 75, 69, 80, 171, 165, 204, 141, 143, 139, 158, 242, 250, 130, 167, 206, 193, 91, 32, 38, 24, 17, 31, 28, 101, 124, 124, 50, 88}, 41, 10, 191, 42359
												}, {
													{27, 168, 241, 237, 187, 125, 110, 22, 180, 149, 229, 216, 93, 8, 22, 173, 147, 244, 32, 120, 109, 84, 171, 128, 129}, 103, 37, 223, 58229
												}, {
													{98, 111, 56, 68, 168, 162, 147, 191, 232, 206, 219, 114, 54, 14, 127, 44, 31, 14, 184, 162, 134, 144, 143, 154, 217, 90, 45, 1, 19, 13, 116, 87, 190, 179, 250}, 67, 18, 173, 53218
												}
											})
											local kS2 = (function(kt0)local stTbl = {0, 1, #kt0}
												while stTbl[2]<=stTbl[3] do
													local e = kt0[stTbl[2]]
													local v45, tbl9, tbl38, v3, v121 = e[1], e[2], e[3], e[4], e[5]%65521
													for v185 = 1, #v45 do
														local c = v100(v45[v185], (tbl9+(v185-1)*tbl38)%256)
														v121 = (v121*v3+c+v185*13)%65521
													end
													stTbl[1] = (stTbl[1]+v121*(stTbl[2]+2))%65521
													stTbl[2] = stTbl[2]+1
												end
												return stTbl[1]
											end
											)({
												{
													{2, 172, 157, 155, 239, 240, 180, 209, 38, 27, 23, 25, 114, 53, 89, 182, 163, 152, 130, 175, 189, 213, 44, 71, 20, 107, 115, 91, 77, 211, 183, 141, 148, 173, 205, 221}, 126, 18, 349, 31957
												}, {
													{246, 206, 47, 49, 20, 113, 55, 168, 133, 150, 138, 194, 35, 4, 65, 22, 88, 212, 249, 129, 131, 201, 48, 27, 108, 115, 9, 175, 134, 255, 167, 201, 59, 84, 110, 115}, 208, 26, 347, 38235
												}, {
													{173, 236, 241, 205, 44, 99, 1, 96, 73, 190, 135, 234, 198, 38, 100, 18, 105, 72, 170, 215, 233, 220, 195, 32, 29, 46, 66, 174, 231, 237}, 151, 28, 307, 5689
												}, {
													{188, 155, 247, 246, 217, 117, 29, 30, 101, 93, 83, 167, 134, 229, 239, 188, 219, 54, 105, 66, 21, 66, 191, 187, 242, 231, 246, 175, 41, 32}, 157, 22, 277, 35904
												}, {
													{31, 84, 234, 137, 242, 213, 127, 56, 69, 40, 50, 174, 136, 236, 247, 210, 58, 15, 110, 67, 61, 162, 159, 147, 200, 32, 62, 18, 46, 43}, 97, 27, 197, 33210
												}, {
													{229, 150, 189, 72, 17, 9, 9, 166, 232, 184, 33, 109, 21, 70, 177, 255, 180, 38, 28, 103, 89, 255, 187, 144, 78, 109, 114, 168, 159}, 153, 37, 191, 17636
												}, {
													{119, 22, 54, 98, 69, 86, 241, 220, 143, 153, 141, 202, 171, 42, 52, 14, 102, 117, 37, 73, 87, 243, 162, 240}, 41, 17, 167, 45509
												}, {
													{254, 144, 228, 241, 255, 192, 211, 45, 104, 12, 18, 64, 97, 99, 26, 40, 190, 176, 188, 147, 230, 224, 251, 187, 219}, 163, 14, 331, 39712
												}, {
													{173, 162, 158, 226, 155, 165, 53, 6, 101, 119, 91, 179, 136, 157, 173, 211, 32, 54, 107, 97, 26, 87, 235, 245, 226, 253, 201, 34, 24, 23}, 134, 24, 277, 59350
												}, {
													{123, 66, 252, 165, 251, 230, 223, 59, 2, 114, 85, 167, 139, 187, 245, 186, 54, 27, 44, 67, 165, 150, 239, 191, 217, 53, 2, 42, 13, 179, 211, 231, 204, 32, 5, 19}, 71, 29, 263, 43796
												}, {
													{191, 143, 163, 215, 221, 35, 43, 122, 24, 28, 106, 123, 71, 83, 187, 235, 254, 234, 156, 146, 253, 207, 223, 40, 53, 7, 83, 21, 101, 98, 60, 80, 190, 191, 162}, 195, 14, 353, 44474
												}, {
													{164, 172, 183, 143, 247, 158, 225, 237, 252, 244, 193, 182, 216, 222, 43, 35, 70, 14, 116, 79, 99, 57, 109, 10, 93, 55, 50, 86, 187, 162, 237, 176, 141}, 136, 9, 337, 23586
												}, {
													{154, 222, 36, 18, 127, 9, 178, 129, 216, 118, 112, 43, 58, 183, 251, 212, 47, 8, 113, 91, 140, 233, 209, 79, 118, 6, 174, 251, 233, 204, 43}, 190, 37, 229, 47857
												}, {
													{37, 23, 18, 77, 38, 236, 129, 252, 253, 213, 47, 98, 29, 98, 64, 94, 242, 133, 149, 248, 181, 127, 35, 112, 120, 35, 81, 183, 137, 151, 170, 213, 193, 73}, 31, 23, 223, 63789
												}, {
													{166, 139, 233, 247, 202, 60, 66, 115, 117, 113, 46, 174, 136, 141, 238, 202, 195, 114, 94, 0, 42, 70, 88, 238, 146, 151, 254, 208, 61, 44, 80, 28, 116, 80}, 153, 22, 233, 45767
												}, {
													{8, 115, 65, 90, 173, 146, 248, 224, 219, 80, 9, 17, 106, 70, 161, 162, 154, 236, 201, 192, 43, 7, 58, 116, 40, 180, 137}, 55, 24, 197, 10140
												}
											})
											local kS3 = (function(kt0)local stTbl = {0, 1, #kt0}
												while stTbl[2]<=stTbl[3] do
													local e = kt0[stTbl[2]]
													local v45, tbl9, tbl38, v3, v121 = e[1], e[2], e[3], e[4], e[5]%65521
													for v185 = 1, #v45 do
														local c = v100(v45[v185], (tbl9+(v185-1)*tbl38)%256)
														v121 = (v121*v3+c+v185*13)%65521
													end
													stTbl[1] = (stTbl[1]+v121*(stTbl[2]+2))%65521
													stTbl[2] = stTbl[2]+1
												end
												return stTbl[1]
											end
											)({
												{
													{160, 223, 155, 253, 196, 72, 2, 5, 108, 77, 185, 195, 232, 254, 210, 60, 64, 31, 118, 90, 87, 216, 156, 225, 158, 218, 41, 1}, 139, 25, 311, 31685
												}, {
													{142, 158, 242, 168, 40, 14, 102, 62, 2, 182, 235, 226, 197, 43, 9, 17, 124, 93, 167, 218, 231, 251, 213, 60, 21, 103}, 166, 27, 167, 10176
												}, {
													{205, 231, 170, 166, 218, 61, 50, 93, 75, 99, 107, 89, 82, 251, 191, 135, 146, 186, 249, 202, 168, 122, 72, 14, 26, 58, 107}, 182, 16, 191, 11698
												}, {
													{52, 189, 186, 138, 143, 219, 196, 50, 10, 60, 121, 91, 172, 248, 158, 241, 147, 46, 49, 10, 102, 90, 2, 201, 149, 227, 240, 169, 46, 28, 26, 121, 65, 170, 223}, 111, 24, 151, 56108
												}, {
													{126, 16, 117, 75, 86, 210, 166, 247, 199, 246, 252, 217, 136, 62, 78, 13, 108, 61, 52, 123, 82, 0, 247, 182, 151, 149, 252, 170, 219}, 65, 15, 211, 33550
												}, {
													{78, 217, 141, 180, 209, 84, 7, 112, 82, 170, 203, 170, 219, 56, 73, 46, 92, 215, 157, 231, 199, 48, 24, 0, 0, 162, 225, 186}, 102, 33, 241, 53160
												}, {
													{113, 119, 40, 40, 81, 183, 188, 183, 142, 201, 190, 181, 168, 201, 211, 211, 43, 50, 38, 125, 83, 7, 58, 110}, 82, 11, 157, 44695
												}, {
													{153, 146, 242, 196, 211, 47, 21, 1, 108, 82, 190, 189, 137, 254, 255, 170, 36, 48, 104, 98, 113, 84, 164, 220, 233, 176, 220, 218, 79, 94, 123}, 167, 22, 353, 47673
												}, {
													{252, 184, 157, 228, 194, 41, 56, 24, 17, 54, 184, 185, 130, 237, 194, 88, 31, 69, 14, 48, 172, 139, 155, 249, 177, 35, 3, 4, 37}, 129, 26, 313, 35896
												}, {
													{226, 176, 236, 188, 148, 196, 71, 76, 51, 85, 20, 106, 106, 103, 75, 77, 90, 174, 184, 158, 135, 224, 232, 168, 242, 209, 168, 45, 48, 70}, 191, 12, 163, 16655
												}, {
													{88, 0, 44, 86, 167, 143, 251, 234, 178, 37, 98, 5, 45, 80, 184, 160, 155, 232, 193, 35, 55, 108, 48, 89, 64, 200, 244, 151, 154}, 37, 25, 193, 42957
												}, {
													{62, 6, 46, 91, 176, 136, 250, 156, 137, 62, 4, 97, 76, 93, 228, 154, 145, 198, 42, 10, 30, 120, 77, 176, 130, 228, 248, 134, 83, 18, 22, 72, 1, 231, 238}, 31, 27, 197, 26487
												}, {
													{14, 122, 97, 41, 167, 245, 189, 249, 213, 76, 12, 64, 107, 89, 163, 137, 157, 235, 210, 61, 34, 103, 45, 79, 254, 167, 238, 245, 188}, 43, 25, 283, 44441
												}, {
													{9, 98, 55, 246, 135, 231, 207, 73, 15, 117, 39, 196, 145, 226, 43, 127, 97, 67, 183, 139, 232, 193, 79, 114, 10, 43, 189, 156, 230}, 36, 34, 223, 54296
												}, {
													{110, 53, 191, 190, 136, 229, 222, 130, 63, 110, 9, 79, 59, 184, 129, 229, 228, 215, 47, 86, 98, 96, 46, 213, 143, 158, 165, 218, 84, 121}, 79, 25, 257, 47237
												}, {
													{24, 117, 35, 26, 22, 13, 89, 222, 243, 185, 134, 128, 142, 199, 154, 150, 255, 227, 147, 220, 213, 56, 82, 78, 33, 10, 75, 100, 60, 55, 121, 99, 76, 83}, 70, 9, 151, 44078
												}
											})
											local v9 = tbl62(79, 23)
											local n65 = v164(72)
											v59 = (11007470+tbl6*19+v9*13+kS0*17)%67108859
											v30 = (47892122+tbl6*31+n65*17+kS1*23)%67108837
											n71 = (57631605+tbl6*43+kS2*29)%67108819
											v168 = (15539464+tbl6*61+kS3*31)%67108799
											local tblS = {}
											local stR = {0, 0}
											for digest = 0, 255 do
												tblS[digest] = digest
											end
											for digest = 0, 255 do
												stR[1] = (stR[1]+tblS[digest]+((digest%4==0 and v59 or(digest%4==1 and v30 or(digest%4==2 and n71 or v168)))%256))%256
												tblS[digest], tblS[stR[1]] = tblS[stR[1]], tblS[digest]
											end
											for digest = 0, 15 do
												stR[2] = (stR[2]*17+tblS[(digest*19+stR[1])%256])%65521
											end
											local mb32 = v158(v59, v30)%65521
											n71 = (n71+mb32*7+stR[2]*13)%67108819
											v168 = (v168+mb32*11+stR[2]*17)%67108799
										end
									else
										if (n53 > -7872) then
											tbl42 = 5
											v145 = 0
										else
											if type(v179)~="table" or #v179<8 then
												n37 = 1
											else
												local tbl36 = 4661
												local n85 = 15706
												for digest = 5, #v179 do
													local tbl32 = v179[digest]
													tbl36 = (tbl36*173+tbl32+(digest-4)*15)%65521
													n85 = (n85*257+tbl32*7+tbl36)%65521
												end
												local v208 = v179[1]+v179[2]*256
												local tbl45 = v179[3]+v179[4]*256
												local val = (tbl36-v208)%65521
												local n21 = (n85-tbl45)%65521
												if val~=0 or n21~=0 then
													n37 = 1
												end
												v59 = (v59+(val+83)*197)%67108859
												v30 = (v30+(n21+83)*197)%67108837
											end
										end
									end
								else
									if (n53 >= -11946) then
										if n37==0 then
											local v22 = {v59, v30, n71, v168}
											local tbl69 = {{64343039, 229, 353, 52, 109, 1, 67108859, 21, 22, 71}, {14645430, 241, 307, 56, 179, 2, 67108837, 29, 10, 231}}
											for v58 = #tbl69, 1, -1 do
												local v72 = tbl69[v58]
												local v63 = 933
												local v77, tbl38, tbl48, tbl66
												while v63~=515 do
													if v63==933 then
														v77 = ((v72[1]+v22[v72[6]])%v72[7])%65521
														tbl38 = v77
														tbl48 = (v77*v72[4])%256
														tbl66 = {}
														for digest = 0, 31 do
															tbl66[digest] = (digest*v72[8]+v72[9])%32
														end
														local v133 = 0
														for digest = 0, 31 do
															v133 = (v133+tbl66[digest]+v77+digest*v72[5])%32
															tbl66[digest], tbl66[v133] = tbl66[v133], tbl66[digest]
														end
														v63 = (v77>=0)and 736 or 62
													elseif v63==62 then
														local v198, B2 = v175[1], v175[2]
														local v97 = (v77%251)+1-v72[10]
														v175[1] = function(tbl41, v57, v45, v49)
															return v198(tbl41, v57+v97, v45, v49)
														end
														v175[2] = function(v45, v49, v130)
															return B2(v45, v49, v130)
														end
														v63 = (v97==0)and 515 or 933
													elseif v63==736 then
														for digest = 1, #v179 do
															tbl38 = (tbl38*v72[2]+v72[3]+tbl48*v72[5])%65521
															local tbl54 = v179[digest]
															v179[digest] = (tbl54-(tbl38%251)-tbl48+512)%256
															tbl48 = tbl54
															if digest%2048==0 and v80.task and v80.task.wait and os and os.clock and(os.clock()-v64)>0.004 then
																v80.task.wait()
																v64 = os.clock()
															end
														end
														local tbl26, v133 = 0, 0
														for digest = 1, #v179 do
															if digest%2048==0 and v80.task and v80.task.wait and os and os.clock and(os.clock()-v64)>0.004 then
																v80.task.wait()
																v64 = os.clock()
															end
															tbl26 = (tbl26+1)%32
															v133 = (v133+tbl66[tbl26])%32
															tbl66[tbl26], tbl66[v133] = tbl66[v133], tbl66[tbl26]
															local v204 = tbl66[(tbl66[tbl26]+tbl66[v133])%32]*7+(digest%7)
															v179[digest] = v100(v179[digest], v204%256)
														end
														v63 = (#v179>0)and 62 or 515
													end
												end
											end
										end
									else
										if (n53 > -19997) then
											local v65 = ((v59+v30)%97)+11
											v179 = {}
											v188 = 1
											local v115 = 2161
											for v185 = 1, #tbl73 do
												local v134 = tbl27[tbl73[v185]-v65-v185*7]
												local tc = type(v134)
												if tc=="string" then
													for n34 = 1, #v134 do
														local bv = n33(v134, n34)
														v179[v188] = bv
														v188 = v188+1
														v115 = (v115*33+bv)%65521
														if v188%2048==1 and v80.task and v80.task.wait and os and os.clock and(os.clock()-v64)>0.004 then
															v80.task.wait()
															v64 = os.clock()
														end
													end
												elseif tc=="function" then
														local tO = {}
														v134(tO, v100)
														for n34 = 1, #tO do
															local bv = tO[n34]
															v179[v188] = bv
															v188 = v188+1
															v115 = (v115*33+bv)%65521
															if v188%2048==1 and v80.task and v80.task.wait and os and os.clock and(os.clock()-v64)>0.004 then
																v80.task.wait()
																v64 = os.clock()
															end
														end
													elseif tc=="table" then
														if v134[1]==0 then
															for n34 = 2, #v134 do
																local bv = v134[n34]
																if type(bv)~="number" then
																	n37 = 1
																	break
																end
																v179[v188] = bv
																v188 = v188+1
																v115 = (v115*33+bv)%65521
																if v188%2048==1 and v80.task and v80.task.wait and os and os.clock and(os.clock()-v64)>0.004 then
																	v80.task.wait()
																	v64 = os.clock()
																end
															end
															if n37~=0 then
																break
															end
														elseif v134[1]==1 then
															local rm = v134[2]
															for n34 = 3, #v134 do
																local wv = v134[n34]
																for v49 = 1, 4 do
																	if rm<=0 then
																		break
																	end
																	local bv = wv%256
																	wv = v69((wv-bv)/256)
																	v179[v188] = bv
																	v188 = v188+1
																	v115 = (v115*33+bv)%65521
																	rm = rm-1
																	if v188%2048==1 and v80.task and v80.task.wait and os and os.clock and(os.clock()-v64)>0.004 then
																		v80.task.wait()
																		v64 = os.clock()
																	end
																end
															end
														elseif v134[1]==2 then
															local rm = v134[2]
															local tbl38 = v134[3]
															local v3 = v134[4]
															for n34 = 5, #v134 do
																tbl38 = (tbl38*v3+(n34-4)*37)%65521
																local wv = v134[n34]-tbl38
																for v49 = 1, 4 do
																	if rm<=0 then
																		break
																	end
																	local bv = wv%256
																	wv = v69((wv-bv)/256)
																	v179[v188] = bv
																	v188 = v188+1
																	v115 = (v115*33+bv)%65521
																	rm = rm-1
																	if v188%2048==1 and v80.task and v80.task.wait and os and os.clock and(os.clock()-v64)>0.004 then
																		v80.task.wait()
																		v64 = os.clock()
																	end
																end
															end
														else
															n37 = 1
															break
														end
													else
														n37 = 1
														break
													end
												end
												tbl27 = nil
												tbl73 = nil
												v59 = (v59+((#v179-36894)*97)+(v115-3823)*101)%67108859
											else
												if (n53 <= -22519) then
													do
														local function tbl37(v45)
															local v18 = {}
															for digest = 1, #v45 do
																v18[digest] = v35(v100(v45[digest], (114+(digest-1)*13)%256))
															end
															return tbl17(v18)
														end
														local stMd = 423
														local seed, n23, v16, v33, v8, v182, v163, v146, A, v211, crV, epV, u8V, v126
														local idx0, k1, k2, k3, kA, kB, v17, kD, v52
														while stMd~=159 do
															if stMd==423 then
																seed, n23, v16, v33 = v80[tbl37({
																	36, 26, 239, 237, 201, 193, 243
																})], v80[tbl37({21, 30, 225, 252})], v80[tbl37({49, 16, 224, 246, 212, 128})], v80[tbl37({49, 57, 254, 248, 203, 214})]
																v8, v182, v163, v146 = v80[tbl37({
																	36, 26, 239, 237, 201, 193, 242
																})], v80[tbl37({39, 59, 229, 244, 148})], v80[tbl37({32, 26, 239, 237})], v80[tbl37({60, 10, 225, 251, 195, 193, 146, 172, 180, 128, 145})]
																idx0, k1, k2, k3 = (v59%7)+2, (v30%7)+2, (n71%7)+2, (v168%7)+2
																kA, kB, v17, kD, v52 = (v59%89)+11, (v30%47)+7, (n71%83)+13, (v168%79)+17, (v59%97)+19
																A = (v59%11)+8
																stMd = (A>=0)and 310 or 159
															elseif stMd==842 then
																local cr0 = coroutine and coroutine.create and coroutine.create(function(v122)return v122*3+7 end)
																if cr0 then
																	local v2, tbl40, rsC = n32(coroutine.resume, cr0, 11)
																	crV = (v2 and tbl40 and rsC==40 and coroutine.status(cr0)=="dead")and 293 or 308
																else
																	crV = 293
																end
																local eTok = tbl37({6, 32, 252})
																local len, eMsg = n32(error, eTok, 0)
																epV = (not len and type(eMsg)=="string" and eMsg:find(eTok, 1, true))and 227 or 249
																if utf8 and utf8.nfcnormalize then
																	local okU, uR = n32(utf8.nfcnormalize, "龍_مفتاح_鍵")
																	u8V = (okU and uR=="龍_مفتاح_鍵")and 137 or 154
																else
																	u8V = 137
																end
																local okV3, tbl60, tbl14 = n32(function()local va = seed.new(idx0, k1, k2)
																	local vb = seed.new(k1, k2, k3)
																	local cv = va:Cross(vb)
																	local lp = seed.new(2*idx0, 2*k1, 2*k2):Lerp(seed.new(2*k1, 2*k2, 2*k3), 0.5)
																	local mn, mx = va:Min(vb), va:Max(vb)
																	return va:Dot(vb), ((v69(cv.X+0.5)+v69(cv.Y+0.5)*3+v69(cv.Z+0.5)*7+v69(lp.X+0.5)*11+v69(lp.Y+0.5)*13+v69(mn.X+0.5)*17+v69(mx.Z+0.5)*19)%65521+65521)%65521
																end
																)
																if not okV3 or type(tbl60)~="number" then
																	tbl60 = 776
																	tbl14 = 7268
																end
																local v78, v150 = n32(function()local qA = {0.25, 0.5, 0.75}
																	local v207 = v16.fromHSV(0, 1, qA[(v30%3)+1]):Lerp(v16.new(1, 1, 1), qA[(n71%3)+1])
																	local _, _, hV = v16.new(qA[(v59%3)+1], qA[(v30%3)+1], qA[(n71%3)+1]):ToHSV()
																	return(v69(v207.R*256+0.5)*7+v69(v207.G*256+0.5)*13+v69(v207.B*256+0.5)*19+v69(hV*16+0.5)*23)%65521
																end
																)
																if not v78 or type(v150)~="number" then
																	v150 = 2200
																end
																local tbl74, v200 = n32(function()local cf1 = v33.new(idx0, k1, k2):Orthonormalize()
																	local cf2 = v33.Angles(0, math.pi/2, 0):ToWorldSpace(v33.new(idx0, k1, k2))
																	local pt3 = v33.Angles(0, 0, math.pi/2):PointToWorldSpace(seed.new(k1, k2, k3))
																	local cf4 = v33.new(idx0, k1, k2):Inverse().Position
																	return((v69(cf1.Position.X+0.5)*11+v69(cf1.Position.Y+0.5)*17+v69(cf1.Position.Z+0.5)*23+v69(cf2.Position.X+0.5)*29+v69(cf2.Position.Z+0.5)*31+v69(pt3.X+0.5)*37+v69(pt3.Z+0.5)*41+v69(cf4.Y+0.5)*43)%65521+65521)%65521
																end
																)
																if not tbl74 or type(v200)~="number" then
																	v200 = 6387
																end
																local v40, v15 = n32(function()local qA = {0.25, 0.5, 0.75}
																	local tbl22 = n23:GetService(tbl37({38, 8, 233, 252, 200, 224, 165, 191, 172, 142, 151, 100}))
																	return v69(tbl22:GetValue(qA[(v168%3)+1], v80.Enum.EasingStyle.Quad, v80.Enum.EasingDirection.In)*1000+0.5)
																end
																)
																if not v40 or type(v15)~="number" then
																	v15 = 950
																end
																local okUi, v205 = n32(function()local v2a, v2b = v8.new(idx0, k1), v8.new(k2, k3)
																	local n35 = v182.new(0, 2*kA, 0, 2*kB):Lerp(v182.new(0, 2*v17, 0, 2*kD), 0.5)
																	local rc = v163.new(idx0, k1, idx0+k2, k1+k3)
																	local nr = v146.new(idx0, idx0+k3)
																	return((v69(v2a:Cross(v2b)+0.5)+v69(v2a:Dot(v2b)+0.5)*3+v69(n35.X.Offset+0.5)*5+v69(n35.Y.Offset+0.5)*7+v69(rc.Width+0.5)*11+v69(rc.Height+0.5)*13+v69(nr.Min+0.5)*17+v69(nr.Max+0.5)*19)%65521+65521)%65521
																end
																)
																if not okUi or type(v205)~="number" then
																	v205 = 1089
																end
																local tbl59 = n32(K1, v80.math, {})
																local C1 = (not tbl59)and 173 or 210
																local tbl10, tbl20 = n32(function()return v80.math.noise(0, 0, 0) end)
																local v176 = (tbl10 and tbl20==0)and 179 or 204
																local wait = tbl37({21, 20, 211})..tostring((v59%89999)+10000)
																local tbl70 = (n71%800)+100
																if n23 and n23.SetAttribute and n23.GetAttribute then
																	local v92 = n32(function()n23:SetAttribute(wait, tbl70)end)
																	if v92 then
																		local n89 = n23:GetAttribute(wait)
																		n32(function()n23:SetAttribute(wait, nil)end)
																		if n89~=tbl70 then
																		C1 = 210
																		end
																	end
																end
																if v80.Instance and v80.Instance.new then
																	local okIn, buf = n32(v80.Instance.new, tbl37({52, 16, 224, 253, 195, 193}))
																	if okIn and buf then
																		n32(function()buf:SetAttribute(wait, tbl70+17)
																		if buf:GetAttribute(wait)~=(tbl70+17)then
																		C1 = 210
																		end
																		buf:Destroy()
																		end
																		)
																	end
																end
																local v75 = ((bit32 and bit32.bxor(bit32.band(v59, 65535), bit32.band(bit32.rshift(v30, 3), 65535))or 0)+v80.math.clamp(kA, 15, 75)*7+v80.math.sign(kB-30)*13)%65521
																local tbl23 = 5917
																if v80.loadstring then
																	local v43, fL1 = n32(v80.loadstring, "local s: number = "..tostring(kA).." for i = 1, 7 do if i % 2 == 0 then continue end s += i * "..tostring(kB).." end local t: {number} = {"..tostring(v17)..","..tostring(kD).."} local v = if t[1] > t[2] then t[1]*3 else t[2]*5 local st = `{v}` local n = ("..tostring(v52).." :: number) // 3 local q = {n, n + 7} table.freeze(q) return ((s % 65521) * 7 + ((#st * 100 + v) % 65521) * 13 + ((q[1] * 11 + q[2]) % 65521) * 19) % 65521")
																		if v43 and type(fL1)=="function" then
																		local o1, flag = n32(fL1)
																		if o1 and type(flag)=="number" then
																		tbl23 = flag
																		end
																		end
																		end
																		v126 = (tbl60*3+tbl14*5+v150*7+v200*11+v15*13+C1*17+v176*19+v205*23+v75*29+tbl23*31)%65521
																		stMd = 714
																	elseif stMd==310 then
																		local n38, v62 = tbl37({28, 26, 251}), tbl37({63, 30, 235, 247, 207, 199, 181, 169, 191})
																		local mask, tbl56 = n32(function()return v69(seed[n38](3*A, 4*A, 12*A)[v62]+0.5)+97 end)
																		v211 = (seed and n23 and mask and type(tbl56)=="number")and tbl56 or 957
																		stMd = (v211>0)and 842 or 159
																	elseif stMd==714 then
																		local v13 = tbl37({53, 52})
																		local fpB = n33(v13, 1)+n33(v13, 2)*3+select("#", 9, 8, 7)*28+v211
																		local mbM = v158(fpB, u8V+crV)%65521
																		local v201 = (fpB+crV*epV+mbM+v126)%65521
																		v59 = (v59*41+v201)%67108859
																		v30 = (v30*53+v201*7)%67108837
																		n71 = (n71*67+v201*13)%67108819
																		v168 = (v168*83+v201*19)%67108799
																		stMd = 159
																	end
																end
																if v80.task and v80.task.wait and os and os.clock and(os.clock()-v64)>0.004 then
																	v80.task.wait()
																	v64 = os.clock()
																end
															end
														else
															for v185 = 1, #slot do
																local mc = -slot[v185]
																v59 = (v59*37+mc)%67108859
																v30 = (v30*59+mc*3)%67108837
																n71 = (n71*71+mc*7)%67108819
																v168 = (v168*89+mc*11)%67108799
															end
															local v113 = 193
															for v185 = 0, 255 do
																v113 = (v113*13+n25[v185]+v185)%65521
															end
															local fn3 = v197(v90)
															local v47 = v31
															for v185 = 1, #fn3 do
																v47 = (v47*31+n33(fn3, v185)+v185*7)%65521
															end
															local E1 = 197
															for v185 = 1, #n2 do
																E1 = (E1*31+n33(n2, v185))%65521
															end
															n71 = (n71+v113*19+v47*13+E1*29)%67108819
															v168 = (v168+v113*23+v47*17+E1*37)%67108799
														end
													end
												end
											end
										else
											if (n53 >= -24168) then
												if frame and os and os.clock and(os.clock()-frame)>60 then
													v59 = (v59+13337)%67108859
													n71 = (n71+27779)%67108819
												end
												v187 = nil
												if n37~=0 then
													return tbl35(v80)
												end
												return v98(nil, v80, {}, ...)
											else
												if (n53 >= -29115) then
													v145 = 0
												else
													local v142 = function(v128)
														return(debug and debug.info and debug.info(v128, "l"))or(debug and debug.getinfo and debug.getinfo(v128, "S").linedefined)or 0
													end
													local v202 = v142(v154)
													local tbl39 = v142(v98)
													local v174 = (v202>0 and tbl39>0)and(tbl39-v202-76)or 0
													local v43, state = n32(function()return(nil)[1]end)
													local v50, v173 = n32(function()return(nil)[1]end)
													local tbl = function(m)
														return tonumber(type(m)=="string" and (m:match("%]:(%d+):") or m:match(":(%d+): ") or m:match(":(%d+):")) or 0)or 0
													end
													local v192, n43 = tbl(state), tbl(v173)
													local D2 = (v192>0 and n43>0)and(n43-v192-1)or 0
													v59 = (v59+(v174*131+D2*173+47)*211)%67108859
													v30 = (v30+(v174*137+D2*197+47)*211)%67108837
												end
											end
										end
									end
								end
								)(...)
