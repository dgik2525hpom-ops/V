-- obf GK HUB VM > https://discord.gg/GKHUB
--[[ คำเตือนด้านลิขสิทธิ์: การแกะ ถอดรหัส หรือดัดแปลงโค้ด OBF ของผู้อื่นโดยไม่ได้รับอนุญาต เป็นการละเมิดสิทธิ์และทรัพย์สินทางปัญญาของเจ้าของผลงาน (GK HUB | 龍魂保護 · حماية متقدمة · 高度暗号化 · 보안방패) ]]
--// GK HUB obf V6.3 [ https://discord.gg/GKHUB ]

return(function(...)local chunk = 0
	local _gA, _gB, _gC, _gD = 48987, 10257, 9811, 28344
	local v199 = nil
	local udim2
	udim2 = nil
	local v14
	v14 = nil
	local v127 = nil
	local n23 = nil
	local rect = nil
	local v58 = nil
	local fn24 = nil
	local v25 = nil
	local v162 = nil
	local v24 = nil
	local n33 = nil
	local v135 = nil
	local tbl20 = nil
	local n32 = nil
	local v196 = nil
	local v50 = nil
	local n41 = nil
	local v34 = nil
	local v35 = nil
	local wait = nil
	local v92 = nil
	local v174 = nil
	local offset = nil
	local tbl51 = nil
	local fn28 = nil
	local n17 = nil
	local exitTo = nil
	local tbl58 = nil
	local n95 = nil
	local v122 = nil
	local v72 = nil
	local val = nil
	local tbl25 = nil
	local v99 = nil
	local tbl19 = nil
	local v54 = {}

	do

		for v173 = 0, 15 do
			for v66 = 0, 15 do
				local n71, v188, v169, n14 = 0, 1, v173, v66
				for _ = 1, 4 do
					local n22, v109 = v169%2, n14%2
					if n22~=v109 then
						n71 = n71+v188
					end
					v169 = (v169-n22)/2
					n14 = (n14-v109)/2
					v188 = v188*2
				end
				v54[v173*16+v66] = n71
			end
		end
	end
	local v83 = bit32 and bit32.bxor
	wait = function(v173, v66)
		if v83 then
			return v83(v173, v66)
		end
		local n65, A = v173%16, v66%16
		return v54[n65*16+A]+v54[((v173-n65)/16)*16+((v66-A)/16)]*16
	end
	v92 = function(v173, v66)
		local n65, aH = v173%65536, math.floor(v173/65536)%65536
		local A, n30 = v66%65536, math.floor(v66/65536)%65536
		return(n65*A+((n65*n30+aH*A)%65536)*65536)%4294967296
	end
	v174 = unpack or table.unpack
	local v30, tbl64 = table.clear, table.create
	offset = function(...) return select("#", ...), {...} end;
	v199 = function(gE)
		local _dp = {
			{
				194, 204, 199, 177, 151, 148, 129, 103,
				121
			},
			{
				213, 198, 192, 132, 165, 158, 150, 106
			},
			{
				219, 208, 231, 177, 163, 131, 145, 102
			},
			{
				218, 215, 192, 181, 133, 130, 138, 127,
				115, 72, 89
			},
			{
				214, 194, 192, 164, 133, 147, 151, 123,
				127, 120, 89, 63, 40, 6, 227, 244
			},
			{
				223, 194, 198, 174, 179, 147, 136, 101,
				123, 72, 89, 30, 59, 29, 246, 248,
				193, 214
			},
			{
				198, 198, 216, 160, 166, 136, 138, 125,
				73, 78, 78, 59, 55, 12, 229
			},
			{
				223, 198, 199, 182, 183, 128, 145, 103,
				125, 120, 89, 63, 40, 6, 227, 244
			},
			{
				198, 198, 204, 177, 133, 130, 138, 127,
				115, 72, 89
			},
			{
				194, 194, 192, 173, 176, 142, 150, 109,
				115, 69, 91, 30, 59, 29, 246, 248,
				193, 214
			},
			{
				208, 194, 208, 162, 179, 180, 157, 123,
				108, 66, 95, 40
			},
			{
				222, 204, 215, 164, 186, 142, 130, 104,
				110, 66, 83, 35, 13, 10, 242, 231,
				203, 208, 161
			},
			{
				194, 204, 216, 172, 181, 158, 171, 108,
				104, 93, 85, 46, 59
			},
			{
				199, 208, 209, 183, 153, 144, 150, 122,
				93, 74, 81, 40, 14, 14, 243, 226,
				227, 192, 189, 187, 133
			},
			{
				213, 198, 192, 149, 164, 136, 156, 124,
				121, 95, 117, 35, 56, 0
			},
			{
				219, 205, 194, 170, 189, 130, 171, 108,
				104, 93, 89, 63
			},
			{
				194, 207, 213, 188, 179, 149, 139
			},
			{
				192, 214, 218, 150, 179, 149, 142, 96,
				121, 78
			}
		}

		local function _dd(tbl40)
			local tbl69 = {}
			for tbl73 = 1, #tbl40 do
				tbl69[tbl73] = string.char(wait(tbl40[tbl73], (129+tbl73*17)%256))
			end
			return table.concat(tbl69)
		end
		local v108 = {0, 0}

		for _i = 1, #_dp do
			local nm = _dd(_dp[_i])
			v108[1] = (v108[1]*31+#nm)%65521
			if gE and gE.game and gE.game.GetService and _i%6==0 then
				pcall(function()gE.game:GetService(nm)end)
			end
		end
		if gE and gE.task and gE.task.wait then
			local _stW = 0
			while _stW<240 do
				_stW = _stW+1
				v108[2] = (v108[2]*17+_stW+v108[1])%65521
				gE.task.wait(0.25)
			end
		end
		return v108[1]+v108[2]
	end
	tbl51 = function()
		local fn11 = v24 and v24[v196]
		if type(fn11)~="number" then
			chunk = 1
			return 0
		end
		v196 = v196+1
		return fn11
	end
	fn28 = function()
		local v163 = 0
		local seed = 1
		local v80 = 0

		while v80<10 do
			v80 = v80+1
			local v66 = v24 and v24[v196]
			if type(v66)~="number" then
				chunk = 1
				return 0
			end
			v196 = v196+1
			if v66<128 then
				return v163+v66*seed
			end
			v163 = v163+(v66-128)*seed
			seed = seed*128
		end
		chunk = 1
		return 0
	end
	n17 = function()
		local v21 = fn28()
		if v21%2==1 then
			return -math.floor((v21+1)/2)
		else
			return math.floor(v21/2)
		end
	end
	exitTo = function()
		local v206 = n17()
		if v206<0 or not v24 or v196+v206-1>#v24 then
			chunk = 1
			return{}
		end
		local udim = {}

		for v167 = 1, v206 do
			udim[v167] = v24[v196+v167-1]
		end
		v196 = v196+v206
		return udim
	end
	local tbl68, n81, tbl42, tbl60, v75, v123 = string.char, string.byte, table.concat, math.floor, pcall, setmetatable
	local fn22 = clonefunction
	if fn22 then
		local o1, n38 = v75(fn22, tbl68)
		if o1 and n38 then
			tbl68 = n38
		end
		local o2, n80 = v75(fn22, n81)
		if o2 and n80 then
			n81 = n80
		end
		local o3, tbl63 = v75(fn22, tbl42)
		if o3 and tbl63 then
			tbl42 = tbl63
		end
		local o4, n28 = v75(fn22, tbl60)
		if o4 and n28 then
			tbl60 = n28
		end
		local o5, r5 = v75(fn22, v75)
		if o5 and r5 then
			v75 = r5
		end
		local o6, r6 = v75(fn22, v123)
		if o6 and r6 then
			v123 = r6
		end
	end
	local n = nil
	local tbl56 = os and os.clock and os.clock()or 0
	local v152 = "\224\184\163\224\184\171\224\184\177\224\184\170\224\184\155\224\185\137\224\184\173\224\184\135\224\184\129\224\184\177\224\184\153\194\183\229\164\169\230\169\159\232\174\138\230\143\155\194\183\208\151\208\144\208\169\208\152\208\162\208\144_\208\175\208\148\208\160\208\144\194\183\233\155\187\229\173\144\233\142\150\194\183\216\175\216\177\216\185_\216\167\217\132\217\134\216\184\216\167\217\133\194\183\235\179\180\236\149\136\236\151\180\236\135\160:3642"
	local n10 = {__metatable = false}
	local digest = {__mode = "v", __metatable = false}
	local n53 = v123({}, n10)
	local FR_S, FR_N = {}, 0
	local fn36 = {
		[-25168] = {
			118, 119, 131, 123, 125
		},
		[-26948] = {
			155, 151, 163, 159, 163, 161, 163
		},
		[-16188] = {
			113, 126, 121, 128, 130, 126, 128
		},
		[-11212] = {
			185, 180, 187, 184, 188, 198, 190
		},
		[-11920] = {
			119, 125, 118, 130, 129, 129, 139, 138,
			134, 136
		},
		[-32222] = {
			28, 26, 28, 30, 42, 41, 37, 39
		},
		[-23157] = {
			147, 144, 146, 158, 154, 156, 166, 158
		},
		[-23187] = {
			118, 116, 118, 124, 130, 128, 130, 132,
			144, 143, 139, 141
		},
		[-27951] = {
			238, 248, 245, 249, 251, 258, 254, 256
		},
		[-18042] = {185, 189, 198, 195, 199, 201, 211, 203}
	}

	function tbl20(v15, v46, fn33, ...)
		if not v15 then
			local color = (n23+rect*3+v58*7+fn24*11+n41*17)%65521
			local function n32()
				v50 = v50+1
				if v50%8==0 and v127.task and v127.task.wait and os and os.clock and(os.clock()-tbl56)>0.003 then
					v127.task.wait()
					tbl56 = os.clock()
				end
				local v182 = v50
				local V2 = color
				local n46, n69, new, n93, V5, v215, B2, fn23, v132, v98, C2, n31
				local T1 = 11
				while T1~=584 do
					if T1==11 then
						n46 = n17()
						n69 = n17()
						new = n17()
						n93 = v123({}, n10)
						V5 = v123({}, n10)
						T1 = (new>=0)and 139 or 584
					elseif T1==296 then
						v215 = n17()
						B2 = v123({}, n10)
						for v167 = 1, v215 do
							B2[v167] = {n17(), n17(), n17(), n17()}
						end
						T1 = (v215>=0)and 314 or 584
					elseif T1==139 then
						for v167 = 1, new do
							local v130 = tbl51()
							V5[v167] = v130
							if v130==1 then
								n93[v167] = {n17(), n17()}
							elseif v130==2 or v130==3 then
								n93[v167] = exitTo()
							elseif v130==4 then
								n93[v167] = ((n17()%13)==7)
							end
						end
						T1 = 296
					elseif T1==438 then
						local v201 = ((n23%65521)*10+(rect%65521)*14+(v58%65521)*26+(fn24%65521)*24+V2*149+v182*211+v215*113+new*257+fn23*509+C2*797+99)%65521
						local n44 = wait(v98%256, (v201%65521)%256)+wait(tbl60(v98/256)%256, tbl60((v201%65521)/256)%256)*256
						color = (color*37+n44*19+v201*7+v215*13+new*5)%65521
						n31 = v123({}, n10)
						for v167 = 1, C2 do
							n31[v167] = n32()
						end
						T1 = 584
					elseif T1==314 then
						fn23 = n17()
						v132 = v123({}, n10)
						for v167 = 1, fn23 do
							v132[v167] = {tbl51()==1, n17()}
						end
						v98 = n17()
						C2 = n17()
						T1 = 438
					end
				end
				return v123({v182, n46, n93, V5, B2, v132, n31, false, v98, V2, n69}, n10)
			end
			v196 = 5
			v50 = 0
			v15 = n32()
			v24 = nil
			udim2 = nil
			tbl16 = nil
			tbl69 = nil
			tbl58 = nil
			if chunk~=0 or not v15 or #v15[5]==0 then
				return v199(v46)
			end
		end
		local v182 = v15[1]
		if v182==1 then
			local function v65(tbl40, v131)
				local tbl69 = {}
				for tbl73 = 1, #tbl40 do
					tbl69[tbl73] = tbl68(wait(tbl40[tbl73], (v131+tbl73*11)%256))
				end
				return tbl42(tbl69)
			end
			local v70 = v46[v65({120, 66, 80, 72, 47}, 17)]
			local v217 = v70 and v70[v65({83, 90, 62, 61, 15, 4, 29}, 41)]
			local fn12 = (rawget(v46, v65({
				126, 115, 112, 9, 5, 13, 33, 49, 49, 203, 193, 223, 252, 224, 244, 146, 142, 136, 162, 161, 169, 87, 76
			}, 22))or(v217 and v217()~=nil))and 1 or 0
			local v94 = v46[v65({91, 71, 76, 32, 58, 56}, 29)]
			local bucket = v94 and v94[v65({36, 62, 59, 17}, 53)]
			if fn12==0 and v70 and v70.getinfo then
				local tbl26 = v70.getinfo(tbl20, "u")
				if tbl26 and ((tbl26.nparams~=nil and tbl26.nparams~=3) or (tbl26.isvararg~=nil and not tbl26.isvararg)) then
					fn12 = 1
				end
			end
			if fn12==0 and bucket then
				local v137, v113 = v75(bucket, tbl20)
				if v137 and type(v113)=="string" and (v113:find(v65({
					67, 91, 52, 46, 36, 2, 9, 7, 246
				}, 31), 1, true)or v113:find(v65({73, 84, 48, 63, 35, 19, 9, 19}, 31), 1, true)or v113:find(v65({78, 64, 45, 59}, 31), 1, true)) then
					fn12 = 1
				end
			end
			if fn12==0 and bucket and v46.loadstring then
				local v137, v113 = v75(bucket, v46.loadstring)
				if v137 and type(v113)=="string" and (v113:find(v65({
					67, 91, 52, 46, 36, 2, 9, 7, 246
				}, 31), 1, true)or v113:find(v65({73, 84, 48, 63, 35, 19, 9, 19}, 31), 1, true)or v113:find(v65({78, 64, 45, 59}, 31), 1, true)) then
					fn12 = 1
				end
			end
			if fn12==0 and v46.game~=nil and type(v46.game)=="table" then
				local tbl47 = getmetatable and getmetatable(v46.game)
				if type(tbl47)=="table" and (tbl47.__call~=nil or tbl47.__gkhub_expr~=nil) then
					fn12 = 1
				end
			end
			if v83 and (wait(30, 236)~=242 or wait(121, 181)~=204 or wait(0, 213)~=213) then
				fn12 = 1
			end
			if type(n)~="function" or (getmetatable and getmetatable(v14)~=false) or (_gA+_gB+_gC+_gD)==0 then
					fn12 = 1
				end
				if fn12==0 and v46.islclosure and v46.iscclosure then
					local _okI1, _rI1 = v75(v46.islclosure, tbl20)
					local _okI2, _rI2 = v75(v46.iscclosure, tbl20)
					if (_okI1 and _rI1==false) or (_okI2 and _rI2==true) then
						fn12 = 1
					end
				end
				if fn12==0 and v46.UDim and v46.UDim.new then
					local _okUd, _udV = v75(function()local v115 = v46.UDim.new(0.5, 12);return v115.Scale*2+v115.Offset end)
					if not _okUd or _udV~=13 then
						fn12 = 1
					end
				end
				if fn12==0 and v46.Random and v46.Random.new then
					local _okRn, _rnOk = v75(function()local n38, n80 = v46.Random.new(42), v46.Random.new(42);local a1, a2 = n38:NextInteger(1, 10000), n80:NextInteger(1, 10000);local uv = n38:NextUnitVector();local mg = uv and uv.Magnitude or 1;return (a1==a2) and (mg>0.99 and mg<1.01) end)
					if not _okRn or _rnOk~=true then
						fn12 = 1
					end
				end
				if fn12==0 and v46.buffer and v46.buffer.create and v46.buffer.writeu32 and v46.buffer.readu8 then
					local _okBf, _bfOk = v75(function()local _bf = v46.buffer.create(16);v46.buffer.writeu32(_bf, 0, 0x11223344);local _b0 = v46.buffer.readu8(_bf, 0);local _b3 = v46.buffer.readu8(_bf, 3);local _okF = true;if v46.buffer.writef64 and v46.buffer.readf64 then v46.buffer.writef64(_bf, 8, 3.25);_okF = (v46.buffer.readf64(_bf, 8)==3.25) end;return (_b0==0x44 and _b3==0x11 and _okF) end)
					if not _okBf or _bfOk~=true then
						fn12 = 1
					end
				end
				if fn12==0 and v70 and v70.info then
					local _okDi, _dSrc, _dLn, _dNm, _dNp, _dVa = v75(v70.info, tbl20, 'slna')
					if _okDi and ((_dNp~=nil and _dNp~=3) or (_dVa~=nil and _dVa~=true)) then
						fn12 = 1
					end
				end
				if fn12==0 and v46.math and v123 then
					local _okLm, _lmErr = v75(v123, v46.math, {})
					if _okLm or (type(_lmErr)=='string' and not (_lmErr:lower():find('locked', 1, true) or _lmErr:lower():find('readonly', 1, true) or _lmErr:lower():find('protected', 1, true))) then
						fn12 = 1
					end
				end
				if fn12==0 and v46.loadstring then
					local _okLu, _fLu = v75(v46.loadstring, 'local a: number = 0b1010_0110 local b = (a :: number) // 2 local acc = 0 for i = 1, 5 do if i == 3 then continue end acc += i end local s = `{acc}:{b}` return #s >= 3 and acc == 12 and b == 83')
					if _okLu and type(_fLu)=='function' then
							local _oL, _rL = v75(_fLu)
							if not _oL or _rL~=true then
								fn12 = 1
							end
						end
					end
					if v46.identifyexecutor then
						local _okIe, _ieName = v75(v46.identifyexecutor)
						if _okIe and type(_ieName)=='string' then
							_gA = (_gA+#_ieName*7)%65521
						end
					end
					if fn12==0 and v46.iscclosure and not fn22 then
						for _, _cf in ipairs({tbl68, n81, tbl42, tbl60, rawget, rawset}) do
							if type(_cf)=='function' then
									local _oC, _rC = v75(v46.iscclosure, _cf)
									if _oC and _rC==false then
										_gB = (_gB+9973)%65521
										fn12 = 1
										break
									end
								end
							end
						end
						if fn12==0 and type(v14)=='table' then
							for _mi = 1, 43 do
								local _mv = v14[_mi]
								if type(_mv)~='number' or _mv>=0 or _mv<-33000 then
									_gD = (_gD+14717)%65521
									fn12 = 1
									break
								end
							end
						end
						if v35 and os and os.clock and (os.clock()-v35)>45 then
							_gC = (_gC+22153)%65521
							n23 = (n23+19391)%67108859
						end
						if fn12~=0 then
							v58 = (v58+fn12*104729)%67108819
							return v199(v46)
						end
					end
					local v52 = n53[v182]
					if not v52 then
						local v201 = ((n23%65521)*10+(rect%65521)*14+(v58%65521)*26+(fn24%65521)*24+v15[10]*149+v182*211+#v15[5]*113+#v15[3]*257+#v15[6]*509+#v15[7]*797+99)%65521
						v15[10] = nil
						local v154 = {}
						for v167 = 1, 43 do
							v154[v167] = v167
						end
						local v164 = (n23+v182*7919+#v15[5]*131)%67108859
						for v167 = 43, 2, -1 do
							v164 = (v164*16807)%67108859
							local tbl21 = (v164%v167)+1
							v154[v167], v154[tbl21] = v154[tbl21], v154[v167]
						end
						local v214 = v15[7]
						v15[7] = nil
						local v86 = ((v201*163+24)%43)+5
						local kLen = #v15[3]
						local v185 = v15[5]
						local v215 = #v185
						local v51 = v201
						local v211 = (v51*37+v215*19)%251
						local v87 = {}
						for tbl57 = 1, v215 do
							local n33 = v185[tbl57]
							local v77 = n33[1]-v211
							v87[tbl57] = {v77, n33[2]+(v211%97), n33[3]-(v211%89), n33[4]+(v211%83)}
							v211 = (v211*73+math.abs(v77)+tbl57*29)%251
						end
						local v187 = {}
						for tbl57 = 1, v215 do
							v187[tbl57] = tbl57
						end
						local tbl22 = (v58+v182*104729+v215*509+kLen*8191)%67108819
						for tbl57 = v215, 2, -1 do
							tbl22 = (tbl22*48271)%67108819
							local tbl21 = (tbl22%tbl57)+1
							v187[tbl57], v187[tbl21] = v187[tbl21], v187[tbl57]
						end
						local n58 = {}
						for tbl57 = 1, v215 do
							n58[v187[tbl57]] = v87[tbl57]
						end
						v87 = nil
						local pCh2 = (v51*17+v215*31+193)%65521
						for tbl57 = 1, v215 do
							local n33 = n58[v187[tbl57]]
							pCh2 = (pCh2*31+math.abs(n33[1])+math.abs(n33[2])+math.abs(n33[3])+math.abs(n33[4])+tbl57*13)%65521
						end
						local v98 = v15[9]
						if v98~=nil then
							local dHk = (wait(pCh2%256, (v51%65521)%256)+wait(tbl60(pCh2/256)%256, tbl60((v51%65521)/256)%256)*256)-v98
							if dHk~=0 then
								v51 = (v51+dHk)%65521
							end
						end
						local OP, IA, IB, ID, KP = {}, {}, {}, {}, {}
						local tbl31 = (v51+v182)%2
						for v167 = 1, v215 do
							if v167%1024==0 and v46.task and v46.task.wait and os and os.clock and(os.clock()-tbl56)>0.003 then
								v46.task.wait()
								tbl56 = os.clock()
							end
							local v77 = n58[v167]
							local v150, tbl70, v166, v200 = v77[1], v77[2], v77[3], v77[4]
							for v146 = 2, 1, -1 do
								local tbl45 = ((v167*(v146*22+11)+v51+v146*157)%251)+1
								tbl70 = tbl70-(tbl45%223)-v54[(v200%13)*16+((v167+v146)%8)]
								v200 = v200+(tbl45%139)+v54[(v166%11)*16+(tbl45%8)]
								v166 = v166-(tbl45%191)-v54[(v150%7)*16+(v146%8)]
								v150 = v150+((v54[(tbl45%16)*16+(v167%16)]+v54[tbl60(tbl45/16)*16+tbl60((v167%256)/16)]*16)%139)
							end
							local v128 = ((v167*193+v215*179+v51)%509)+3
							local v170 = (v167*7+v51+v215*13)%6
							local v210 = v150-v128-(v170*15)
							local n75 = v210%2
							local n83 = tbl60((v210-n75)/2)+1
							local tbl32 = v14[v154[n83]]
							local tbl50 = (-tbl32)%283
							local n66, fn27, tbl41 = v86+(v128%61)+tbl50, v86+(v128%53)+tbl50, v86+(v128%47)+(tbl50%151)
							local v37, v161, v24
							if v170==0 then
								v37 = tbl70-n66
								v161 = v166+fn27
								v24 = v200-tbl41
							elseif v170==1 then
								v161 = tbl70+fn27
								v24 = v166-tbl41
								v37 = v200-n66
							elseif v170==2 then
								v161 = tbl70+fn27
								v37 = v166-n66
								v24 = v200-tbl41
							elseif v170==3 then
								v24 = tbl70-tbl41
								v161 = v166+fn27
								v37 = v200-n66
							elseif v170==4 then
								v24 = tbl70-tbl41
								v37 = v166-n66
								v161 = v200+fn27
							else
								v37 = tbl70-n66
								v24 = v166-tbl41
								v161 = v200+fn27
							end
							local n49 = (((v167*167+v51)%63)+1)*2+((n75+tbl31)%2)
							OP[v167] = tbl32
							IA[v167] = v37
							IB[v167] = v161
							ID[v167] = v24
							KP[v167] = n49
						end
						n58 = nil
						v15[5] = nil
						local K_DEC = {}
						local tbl62 = v15[3]
						local v136 = v15[4]
						local v140 = {}
						local E1 = (v51+(fn24%65521)+v182*131)%251
						for tbl73 = 0, 15 do
							E1 = (E1*229+tbl73*19+7)%251
							v140[tbl73+1] = E1
						end
						for B1 = 1, kLen do
							local v130 = v136[B1]
							local v208 = tbl62[B1]
							local n61 = (v51+B1*179)%65521
							if v130==1 then
								K_DEC[B1] = (v208[1]-wait(v208[2], n61%256))-(n61%7087)
							elseif v130==2 then
								local n79 = {}
								local _cSb = {}
								for _k = 0, 31 do
									_cSb[_k] = (_k*13+8)%32
								end
								local _js = 0
								for _k = 0, 31 do
									_js = (_js+_cSb[_k]+(n61%251)+_k*26)%32
									_cSb[_k], _cSb[_js] = _cSb[_js], _cSb[_k]
								end
								local _u = (n61*233+113)%65536
								local _x16 = function(v173, v66)
									return wait(v173%256, v66%256)+wait(tbl60(v173/256)%256, tbl60(v66/256)%256)*256
								end
								local _v = (_x16(n61, 42300)*167+191)%65536
								local _pv = (n61*227+113)%256
								for tbl73 = 1, #v208 do
									_u = (_u+((_v*8)%65536)+tbl60(_v/8192)+tbl73*191)%65536
									_v = (_x16(_v, ((_u*32)%65536)+tbl60(_u/2048))+_pv*26+_cSb[(tbl73-1)%32]*17)%65536
									local _ks = wait(wait(_u%256, tbl60(_v/256)%256), (_cSb[(_u+tbl73)%32]*7)%256)
									local _eb = v208[tbl73]%256
									n79[tbl73] = tbl68(wait((_eb-(_pv%128)-(_v%128)+512)%256, _ks))
									_pv = _eb
								end
								K_DEC[B1] = tonumber(tbl42(n79))
							elseif v130==3 then
								local n79 = {}
								local _cSb = {}
								for _k = 0, 31 do
									_cSb[_k] = (_k*13+8)%32
								end
								local _js = 0
								for _k = 0, 31 do
									_js = (_js+_cSb[_k]+(n61%251)+_k*26)%32
									_cSb[_k], _cSb[_js] = _cSb[_js], _cSb[_k]
								end
								local _u = (n61*233+113)%65536
								local _x16 = function(v173, v66)
									return wait(v173%256, v66%256)+wait(tbl60(v173/256)%256, tbl60(v66/256)%256)*256
								end
								local _v = (_x16(n61, 42300)*167+191)%65536
								local _pv = (n61*227+113)%256
								for tbl73 = 1, #v208 do
									_u = (_u+((_v*8)%65536)+tbl60(_v/8192)+tbl73*191)%65536
									_v = (_x16(_v, ((_u*32)%65536)+tbl60(_u/2048))+_pv*26+_cSb[(tbl73-1)%32]*17)%65536
									local _ks = wait(wait(_u%256, tbl60(_v/256)%256), (_cSb[(_u+tbl73)%32]*7)%256)
									local _eb = v208[tbl73]%256
									n79[tbl73] = tbl68(wait((_eb-(_pv%128)-(_v%128)+512)%256, _ks))
									_pv = _eb
								end
								local tbl2 = v140[(B1%16)+1]
								local stride = ((v51*43+(v58%251)*19+(fn24%251)*31+B1*67+v215*13+tbl2*17)%239)+11
								for tbl73 = 1, #n79 do
									n79[tbl73] = tbl68(wait(n81(n79[tbl73]), (stride+tbl73*13)%256))
								end
								K_DEC[B1] = tbl42(n79)
							elseif v130==4 then
								K_DEC[B1] = v208
							end
						end
						v15[3] = nil
						v15[4] = nil
						v52 = v123({v154, v51, v86, K_DEC, v214, (v201*13+v215*7)%509, kLen, K_DEC, OP, K_DEC, v215, IA, IB, ID, KP}, n10)
						n53[v182] = v52
					end
					local v118 = v52[5]
					local n13 = (#v118>0)and{}or nil
					local fn6
					if not n13 and FR_N>0 then
						fn6 = FR_S[FR_N]
						FR_S[FR_N] = nil
						FR_N = FR_N-1
					else
						fn6 = tbl64 and tbl64(v15[11] or 64)or{}
					end
					local _np = v15[2]
					local v198 = select("#", ...)
					local tbl6 = v198-_np
					if tbl6<0 then
						tbl6 = 0
					end
					local n94 = (tbl6>0)and{...}or nil
					if _np==1 then
						fn6[1] = (...)
					elseif _np==2 then
						fn6[1], fn6[2] = ...
					elseif _np==3 then
						fn6[1], fn6[2], fn6[3] = ...
					elseif _np>3 then
						if n94 then
							for tbl73 = 1, _np do
								fn6[tbl73] = n94[tbl73]
							end
						else
							for tbl73 = 1, _np do
								fn6[tbl73] = select(tbl73, ...)
							end
						end
					end
					local n25 = 0
					local v86 = v52[3]
					local tbl17 = v52[6]
					local v215 = v52[11]
					local OP, IA, IB, ID, KP = v52[9], v52[12], v52[13], v52[14], v52[15]
					local v141 = v52[10]
					local v135 = v15
					local v127 = v46
					local tbl59 = fn33
					local v138 = 1
					while v138<=v215 do
						local tbl32 = OP[v138]
						local v37, v161, v24, n49 = IA[v138], IB[v138], ID[v138], KP[v138]
						v138 = v138+1
						if (tbl32 <= -1064) then
							if (tbl32 <= -15172) then
								if (tbl32 <= -26467) then
									if (tbl32 > -28765) then
										if (tbl32 >= -27382) then
											if (tbl32 <= -26948) then
												if (tbl32 <= -27382) then
													fn6[v37] = v92((fn6[v161] or 0)%65536, (v24 or 13)%65536)%65521
												else
													fn6[v161] = v141[v24]+v37
												end
											else
												if (tbl32 >= -26467) then
													fn6[v37] = wait(wait((fn6[v161] or 0)%256, (v37 or 1)%256), (v24 or 2)%256)
												else
													fn6[v37] = wait(wait((fn6[v161] or 0)%256, (v37 or 1)%256), (v24 or 2)%256)
												end
											end
										else
											if (tbl32 > -28182) then
												local _t = fn6[v161]
												fn6[v24] = _t[fn6[v37]]
											else
												fn6[v37] = v92((fn6[v161] or 0)%65536, (v24 or 13)%65536)%65521
											end
										end
									else
										if (tbl32 > -31746) then
											if (tbl32 >= -30487) then
												if (tbl32 <= -30000) then
													if (tbl32 > -30487) then
														fn6[v37] = wait((fn6[v161] or 0)%256, (v24 or 0)%256)
													else
														local v220 = (v24==40)
														fn6[v37] = v220
													end
												else
													if (tbl32 > -29846) then
														local _gt = {}
														_gt[1] = wait((v37 or 0)%256, (v24 or 0)%256)
														_gt[2] = (_gt[1]*19+7)%256
														fn6[v37] = _gt[2]
													else
														if type(fn6[v161])=="number" then
															fn6[v37] = tbl60((fn6[v161]*1.5)+(v24 or 0))
														else
															fn6[v37] = v141[v24]
														end
													end
												end
											else
												if (tbl32 > -31607) then
													if (tbl32 <= -31318) then
														local _ga = (fn6[v161] or 0)%65521
														local _gb = (v24 or 5)%65521
														fn6[v37] = (_ga*_gb+131)%65521
													else
														if (tbl32 > -30611) then
															fn6[v37] = (fn6[v161] or 0)+(v24 or 0)
														else
															if (tbl32 > -30777) then
																fn6[v37] = ((fn6[v161] or 0)*31+(v24 or 7))%65521
															else
																fn6[v37] = fn6[v161]..fn6[v24]
															end
														end
													end
												else
													if (tbl32 >= -31607) then
														if n13 and next(n13)~=nil then
															for v19, n68 in pairs(n13)do
																n68[1] = {[1] = fn6[v19]}
																n68[2] = 1
															end
														end
														if v161==0 then
															if not n13 and FR_N<64 then
																if v30 then
																	v30(fn6)
																end
																FR_N = FR_N+1
																FR_S[FR_N] = fn6
															end
															return
														end
														if v161==1 then
															local fn8 = fn6[v37]
															if not n13 and FR_N<64 then
																if v30 then
																	v30(fn6)
																end
																FR_N = FR_N+1
																FR_S[FR_N] = fn6
															end
															return fn8
														end
														local K2 = v161
														if K2==-1 then
															K2 = n25-v37+1
															if K2<0 then
																K2 = 0
															end
														end
														local n40 = {}
														for tbl73 = 1, K2 do
															n40[tbl73] = fn6[v37+tbl73-1]
														end
														if not n13 and FR_N<64 then
															if v30 then
																v30(fn6)
															end
															FR_N = FR_N+1
															FR_S[FR_N] = fn6
														end
														return v174(n40, 1, K2)
													else
														if fn6[v161]~=nil then
															fn6[v37] = fn6[v161]
														else
															fn6[v37] = v141[v24]
														end
													end
												end
											end
										else
											if (tbl32 >= -31746) then
												local v115 = tbl59[v161]
												v115[1][v115[2]] = fn6[v37]
											else
												if (tbl32 <= -31926) then
													if (tbl32 >= -31926) then
														if type(fn6[v161])=="number" then
															fn6[v37] = tbl60((fn6[v161]*1.5)+(v24 or 0))
														else
															fn6[v37] = v141[v24]
														end
													else
														fn6[v161] = fn6[v37][v141[v24]]
													end
												else
													local _ga = (fn6[v161] or 0)%65521
													local _gb = (v24 or 5)%65521
													fn6[v37] = (_ga*_gb+131)%65521
												end
											end
										end
									end
								else
									if (tbl32 > -19215) then
										if (tbl32 <= -16591) then
											if (tbl32 > -18042) then
												if (tbl32 <= -17103) then
													if (tbl32 <= -17815) then
														if (tbl32 >= -17815) then
															local _gt = {}
															_gt[1] = wait((v37 or 0)%256, (v24 or 0)%256)
															_gt[2] = (_gt[1]*19+7)%256
															fn6[v37] = _gt[2]
														else
															if fn6[v161]~=nil then
																fn6[v37] = fn6[v161]
															else
																fn6[v37] = v141[v24]
															end
														end
													else
														if fn6[v161]~=nil then
															fn6[v37] = fn6[v161]
														else
															fn6[v37] = v141[v24]
														end
													end
												else
													if (tbl32 >= -16591) then
														if n49%2==1 then
															local v192 = fn6[v161]
															fn6[v24] = v192*fn6[v37]
														else
															local v192 = fn6[v161]
															fn6[v24] = v192/fn6[v37]
														end
													else
														if (tbl32 <= -16959) then
															fn6[v37] = (fn6[v161] or 0)+(v24 or 0)
														else
															fn6[v37] = wait((fn6[v161] or 0)%256, (v24 or 0)%256)
														end
													end
												end
											else
												if (tbl32 > -19042) then
													if (tbl32 >= -18042) then
														fn6[v24][fn6[v161]] = fn6[v37]
													else
														if (tbl32 <= -18531) then
															fn6[v37] = ((fn6[v161] or 0)*31+(v24 or 7))%65521
														else
															local _gt = {}
															_gt[1] = wait((v37 or 0)%256, (v24 or 0)%256)
															_gt[2] = (_gt[1]*19+7)%256
															fn6[v37] = _gt[2]
														end
													end
												else
													fn6[v161] = fn6[v24]*v141[v37]
												end
											end
										else
											if (tbl32 >= -15246) then
												if (tbl32 >= -15172) then
													fn6[v37] = v92((fn6[v161] or 0)%65536, (v24 or 13)%65536)%65521
												else
													if type(fn6[v161])=="number" then
														fn6[v37] = tbl60((fn6[v161]*1.5)+(v24 or 0))
													else
														fn6[v37] = v141[v24]
													end
												end
											else
												if (tbl32 >= -16075) then
													if (tbl32 <= -15869) then
														if (tbl32 > -16075) then
															fn6[v37] = (fn6[v161] or 0)+(v24 or 0)
														else
															local _gt = {}
															_gt[1] = wait((v37 or 0)%256, (v24 or 0)%256)
															_gt[2] = (_gt[1]*19+7)%256
															fn6[v37] = _gt[2]
														end
													else
														fn6[v37] = ((fn6[v161] or 0)*31+(v24 or 7))%65521
													end
												else
													if (tbl32 > -16139) then
														if n49%2==0 then
															local v192 = fn6[v37]
															fn6[v24] = (v192<=fn6[v161])
														else
															local v192 = fn6[v37]
															fn6[v24] = (v192>fn6[v161])
														end
													else
														if (tbl32 >= -16139) then
															fn6[v37] = (fn6[v161] or 0)+(v24 or 0)
														else
															if (tbl32 <= -16396) then
																if type(fn6[v161])=="number" then
																	fn6[v37] = tbl60((fn6[v161]*1.5)+(v24 or 0))
																else
																	fn6[v37] = v141[v24]
																end
															else
																fn6[v24] = v127[v37<0 and fn6[-v37]or v141[v37]]
															end
														end
													end
												end
											end
										end
									else
										if (tbl32 <= -23157) then
											if (tbl32 <= -25168) then
												if (tbl32 > -25717) then
													if (tbl32 > -25258) then
														fn6[v37] = v141[v24]
													else
														if (tbl32 > -25704) then
															local _ga = (fn6[v161] or 0)%65521
															local _gb = (v24 or 5)%65521
															fn6[v37] = (_ga*_gb+131)%65521
														else
															if n49%2==0 then
																fn6[v37] = (fn6[v24]==fn6[v161])
															else
																local v192 = fn6[v37]
																fn6[v161] = (v192~=fn6[v24])
															end
														end
													end
												else
													if (tbl32 <= -26284) then
														if (tbl32 >= -26284) then
															local v115 = tbl59[v37]
															fn6[v24] = v115[1][v115[2]]
														else
															local v192 = fn6[v24]
															fn6[v37] = not v192
														end
													else
														if (tbl32 >= -25717) then
															if n49%2==1 then
																fn6[v161] = fn6[v24]+v141[v37]
															else
																fn6[v24] = fn6[v37]-v141[v161]
															end
														else
															fn6[v37] = wait((fn6[v161] or 0)%256, (v24 or 0)%256)
														end
													end
												end
											else
												if (tbl32 >= -24108) then
													if (tbl32 <= -23667) then
														if (tbl32 >= -23844) then
															if (tbl32 <= -23819) then
																if (tbl32 <= -23844) then
																	do
																		fn6[v37] = nil
																	end
																else
																	if n13 and next(n13)~=nil then
																		for v19, n68 in pairs(n13)do
																		n68[1] = {[1] = fn6[v19]}
																		n68[2] = 1
																		end
																	end
																	local fn8 = v141[v161]
																	if not n13 and FR_N<64 then
																		if v30 then
																		v30(fn6)
																		end
																		FR_N = FR_N+1
																		FR_S[FR_N] = fn6
																	end
																	return fn8
																end
															else
																local tbl27 = v118[v161]
																local tbl30 = tbl27[6]
																local v180 = {}
																for tbl73 = 1, #tbl30 do
																	local fn9 = tbl30[tbl73]
																	if fn9[1]then
																		local n68 = n13[fn9[2]]
																		if not n68 then
																		n68 = {fn6, fn9[2]}
																		n13[fn9[2]] = n68
																		end
																		v180[tbl73] = n68
																	else
																		v180[tbl73] = tbl59[fn9[2]]
																	end
																end
																fn6[v24] = function(...)
																	return tbl20(tbl27, v46, v180, ...)
																end
															end
														else
															if n49%2==1 then
																fn6[v161] = (fn6[v37]~=fn6[v24])
															else
																local v192 = fn6[v24]
																fn6[v37] = (v192==fn6[v161])
															end
														end
													else
														if (tbl32 >= -23157) then
															local _t = fn6[v161]
															_t[v141[v24]] = fn6[v37]
														else
															local n42 = fn6[v37]
															fn6[v161+1] = n42
															fn6[v161] = n42[v141[v24]]
														end
													end
												else
													if (tbl32 >= -24703) then
														if (tbl32 >= -24680) then
															if n49%2==0 then
																local v192 = fn6[v37]
																fn6[v24] = v192-fn6[v161]
															else
																fn6[v37] = fn6[v161]+fn6[v24]
															end
														else
															if (tbl32 >= -24701) then
																fn6[v37] = ((fn6[v161] or 0)*31+(v24 or 7))%65521
															else
																if fn6[v161]~=nil then
																	fn6[v37] = fn6[v161]
																else
																	fn6[v37] = v141[v24]
																end
															end
														end
													else
														if (tbl32 >= -24969) then
															if (tbl32 > -24969) then
																fn6[v161] = -fn6[v37]
															else
																fn6[v37] = (fn6[v161] or 0)+(v24 or 0)
															end
														else
															if (tbl32 <= -25157) then
																fn6[v37] = wait(wait((fn6[v161] or 0)%256, (v37 or 1)%256), (v24 or 2)%256)
															else
																local v204 = fn6[v24]
																local ptr = v161
																if ptr==-1 then
																	ptr = n25-v24
																	if ptr<0 then
																		ptr = 0
																	end
																end
																if v37==0 then
																	if ptr==-2 then
																		if (type(v204)=="function" or (getmetatable and type(getmetatable(v204))=="table" and getmetatable(v204).__call~=nil))then
																		v204(fn6[v24+1], fn6[v24+2])
																		else
																		next(v204, fn6[v24+2])
																		end
																		elseif ptr==0 then
																		v204()
																		elseif ptr==1 then
																		v204(fn6[v24+1])
																		elseif ptr==2 then
																		v204(fn6[v24+1], fn6[v24+2])
																		elseif ptr==3 then
																		v204(fn6[v24+1], fn6[v24+2], fn6[v24+3])
																		else
																		v204(v174(fn6, v24+1, v24+ptr))
																		end
																		n25 = v24-1
																	elseif v37==1 then
																		if ptr==-2 then
																		if (type(v204)=="function" or (getmetatable and type(getmetatable(v204))=="table" and getmetatable(v204).__call~=nil))then
																		fn6[v24] = v204(fn6[v24+1], fn6[v24+2])
																		else
																		fn6[v24] = next(v204, fn6[v24+2])
																		end
																		elseif ptr==0 then
																		fn6[v24] = v204()
																		elseif ptr==1 then
																		fn6[v24] = v204(fn6[v24+1])
																		elseif ptr==2 then
																		fn6[v24] = v204(fn6[v24+1], fn6[v24+2])
																		elseif ptr==3 then
																		fn6[v24] = v204(fn6[v24+1], fn6[v24+2], fn6[v24+3])
																		else
																		fn6[v24] = v204(v174(fn6, v24+1, v24+ptr))
																		end
																		n25 = v24
																		elseif v37==2 then
																		if ptr==-2 then
																		if (type(v204)=="function" or (getmetatable and type(getmetatable(v204))=="table" and getmetatable(v204).__call~=nil))then
																		fn6[v24], fn6[v24+1] = v204(fn6[v24+1], fn6[v24+2])
																		else
																		fn6[v24], fn6[v24+1] = next(v204, fn6[v24+2])
																		end
																		elseif ptr==0 then
																		fn6[v24], fn6[v24+1] = v204()
																		elseif ptr==1 then
																		fn6[v24], fn6[v24+1] = v204(fn6[v24+1])
																		elseif ptr==2 then
																		fn6[v24], fn6[v24+1] = v204(fn6[v24+1], fn6[v24+2])
																		elseif ptr==3 then
																		fn6[v24], fn6[v24+1] = v204(fn6[v24+1], fn6[v24+2], fn6[v24+3])
																		else
																		fn6[v24], fn6[v24+1] = v204(v174(fn6, v24+1, v24+ptr))
																		end
																		n25 = v24+1
																		else
																		local n7, n40
																		if ptr==-2 then
																		if (type(v204)=="function" or (getmetatable and type(getmetatable(v204))=="table" and getmetatable(v204).__call~=nil))then
																		n7, n40 = offset(v204(fn6[v24+1], fn6[v24+2]))
																		else
																		n7, n40 = offset(next(v204, fn6[v24+2]))
																		end
																		elseif ptr==0 then
																		n7, n40 = offset(v204())
																		elseif ptr==1 then
																		n7, n40 = offset(v204(fn6[v24+1]))
																		elseif ptr==2 then
																		n7, n40 = offset(v204(fn6[v24+1], fn6[v24+2]))
																		else
																		n7, n40 = offset(v204(v174(fn6, v24+1, v24+ptr)))
																		end
																		if v37==-1 then
																		for tbl73 = 1, n7 do
																		fn6[v24+tbl73-1] = n40[tbl73]
																		end
																		n25 = v24+n7-1
																		else
																		for tbl73 = 1, v37 do
																		fn6[v24+tbl73-1] = n40[tbl73]
																		end
																		n25 = v24+v37-1
																		end
																		end
																		end
																		end
																	end
																end
															end
														else
															if (tbl32 > -21461) then
																if (tbl32 >= -19589) then
																	if (tbl32 >= -19215) then
																		local _gt = {}
																		_gt[1] = wait((v37 or 0)%256, (v24 or 0)%256)
																		_gt[2] = (_gt[1]*19+7)%256
																		fn6[v37] = _gt[2]
																	else
																		fn6[v37] = (fn6[v161] or 0)+(v24 or 0)
																	end
																else
																	if (tbl32 > -20878) then
																		if (tbl32 > -20800) then
																		fn6[v37] = v92((fn6[v161] or 0)%65536, (v24 or 13)%65536)%65521
																		else
																		fn6[v37] = wait((fn6[v161] or 0)%256, (v24 or 0)%256)
																		end
																	else
																		if (tbl32 > -21042) then
																		if n49%2==1 then
																		fn6[v24] = fn6[v161]/fn6[v37]
																		else
																		fn6[v24] = fn6[v161]*fn6[v37]
																		end
																		else
																		fn6[v37] = v92((fn6[v161] or 0)%65536, (v24 or 13)%65536)%65521
																		end
																	end
																end
															else
																if (tbl32 >= -22790) then
																	if (tbl32 >= -22680) then
																		if (tbl32 >= -21461) then
																		if fn6[v24] then
																		v138 = v161-tbl17+v37
																		end
																		else
																		if (tbl32 >= -22281) then
																		v138 = v161-tbl17+v37
																		else
																		fn6[v37] = wait((fn6[v161] or 0)%256, (v24 or 0)%256)
																		end
																		end
																	else
																		fn6[v37] = wait((fn6[v161] or 0)%256, (v24 or 0)%256)
																	end
																else
																	if (tbl32 > -23052) then
																		fn6[v37] = ((fn6[v161] or 0)*31+(v24 or 7))%65521
																	else
																		fn6[v37] = v92((fn6[v161] or 0)%65536, (v24 or 13)%65536)%65521
																	end
																end
															end
														end
													end
												end
											else
												if (tbl32 <= -9861) then
													if (tbl32 <= -12520) then
														if (tbl32 >= -12911) then
															if (tbl32 <= -12628) then
																if (tbl32 > -12911) then
																	local _ga = (fn6[v161] or 0)%65521
																	local _gb = (v24 or 5)%65521
																	fn6[v37] = (_ga*_gb+131)%65521
																else
																	fn6[v37] = ((fn6[v161] or 0)*31+(v24 or 7))%65521
																end
															else
																fn6[v37] = wait((fn6[v161] or 0)%256, (v24 or 0)%256)
															end
														else
															if (tbl32 >= -13461) then
																if (tbl32 >= -13013) then
																	if fn6[v161]~=nil then
																		fn6[v37] = fn6[v161]
																	else
																		fn6[v37] = v141[v24]
																	end
																else
																	fn6[v37] = ((fn6[v161] or 0)*31+(v24 or 7))%65521
																end
															else
																if (tbl32 >= -13790) then
																	if (tbl32 >= -13736) then
																		if type(fn6[v161])=="number" then
																		fn6[v37] = tbl60((fn6[v161]*1.5)+(v24 or 0))
																		else
																		fn6[v37] = v141[v24]
																		end
																	else
																		fn6[v37] = wait((fn6[v161] or 0)%256, (v24 or 0)%256)
																	end
																else
																	if (tbl32 <= -14919) then
																		fn6[v37] = (fn6[v161] or 0)+(v24 or 0)
																	else
																		if type(fn6[v161])=="number" then
																		fn6[v37] = tbl60((fn6[v161]*1.5)+(v24 or 0))
																		else
																		fn6[v37] = v141[v24]
																		end
																	end
																end
															end
														end
													else
														if (tbl32 > -11241) then
															if (tbl32 > -10846) then
																if (tbl32 <= -10087) then
																	if (tbl32 <= -10098) then
																		local _ga = (fn6[v161] or 0)%65521
																		local _gb = (v24 or 5)%65521
																		fn6[v37] = (_ga*_gb+131)%65521
																	else
																		fn6[v37] = wait(wait((fn6[v161] or 0)%256, (v37 or 1)%256), (v24 or 2)%256)
																	end
																else
																	fn6[v37] = ((fn6[v161] or 0)*31+(v24 or 7))%65521
																end
															else
																if (tbl32 >= -10846) then
																	if not fn6[v37] then
																		v138 = v24-tbl17+v161
																	end
																else
																	if (tbl32 > -11212) then
																		if v37==0 then
																		fn6[v24] = {}
																		else
																		for tbl73 = 0, n25-v161 do
																		fn6[v24][v37+tbl73] = fn6[v161+tbl73]
																		end
																		end
																	else
																		v127[v37<0 and fn6[-v37]or v141[v37]] = fn6[v24]
																	end
																end
															end
														else
															if (tbl32 >= -11330) then
																if (tbl32 <= -11330) then
																	fn6[v37] = wait((fn6[v161] or 0)%256, (v24 or 0)%256)
																else
																	fn6[v37] = ((fn6[v161] or 0)*31+(v24 or 7))%65521
																end
															else
																if (tbl32 >= -11367) then
																	fn6[v37] = wait(wait((fn6[v161] or 0)%256, (v37 or 1)%256), (v24 or 2)%256)
																else
																	if (tbl32 >= -11920) then
																		fn6[v161] = v127[v141[v24]][v141[v37]]
																	else
																		fn6[v37] = #fn6[v161]
																	end
																end
															end
														end
													end
												else
													if (tbl32 >= -4894) then
														if (tbl32 >= -1700) then
															if (tbl32 <= -1089) then
																if (tbl32 > -1583) then
																	fn6[v37] = (fn6[v161] or 0)+(v24 or 0)
																else
																	if (tbl32 <= -1700) then
																		if n49%2==1 then
																		fn6[v24] = (fn6[v37]>fn6[v161])
																		else
																		fn6[v24] = (fn6[v37]<=fn6[v161])
																		end
																	else
																		if fn6[v161]~=nil then
																		fn6[v37] = fn6[v161]
																		else
																		fn6[v37] = v141[v24]
																		end
																	end
																end
															else
																local _gz = (fn6[v161] or 1)%251
																for _gi = 1, 16 do
																	_gz = (_gz*37+_gi+(v24 or 3))%65521
																end
																fn6[v37] = _gz
															end
														else
															if (tbl32 >= -3212) then
																if (tbl32 >= -2538) then
																	if (tbl32 <= -2034) then
																		if (tbl32 > -2538) then
																		local _gz = (fn6[v161] or 1)%251
																		for _gi = 1, 16 do
																		_gz = (_gz*37+_gi+(v24 or 3))%65521
																		end
																		fn6[v37] = _gz
																		else
																		if n49%2==1 then
																		fn6[v37] = (fn6[v161]>=fn6[v24])
																		else
																		fn6[v37] = (fn6[v24]<fn6[v161])
																		end
																		end
																	else
																		fn6[v37] = (fn6[v161] or 0)+(v24 or 0)
																	end
																else
																	if (tbl32 > -3212) then
																		local _gz = (fn6[v161] or 1)%251
																		for _gi = 1, 16 do
																		_gz = (_gz*37+_gi+(v24 or 3))%65521
																		end
																		fn6[v37] = _gz
																	else
																		fn6[v37] = v92((fn6[v161] or 0)%65536, (v24 or 13)%65536)%65521
																	end
																end
															else
																if (tbl32 > -4419) then
																	if (tbl32 >= -3783) then
																		if v161==1 then
																		if n13 then
																		local n68 = n13[v37]
																		if n68 then
																		n68[1] = {[1] = fn6[v37]}
																		n68[2] = 1
																		n13[v37] = nil
																		end
																		end
																		else
																		fn6[v37] = fn6[v24]
																		end
																	else
																		if (tbl32 <= -4204) then
																		local _gz = (fn6[v161] or 1)%251
																		for _gi = 1, 16 do
																		_gz = (_gz*37+_gi+(v24 or 3))%65521
																		end
																		fn6[v37] = _gz
																		else
																		if fn6[v161]~=nil then
																		fn6[v37] = fn6[v161]
																		else
																		fn6[v37] = v141[v24]
																		end
																		end
																	end
																else
																	if (tbl32 <= -4644) then
																		if (tbl32 >= -4644) then
																		local _gz = (fn6[v161] or 1)%251
																		for _gi = 1, 16 do
																		_gz = (_gz*37+_gi+(v24 or 3))%65521
																		end
																		fn6[v37] = _gz
																		else
																		local _gz = (fn6[v161] or 1)%251
																		for _gi = 1, 16 do
																		_gz = (_gz*37+_gi+(v24 or 3))%65521
																		end
																		fn6[v37] = _gz
																		end
																	else
																		fn6[v37] = (fn6[v161] or 0)+(v24 or 0)
																	end
																end
															end
														end
													else
														if (tbl32 > -7492) then
															if (tbl32 > -5249) then
																if (tbl32 > -5187) then
																	if n49%2==1 then
																		local v192 = fn6[v24]
																		fn6[v37] = (v192<fn6[v161])
																	else
																		local v192 = fn6[v161]
																		fn6[v37] = (v192>=fn6[v24])
																	end
																else
																	if n49%2==1 then
																		local v192 = fn6[v161]
																		fn6[v37] = v192%fn6[v24]
																	else
																		local v192 = fn6[v161]
																		fn6[v24] = v192^fn6[v37]
																	end
																end
															else
																if (tbl32 >= -5986) then
																	if (tbl32 <= -5404) then
																		if (tbl32 >= -5404) then
																		local _gz = (fn6[v161] or 1)%251
																		for _gi = 1, 16 do
																		_gz = (_gz*37+_gi+(v24 or 3))%65521
																		end
																		fn6[v37] = _gz
																		else
																		if type(fn6[v161])=="number" then
																		fn6[v37] = tbl60((fn6[v161]*1.5)+(v24 or 0))
																		else
																		fn6[v37] = v141[v24]
																		end
																		end
																	else
																		if n49%2==1 then
																		fn6[v24] = fn6[v161]^fn6[v37]
																		else
																		fn6[v37] = fn6[v161]%fn6[v24]
																		end
																	end
																else
																	if (tbl32 >= -6890) then
																		fn6[v37] = wait((fn6[v161] or 0)%256, (v24 or 0)%256)
																	else
																		if n94 then
																		if v37==-1 then
																		for tbl73 = 1, tbl6 do
																		fn6[v161+tbl73-1] = n94[v135[2]+tbl73]
																		end
																		n25 = v161+tbl6-1
																		else
																		for tbl73 = 1, v37 do
																		fn6[v161+tbl73-1] = n94[v135[2]+tbl73]
																		end
																		n25 = v161+v37-1
																		end
																		else
																		if v37==-1 then
																		n25 = v161-1
																		else
																		for tbl73 = 1, v37 do
																		fn6[v161+tbl73-1] = nil
																		end
																		n25 = v161+v37-1
																		end
																		end
																	end
																end
															end
														else
															if (tbl32 > -8896) then
																if (tbl32 > -8213) then
																	fn6[v37] = v92((fn6[v161] or 0)%65536, (v24 or 13)%65536)%65521
																else
																	if fn6[v161]~=nil then
																		fn6[v37] = fn6[v161]
																	else
																		fn6[v37] = v141[v24]
																	end
																end
															else
																if (tbl32 <= -9250) then
																	if (tbl32 <= -9701) then
																		if (tbl32 > -9755) then
																		if n49%2==1 then
																		local v192 = fn6[v161]
																		fn6[v37] = v192+fn6[v24]
																		else
																		fn6[v24] = fn6[v37]-fn6[v161]
																		end
																		else
																		local _gt = {}
																		_gt[1] = wait((v37 or 0)%256, (v24 or 0)%256)
																		_gt[2] = (_gt[1]*19+7)%256
																		fn6[v37] = _gt[2]
																		end
																	else
																		if (tbl32 > -9428) then
																		if n49%2==1 then
																		local v192 = fn6[v37]
																		fn6[v24] = v192-v141[v161]
																		else
																		local v192 = fn6[v24]
																		fn6[v161] = v192+v141[v37]
																		end
																		else
																		local _ga = (fn6[v161] or 0)%65521
																		local _gb = (v24 or 5)%65521
																		fn6[v37] = (_ga*_gb+131)%65521
																		end
																	end
																else
																	if (tbl32 > -9216) then
																		if type(fn6[v161])=="number" then
																		fn6[v37] = tbl60((fn6[v161]*1.5)+(v24 or 0))
																		else
																		fn6[v37] = v141[v24]
																		end
																	else
																		if type(fn6[v161])=="number" then
																		fn6[v37] = tbl60((fn6[v161]*1.5)+(v24 or 0))
																		else
																		fn6[v37] = v141[v24]
																		end
																	end
																end
															end
														end
													end
												end
											end
										else
											if (tbl32 >= 16240) then
												if (tbl32 > 29184) then
													if (tbl32 >= 30839) then
														if (tbl32 >= 31831) then
															fn6[v37] = ((fn6[v161] or 0)*31+(v24 or 7))%65521
														else
															if (tbl32 > 31064) then
																fn6[v37] = ((fn6[v161] or 0)*31+(v24 or 7))%65521
															else
																if (tbl32 <= 30839) then
																	fn6[v37] = (fn6[v161] or 0)+(v24 or 0)
																else
																	local _gz = (fn6[v161] or 1)%251
																	for _gi = 1, 16 do
																		_gz = (_gz*37+_gi+(v24 or 3))%65521
																	end
																	fn6[v37] = _gz
																end
															end
														end
													else
														if (tbl32 <= 29432) then
															if (tbl32 >= 29432) then
																fn6[v37] = v92((fn6[v161] or 0)%65536, (v24 or 13)%65536)%65521
															else
																local _gt = {}
																_gt[1] = wait((v37 or 0)%256, (v24 or 0)%256)
																_gt[2] = (_gt[1]*19+7)%256
																fn6[v37] = _gt[2]
															end
														else
															if (tbl32 <= 29738) then
																local _ga = (fn6[v161] or 0)%65521
																local _gb = (v24 or 5)%65521
																fn6[v37] = (_ga*_gb+131)%65521
															else
																local _gt = {}
																_gt[1] = wait((v37 or 0)%256, (v24 or 0)%256)
																_gt[2] = (_gt[1]*19+7)%256
																fn6[v37] = _gt[2]
															end
														end
													end
												else
													if (tbl32 > 18741) then
														if (tbl32 >= 23684) then
															if (tbl32 > 26169) then
																if (tbl32 <= 26895) then
																	if (tbl32 >= 26895) then
																		local _gt = {}
																		_gt[1] = wait((v37 or 0)%256, (v24 or 0)%256)
																		_gt[2] = (_gt[1]*19+7)%256
																		fn6[v37] = _gt[2]
																	else
																		local _gz = (fn6[v161] or 1)%251
																		for _gi = 1, 16 do
																		_gz = (_gz*37+_gi+(v24 or 3))%65521
																		end
																		fn6[v37] = _gz
																	end
																else
																	if (tbl32 <= 28360) then
																		if (tbl32 >= 28360) then
																		fn6[v37] = wait((fn6[v161] or 0)%256, (v24 or 0)%256)
																		else
																		local _ga = (fn6[v161] or 0)%65521
																		local _gb = (v24 or 5)%65521
																		fn6[v37] = (_ga*_gb+131)%65521
																		end
																	else
																		local _gz = (fn6[v161] or 1)%251
																		for _gi = 1, 16 do
																		_gz = (_gz*37+_gi+(v24 or 3))%65521
																		end
																		fn6[v37] = _gz
																	end
																end
															else
																if (tbl32 > 26021) then
																	fn6[v37] = (fn6[v161] or 0)+(v24 or 0)
																else
																	if (tbl32 >= 26021) then
																		fn6[v37] = ((fn6[v161] or 0)*31+(v24 or 7))%65521
																	else
																		if (tbl32 > 24224) then
																		if type(fn6[v161])=="number" then
																		fn6[v37] = tbl60((fn6[v161]*1.5)+(v24 or 0))
																		else
																		fn6[v37] = v141[v24]
																		end
																		else
																		if (tbl32 >= 24224) then
																		local _gz = (fn6[v161] or 1)%251
																		for _gi = 1, 16 do
																		_gz = (_gz*37+_gi+(v24 or 3))%65521
																		end
																		fn6[v37] = _gz
																		else
																		local _gz = (fn6[v161] or 1)%251
																		for _gi = 1, 16 do
																		_gz = (_gz*37+_gi+(v24 or 3))%65521
																		end
																		fn6[v37] = _gz
																		end
																		end
																	end
																end
															end
														else
															if (tbl32 <= 20216) then
																if (tbl32 >= 20216) then
																	if type(fn6[v161])=="number" then
																		fn6[v37] = tbl60((fn6[v161]*1.5)+(v24 or 0))
																	else
																		fn6[v37] = v141[v24]
																	end
																else
																	fn6[v37] = v92((fn6[v161] or 0)%65536, (v24 or 13)%65536)%65521
																end
															else
																if (tbl32 <= 22018) then
																	if (tbl32 <= 21531) then
																		if (tbl32 > 21048) then
																		fn6[v37] = ((fn6[v161] or 0)*31+(v24 or 7))%65521
																		else
																		local _ga = (fn6[v161] or 0)%65521
																		local _gb = (v24 or 5)%65521
																		fn6[v37] = (_ga*_gb+131)%65521
																		end
																	else
																		local _ga = (fn6[v161] or 0)%65521
																		local _gb = (v24 or 5)%65521
																		fn6[v37] = (_ga*_gb+131)%65521
																	end
																else
																	if (tbl32 <= 22672) then
																		fn6[v37] = v92((fn6[v161] or 0)%65536, (v24 or 13)%65536)%65521
																	else
																		fn6[v37] = wait(wait((fn6[v161] or 0)%256, (v37 or 1)%256), (v24 or 2)%256)
																	end
																end
															end
														end
													else
														if (tbl32 > 16696) then
															if (tbl32 > 18117) then
																if (tbl32 <= 18419) then
																	fn6[v37] = (fn6[v161] or 0)+(v24 or 0)
																else
																	fn6[v37] = ((fn6[v161] or 0)*31+(v24 or 7))%65521
																end
															else
																if (tbl32 >= 18117) then
																	fn6[v37] = wait(wait((fn6[v161] or 0)%256, (v37 or 1)%256), (v24 or 2)%256)
																else
																	if (tbl32 <= 17810) then
																		fn6[v37] = wait((fn6[v161] or 0)%256, (v24 or 0)%256)
																	else
																		fn6[v37] = wait(wait((fn6[v161] or 0)%256, (v37 or 1)%256), (v24 or 2)%256)
																	end
																end
															end
														else
															if (tbl32 <= 16240) then
																fn6[v37] = wait((fn6[v161] or 0)%256, (v24 or 0)%256)
															else
																if type(fn6[v161])=="number" then
																	fn6[v37] = tbl60((fn6[v161]*1.5)+(v24 or 0))
																else
																	fn6[v37] = v141[v24]
																end
															end
														end
													end
												end
											else
												if (tbl32 <= 6192) then
													if (tbl32 <= 2881) then
														if (tbl32 >= 1414) then
															if (tbl32 <= 2269) then
																if (tbl32 <= 1831) then
																	if (tbl32 >= 1831) then
																		fn6[v37] = ((fn6[v161] or 0)*31+(v24 or 7))%65521
																	else
																		if (tbl32 <= 1414) then
																		local _gz = (fn6[v161] or 1)%251
																		for _gi = 1, 16 do
																		_gz = (_gz*37+_gi+(v24 or 3))%65521
																		end
																		fn6[v37] = _gz
																		else
																		local _gt = {}
																		_gt[1] = wait((v37 or 0)%256, (v24 or 0)%256)
																		_gt[2] = (_gt[1]*19+7)%256
																		fn6[v37] = _gt[2]
																		end
																	end
																else
																	fn6[v37] = (fn6[v161] or 0)+(v24 or 0)
																end
															else
																if (tbl32 <= 2530) then
																	fn6[v37] = wait((fn6[v161] or 0)%256, (v24 or 0)%256)
																else
																	fn6[v37] = ((fn6[v161] or 0)*31+(v24 or 7))%65521
																end
															end
														else
															if (tbl32 >= 585) then
																if (tbl32 >= 864) then
																	if (tbl32 > 864) then
																		local _ga = (fn6[v161] or 0)%65521
																		local _gb = (v24 or 5)%65521
																		fn6[v37] = (_ga*_gb+131)%65521
																	else
																		local _gz = (fn6[v161] or 1)%251
																		for _gi = 1, 16 do
																		_gz = (_gz*37+_gi+(v24 or 3))%65521
																		end
																		fn6[v37] = _gz
																	end
																else
																	if (tbl32 >= 701) then
																		fn6[v37] = ((fn6[v161] or 0)*31+(v24 or 7))%65521
																	else
																		local _gt = {}
																		_gt[1] = wait((v37 or 0)%256, (v24 or 0)%256)
																		_gt[2] = (_gt[1]*19+7)%256
																		fn6[v37] = _gt[2]
																	end
																end
															else
																if (tbl32 > -107) then
																	local _gz = (fn6[v161] or 1)%251
																	for _gi = 1, 16 do
																		_gz = (_gz*37+_gi+(v24 or 3))%65521
																	end
																	fn6[v37] = _gz
																else
																	if (tbl32 <= -1034) then
																		local _gz = (fn6[v161] or 1)%251
																		for _gi = 1, 16 do
																		_gz = (_gz*37+_gi+(v24 or 3))%65521
																		end
																		fn6[v37] = _gz
																	else
																		fn6[v37] = wait(wait((fn6[v161] or 0)%256, (v37 or 1)%256), (v24 or 2)%256)
																	end
																end
															end
														end
													else
														if (tbl32 > 4290) then
															if (tbl32 > 5790) then
																if (tbl32 >= 6192) then
																	fn6[v37] = v92((fn6[v161] or 0)%65536, (v24 or 13)%65536)%65521
																else
																	local _gz = (fn6[v161] or 1)%251
																	for _gi = 1, 16 do
																		_gz = (_gz*37+_gi+(v24 or 3))%65521
																	end
																	fn6[v37] = _gz
																end
															else
																if (tbl32 >= 5790) then
																	fn6[v37] = wait((fn6[v161] or 0)%256, (v24 or 0)%256)
																else
																	local _gt = {}
																	_gt[1] = wait((v37 or 0)%256, (v24 or 0)%256)
																	_gt[2] = (_gt[1]*19+7)%256
																	fn6[v37] = _gt[2]
																end
															end
														else
															if (tbl32 <= 3811) then
																if (tbl32 >= 3811) then
																	fn6[v37] = ((fn6[v161] or 0)*31+(v24 or 7))%65521
																else
																	fn6[v37] = (fn6[v161] or 0)+(v24 or 0)
																end
															else
																fn6[v37] = wait((fn6[v161] or 0)%256, (v24 or 0)%256)
															end
														end
													end
												else
													if (tbl32 >= 12147) then
														if (tbl32 >= 15319) then
															if (tbl32 > 15393) then
																if (tbl32 >= 15598) then
																	local _ga = (fn6[v161] or 0)%65521
																	local _gb = (v24 or 5)%65521
																	fn6[v37] = (_ga*_gb+131)%65521
																else
																	fn6[v37] = ((fn6[v161] or 0)*31+(v24 or 7))%65521
																end
															else
																if (tbl32 >= 15393) then
																	if fn6[v161]~=nil then
																		fn6[v37] = fn6[v161]
																	else
																		fn6[v37] = v141[v24]
																	end
																else
																	fn6[v37] = (fn6[v161] or 0)+(v24 or 0)
																end
															end
														else
															if (tbl32 <= 14110) then
																if (tbl32 > 13683) then
																	fn6[v37] = wait((fn6[v161] or 0)%256, (v24 or 0)%256)
																else
																	if (tbl32 > 12267) then
																		if (tbl32 >= 13683) then
																		if fn6[v161]~=nil then
																		fn6[v37] = fn6[v161]
																		else
																		fn6[v37] = v141[v24]
																		end
																		else
																		fn6[v37] = wait(wait((fn6[v161] or 0)%256, (v37 or 1)%256), (v24 or 2)%256)
																		end
																	else
																		if (tbl32 <= 12147) then
																		fn6[v37] = wait(wait((fn6[v161] or 0)%256, (v37 or 1)%256), (v24 or 2)%256)
																		else
																		fn6[v37] = wait(wait((fn6[v161] or 0)%256, (v37 or 1)%256), (v24 or 2)%256)
																		end
																	end
																end
															else
																if (tbl32 <= 14562) then
																	fn6[v37] = v92((fn6[v161] or 0)%65536, (v24 or 13)%65536)%65521
																else
																	local _gz = (fn6[v161] or 1)%251
																	for _gi = 1, 16 do
																		_gz = (_gz*37+_gi+(v24 or 3))%65521
																	end
																	fn6[v37] = _gz
																end
															end
														end
													else
														if (tbl32 > 9398) then
															if (tbl32 >= 10771) then
																if (tbl32 <= 11079) then
																	if (tbl32 >= 11079) then
																		fn6[v37] = (fn6[v161] or 0)+(v24 or 0)
																	else
																		fn6[v37] = ((fn6[v161] or 0)*31+(v24 or 7))%65521
																	end
																else
																	if (tbl32 >= 11960) then
																		fn6[v37] = wait((fn6[v161] or 0)%256, (v24 or 0)%256)
																	else
																		local _gz = (fn6[v161] or 1)%251
																		for _gi = 1, 16 do
																		_gz = (_gz*37+_gi+(v24 or 3))%65521
																		end
																		fn6[v37] = _gz
																	end
																end
															else
																if (tbl32 >= 10240) then
																	fn6[v37] = wait((fn6[v161] or 0)%256, (v24 or 0)%256)
																else
																	if (tbl32 > 9964) then
																		fn6[v37] = wait(wait((fn6[v161] or 0)%256, (v37 or 1)%256), (v24 or 2)%256)
																	else
																		if (tbl32 <= 9670) then
																		fn6[v37] = wait((fn6[v161] or 0)%256, (v24 or 0)%256)
																		else
																		local _gz = (fn6[v161] or 1)%251
																		for _gi = 1, 16 do
																		_gz = (_gz*37+_gi+(v24 or 3))%65521
																		end
																		fn6[v37] = _gz
																		end
																	end
																end
															end
														else
															if (tbl32 <= 8438) then
																if (tbl32 <= 7841) then
																	if (tbl32 > 7288) then
																		fn6[v37] = ((fn6[v161] or 0)*31+(v24 or 7))%65521
																	else
																		if (tbl32 <= 6770) then
																		if (tbl32 > 6489) then
																		fn6[v37] = wait((fn6[v161] or 0)%256, (v24 or 0)%256)
																		else
																		fn6[v37] = (fn6[v161] or 0)+(v24 or 0)
																		end
																		else
																		local _ga = (fn6[v161] or 0)%65521
																		local _gb = (v24 or 5)%65521
																		fn6[v37] = (_ga*_gb+131)%65521
																		end
																	end
																else
																	if (tbl32 <= 8256) then
																		if type(fn6[v161])=="number" then
																		fn6[v37] = tbl60((fn6[v161]*1.5)+(v24 or 0))
																		else
																		fn6[v37] = v141[v24]
																		end
																	else
																		local _ga = (fn6[v161] or 0)%65521
																		local _gb = (v24 or 5)%65521
																		fn6[v37] = (_ga*_gb+131)%65521
																	end
																end
															else
																if (tbl32 > 8682) then
																	if (tbl32 >= 9398) then
																		local _ga = (fn6[v161] or 0)%65521
																		local _gb = (v24 or 5)%65521
																		fn6[v37] = (_ga*_gb+131)%65521
																	else
																		if (tbl32 > 9055) then
																		if fn6[v161]~=nil then
																		fn6[v37] = fn6[v161]
																		else
																		fn6[v37] = v141[v24]
																		end
																		else
																		local _gt = {}
																		_gt[1] = wait((v37 or 0)%256, (v24 or 0)%256)
																		_gt[2] = (_gt[1]*19+7)%256
																		fn6[v37] = _gt[2]
																		end
																	end
																else
																	if (tbl32 >= 8682) then
																		fn6[v37] = v92((fn6[v161] or 0)%65536, (v24 or 13)%65536)%65521
																	else
																		fn6[v37] = ((fn6[v161] or 0)*31+(v24 or 7))%65521
																	end
																end
															end
														end
													end
												end
											end
										end
									end
									if not n13 and FR_N<64 then
										if v30 then
											v30(fn6)
										end
										FR_N = FR_N+1
										FR_S[FR_N] = fn6
									end
									if v182==1 then
										n53[1] = nil
									end
								end
								tbl58 = {180, 232, 249, 35, 178, 90, 230, 234, 172, 30, 180, 195}
								n95 = function(v173, v66)
									local n71 = 2240
									for tbl73 = 1, #tbl58 do
										n71 = (n71*31+tbl58[tbl73]+(v173 or 0)-(v66 or 0))%65521
									end
									return n71
								end
								v122 = function(s)
									local tbl69 = {}
									for tbl73 = 1, #s do
										tbl69[tbl73] = tbl68((n81(s, tbl73)+22)%256)
									end
									return tbl42(tbl69)
								end
								v72 = function(v19)
									local v108 = 3620
									for tbl73 = 1, 8 do
										v108 = (v108*19+v19+tbl73*7)%65521
									end
									return v108
								end
								val = ((527*151+137)%65521)
								local _dcyK = {
									{
										164, 73, 237, 162, 188, 33, 87, 200,
										153, 212, 231, 215
									},
									{
										241, 226, 211, 1, 212, 163, 90, 154,
										25, 34, 95, 230
									},
									{
										187, 34, 211, 209, 69, 47, 79, 58,
										131, 250, 13, 158
									},
									{
										215, 94, 36, 61, 74, 62, 4, 218,
										195, 216, 6, 77
									},
									{
										176, 101, 242, 18, 186, 159, 180, 220,
										136, 112, 176, 242
									},
									{
										85, 203, 81, 114, 68, 62, 98, 100,
										239, 248, 6, 137
									},
									{
										165, 181, 133, 167, 107, 135, 115, 202,
										204, 148, 199, 109
									},
									{
										224, 41, 221, 145, 81, 45, 152, 19,
										142, 116, 246, 85
									},
									{
										171, 111, 19, 149, 27, 177, 251, 241,
										193, 250, 156, 188
									},
									{
										244, 69, 118, 235, 229, 146, 248, 218,
										126, 73, 165, 18
									},
									{
										217, 48, 11, 189, 254, 80, 3, 69,
										160, 73, 139, 234
									},
									{
										224, 135, 93, 196, 235, 134, 33, 41,
										145, 62, 52, 221
									},
									{
										88, 214, 105, 129, 198, 85, 189, 40,
										244, 239, 76, 57
									},
									{
										91, 51, 65, 91, 204, 30, 78, 195,
										30, 226, 196, 184
									},
									{
										247, 49, 152, 184, 218, 186, 213, 196,
										209, 162, 121, 225
									},
									{
										195, 201, 158, 117, 208, 238, 53, 66,
										44, 247, 123, 35
									},
									{
										230, 164, 206, 76, 173, 191, 16, 53,
										216, 6, 8, 25
									},
									{
										72, 85, 247, 114, 249, 36, 101, 135,
										55, 78, 14, 207
									},
									{
										247, 36, 205, 194, 210, 32, 246, 70,
										20, 74, 128, 1
									},
									{
										161, 214, 192, 72, 187, 230, 164, 6,
										224, 198, 208, 191
									},
									{
										169, 196, 242, 177, 126, 88, 253, 171,
										239, 43, 49, 202
									},
									{
										156, 154, 147, 104, 111, 176, 226, 56,
										104, 142, 203, 24
									},
									{
										150, 13, 188, 76, 174, 138, 235, 247,
										207, 121, 111, 2
									},
									{
										207, 244, 175, 177, 203, 226, 98, 228,
										98, 234, 127, 97
									},
									{
										31, 156, 17, 225, 4, 99, 163, 247,
										145, 39, 82, 228
									},
									{
										53, 113, 42, 86, 187, 253, 18, 115,
										179, 214, 53, 237
									},
									{
										116, 125, 172, 76, 246, 207, 180, 184,
										101, 59, 162, 61
									},
									{
										158, 83, 80, 231, 43, 184, 39, 159,
										20, 70, 109, 89
									},
									{
										53, 150, 36, 72, 120, 64, 74, 102,
										185, 180, 16, 162
									},
									{
										215, 44, 240, 136, 168, 194, 61, 178,
										147, 101, 2, 252
									},
									{
										217, 95, 129, 111, 240, 84, 219, 219,
										234, 223, 228, 102
									},
									{
										205, 109, 249, 175, 61, 114, 7, 198,
										66, 96, 16, 71
									}
								}
								v14 = {
									-27823, -20737, -23003, -25537, -31427, -11983, -4981, -18823,
									-9018, -23574, -23850, -25446, -26664, -11623, -26019, -30164,
									-6847, -24819, -21099, -4874, -31834, -24578, -31332, -10422,
									-10406, -24227, -17576, -24383, -16099, -10707, -22669, -21750,
									-3239, -1981, -15536, -15605, -9105, -23058, -23222, -4400,
									-30129, -25623, -1026, -31831, -6417, -28436, -15535, -26884,
									-3507, -10588, -21937, -12140, -26690, -3022, -13983, -8163,
									-24071, -15923, -30570
								}
								tbl25 = {
									95, 88, 90, 106, 106, 142, 142, 113,
									135, 184, 161, 188, 193, 162, 202, 173,
									227, 189, 225, 219, 258, 227, 259, 264,
									282, 273, 305, 266, 261, 276, 316, 311,
									317, 344, 339, 319, 348, 379, 388, 336,
									339, 354, 355, 373, 432, 405, 448, 413,
									419, 460, 419, 469, 483, 468, 460, 472,
									508, 487, 472, 505, 480, 489, 523, 516,
									558, 580, 564, 577
								}
								v99 = {
									{
										2, 500, 111, 223, 1672636752, 2059702411, 3705113900, 770425128,
										2737584902, 1499079269, 1256953855, 3386058969, 1236170992, 205616342, 915899090, 1496193389,
										1260277340, 4004963522, 693922363, 230532201, 3024545342, 2474697896, 2722002796, 1481078654,
										3570290236, 1296941677, 2535234940, 692781293, 4210504212, 1505250017, 1154801735, 578269410,
										3668689660, 159917096, 3675526919, 4060299365, 35691594, 2490256261, 3990296497, 1935632232,
										2452510431, 4164151285, 1692251172, 78352682, 2483822367, 685646804, 3250774169, 91001269,
										3729110492, 2502166157, 1982966793, 3431984195, 3380453170, 1662290363, 2186169291, 3457439821,
										2754141863, 483912322, 3758740989, 879781101, 1179454268, 802050972, 2272790648, 3517934809,
										3805418128, 962957901, 2150802999, 87405975, 3634342358, 3993879686, 1048631640, 3600748338,
										1478783067, 424598852, 3989270943, 4013459116, 3720175785, 3338193562, 757782215, 3098446955,
										2407375824, 1412371925, 4154150479, 461218616, 1113880519, 4201025973, 3445918676, 937614111,
										803499284, 1794795730, 660947428, 648083154, 2069416948, 2783062819, 721723266, 3038529415,
										2332858439, 3635566702, 91768767, 3717902903, 540157407, 3771769662, 925888041, 2451971274,
										3141939151, 2275972030, 1586276538, 4105581346, 2347816723, 138631789, 3288567435, 1463154504,
										695655190, 2044625210, 370020593, 2769486325, 26642326, 4183774356, 495610290, 3434786262,
										2350042395, 2562871653, 3716247121, 315528820, 1208477847, 2062461814, 3383165883, 3495709244,
										3104327417
									},
									{
										1, 740, 628912580, 3195749595, 2244333544, 1045534576, 1396824443, 7019831,
										2277235353, 2051329379, 2889453293, 1215619424, 3793823807, 1152336935, 1029352689, 4119301174,
										1456691330, 1969457403, 1188587674, 362279442, 307628826, 1779565518, 676849635, 1482046971,
										1561581902, 2379004319, 3566451360, 3934495511, 431426640, 60966179, 2566984976, 4196332488,
										3194450970, 2385401948, 2567013900, 1735917015, 1830827086, 552254879, 2535929735, 122238128,
										495000271, 589547585, 3941331325, 4070415276, 3333793646, 161535025, 14000251, 3820592405,
										3640966771, 786895602, 45256368, 1596394452, 3560057841, 1868319903, 2137287639, 1496915397,
										3886574175, 3522510697, 3859332748, 2208484804, 3445987758, 1885522745, 1317161115, 1872690349,
										1918833215, 144707589, 2826601236, 386458994, 1581778531, 401145685, 2276113795, 931556063,
										1929777624, 858252782, 429510, 859715338, 1108521855, 4192552947, 3254426456, 1685226918,
										798677761, 3968627518, 3478644681, 1068911909, 1464206739, 1526841102, 3779459265, 2416060336,
										1621677393, 938106189, 2346840277, 3073754601, 3195993980, 2857964924, 1583208959, 3466871630,
										2893172082, 3941003178, 3363524420, 2419897213, 1086969157, 3869361296, 1267304566, 401415144,
										4285607360, 130993865, 2581667668, 2802241694, 2887026663, 1316736402, 697985717, 2095845545,
										791141593, 4078219684, 2830648307, 732731536, 1499744752, 2573753806, 2047633577, 3786204447,
										93392003, 1971066346, 2676334340, 721759584, 3295716144, 4017148103, 3325388561, 271136625,
										933640850, 24095684, 3732275937, 766726102, 2662343502, 2913728725, 1859890262, 611228249,
										916251451, 4231310980, 4010757881, 2659697382, 3480912490, 243134063, 4140579401, 2593907327,
										1932148323, 3637382100, 2544620915, 4129769805, 1850351026, 3766097812, 2685783894, 683349764,
										135514999, 3369197172, 3033212654, 2681657409, 2759081691, 3627817400, 2682911665, 377204158,
										3214447454, 1965240043, 3234748514, 2204995150, 4044315431, 1716794485, 3539243041, 3099206226,
										1568617031, 1375260287, 2076208100, 1248798024, 197980752, 3301094143, 1699189355, 3561320741,
										836338960, 2217203522, 4203902534, 3524598833, 3710887342, 3120606593, 1218722024, 49616947,
										1051587372, 2695441246, 388680996
									},
									{
										3, "\241\233\018\231\2358\211\168\151F\197\207\222\022\220\223a2\092\161q\227\202\185\144\187\197\153\183\028\010\184\198\186wl\145\177\236;#\151\242\193\175\200C\012\189\198\007}\163\226\024>\224Fc\014[\011\173\164\255[C\181\143^j\149h\229\004\244a+\210/\004\250;{\215\025h\005;\235\197\029\206\177?\225\159\006\187\184\161G\204\004\255\190\183\143\235\199\0129i\214\171\229\179F\232S\177\146)\231<%\017\235\214@\151\251\217\210f,\210\181\009\005\186\175([\209\183\187\241\181x\190#w\188\231\166\139\026\005\0087\138<0|\135\222\2397\178D\141\2503\250Z\135\233\018\002\211\144y\204%U3!\197V5fc\230\127\212n%\232\132\153\220\032=\1704f>\187\178\196Y\168L\232`\203\233\1737\151\219<g\184E\220\157\144$\2463$\133\129\184\129n\136\251\235\221\007\026z+^E\247L\145%`u\192\233\020\022\006\240VTj+q>^,7e\189|\227\179\014\186\138\026\000=\002\022\234\139\242\0065;\156\017@z\034\197\135\235{'\249\221f\238\161Pa\127$\231\222&w\240\173\133i\233A\020\248\212d(\232)\029?\002\2505\228?\133\014.\231\182\166o\237+\135\240\224\161\130\022LN\142G\245A\208\150F\227\005p\168_\168\147RO\159~\243\128\171\2434\219\155\130\011\151(F+\232\251\217.3\023\222\243\008\221\092\209\215\197\175\212N\231e\239\244\2068.\211\001~\243\130\214\246\031\201\201\004\127R$4\234\010\221,\156KV\139\224\135E\154n~\178\020v\163\213\029o\167\028\226\254j\184\204r\158\004\247\144\127I9\249\162\226\174\224\237\011V=\180F\174\013Dj\212\210R]\025]\027\255\002\230\232,\092$n|\024\164\209Vq\217\165P\225\205X\238~nKX\194b\227\131`x\236\011\142\246\030\246z\249\1381\141w\001axBU\229\032v\203\020\237\0328\240\009\022\159\227\007jK\144\138q\141e}I\235\009k\018T&\215\193\159\185\214|\180\149p\231x\020N\150d]\159\211E\248\008I]3\166;\221~\255\231\007\164,&\128\156\025\193\186t`x\163\150\181n\220\238\236tKJ\004\173z\183Y'\000\186\204]M\148\135\198\224\134A\169\004M\254\237\005u\004b\171\224\200\131\013R^\236\175c\185\016&\128,i\155\150SS"
									},
									{
										3, "~=@\199\233\195\189G\169\255\215eH\187+\018\218Wcw\025T\178\219\213\0164U\225\140\255\156\163b\003\008\153.M\156\152\159\154\157\002\133\173{F\019n\004\219\017\253\244E\024\146*\005\172u\028O\227V\182\167\2116cI;\128\182k\206\156\144\142\006I\199bhO\201>\003\178\166\241U\156cS\2008P\204q\176\169D\166T\030\213\199\140\009k\187\250\018%6\171\177\148\132\153\028\206\014)\253_\246\129\014O\0070\143\239W\245\160o\1399\215\233\250MW.Mg{\247\171T\253P*\219\031w\253\005ghg\031\134\127\030\151/K\164c\191\141\175\216\173$\138\183\133,\021\206z3E\170\250\252\219\133,\197H(O\127\145\241\192\140Vg:|\213\180\224\127'.p\249\181\189\164*\191\214\169@\030+\215\170{\006[IpO\231\130\132\200\183\015i\004\254\172\000\1842\231\024F$.\200i\211\020\129\222\190\242eR\221y\221\192\1349\167\200\205\207\239xQr\027\231\159\174\144$\206\192\240\198\140\184\0926\159\023,\192]\2369^\248\207\244\135\247U\144\187\240\244[\172\235\1839\134\209\022\200\182Q-J\238{\002\170\185\152\027\197w\220\228\238\001\002]-\228\024\028EB\132\234\021\006*\001*\193\185\242\165o\0121\166m\008\227\152\250\165\245\223p\188D)#tL\243(1s\129\140\153\244\019\233\201\192\242b\092W!DO\144\145\009\148\204\237\131L\218j#\182\003\021\015B'\164QE\240Z\000`a\157\244\161\172\178\184\142\220t\235+'!\190\241\013q\003I\173-2S\246P\185\230&qC\000D\228\188*\170\215\253q\180\028^#M\128\234\167W\001\128\206\233\0276\209.{\244\034\022=i]W&\008qO\008~E\203\187\012@\027\204E\127\161\149\0280K(\225\245\200\199\139\187\215\010X\213\208\187B\228\005v\134\023\251\205\216\011\190\181\130\195Cd\252F2\253\017\138V\022{\254K?]*\193\243\185\234\158a\206\018\224\028\007\197\016-\2433\149\206\211\152\027\198\166d:\021\165mJ\191\204\249\132\141\222a\028s\244\013]A\227\189A\132\003\159\234\201\132\197\212\006\177X&\015\007\1608\143\004\1878\151\155\203\201\163\024e\177-\154I\009\162\030\198\216Pt<|-\180DT\173Q>I}cj\206\208\027\1382\002c+\186E5\213\253\034*\198H\026}o\232_\152\031\030\209\163\189\156\139\201hH</yM\008\150\201X\028/mw=\161\015iIB\244\030\246\239(z\175v;\161\020\243\010\155\242^\129\141\207\1551\176\207\191\139\016\223<\129\019u^0\227K\1936,{\128\172j\148d\238o\197\233\240\025\250\175)\021\235V"
									},
									{
										1, 532, 2617252230, 1129559257, 3309726002, 747274593, 990233171, 1506922132,
										4196679099, 2296526972, 2006990141, 3139005258, 3050751089, 1758717739, 3792137690, 142710221,
										646901413, 776366678, 922268675, 2473095920, 4226146644, 3978030104, 4082565027, 951520984,
										1371012693, 3667850643, 3761460161, 1351671925, 1883903784, 4162592612, 166616806, 4179438583,
										594044131, 3872048229, 1053629190, 4120466511, 2118539949, 3454797077, 1900592850, 1602947274,
										1550659996, 214915383, 3173259821, 2802518557, 3957040773, 2357257988, 993184075, 2246555321,
										136487753, 3718262217, 44374558, 219926506, 1807652619, 551574328, 2459205955, 3557222092,
										3149919820, 3018609266, 3251691408, 3000027556, 75636266, 2735429540, 863470038, 63639866,
										995651994, 3748711142, 1096065388, 1913277872, 3758772932, 3949461848, 2688132780, 2021667885,
										2905161117, 378221588, 2502086793, 2085193537, 1295484264, 1623009741, 1642250090, 1468131905,
										84241081, 716070407, 1763020287, 3102785806, 2994341863, 3708780948, 1879298036, 1916660790,
										454186900, 1340801213, 4232390271, 342295779, 3273387947, 1247864493, 3646101363, 2119169189,
										4138096427, 1882286246, 1255184040, 1252366894, 3853120759, 1961807818, 497779618, 2017645497,
										1782303399, 2594887519, 2183014539, 2610888904, 4002202463, 1190383906, 2045561449, 3656765892,
										755568372, 1118157789, 1506716838, 2213377080, 382460050, 259498087, 2570292075, 3897965589,
										1425037549, 3145641004, 3383516057, 1781063159, 1221675861, 2097352093, 2876095381, 2995967249,
										81296301, 549268838, 2592747746, 4206379960, 4215116210, 979734204, 1456047471
									},
									function(n2, v7x, rt5)local arg = ((rt5)%256);local _df = ((rt5)*13+281)%251;local V3 = {
											54, 5, 12, 197, 221, 225, 158, 44,
											160, 1, 116, 90, 168, 29, 80, 49,
											18, 40, 32, 137, 215, 250, 150, 134,
											121, 178, 216, 81, 71, 161, 53, 112,
											18, 80, 105, 248, 196, 180, 115, 233,
											131, 9, 188, 105, 84, 66, 42, 72,
											187, 114, 9, 180, 119, 63, 34, 197,
											86, 104, 172, 112, 20, 50, 189, 130,
											48, 38, 190, 149, 38, 140, 54, 205,
											49, 3, 113, 117, 223, 18, 64, 39,
											117, 103, 226, 23, 51, 245, 212, 164,
											201, 227, 241, 148, 234, 127, 150, 84,
											151, 124, 147, 112, 60, 226, 94, 141,
											67, 78, 217, 250, 141, 218, 93, 108,
											184, 96, 86, 78, 246, 55, 245, 6,
											176, 254, 8, 220, 100, 213, 248, 85,
											178, 122, 100, 7, 197, 38, 144, 5,
											66, 51, 253, 98, 171, 130, 38, 248,
											230, 94, 51, 59, 188, 75, 32, 229,
											14, 65, 243, 194, 7, 128, 204, 77,
											10, 178, 248, 149, 50, 78, 190, 145,
											133, 234, 142, 128, 166, 153, 165, 149,
											181, 199, 4, 45, 193, 60, 147, 255,
											217, 202, 139, 139, 174, 132, 178, 252,
											56, 177, 226, 38, 213, 204, 213, 188,
											106, 140, 77, 20, 89, 123, 12, 44,
											184, 76, 240, 147, 69, 31, 137, 182,
											29, 23, 26, 229, 145, 21, 165, 41,
											79, 199, 16, 3, 156, 87, 33, 82,
											112, 216, 160, 139, 144, 224, 179, 138,
											177, 253, 238, 100, 92, 88, 181, 75,
											238, 84, 155, 215, 253, 218, 72, 192,
											90, 169, 168, 180, 244, 228, 187, 155,
											181, 162, 141, 19, 178, 110, 162, 250,
											151, 222, 103, 134, 120, 199, 131, 73,
											22, 101, 6, 98, 180, 131, 55, 192,
											212, 247, 9, 66, 190, 177, 67, 91,
											217, 202, 187, 181, 198, 255, 43, 80,
											238, 172, 19, 160, 184, 245, 235, 233,
											130, 137, 122, 235, 213, 212, 138, 252,
											239, 55, 41, 119, 201, 169, 188, 54,
											231, 96, 205, 9, 103, 68, 11, 147,
											205, 25, 205, 36, 219, 119, 168, 2,
											187, 19, 200, 180, 212, 65, 201, 33,
											148, 212, 177, 237, 21, 41, 202, 131,
											82, 160, 9, 201, 232, 100, 190, 82,
											139, 176, 121, 227, 159, 58, 134, 235,
											193, 86, 91, 108, 21, 78, 144, 51,
											125, 47, 220, 35, 210, 153, 147, 71,
											100, 155, 130, 60, 159, 22, 101, 51,
											105, 158, 14, 184, 129, 181, 242, 61,
											119, 47, 40, 185, 27, 45, 130, 40,
											12, 103, 23, 247, 183, 29, 234, 179,
											23, 42, 175, 207, 194, 132, 133, 131,
											27, 124, 56, 221, 77, 23, 89, 150,
											10, 3, 224, 115, 95, 14, 203, 1,
											105, 235, 73, 207, 147, 243, 42, 39,
											49, 192, 88, 72, 143, 175, 174, 51,
											24, 74, 173, 175, 75, 73, 185, 133,
											79, 21, 186, 118, 151, 71, 208, 52,
											9, 10, 39, 14, 155, 210, 39, 47,
											191, 192, 245, 122, 5, 149, 204, 40,
											221, 82, 213, 137, 22, 228, 16, 249,
											234, 81, 136, 204, 128, 200, 37, 42,
											167, 241, 122, 93, 172, 224, 5, 111,
											118, 217, 209, 200, 202, 193, 201, 192,
											200, 57, 62, 141, 49, 78, 215, 201,
											186, 25, 34, 13, 17, 178, 73, 49,
											239, 40, 109, 156, 176, 229, 25, 46,
											198, 168, 131, 17, 35, 185, 100, 206,
											13, 12, 162, 178, 29, 140, 249, 139,
											33, 72, 75, 107, 204, 95, 24, 63,
											161, 67, 232, 235, 196, 216, 109, 125,
											201, 21, 109
										};for n5 = 1, #V3 do arg = (arg*211+n5*16+_df)%256;n2[n5] = v7x(V3[n5], arg)end end, function(buf, i0x, rt6)local F = ((rt6)%256);local _df = ((rt6)*13+281)%251;local tbl3 = {
											61, 69, 73, 123, 20, 68, 165, 105,
											172, 28, 44, 70, 190, 167, 130, 198,
											124, 29, 117, 6, 234, 161, 135, 5,
											70, 180, 105, 132, 10, 32, 155, 129,
											119, 154, 60, 169, 15, 94, 66, 41,
											208, 49, 185, 158, 30, 93, 15, 211,
											83, 231, 103, 237, 3, 193, 184, 246,
											116, 165, 232, 178, 151, 31, 40, 141,
											149, 143, 212, 184, 93, 179, 222, 98,
											67, 10, 39, 141, 97, 22, 91, 86,
											1, 253, 105, 193, 215, 164, 70, 80,
											34, 234, 148, 206, 55, 238, 91, 183,
											227, 0, 39, 134, 93, 26, 106, 78,
											28, 47, 234, 118, 123, 128, 91, 1,
											157, 2, 101, 8, 37, 195, 201, 236,
											234, 211, 60, 26, 132, 60, 94, 109,
											225, 150, 94, 197, 135, 15, 124, 34,
											115, 99, 119, 241, 43, 92, 42, 237,
											248, 116, 241, 114, 180, 221, 68, 128,
											245, 141, 159, 124, 23, 56, 122, 38,
											94, 156, 221, 250, 52, 51, 84, 0,
											176, 5, 54, 47, 148, 191, 181, 146,
											52, 147, 230, 210, 248, 189, 134, 8,
											99, 183, 245, 206, 198, 115, 65, 187,
											80, 166, 246, 222, 11, 116, 98, 122,
											189, 178, 254, 90, 229, 238, 189, 237,
											118, 172, 196, 9, 102, 14, 102, 67,
											235, 210, 154, 32, 33, 79, 50, 220,
											82, 163, 53, 59, 213, 30, 83, 62,
											81, 27, 169, 23, 102, 11, 239, 125,
											239, 172, 227, 153, 72, 138, 252, 172,
											68, 101, 38, 81, 14, 221, 210, 110,
											98, 173, 203, 22, 140, 129, 45, 175,
											79, 215, 134, 37, 154, 191, 204, 37,
											97, 118, 195, 196, 17, 32, 230, 171,
											230, 251, 166, 201, 135, 116, 29, 40,
											24, 58, 183, 138, 90, 104, 144, 97,
											67, 38, 16, 156, 241, 1, 96, 247,
											221, 38, 79, 14, 0, 146, 108, 24,
											8, 247, 229, 5, 208, 107, 70, 97,
											10, 124, 198, 155, 30, 200, 251, 222,
											238, 249, 200, 111, 73, 179, 207, 66,
											126, 49, 174, 170, 0, 188, 30, 100,
											99, 253, 128, 209, 102, 239, 226, 251,
											97, 130, 55, 63, 153, 157, 46, 17,
											121, 195, 252, 21, 225, 32, 160, 198,
											199, 6, 11, 238, 89, 142, 154, 173,
											229, 229, 152, 71, 49, 198, 21, 244,
											39, 189, 206, 67, 83, 117, 104, 184,
											13, 248, 65, 207, 139, 150, 38, 25,
											65, 61, 119, 212, 5, 45, 26, 67,
											201, 26, 95, 128, 85, 217, 128, 68,
											154, 126, 186, 97, 214, 70, 145, 178,
											168, 226, 219, 215, 189, 231, 236, 144,
											150, 238, 208, 134, 173, 245, 189, 124,
											164, 163, 172, 162, 248, 148, 128, 193,
											44, 25, 216, 91, 123, 107, 41, 136,
											46, 62, 249, 49, 252, 12, 79, 135,
											78, 52, 250, 29, 37, 154, 50, 70,
											132, 153, 128, 82, 252, 226, 93, 230,
											53, 206, 3, 230, 165, 11, 169, 134,
											138, 216, 219
										};for v7 = 1,
										#tbl3 do F = (F*139+v7*16+_df)%256;buf[v7] = i0x(tbl3[v7], F)end end, {
										2, 729, 765, 127, 3183905516, 2428095970, 1064903772, 216914080,
										2256270559, 3424085490, 3557138506, 3557885898, 1662040853, 2912325847, 1327331224, 274158614,
										2559637069, 2684519456, 1450563948, 2247499371, 4137943728, 1879910247, 2819572104, 2005207386,
										1693195303, 2763785308, 2039427593, 3112100182, 1125087025, 4025187648, 1125217182, 3185386148,
										2600914285, 3580947801, 678650058, 1559305108, 3840855476, 3888078623, 3489306185, 2085545652,
										1463535313, 397831164, 1782308735, 1491715056, 1584812096, 1409993981, 2669878490, 3799923077,
										565472230, 3009335598, 2843396080, 686847592, 214705379, 2832956823, 3637560874, 3000646656,
										835698570, 3514251078, 3842119748, 2970536066, 4214608109, 1828650318, 2913317911, 112069000,
										1446953894, 2261070912, 128074733, 3266164988, 1701132893, 1670148777, 2452885704, 2327279775,
										2320715870, 3397872476, 1507314420, 2117078782, 1092262411, 3737436172, 835690666, 381908341,
										942542688, 1228144565, 840298850, 2341926238, 2912549424, 2914451614, 2823655747, 4068846737,
										2992571445, 1414977269, 2858325959, 7155211, 787691616, 1419542217, 2517703315, 2645137769,
										1603722303, 3313276568, 1562151070, 690833963, 1548062673, 2060151916, 3610829217, 696244645,
										1013255590, 535537163, 3444162223, 427354636, 4094266812, 2387754389, 3607303378, 1929601657,
										98219123, 2614667901, 3843188209, 2112033254, 3109210263, 3485578992, 1713363751, 911619478,
										3054891176, 1013767760, 4064075166, 2886590744, 1336926274, 3650131159, 1493272330, 2378490796,
										801745648, 2300409992, 1579567157, 1352491064, 2860472585, 3603070416, 3778534757, 3471941036,
										4149549214, 3990257023, 3325572576, 2653241577, 3165149445, 756883411, 2231603906, 1072649493,
										2484448353, 3071441168, 1397159114, 3391463400, 2283794545, 525893087, 1926682639, 3444352073,
										1868766539, 3363535264, 3017208267, 796271463, 2677807868, 3802592899, 2710484621, 2926435041,
										1038471975, 1312258522, 4184056292, 88018431, 1029871815, 882528677, 1287015860, 3137499928,
										3378323881, 3448842993, 1783748308, 1605972403, 212794699, 4078705375, 1147265531, 2753665513,
										3146352791, 1143621806, 1270541322, 1815588714, 110480559, 3942559992, 1839550645, 2814855588,
										2490274130, 3111635838, 61515
									},
									function(V1, kx, rt8)local tbl1 = ((rt8)%256);local _df = ((rt8)*13+281)%251;local n3 = {
											247, 252, 121, 207, 233, 213, 77, 249,
											105, 135, 126, 27, 126, 176, 105, 133,
											61, 179, 212, 130, 135, 169, 200, 112,
											197, 74, 119, 17, 46, 130, 1, 144,
											148, 202, 2, 82, 124, 242, 57, 199,
											26, 162, 191, 145, 125, 193, 0, 81,
											94, 51, 254, 206, 242, 249, 39, 16,
											190, 59, 198, 0, 217, 79, 113, 219,
											84, 93, 5, 6, 148, 185, 248, 175,
											132, 127, 92, 155, 190, 58, 102, 189,
											108, 181, 181, 23, 13, 9, 62, 162,
											3, 73, 134, 127, 150, 102, 203, 27,
											43, 11, 22, 32, 6, 245, 234, 43,
											221, 85, 108, 92, 181, 2, 127, 255,
											40, 202, 184, 164, 213, 171, 122, 44,
											83, 131, 21, 206, 41, 106, 207, 247,
											203, 242, 210, 151, 228, 241, 144, 189,
											168, 173, 60, 215, 50, 181, 93, 204,
											140, 162, 151, 235, 163, 184, 191, 245,
											63, 249, 84, 49, 205, 68, 106, 171,
											10, 169, 182, 75, 134, 223, 2, 195,
											182, 8, 97, 184, 105, 132, 140, 198,
											162, 19, 73, 219, 223, 234, 2, 170,
											142, 219, 68, 197, 10, 212, 218, 47,
											187, 110, 115, 13, 47, 203, 185, 132,
											223, 141, 224, 112, 152, 244, 223, 247,
											158, 7, 232, 64, 248, 32, 190, 230,
											82, 80, 105, 119, 153, 56, 50, 208,
											56, 46, 120, 76, 203, 169, 230, 128,
											43, 94, 115, 163, 166, 128, 110, 237,
											154, 211, 194, 235, 91, 102, 44, 190,
											177, 80, 186, 60, 249, 127, 36, 64,
											200, 118, 121, 217, 202, 113, 233, 167,
											34, 197, 66, 0, 168, 134, 121, 172,
											63, 224, 75, 227, 77, 111, 78, 99,
											119, 220, 214, 225, 222, 244, 48, 0,
											33, 192, 9, 164, 124, 93, 85, 106,
											1, 128, 177, 230, 229, 113, 67, 13,
											158, 241, 43, 239, 51, 19, 238, 78,
											181, 5, 204, 113, 249, 165, 243, 102,
											25, 117, 50, 54, 150, 35, 22, 216,
											177, 7, 26, 222, 52, 66, 224, 197,
											7, 106, 7, 110, 144, 63, 107, 143,
											12, 68, 43, 154, 168, 20, 223, 177,
											17, 219, 200, 247, 69, 219, 167, 150,
											124, 117, 155, 24, 59, 19, 186, 95,
											157, 79, 217, 160, 82, 77, 11, 164,
											84, 238, 219, 6, 247, 75, 173, 140,
											232, 169, 194, 194, 161, 9, 224, 218,
											187, 11, 101, 195, 12, 2, 124, 167,
											146, 115, 228, 197, 117, 1, 116, 147,
											139, 216, 1, 37, 123, 84, 63, 28,
											140, 143, 234, 243, 163, 14, 41, 3,
											221, 163, 141, 90, 202, 146, 166, 217,
											192, 61, 252, 234, 18, 146, 104, 77,
											169, 80, 9, 130, 227, 30, 193, 49,
											50, 10, 235, 169, 130, 156, 219, 186,
											217, 252, 113, 59, 253, 140, 196, 189,
											104, 22, 72, 43, 161, 242, 95, 11,
											236, 124, 249, 96, 18, 250, 15, 240,
											103, 222, 29, 252, 107, 144, 92, 255,
											223, 198, 3, 63, 191, 5, 3, 161,
											79, 189, 17, 233, 106, 95, 103, 139,
											213, 186, 139, 132, 179, 117, 242, 22,
											246, 54, 113, 186, 154, 101, 65, 104,
											167, 106, 105, 200, 128, 115, 59, 16,
											188, 80, 196, 142, 121, 78, 206, 129,
											168, 214, 237, 164, 114, 47, 8, 233,
											214, 244, 170, 22, 175, 93, 181, 144,
											130, 142, 58, 93, 153, 243, 174, 183,
											196, 65, 127, 154, 58, 164, 205, 194,
											150, 167, 95, 164, 254, 244, 3, 56,
											197, 204, 192, 79, 53, 155, 219, 248,
											112, 28, 126, 154, 122, 204, 228, 160,
											107, 33, 174, 223, 105, 62, 117, 28,
											48, 128, 139, 211, 33, 60, 53, 116,
											166, 95, 104, 51, 233, 3, 130, 13,
											70, 26, 177, 173, 125, 104, 43, 203,
											110, 234, 51, 226, 71, 102, 41, 217,
											70, 19, 10, 130, 154, 66, 167, 106,
											44, 188, 64, 6, 145, 74, 231, 59,
											240, 145, 175, 213, 171, 78, 193, 59,
											17, 113, 66, 13, 36, 11, 24, 77,
											120, 12, 42, 183, 113, 131, 27, 156,
											31, 134, 240, 113, 180, 196, 213, 28,
											196, 159, 242, 60, 184, 7, 174, 245,
											199, 253, 92, 177, 172, 230, 44, 201,
											92, 230, 250, 5, 234, 115, 212, 219,
											82, 90, 95, 198, 91, 236, 123, 52,
											243, 251, 192, 164, 25, 230
										};for c0 = 1, #n3 do tbl1 = (tbl1*163+c0*11+_df)%256;V1[c0] = kx(n3[c0], tbl1)end end, {
										1, 559, 637627464, 2062657414, 4199259623, 2631497520, 3569632023, 1306480027,
										323259387, 1796628407, 3307864324, 859513435, 881705771, 1674970222, 1418405699, 2344782131,
										3489646695, 1903996651, 2678804722, 3099450612, 1467041075, 2513041639, 2699238619, 1767248846,
										701246735, 4032113374, 3866848528, 1245786648, 588066894, 2769196475, 1713267059, 2295786102,
										1463568328, 4157921178, 464706518, 4091270917, 2230572085, 1357112893, 4002484904, 876366980,
										1406555502, 2649965463, 3344621261, 2314835296, 430759232, 499364712, 986479186, 1797215258,
										2392545998, 3586842293, 802750966, 1001122311, 1997491901, 2802077060, 135238473, 2737884381,
										847556130, 2421800283, 3818236637, 3397192516, 395564114, 2540113035, 3050386010, 3435032333,
										3234445428, 3989516010, 2847620315, 3624308954, 1578789996, 769075351, 2965649523, 3282780455,
										293027136, 3186017829, 2497422736, 4123159498, 2129370286, 502963013, 479787221, 4213486063,
										55787550, 4272652855, 3727373520, 3529775213, 2923860617, 1515102539, 3071343407, 2849638475,
										867755370, 3422243313, 1645799862, 4000388707, 1684608479, 537698591, 694126874, 2417963153,
										1365228174, 2981830425, 688566545, 2605070302, 783015150, 1517340855, 1838328628, 3384374190,
										21913113, 375999087, 2512176144, 626267532, 2441008973, 1906473063, 3248432680, 1092188451,
										2382120120, 4210492009, 2192733134, 4277247572, 3329121371, 2843752079, 840099795, 2763197077,
										3035947924, 1302523188, 2566531680, 1559331546, 1889926002, 3390927502, 1269809441, 1355531942,
										3628717385, 1803539332, 3388020190, 766096949, 1696982686, 830674149, 1564979761, 2410790151,
										1055732533, 2522033724, 3512201968, 1693267842, 1399057378, 16420835
									},
									{
										2, 620, 957, 193, 76641528, 409721922, 3223110025, 1832859688,
										2098933894, 1342376512, 967669038, 2038405069, 1126737166, 2946002261, 3161867058, 4238131375,
										504483221, 1446079629, 102672817, 3582676012, 264201800, 357230645, 3769804039, 3485720708,
										2019249859, 1938145158, 2390266375, 466066462, 1077086272, 2235176907, 2073504441, 1231513713,
										2822430373, 1174979186, 2320779284, 2892038919, 2609502377, 977981379, 3277193552, 903427044,
										1724834840, 4162261491, 3884029010, 320052729, 3250323365, 3171012149, 2423118770, 912237544,
										3166655466, 3175878269, 4221596050, 2733468276, 672515878, 3799788663, 3226795323, 2113231713,
										2321524103, 1737781615, 1075412136, 2683419575, 2647914090, 2210308099, 1109660561, 3083860914,
										2930629718, 2500498461, 2939739474, 4097825157, 4124569581, 3779849700, 1125390012, 2685929486,
										3347738668, 2377163478, 1681740029, 2859725364, 913804960, 2660174824, 2067074832, 1906300974,
										1473506662, 2947766646, 1212076107, 1701002790, 2357934624, 2195980718, 3604187427, 2061685475,
										3435588155, 1480140186, 972035692, 700670054, 932144204, 3856753273, 3564007850, 2346074194,
										2874030630, 778606224, 3483102722, 1384063648, 517364748, 3230158053, 3072296314, 912517978,
										4175971882, 112662876, 1886176189, 2777319134, 712411511, 3434841564, 1141222526, 995303155,
										2532528087, 2536572200, 1846202832, 3962154144, 4280194232, 3801126640, 3192036354, 1086943738,
										2220224726, 1158861538, 1075460894, 364749864, 3032578468, 2447397557, 563003061, 183123417,
										3622261696, 2507407526, 509454648, 3369824357, 2494269884, 752079867, 458852171, 3402018297,
										2495100647, 1179738024, 377409193, 4231132721, 3692853030, 1780488871, 3737978909, 4246387880,
										1126847191, 2433820537, 1810451695, 644203176, 2876427191, 2234254238, 3559116938, 1226112033,
										3993985585, 2412463637, 1870361644, 4033900786, 4183817613, 1680352262, 1935486662
									},
									{
										4, 69, 28, 45, 243, 168, 193, 78,
										185, 109, 100, 113, 212, 186, 55, 164,
										21, 239, 168, 160, 62, 88, 184, 228,
										106, 189, 3, 137, 204, 193, 255, 79,
										217, 241, 170, 146, 32, 244, 27, 129,
										246, 105, 67, 247, 95, 45, 5, 84,
										181, 36, 127, 187, 12, 147, 28, 89,
										98, 28, 123, 51, 236, 199, 5, 185,
										182, 210, 9, 3, 182, 34, 84, 27,
										131, 141, 176, 18, 238, 98, 88, 60,
										109, 138, 133, 38, 197, 100, 173, 52,
										232, 57, 155, 120, 39, 238, 87, 32,
										120, 229, 221, 209, 89, 4, 158, 74,
										208, 50, 64, 101, 20, 216, 101, 233,
										9, 230, 186, 60, 39, 0, 187, 4,
										86, 164, 255, 103, 99, 78, 114, 246,
										108, 201, 60, 231, 42, 221, 189, 33,
										15, 141, 38, 235, 205, 93, 67, 82,
										219, 52, 252, 124, 197, 117, 216, 115,
										70, 206, 166, 240, 107, 160, 70, 117,
										7, 90, 18, 105, 112, 59, 189, 37,
										200, 95, 225, 193, 137, 232, 244, 186,
										1, 207, 161, 147, 177, 199, 211, 167,
										179, 221, 36, 175, 119, 93, 53, 183,
										147, 165, 236, 158, 88, 118, 25, 247,
										143, 124, 1, 139, 193, 77, 255, 115,
										61, 108, 178, 128, 133, 12, 113, 110,
										4, 103, 202, 80, 142, 106, 150, 214,
										52, 58, 243, 173, 235, 213, 27, 64,
										123, 186, 88, 139, 81, 228, 211, 24,
										245, 192, 153, 24, 69, 182, 117, 83,
										114, 190, 20, 194, 23, 111, 133, 89,
										126, 209, 196, 21, 117, 159, 198, 24,
										179, 138, 61, 136, 31, 225, 17, 78,
										217, 63, 90, 153, 170, 64, 136, 56,
										232, 113, 88, 2, 158, 252, 146, 144,
										71, 139, 122, 229, 34, 178, 224, 172,
										222, 217, 169, 238, 0, 69, 24, 143,
										133, 2, 222, 133, 254, 87, 139, 121,
										189, 104, 178, 232, 82, 170, 2, 146,
										138, 3, 145, 51, 232, 216, 26, 89,
										191, 178, 194, 98, 49, 149, 38, 29,
										39, 38, 90, 165, 193, 137, 169, 81,
										241, 63, 132, 144, 241, 84, 132, 228,
										242, 166, 186, 57, 236, 195, 133, 127,
										132, 162, 92, 125, 212, 29, 123, 108,
										147, 188, 213, 181, 136, 151, 27, 78,
										7, 62, 51, 41, 251, 182, 212, 30,
										230, 202, 11, 109, 158, 189, 124, 49,
										134, 52, 153, 213, 16, 115, 42, 106,
										68, 195, 2, 63, 27, 185, 74, 215,
										100, 205, 147, 125, 67, 44, 2, 240,
										86, 109, 216, 18, 74, 60, 35, 198,
										114, 171, 59, 68, 138, 166, 82, 171,
										98, 106, 181, 29, 0, 0, 90, 138,
										252, 34, 178, 49, 107, 30, 107, 17,
										247, 242, 65, 149, 107, 170, 146, 235,
										246, 130, 127, 141, 108, 59, 122, 163,
										138, 207, 1, 46, 2, 32, 118, 80,
										27, 188, 219, 40, 164, 6, 107, 239,
										12, 192, 116, 124, 183, 80, 94, 249,
										106, 19, 237, 200, 175
									},
									function(n2, i0x, rt3)local arg = ((rt3)%256);local _df = ((rt3)*13+281)%251;local V3 = {
											147, 187, 18, 149, 86, 35, 25, 174,
											107, 230, 107, 217, 53, 174, 33, 61,
											245, 181, 181, 72, 103, 238, 181, 22,
											205, 68, 42, 13, 182, 59, 102, 221,
											164, 155, 178, 26, 153, 40, 173, 124,
											104, 146, 51, 242, 238, 226, 249, 118,
											75, 240, 214, 30, 240, 16, 162, 157,
											172, 236, 222, 199, 14, 152, 65, 239,
											109, 92, 252, 154, 196, 200, 27, 96,
											243, 154, 208, 3, 178, 90, 29, 184,
											133, 114, 127, 43, 182, 218, 195, 169,
											236, 110, 161, 204, 81, 172, 28, 125,
											177, 98, 3, 16, 69, 38, 1, 49,
											37, 170, 24, 147, 30, 94, 130, 6,
											20, 105, 165, 37, 151, 109, 55, 213,
											213, 40, 222, 76, 193, 246, 187, 71,
											237, 104, 247, 155, 189, 12, 105, 41,
											144, 249, 255, 202, 215, 117, 125, 19,
											224, 10, 25, 172, 103, 87, 54, 155,
											233, 119, 251, 208, 79, 146, 16, 76,
											44, 122, 47, 229, 18, 170, 55, 170,
											130, 148, 42, 154, 32, 161, 149, 120,
											168, 14, 247, 73, 224, 184, 84, 135,
											28, 193, 220, 80, 35, 81, 118, 69,
											34, 181, 151, 167, 107, 248, 106, 234,
											214, 142, 140, 195, 70, 180, 188, 252,
											14, 200, 51, 43, 189, 86, 112, 36,
											52, 120, 223, 150, 115, 49, 249, 30,
											148, 222, 217, 106, 117, 55, 131, 176,
											217, 237, 54, 32, 162, 117, 51, 250,
											188, 154, 53, 195, 232, 121, 197, 254,
											212, 64, 122, 96, 223, 11, 53, 121,
											251, 171, 109, 160, 231, 21, 157, 114,
											103, 231, 189, 117, 25, 238, 101, 153,
											165, 123, 254, 77, 150, 42, 20, 34,
											139, 29, 92, 115, 220, 246, 247, 128,
											125, 36, 167, 84, 76, 225, 168, 33,
											120, 54, 22, 204, 106, 10, 198, 176,
											65, 133, 88, 252, 76, 0, 171, 7,
											178, 120, 240, 11, 14, 245, 221, 254,
											233, 196, 249, 209, 60, 52, 145, 126,
											77, 180, 143, 198, 8, 199, 136, 193,
											118, 57, 150, 14, 129, 37, 5, 37,
											108, 76, 79, 221, 254, 83, 88, 68,
											200, 51, 20, 242, 160, 154, 92, 83,
											237, 180, 198, 59, 220, 230, 130, 164,
											187, 67, 3, 99, 52, 222, 163, 66,
											156, 174, 130, 54, 233, 80, 171, 173,
											190, 4, 58, 252, 205, 77, 155, 236,
											104, 193, 65, 11, 238, 137, 53, 129,
											16, 155, 94, 13, 32, 183, 113, 200,
											64, 179, 78, 248, 110, 170, 132, 201,
											241, 20, 129, 161, 90, 224, 69, 80,
											28, 113, 146, 158, 133, 168, 168, 159,
											159, 54, 54, 33, 126, 56, 49, 207,
											142, 73, 39, 246, 114, 214, 109, 217,
											178, 247, 105, 198, 97, 62, 251, 234,
											36, 30, 96, 11, 22, 23, 64, 161,
											50, 23, 204, 18, 89, 214, 26, 172,
											7, 6, 165, 42, 195, 83, 79, 16,
											164, 120, 214, 149, 255, 217, 42, 142,
											47, 39, 104, 130, 62, 123, 39, 37,
											99, 212, 21, 193, 230, 167, 50, 12,
											64, 5, 36, 49, 48, 122, 91, 134,
											67, 123, 246, 143, 227, 98, 169, 93,
											211, 226, 89, 102, 126, 74, 196, 124,
											32, 68, 184, 146, 125, 98, 153, 187,
											140, 15, 224, 123, 231, 166, 113, 173,
											139, 106, 17, 88, 20, 161, 255, 67,
											209, 82, 217, 76, 204, 30, 45, 97,
											151, 200, 66, 67, 24, 101, 128, 90,
											167, 177, 237, 90, 42, 23, 23, 196,
											94, 244, 74, 32, 60, 84, 66, 216,
											39, 230
										};for v7 = 1,
										#V3 do arg = (arg*239+v7*21+_df)%256;n2[v7] = i0x(V3[v7], arg)end end, function(buf, c0x, rt4)local F = ((rt4)%256);local _df = ((rt4)*13+281)%251;local tbl3 = {
											32, 6, 3, 152, 87, 45, 120, 245,
											106, 239, 57, 19, 31, 57, 128, 185,
											99, 174, 70, 86, 252, 20, 94, 1,
											67, 202, 190, 5, 30, 140, 90, 5,
											30, 193, 19, 118, 66, 216, 58, 168,
											216, 120, 208, 248, 107, 21, 140, 8,
											225, 186, 23, 252, 47, 120, 87, 68,
											242, 106, 57, 140, 197, 198, 69, 145,
											205, 140, 242, 244, 31, 243, 236, 231,
											151, 127, 171, 252, 213, 70, 147, 233,
											178, 153, 229, 24, 145, 189, 126, 57,
											114, 178, 167, 229, 91, 51, 207, 169,
											141, 249, 53, 126, 179, 112, 7, 119,
											248, 249, 50, 12, 215, 59, 173, 156,
											107, 97, 11, 138, 196, 146, 152, 25,
											63, 215, 174, 189, 124, 141, 107, 246,
											161, 116, 160, 29, 254, 174, 179, 191,
											62, 208, 140, 84, 123, 230, 6, 244,
											154, 94, 11, 45, 12, 182, 150, 86,
											70, 147, 45, 69, 59, 79, 214, 188,
											103, 143, 203, 136, 65, 224, 140, 236,
											41, 130, 116, 78, 58, 18, 222, 100,
											74, 167, 82, 204, 70, 156, 169, 218,
											172, 53, 183, 130, 146, 159, 56, 228,
											237, 142, 140, 21, 167, 138, 240, 62,
											227, 119, 106, 243, 166, 67, 221, 61,
											26, 50, 139, 246, 212, 16, 66, 15,
											3, 75, 103, 220, 225, 61, 77, 14,
											1, 25, 103, 105, 11, 145, 111, 213,
											96, 189, 174, 47, 225, 216, 96, 226,
											197, 154, 235, 6, 228, 241, 20, 148,
											69, 176, 65, 235, 221, 90, 201, 237,
											121, 145, 151, 108, 88, 27, 37, 194,
											61, 168, 219, 142, 199, 240, 96, 226,
											28, 50, 58, 78, 118, 174, 89, 39,
											26, 241, 110, 39, 134, 7, 173, 76,
											47, 131, 84, 120, 247, 25, 42, 167,
											135, 216, 23, 0, 119, 186, 120, 27,
											134, 179, 57, 200, 171, 72, 32, 114,
											39, 47, 8, 163, 80, 62, 53, 107,
											29, 244, 97, 134, 46, 171, 32, 26,
											190, 249, 230, 251, 15, 166, 87, 126,
											103, 191, 174, 196, 32, 170, 166, 249,
											110, 65, 206, 199, 214, 211, 220, 67,
											100, 143, 130, 72, 72, 182, 207, 186,
											102, 14, 174, 89, 78, 126, 176, 103,
											212, 196, 197, 75, 157, 28, 247, 107,
											8, 215, 219, 122, 220, 246, 181, 73,
											193, 59, 199, 193, 250, 225, 129, 229,
											77, 116, 8, 168, 68, 68, 108, 4,
											100, 188, 138, 32, 198, 223, 210, 66,
											177, 214, 97, 127, 62, 212, 222, 98,
											171, 113, 116, 228, 54, 145, 239, 200,
											235, 194, 207, 75, 249, 208, 35, 92,
											177, 32, 80, 23, 111, 102, 234, 249,
											55, 140, 73, 135, 158, 35, 164, 3,
											242, 9, 64, 90, 95, 98, 36, 166,
											130, 83, 108, 44, 115, 35, 97, 138,
											216, 44, 224, 134, 191, 11, 35, 99,
											141, 42, 241, 104, 204, 52, 14, 145,
											100, 130, 107, 34, 22, 106, 51, 182,
											219, 98, 151, 112, 221, 145, 85, 52,
											93, 71, 102, 199, 156, 176, 118, 97
										};for i0 = 1, #tbl3 do F = (F*239+i0*23+_df)%256;buf[i0] = c0x(tbl3[i0], F)end end, {
										3, "+b\180\233\142\189\201\023\206\209\197\224\182\250\211\243>\144\1951\199i\139Ec~\025\222\153\176\242\130,o\024d\237\136\025\162u\002w\000wf\214\220\029\128\253\229F\235_\254\249\135\005\0255\232\236\136\161\165\139\139gX\003\221\172j};\244\002i\002s\030\216\199\129[\253\034\189UO\232'\029G<|M\163\197\1839\130q\235,\005<\018\152\219\1595<<O&\249\169\016x\251\013\024\144\184\1577\135jm3\236J\014(\008\179\191oY\168\253l\230\027\004\177\217\184\171u\012$_\001lX\238\141h\156\240\007\161\1678\131+'K\1607\025\176%\166\152T\162<\129~\132\209\171\177\247\016\127\152\200\032\032N_a\026\222e0\018{Y\192\014\029|\007v3\219\196f\177xD\02080\011\1918b\1801\229\022\231\141\160UY%*\239\173\208\148\155D\173)\247\010\013_\249]\012\173\0112\236\251\182\224\215\194\208\162\170O\001?p='\0086\241\200\014\006\227o0L\177r\175\03485\015\027\144\219c\034B\158\184\134\220\187\223\225n\186\250\252\157\132\181}Ic\133\137\202\137QMei\241\208_\253\187P\030\213\000\200\177\020\027\130\176=L\234[\206\177\237\141\255Y\231\174GC\213g\139]\173\190^\017\005D/\215L\152\237\169s\198\251\231\020\249\001/\021\198\2477Y\011\015\028\181\204\203\206\1792X\218+Y\2268\021\026\240\250\203?+;\185$>\000m\010.\141\002,U\000*lG\138tH\132\214\168#\186yT\218\184Go\131\234@f\198Whv6\194R\004\027h\152\176\188\202[:\149\139\213\188\131\233|\186\146\149\160G\210\128\251\014\196K\178\027\129\180vt>y\237\128\023{\188\230NP\131\024\012_}\176\156\161[\154t\180\250\023\1483\175h\024"
									},
									function(V1, jx, rt6)local tbl1 = ((rt6)%256);local _df = ((rt6)*13+281)%251;local n3 = {
											91, 220, 76, 244, 153, 71, 83, 218,
											111, 80, 121, 136, 165, 34, 237, 182,
											139, 151, 195, 228, 152, 107, 173, 72,
											205, 1, 77, 144, 30, 131, 218, 105,
											113, 225, 30, 67, 254, 23, 24, 4,
											30, 60, 34, 11, 145, 1, 210, 249,
											111, 224, 13, 49, 12, 99, 21, 139,
											107, 162, 40, 7, 173, 122, 145, 245,
											68, 233, 160, 149, 31, 50, 164, 78,
											173, 69, 33, 66, 82, 167, 182, 203,
											241, 203, 247, 235, 1, 1, 240, 167,
											210, 254, 212, 43, 201, 44, 118, 68,
											82, 71, 229, 43, 125, 137, 192, 70,
											39, 220, 218, 207, 98, 12, 233, 220,
											124, 79, 177, 30, 6, 252, 12, 39,
											67, 172, 192, 8, 2, 131, 115, 130,
											217, 63, 169, 154, 28, 42, 62, 91,
											234, 117, 113, 56, 157, 227, 255, 192,
											197, 66, 0, 134, 213, 238, 229, 209,
											99, 58, 199, 97, 218, 229, 197, 55,
											193, 227, 16, 249, 55, 28, 69, 202,
											198, 131, 42, 172, 236, 2, 114, 192,
											171, 134, 21, 89, 88, 116, 118, 129,
											194, 230, 208, 246, 142, 125, 114, 164,
											88, 86, 95, 130, 141, 221, 54, 45,
											212, 137, 105, 86, 240, 110, 13, 36,
											166, 156, 186, 75, 29, 125, 193, 180,
											253, 204, 52, 25, 68, 205, 56, 247,
											214, 161, 173, 2, 116, 67, 245, 104,
											214, 193, 67, 151, 253, 126, 153, 74,
											208, 68, 213, 110, 214, 40, 233, 166,
											172, 107, 116, 180, 214, 255, 159, 252,
											132, 71, 148, 68, 77, 14, 203, 163,
											74, 104, 234, 171, 59, 111, 178, 171,
											110, 152, 66, 164, 207, 225, 108, 152,
											100, 100, 200, 163, 244, 192, 226, 113,
											21, 116, 103, 68, 230, 175, 160, 16,
											172, 140, 85, 87, 65, 81, 1, 85,
											201, 56, 107, 146, 57, 73, 70, 150,
											172, 38, 162, 47, 52, 104, 148, 66,
											18, 15, 188, 113, 99, 242, 215, 30,
											247, 166, 130, 105, 168, 24, 137, 53,
											135, 115, 59, 3, 91, 73, 118, 133,
											242, 70, 116, 52, 59, 217, 75, 158,
											234, 177, 188, 41, 117, 255, 37, 141,
											4, 29, 127, 210, 73, 189, 104, 220,
											21, 157, 166, 210, 239, 52, 247, 135,
											99, 105, 57, 14, 14, 201, 231, 144,
											118, 164, 227, 223, 213, 162, 195, 45,
											114, 188, 37, 113, 0, 216, 235, 226,
											251, 117, 247, 111, 137, 160, 252, 237,
											137, 31, 232, 232, 164, 10, 112, 200,
											189, 59, 144, 79, 234, 173, 223, 197,
											43, 182, 64, 84, 165, 43, 215, 210,
											165, 235, 30, 156, 61, 242, 72, 13,
											62, 141, 168, 224, 255, 18, 163, 161,
											168, 57, 145, 201, 147, 36, 136, 170,
											247, 195, 80, 151, 12, 160, 203, 137,
											48, 102, 84, 45, 253, 28, 217, 210,
											75, 21, 170, 86, 186, 112, 117, 87,
											127, 71, 58, 185, 214, 42, 82, 248,
											150, 126, 43, 74, 73, 62, 94, 102,
											127, 93, 43, 199, 48, 171, 40, 152,
											45, 247, 90, 100, 93, 43, 245, 24,
											150, 110, 219, 211, 211, 244, 201, 194,
											85, 38, 30, 234, 61, 17, 229, 202,
											146, 112, 187, 125, 120, 125, 189, 165,
											146, 154, 24, 12, 121, 64, 86, 222,
											201, 194, 93, 87, 23, 50, 57, 119,
											251, 167, 218, 60, 184, 147, 250, 45,
											3, 69, 105, 153, 35, 254, 200, 94,
											174, 57, 56, 31, 221, 149, 14, 26,
											160, 155, 15, 255, 10, 252, 208, 151,
											71
										};for k = 1, #n3 do tbl1 = (tbl1*241+k*22+_df)%256;V1[k] = jx(n3[k], tbl1)end end, {
										3, "\012M<\141\239\228\167\157\013\250<\245R\152[\174\217\190\253[\162&\133n\238h\162\024%a\157\232\025\010\137\015Ga;\013r\142m;{\250T\135\202\197\224\211\030\032\181\243a:P2\167w\1752w\027\012H!x<;\173~\142\163N_\248\223\244\230\186\224\010i\154\202\145$\178h\009\169\225\238.\166\1445\200zS6\2449\230\1838\019\192\235X7\008\0292m\187\240\187{\0009\018\145\174j19\227\016Z\216rjH\175ab]\180XQ\186_d(8\244\215\209\180$G\018\092[$\248\005N\131\211\210v\206%|\162\198\154J\211X\092\001Y5W\0180\020\246\128\224u\168\192\135\011v\181%s>\205t\164\151\196\011\139\222\221\1391\215}\219\021\2206d\027\165\025|\132y\166?\156\144\224\003\007-\177\153\176\174\213V\154\247\143\139p9\003\157\144\225\243@\031m\224\1538M\128\172`\220\017\150\234\241#F*\132A\026\181~\151\179\014k:\175W\243c%\183-UE\142u\231\007\228\180\237\191\151\185\208|M\155\025\151\208\017SMDk\133\237\233\253\232p\247\019>\198\022\005\229\013\227\2255h\1302_^\223.\206\006\248\012\2374\013\009\147\185\139\232\149\146\136D=\162\188\234\013\237\171\167A\025\129\026\137\192\214\027H{K\178L0O\211z[\022\165C`gTlM\146u\254\030b\251\147H\211\2193@\149\013'\200\182\171}f\143Nzv\001g\241k\152\226\193%\141\174\002\128R\156Zl\156\137\143\237\011\212<]\154BC\225Lb\208l8\002\160\135p\176?\231\024\222\186\092\133\166\203\022\184\159\214\173\254\249\136R)\162\012s\013B\003\254\197\181[\131nL\172\018\243\222\169\182\009\230\219\194\148\167\022\007F/XnbP\152R\249@@\154\236\019V\208$\149\020\155\219\249\002\189\008\233\1703\134\171\030\148x}\178\130b\198\234\213\128A\182"
									},
									{
										3, "!\210&\2162+\154W9>,`\211\242\241\135c\133F\205X\214-\011*%([\154tx\007\027\224HS\161\027\205\193+\169\156.\164MGv\229\217\178\2468\026\227\218xPy\156(\255\169\000\022oE\153\239\178rh\227\028\015\173\200\017\234(\135\156\245\164\186\166Y\185\206\034\181\143\252\220\0102i\183\134ft)\159\007\130EA)\153\018\005T\147\187bdx\000\141D\002%B\242\190\188\236\146\203\199qw\170\023\1364C\212|\015F+=ra\022\164\012\203\197\021VJrg\205t\197$g\163\031Wn#\165\020|\176\161d\139\134\172\181\154?\238`\001\179\016\253%>a\010\185\200eU\249\129\020\208(\136j\166=\207.\226\009\004\175\002OZk\028j\247*+\163\014\224\248\229q\005~\165\151\219\2155\000\217\234;n\167\236T\255x\027\211\219u\233\201\140\145\214\165m\001\1686\034R\032\253\028\201\127\146\128\127\227C\176\200\250k\173\155$(\234\171#\222\190\205\225\133\009\186t{\178\151q\032\018\186\177\216\029\178R^\219\166S\185u\034l\194\245\155\008\014\006\211\193)\234\165\146J\2410\000(ZS\008n\034\146\193\025\158\253t\157\150g\144\013\221\208NF\253\246\185(\177vz\1912y;q+<\191\15194\012\031\217\177\000\246\141\239VM\135v\1882k\212<n\178\002\019Q\031\206\127r\181c[\024\171\238\1864\014\162\026\239m\221\213\168\019\006\249\149\179\239\132\255\218\190\016>\235u\249,?;\1993\242\141\212\146V\219\252s\170\245\167\1573\204\229\241u\2087\174\218$\020w\226bD\153\133K\141\215}\137\249K\018\227\243\165#\018LC\000\216\243\185\218\194'*\163\183\148\180.\187\211fH\250ws\134\001\211\134\031\024\006\208\161\231\254gg\174\253\192\149\254:\154\186yiz@\034zji\171\229`k\190\234\198\188\160\127<\032\139\216\225b\002\192\136\028\204\205\233#\248\216\013\241\034\227<\152\239\161\229'\022\243\148\011?\240'\128\212t\009X\174[\159T\254\135\160y\172G\232\163\218\017+\175_/Y\133\2326\003+z\130\017A\188\025\008K\034]\186D\017\207\240\188D\238\004\155j\158jR\221\023\214V\185\170\193(\024\137"
									},
									{
										3, "\180\148\172\182l\159\024\172\227\1612\019\002)2\178HX?\194\143\234s\007\231\242\145%\184\184\028\237\205\184\160\210\157\196\227\189\168y,\230\2065\205\212\255\011\196\148:\034y\199\164\237\139)\210\223\137\144dr\139K\002\154\220\221!~ed\183m\1884\212\134\146\235\139\009\230~qAML\254\009\162SZp\032G\242.\224\251\251hq\156!\221\134\133803\027\240/\253\018\014\174\140X&E#\005\237l\159\189\193\027\244E\158z\128\252\185\002\172\162\217|8\1530\201\018\135\011A.P\1978\139\226\015gO\219Qq\142\193\216[Yb\192\220\131\027\027\138*nx\186\006\014\092\129V\232fm\210B\014\010\168\17607&\018p\242\167[\181\154\149\003\240g\206YA\166\217P\170>w\2101w\160\016&\198.\168\239#\016Sn\133\233\001\001G\156\221\224\207\032\213\159\170\184}[\026\208\023\253KT\221\198\146\136x\188B\183\031\218\153T\022\249>\026w\164@\012\142\211\031\223\181\005\2425\243`=Lb\212\254\192\002_\137\132!O\221\030\186$e\170\193~\135\252q^E\177\237\252h\027e\174[\193\236p3\253\140\159\208\021\216\252\233\162r\127\199ub\003\156\252\029\255jG\156Q\010c\0228\1623l\013|\196\182w\027o\248=%\235l\137V\139&\209\140\234\136W_M?\151\175%\145\166\253\137\005\018y\017\016\223\200\139U:K(\149\0241~V\199v\160Og\245\206\236\192\032N\187\203?n\205\224\212\190\014\131[iU\160\153\161w\198^=-x\233\024\155\164*ee\232.\179\161^\208R\014]<A9\217+\205\169\135\250\188\129\243\203\208\196\239Q\176\208\012\155\207\1456\183\190\139\2472\149\244\222J\159\201\241\201\023C\202\023g:#\129\025\216\137\031\1599\034\238\006\225^LIC\011\186\026\020\020\129\225\026j\196\018V\155\226\201O\018\021/x\196\218%\004\006\159\030\181$\241\147\200\2122_/\185\175\218+\027\139/\184\010\232P\139\000\148\16291\139\225?\026\139)\017H\1859\142\184\191\027\190\0161\1907!Yl\238\175T\169\014\156\146\213\014O\180.\204\145\009\189x\232\219V\240J\238<\007v5\131\205\194\239\227(\155\024\201\175\016\136F\221]b\247\210\192\023\026XjA\188\231\200"
									},
									{
										3, "z0\230\203k\153B\004G\255)\031\201hr\253\011\222\034\167\139=\153\164=i\011\007F\150`H'@>\187G\153T\252b\208\164\229\166\135\005\013\221\251J8\008t\137V\237\130\182\024\018\163=\153\140zdf[\027\024\216I\128\179<\146\254\0027ua2H\166\176\004\212\173\134_8\176\237\022\011s#f{9@\188\017\219\157=#9\221\226\181|\237\131\242\246\168\255U\243\233\144fP\189\250_4|c\022eg\168R\213\232\249>\164\161`iJ\215\0228$p\168\006\245\180\186\241\183\214\206\199\013M\193\162\156\247)\183\150&rb\153\150\252\239\2105P\192\250\140\168F-n\238\181\242\142\136\185<E^\142\167j\153\223=D\226\145m\240\157\142a\028\205P\243t\196HA\235\2243,\136\028)1\139\176\202,mq\146%\199\211T\190\180\030\147J\158+\216\178P)\222\137W\242\193\176\184\226\205[\012/\203\249\195\223:@\253\146\234ij.\175\250\000\239\023,\246\211\034\155\027\216\186\019\170\168\235\162\242d\164\148\177g\002P\248mm\230Ff\188\196\162!\227\006\2465L\131\204\027F\135\127G\004\168\133\150|\134\006\179\187E\184tw\156\246f\215F\221\022\150~\034\197\170\177\146\235\006sy~\245s\1969\016\228\242\141f\186\163\135?\032\150\175WH\1864\240\1368\196\222\201\142\004\0260\010\226\154\214c\008>\005\131@\138#zi\150\154>\220,\1295Wr\011\175\204\136\009\214\219t,\213\014\0034\145\155d\237h\206\034d\032\030B\205\222R\012>|\030\137\170\158\233\182\127\190\193u=h\209Q\225\213\176\246\238\233\012T\020:\229H\154kb\243\238\224n\130\014B\233aT'\206,\2506\233\239\0059\153\031w\013TcL',Cc\229;\182ZYI%\168\247\147\026\193~\000\031\202\221_\144%\002X\129\232?+\172\168~\186\160\248\231\023&4\190=\001\209H$nk\245\229\245\015\182\214\224\251y$\003\200\023Y\023\226&\190\201r>GL\161\203\249\129\161\211"
									},
									{
										3, "e\225\137rs\253\197\144KU\171U\157\129\025q\157\027\030\189\161\186'\021\032\138\221\145reE\228\024\198oG5\225\176`\1433#q\2300\146\200\012<\151\163\185\168\228\180\018l\001\145\242\217\003\027\023\160\020\140\140\140\132t\191\217$\162\030\199\142\1724\164\028(\002a4\002\240\230Q^Ba\031JL`C\014hb\233\171'\145\026Ch\164\219}\199W\213.\028\2206U.\188\228\198gd\025\004\000\153\220\034]0[MX\092\224\223\183\141\170)sD{.`\138\225!U\186.\199n\134\228\252eb\168\176\023_\210kZI\164\146^\236\217\235\197\0277\241X\166\005\031@\244\006MR\129;L\159Y\141\179\015'\174\200\001\152c||\224\237\221f\004\007\198\166'\225\243a\024\214\0341\236A\164\18977\214\148k[\245\185\252+\2127\156>\138\212i\034\128\187)\1615\2026\226c\137?\148h\184j\229\188\023\092\151;LD\188\209\030>]\162\150\182q\164(\233\230\021R\146\193\032~\140\250\200\233d\019\034\214\014\215\030\029\166\156+d\020\145\130X\249n\031\219\231/\226\152\248\156\0194\011\001\212\249+K\174M\163!\242\029u\130\196\190\232\225\027\196cI\028x\202\237\2277\231\229\190\238\204\008\021cqR|3\253`\227\211\022D\154\026\132\179\217\022\208\207|\190\163\188\181\237;\199Oa\209M83\243\198)\237\171<\213\215\022\009\198\191\231\219\187z\032\0178\218\250G6\227\092\233\140J\229\005\011\215\251\145E\212\198\226\229\251\182\190;\215a\222\204&!\219\015\156\149\020\014)\255h\199\159\216<\020\013\163\231\152\217_G\034fO8F]QT\012\191\006p\131\185\0129\201d\181=9\019\220\158C\159\233\014\137S\239\195"
									},
									{
										3, "\148j\014\2319\152I\030'R\191cJ\135\194\145\248\017\249O\214\027\237\167\206\134\209\181\135\163\1650\179\237,J.\246\129\029\212\018C\188Rx(\231\147c\003\254\021\223\0301\026*\149\223\213\011\191\2088`\132\137\034\1987\029]\242\210\166\027\137\027\225\020V\222:\138\179\236\228L+A!\2286\240\015\143x\137\211\007\186\249/\186\213\020\201\133,\028\238)q\231y\200N\169\003\128\150\028\171g\225u\161\243\246V\150\180\166qMM?]\019\167\241\197\200\195BI\147\178%d~Dn\233\230?\223\220\032;\170n:\160g\249\174\255\249\177\026\019d\004.\160\219\128\249y\162\230\230\151^d?\204\017\144M\174\129\153z\235\225\151\229\213\137I#,;\032[\215\247\0031k\159\245\237o\253\160;0=\227\238\005\211k\211/\016Rx\215\152\181\131\002me\189e\193\024\151\013T\133\212\000\231\174\198\141E\025\2215a\028<\172\144xN>\222#\171\255\132\197\195E\005\207\014\222t\016A\160\242\184\184\092\181x\030\214\217o\028\252\134\018i\226)z\174f&\143h\0294&\224.\144\031\139w\185\1678\030\215H\158>yr]\177\024\244x\254\201\004\157Kz0\015)0+~`\217\160\251q\144\032\1564\155sj\169.\243\219c\168\237\190\2384!\158\0233|\155\140\181\204\200\136':\031\237<Zqlnw\188\204\155\214\224\215C\002\254\006.\142\004\139\092\217v\2281\030\247\236\140\219C\210\131\161\149\155\254\201\241\016ei\152\137\172\232\160\162\151\205U\159\147\166\164\022\154\144\218\198G\244\196\154\027G\150u-\168\013\230n][\161\231P\230o\253\235\249\219\005\241\133\131\184#\026\128\006\181z\164\150\248\003+\218\177b\207\013Z`A\168\199\131[\1898<\147j\220\012\159\185(zb\214\172&C\007\180\251\193\183UG\224!\157\200w#\142\016\208\254\139\228\246\247\250\034\028\146\001\020p'\154J\252\215\030\219\237\188\129\196\194^~\236\233\231"
									},
									{
										3, "\029\192\184\218(\217$\255\200\247\199\034<\174\183i\202gu\190X\138;\032\012\227n\165\147]\164\196\016\000\203\153\136|\209\131\240\135\229\212\150^m\199S&\244\175\211\156\2290\155\2511W\001\004\003\156\193OT\154\143\228\252\222A&\150\030}\022\234]\247\222\171\204\187m0\227)3\215hp\152\008w\008\216R\240\221\183\021L\161\006\012\008\170\196\010x\182\135rm\131\128\176*\172U\240QX-O\232\0010_]\142#\142\129\028un(\249O\147\226V\198\202h{\021\197\226\027\217\196@/\238\034\212\002\206\182\238L\009\248\167\162]+\247\028\197\254C\014\246\134\145\145\163\130\131,t\179\217\228\004\130a\252E\222\193L\165\175\2271\241\209\028\017]}\238\223\248-\140\127\130\208\030\128f\003\253/D\004DD\219\136;\213\158t\019\034\028.KP\217\174[\144I\182\017\010\013\170\164\193\139\160\237\004\207\021=05\176\129\240\181\229\015\0155\129,1\187t\211%\198p\177b\168\030Z\207\209\182\029\027J&\146\212\1338\158\012\250\215\198_\233H\131e\248\212\178\213\005\250diq\232\181\157\148b\238\133\243\175\195)$\254\152\232\154\152B7w\232\187g\186@\149w\195\239\2167g\204\024\019\248U\207\146I7\222\181\216\207\026\240\234\173\196\220\188\207\220Q\235L\157\236#\143\173\2214?8\169Z+\025\186\184I\206\016H9=\000A\187/\154\177#C\130cr\017\239\004\143l\166\197\227*pi\246a~.\016l\131\136\142\176\135\158\131\165)\230\189\159`l\238\163(+f9\013\172\195d\207\150\006\006\198\240/\167\162Z\215dQ\210\127/\092\178=\128;C\222z\176\135u~\139\207eb:\001\004^\151\131\237x\013\182\167\127#\234\249\179/\135\022\179~\157\019\023\142\22477;m\212DN\178bD\221g\140&\220\176\223\181\135\239\169\178\178\228O\178\141ni\221*\2184\178w\134V~"
									},
									{
										3, "\199g\182\178YL\227\013\2179&\179\006\138\252e\144[\194yLpi\223\139\148\128n\159EC\007\004W\138\159i\161\237\011\232\181R\235\029\193\223O\002\017\168\1851\133\167\155\092\198e\248q:\229\147!c\229\159,\004\225\135h\167\014\000J\2253;\225\191\242+\010\210\009x\026H\200j\178\004\254,O\133l'\200\255Nj\007\183\161$\136\179D\221{\154\185\024\219Zjj\255\207\166\229c1+T\210\1895\228p\240\196\207\136\201\241J\156>\221X\204\143\209\232\021\018\244\179aB\218\223\206\238`\183\003N\254\016\020h|\152\127\1938\2017!\140\162\251\134\213\166\021\175\140\027a\255\216\002^\011\154w\2308\194oQ\205\198,c\211\241\228[\160\186h{\210\174\167\167\034\022\011\194\183\138\213gCz\221\187W*\007\155*I\220+\024\174\185\190\190yO\142\146\004\217\012\203\195E\184p\024W\171LF\029U\196\027\029`V\245\220\242\031\173bn\253d\209)\217\154\223;\215\173\148D\251Wnh\188f\240\020\239\255Z\240\180\000\136\230zy<\169\201\205P\208\2517&\188{f[\250\022\010\137\186\020\016\169\180$*\203\242\133\233\254\020Qh\167\024Dl\236r\223\201's\143\148\1748tN\226\248V6\249\195aT\138%\248Gn\034\223\012\007\151\173\239\174\195\241/$\178\183Um\135\010\015\247\020\156^m\235~\254\160\018\163\131a\169\156\011\137\130h^\214rG\031[\146\138I\162\002^\240\231\147\215\129\004\198*7\2434\019\174\177\139\016\128w\143c\206\192S7\026\164|\175[\202\180\145O\249\000G\217y\130\246\238)-\192\217\223\211:\150:\252\253\228;\026Ci\242'\240\0062\191(\196\032#i=\193\128\092\220\154\248\223>\205\009\028V\225\017\207]\169Il\225"
									},
									{
										3, "P\222\200\011\032\223\247<\177\013a4\197\189\172\231\247\212\182\246\029\247:k\149\023\217\236\025\244\010z\215+\019\138{\004\190p\007\021\194*\159#2\010\229\236}w|\173\013\129\224+o}\245\252\157\223\165\030%\230\000\152\140\024\2495Rj\0316\020\155\141\193\231\197\144)\026\225\136\202z\179\228AO\207\183\129\141)/\145\132\241!\004\008}d7\185\179\174\178\195\2419\235\1836\018\167y\162\235%Q\027'\032\137\208\022F\191\198\017\009\246)S$\180\244\215Z\193\205\157\158\024|\196\1849Yg\186t\024A\181\222\138\249\251\235=\186\2213/'\127u\180\016u\176\173\183d\0218\207t\031\194\025\249\196\206\130/\022\129\184\127\254\190x!\130N\242\008\211L\194\006U\008~\023N\181g\212'\030\177r'\030\165f\193y\129vhs\141\005\135\144\182\028\204zc\1888\161+\253\128\145\237\210Aa\204{g\142\1310\145\174~\184@\246\132\181l\197\025\020\198\025z\0178\134u\173}1\1659\148\003s\217\177\167\217\216\241mi\021\010\015\219\172n\133\007\216>z\156\233t7\244\196a`\139\132-\189\244\203\214\031\165Dm\223>\184\239\164,%f\173\136\163Y\217\251%\143\211\244j\165h\014\225Q\224\013\144QY\179:\200\223NK\253\170\127\178\223\127\232z\142\019\182\171\149\024\010\206\188\132`\019\013-\242i\231q\233\187\127\008\252\216@\186/Z^\153\167\237\129\000\213e\146\228<Ox.#\240d\167\235N/x6P\158,\132P\242\209\225r\1620\172K#\024/\1783\127\016\146\007\000R\215o\189%O\176\212\019\224\136\215G\235\146\200V=F%].k\008\187Zo;\245Z\128\240\208-$\003\131in1z\250\173\132\006NF\181\216\253\005W\138\190\219\199i\221uZCy\167\034\197e/\021~\200\184\249\150\183\182\022\217\148]\192F\131-\204\137\190-\025e\0056\165\144\239kd\003\176\244\139f!-\226i\213\142\245\144\235\140\003\006\221\251\006\243\136E\142Eh\232\175\024\008\199\234\158\030Q8\006\184\129\017A\000\134<\137\212\221t\143\192\246~\148\167\187+\253"
									},
									{
										3, "\144O\159\006\127\196\189G\242\222J\199\016\004\138XN\027\157\018\011\179\164/\134\139~\139\164\227)\140\026\127G\246\203q\189\015\254a\156\189\025\196\028GG\205\012\183q\192\200\150\173\0076\252\216\189\244\241?\171\233\190\010\159\252\190\161\199\012\232\190:\140\232\224Z\019\1820\235\231\006\012^\002\148\197p\234\159\192\029}\132K$\003\255\141\127\199\239\187a\159c\203\161\031\148o\180\203\156v\230\221\194\009\1820\232\194#\173\1665\219\181\141w\218cB\209\223\203tW/k\244W\169\215AL\148\1518\137Qm\198\191H\194\026\251\235\197\028%`\132\151\010_\159}\129\029\225\230\166H\167w\247\195\151\184\008\156\247-\247\003t\207s\248\138\013>X\220\142\003\1422\132\195;\246\164\172\017!\213[\168\244\207\178t\011]\027)\209\021\0155\197on\199\030\245\015\034\135VM2\025\154\220\202\233E\026J\008I\209\147\029U\219f\172\199Q\190m\189\174\230\218\205\197\187\176*\009\158\218I\224\027\205\157\241\027\030\178\202\1976\1928\246\151\028\014E\237m\0169\171\205\021\233\180\1896\017=\235\005O\196K\142\148\130<+O\2381\0070D\233\231\163\210\228\226\192\152\020\195Z4\188\211\197.\188\241\137\017\173\214\023\235=70\229\012\205\2162\157\185\249X\249\170\028x\190\219\190\187mMA\170\247\244\248\134\163^z\176\169I$\193e\227\239\029\232\172\028\031\223\194\134\225\191\220Q\221\234\002\233b'!<\155\165\169\018\146\016\157R\237\147+Z\016\014\245\151j;~B\129\191\228\001\214\214\140\216\028\135]\183\027\029\244\206?`'9n\187\164\030G\017nP_\010\161Z+\014\217\2531\217\208\198\210s\134z\166\170\006g`\254\237\163R\004\1369\197B\002Zn\210\146\201*TM0\020\243\144\137\011p\229e\175IF\197\164m\166U\223C\211\092\247k:\198$C\002\026\214\021\031\001N\092y\132u]\233\215\014\251\228\030\179\2422#\144\163C/+21\185\207n\016\149\223\157Oz\155\155\135_\137\169>\226\015R\182\2420\226\217s\237fR\169\173\217\245A\1523@\213\192_\216X\184\135\162\018<?\241\153]\186\243l\183s\019\214\160\167\191\218\174\205\092\179\161\010\014\029[\157qx\011\203\213Z\003\210\242o\027\0012\239DM=\231\145\010'\163>p\249\002\245v\148P.y\148\171rW\188\215\147?\183\185\182*\184\165q.\022\192\136|\1621\198\020\127czO'\172b\250\236\132\211j\157\148\1862f\254\158\133\237\001\206x'\137\161\227\131\197\149\145\129\226\019\133\188>\175)\218=\022\092Rz\232\204S|\021\186\239r\196\009\241D\1711y(\133\205\206\180J\161_cl\171\151\021j\021\133R\152\025,\146\009\200\027BG\197\186\131\034\204\224\250\220.N\237S\1435\0027\135:\212*\233\208\251"
									},
									{
										3, "\153>\011)\011\023\207\230\011\029\249\197\175;'\161]/\170iV\135\165&\246b$\190\151\2393&\028\132(\020\215\018\003g7l\192\169\129]\161[\185(\003x\187\000\032\028\005\215\170|\092\022\191s\149'\205\249\233e\031\150\031\011\034\021x\217]\191\032I\031k_\251S\198WWz\137RX\001\146\025\235k\129\211\193\159<\209\128\222\008\150\026\132\153/\160\004|X\251\207\198gv&\027\245rY\016\250\006N\147\181I-\131\250\246\027\000&L\001\030\140|\219\152\173\206\010\242\023\170_\002\011\023\171G\028\204\222\177\248\131\181\140\250j9\220}:\243\023\001EA\248\169\170\252\194%\202\028\134@\224\030\199\188\015kCx\217b\230\200\237Z\236k\171+\136v\220$\173\008\027\185\188Xp'\179\192}\197\003\142\194\251H6G\157\153\176M\229\184\211\209M\254\155\163\227\158\129\177\206\131\165D\221s\002\144\029\2134\234\012\236\205s\210hPXHo\024\218l\193j5\034~\173\175-'\188\164\189LP\025\020EL\152|\190R\195\173\163A701\231\232\201\239\149\245\2058\205\134~\165I\219U\020\131u\129V`\029\231<O\2470t{\213\173>_\167\251\140\192\223\021\021\172i\229\148\201\158\193+\242\160\190\141\013P\220\180\228\153\030~\187\172\170\003\164\225\029\217\170\014^\1596\133R9\153\005l\092\153w\239\165\156\149wMC]*jCx\203>d\214\0081\234\135\192\133~\152ht\128\251'\179u\226\153P\2205\231\162\164\022\222\004\181</\169\236~\200\193o\1365\253\236|)\245\170\202\208\188*gqR\006D\220iM\164\016\158\202\162!{\212n\180\031Z\182\184\177\003t\223\219\213];l9\133\202\136\249\176\224b\191\143Q\227\092\211\208S\137k\243\230\202\171\168\189\195\214\217\170A\180\012\006\209\210\201\150\143\209\028O\017\232~*\172q\139g\141\193\016\170\024lm2\182\252\211\011c\153\203\198\018\187\136or\167\149\230\200\166\214\133;\152\193\023yj\187\227RL@\246v\131\196\227\161\204;\199\143\157$\254&C\030\015\153u\003#"
									},
									{
										3, "\015}e\230\197\215\199\215\202e\237J\031\2428aGP\1994\147\160=\163b\022s\184O\164\219\139\234\026\185\159\028L\010N\134:X-\245X\012\026\156w\184B\153=\193MC\234\153jo\179\158\143\201\129\225\167\217\034\212C\004\246\130\145k\169\020<\186\026\166+\205\140[V\132R\002E\150U\213\170w\002\154\186\1888CT!\020\237\238\187\030\155\216@\190\167\224\152\191\134\017Op~k\207\166\232\132\193\192\144^\142\214\183\134\201\159R+\174K5\148\018\250\176W\149\255W\024\165\224q\139M\180\201\192\253sa\009M8\203b`\171m\127bp0N'a\130\225\178\007i\134\189\178\149\138\128\220\219\236\224\192\233\144\016&!@\192D\191\182\217\241d\1590+\214x\151\189q\129\019\2418\092&?\188Kb\146\000\205\145\222*\030\204m\224\203^Xf\203\250\015!\185\163\034}\142\003\000\247c\184n\132\174\200)?\186O\149\027\130H\219\153P\159\200\242+\161^y-\180\191\146\010\025\011\135\000k\241\249;Ml&\129\1872\165B9\131\130Y{\193\133\218\026\193\135C\129^\013\174\163\230:~,r>e&\190\252as^\170:~-\206\242P\2335\179\221\129\031\180\004\016\194\0005=\130[\190\248\030\210C\228K\226W9X\253\2432\0290z\228\171)I_\196}y\004\194\031\009\186\137\222A\233\242q\134)\030\218\034Q\223\026\183\2117{\216\151L\225\165\247\140\181\204!E$\136\196\140mX\227U\009`>\192F\174h\137\228hSt\180\019\197\238\235H\011\237)\178\253\003\222769*\161\130\184\175L\147\213{\181\147dj\151gL\242\007Vv\007\226\197\140zm'1\218\005\177\205l6Y\246"
									},
									{
										3, "\016\176\160\011UZ\172\202M\166\181\189\245\030\130\217\131;\092\027\024`\175\159\132|\222/>T\210\136|{\209\220\216=\028\182\166\187\255\2291\030\219\0100\014\138\022\158y\157\176\186H\007T\233\146\197.\027Z:c!\142^by\250O\234\200\208\034\234\238\163\207\140\201!N\004B\223\149I\136>\219\234\211\158\234\025\211\233\231\147\196\2179\185\032\247\205\022\015\130k\146\136\025:\192\230s\023\179]\204\240\020\193\014\221\168sK`\027i\023\231\151\012v\008\193P\243\187uk\163\214\244*\188\181J\141{i?*\021|\012\021\018+\002k\000\132jN\221B?\240^\157\135:\151\202\134\153\232\146a\128\137PBbe\014\245:\030\007\023\133h\206\013\219\244\1480\208\208\236\158\235\131\180@\127\156\147\024\222\009\027\027\243\1303\186}\181\176\233\1875\185\202\004\245\150V\024\148\129\153\0088\216\2281\034\016\220\255?\193\014\183\224\138\142\182\156\143\179\153\230-\149&\192#\142\146RP\207\025\154\139X\139\2454\231$-H\019f#\005\162\2200\128\192\179\228@\015\250\191\252\210Q\136#W\220\251p\173\170\232}\161\156\011\031\006Bl\245\231:@\178q\156\217i\245\128Ik0\013\192\172#\221u\195\231\207\244\244\130\162nz\185$$P\226\154\236_\191\017m\249]\150\2412(\191\183+\018\017t~6\148\187\188\205&\162\017\021\157,;\246\172o8c\006:\007\179H\018\227X\176f\170\207t\234C\1990\223w\197m\180\007P5\021C\131X\034\199\161\164\022s\192\254\009y\135\130K\140\192\141\163\032\217\186\017|\010O\212u\189\215=,\128!\011\141\237?\159\202m\005c\222\205/\158\230\189\161l\160%\023\032\177\218c9kHpd\010HT\205|u\031&.\195\183\237\010\178\159ZfS2$\092\241PS\144Q\147\210\015\242\021\185\211\168\0294\192\229\206\251\243kl9\157\138r\156\219UAe\149\250\032\012j\183\143\231_\174\028\131yl\156o\004\024+3\171$Bl%h\230\200\223\242Q\212\130\146'\028\236\173]\024\165]\243\030J\034\253/FtP\028\192D\188\021\226:\253\002\164\002\214\209\027\246_P\221n-\212\164\1675\229<\021\143\167W\216\160,C8\092[\032\197ak\026\220\218\204\225\156HC\134\151f\183\246\030~\246/\212\016|\238\155\138\195\135\022J\166\203\209\018=\230\193]\140\023t\232\189,\159~\020L\007\215\251U\230p|\155\153\177W\225r\250\213\238\1396=*\028O*P=\200\022\000\021\002\239\028\175$\028E\176\179\1551IA\152\141f\189\219\007\135\248"
									},
									{
										3, "+\205u\0271r=:\189\215\198\249\004\024\146?I\008\132\027Aq\247^Ab\015k\198\255\0199\248hk~\226\013\132'ky\219r\012<\206\251Y\034\145\174z\206\178\147$d\176\220h9\024y_b\003\219zN\172a\211TgK8[\1741\244\150\004ED\243\252(\172;e\092|\229<\004\226\233\179\177ID\224\251$\239\021p\165\190\226\230\182Np\160\025@\003q\172\193\161\140`\030-j\217\225\127\139s\178\236J\015\135F\158\131\132$\014V\024p:\0124\011\150\026\235\014\187\215*1\146}0\001\143>#K\006\011t\149\199%5\032\162\190\005n\173\002\149Q\226\132\255\206\092\206\204\001F\174\003\210\193\174\146\210\214\208S?}\197\169\226\227M%\131\030\230\206a*\254\159J\235So\250\195I\152y\157(\137\022k\197\191\029|\1814M\024OK\240]\230\161\003\182\168\217\026\157\018Ub\010[\191jm\165\030\232\223Zq#D\013>\200\146\145\000\014\025$R\018\027\198UZ\1617\140\177v_\138\235\136\135\026\219_\132BA\025Q\154\230@}\168O\248\185\032\208\026\252\227a3(9\163\224\252\229q\019U\153\239\127=c\2374M\238\233\170\2216\168\024\234Gb\133\215\183O$\164C\159\241\182!\218\178UK\188\175\031\230\220)\142a\154\200\031\185\187\187F\197\181\239\248\147i\253.\2379\172\205C\179\255`Y\009;C\182\247\148\238\168\031\1540\241\0098\171\199\000\166\175\208\203\201\230\162\133\249\244\131.\129\008\255\224\233\1443ns\244f\185\181\219\027\183\129\171\128O\003\195\159\1566\030l\244\132\1516\174\152\002$:D\157a3\230\015O\130\019\132B\024_DC\220\009`\192\128p\152\214"
									},
									{
										3, "\245\014\010\254\009\133\255\129\235\202K\034CO\246\240|#\154fLf\127v5\255\132Cx\210\153:1\013\227a7\134\150\180\031|\214\010\031\180\017\202\200\194nen\214\143\216\183\019\239\149\154\218i\191$\154I\022\1432\229\247\175\213\170[d}\188\196\183&\032T_6\171\010i\145]\180-\212\211\254p\147\196\160z\174\159\224\214\212\211=\225\216\161\132\154\151\153\022pf\163\169}bFA)m'^\158)\2105)01E*\243\010\141@\249f\154\155\027C\189\129\197?E\147\025!\023\184\014\150\162bZ\192_\027\154X\169\211\240\192xA$S3\196w`\127\239\212G(\227\158\238;3B\022\197\212\026w\173am\000\191\203\189\166k\222\007N\034]\2514P\255FTbRn6g\216SZ\186\005<\025i\031\145q=OE\239\141\207J\173U\248\208;\192[M\226:\226N?\148\032\213\242o\187\010z\195\254\013.7&\13948\227\1271Gu\231l^v5\155\184\224\1799\232\238jo\128j_\034\149\182P\142\227\227\233\015\002\182\157\168m\163\002)\248`W\197SkH\240f\150v{\008\015G\244\134\241\132\251\242O\224\032\220\177'\197o\218\022<#\207$B\209F\012\137\232\160\030k\138\143\191\202n\223\014\232\233\167H\193U\181\173F\214~I\184&&\208h\2381\230\203\192P\201\134\224\140\159\008\230\002\197\1270\141,\243\014\195\247\032\250\128=-=V\192\225\201\182\149\004\142u\188c8\242\197'\1980\023\175s\196v\188\250\212\250V\237\247\237\247UW\025Auv\161\008\031D\229\189\196\199\166\000F\199\200\138P;\201\155-\160\143\206\168Jf\157\156\159\092\187\199X;\131j\145\026\247$\246\186"
									},
									{
										3, "\205Gj\235M\172o\200)\254\161ZV\235,_\151\239\217\244\1664\130g\013\199\208\246\190\230\011\203/\006\237\187\143\204\1812\165i!Z\169\133\133\236b\222q\207\170W\192k=>\157\002\139\148\237\161Ch\146h\010hM1t\167}92\179\211\031\214\227\193\184\236\247V\173\129K\179\211*\005\176\031\020\018\092\019\007\200\253-\204z\180hK\128\013\188\248\137\162)\239\202T\254*\233{.\163'(<\151M\215\150\192\144\221\202\171\003\252\162\028\007S\139\180\012B\156V\151\217Y\001\143[\202\211\201\032\214\149\010/D\145\157\188=xe:u{w_\237y\172?-\250j\203Z\132\240\0312\195\168L\179\205\178\167\190\224\027\196\212\173\152\185\020\233\246\225e\153\127\132\197\203-\217\011R\188W\167\222h\022\019\171$MH\219\019{X\010\210\224wh=\229k\006\176_\134\151\235\248\245h\211\221\132\139kG\149\006\163\229\246\165\032Ne\195ct\211\213\146/\010q\179\140/y\140\027e\143nk[&HY\206\027\145\009h\187c\232\253\212\028:[A\225\246\026U\024\214:\201\000\214hZ=\092\214Np\249\212e/T>\1775\141\211\008\028k\026\142\243\244\196%\160\001\236\005\145\127\016\205T\239\234\011\240\246Z\166UI\245R\128\236\001@\139\015Naa\225\226`\027\235\166\190C\241`\134\161\197\149\160=NW#\198U\024\131\196\009\020\177\178\241Z\009\151'\181\020\147\166\031j\225\1765\145\253\249\244\247z\221\201\028a\178\220\181:\032\147i_\231r\024\233\213\008\016\222=HK^\239\203\005\029\164\194!#\219x\145\241\129\139~L\163\139\134q\164xa\237oc\025Y\152%\252O\242\179P\201g\134]\162K>L\2184\129Y\205\177;\146\252\017u\196\1610\248o~\013h\226\092A\016$\246\154\211\023'v\210_v_\226D\195\157\252e\163\234\144M\001\194\245\221\147\156\1995\092j\243:f\002(\001\145\1401\214\166\226\161+~\187\161C\250j\242W\216p\250\213\180\008b\220\166@\135\230\191\158\206\162\215\178\185\244W\2039\1974\169\204\141\130\156j\253\178\021>$\215\237\034\159+\195Qb\004\241E.\169\223\146\174\207\025\238\221\188X\175*\183r\233d\206\200-\246<\250}\005'-\188z\203c\158^\219\205\160z\221\132\133#4ko%V1B\034\1846\020R\167\197\245\150\207lf\021\010\215:<\242\019\189\217\146\204\178\001\026p\179A\136\206\186\244\008\131\218\157\219\1456Y\013M\184\252\143\162*ou\178\215\019\224J\172\001.\231\2137\2152\142\214%\246l\221;\247\202\185r\017\188\206\171\147\251\1552Tu4\158\141\175;\141\204\220\165\228\199\190\235]\211"
									},
									{
										3, "iG\255\149\133L$\028\026\018\172\009\164\194k\182\136(\138\202\203d\159tl!\195\196\253\130\142\140\145KT\232^u\185\149c\173\020\130\221`\170r\029\007\191X0,\241\175)\015-\011\032\220\000\174\238\032\157\004\134\017\173\030\026\158\184W\017\002\224>\207w\2542X\166\185N#+@f\165V\227\133g!WDF\204\234\158\142}o\172\167%\218}j\1463|\249d\013vp\157X\232\152\002\167\193\206\155\186\180\197\1944\004\254XI\245\016\185N\003\190o\142\245\218\020\145R\157\237\248\164\001u\244\182\238\234\136\232s`\194\129\034y\252\218\162\236\246M\166\230D\129\213\211\181({\149\192\221\244\029A\146\131J\029\013\240\205\027\172~b\231\204V\006\243LT\144\200-,\199\209\253%\254\220\241c\017\194.\147\243\193\027\153\179\031K\220$E\195\177%\1356w\028\234S\251\031}e'\252\175c\184\166\003v\026\128\201F\205\211-\025\015r\241\155D\015\145&\162ZM\220#z\012\232`\157\161\008V_\034B\148_\143\151mW\008\209!\172\200\175a\010O\206\199uA7r}6!+\146\205\238\234\128\168\200<fit`\216\226\092P\236\019\017q\214\008a\165\211\160\196S8\141-V\168w\233\175\242\239\199j`\134\159oY\232$bzf\026\034\154\2486\001\028\245\181\246\133\185\141*x\127\219\241`0\154\182j\245\205{\189\249\177c\191\225A\0085\006\213\231+\238j\213\208%\019A?\184\156\027\136\136\244\190lx\188\011@\205\191|\129\211\021\140\000O|g\193\248\158\218}\196\202*\178\012\229\023\1929\176\188\206\186\144\028\237\209\221m9\238\029\006\228\135}.T\020\157\237\197X\150\220\201\1811Q+\228\235\134\170\248M`\208\022z\208\001\185\221~\092\1658\013&\206\132\002o\248\153\163\170+'Y,\136\21643\233\016\147\136\210\020\180\221\176\203\211\183\135A\191;\128+'\160\151\026\196\013\255`\018\165\017#\182\229)\218>I*\162q#\218\171\014Z\008\248\1406\144\198')\184\149\223\255\157\224\201\144b\136\141uo\206\142sOl\158\227\128\152\252\013t\019\227\158~\196\229*\005\135\214/\028v+\212u1\246\129t\029\170r\176<CH\207\203\029a\224\254/\190\006\157\175\167\231\199\008\198\147\132\001u,L\1777\152I\159^\145w\195^\199\215\202\1766\228\193"
									},
									{
										3, "2\003\190\1778\214\172>5l\196Bs4cA\130\198m\015UA\217\2399h\189\131\174\014\230D\248\021\012\023T\130\160\210#\2227SD\153\171PW~I\145\165\185\003T\127\180\240\135.#n\137\157OE\251\138\155\242\252\139\139\249\188\007/a\146cu\244`{\233\165\168:De\024&`\155\130\006r\163\163_\127%\010\240\243~YuVP\159\204\243\027@N\21669\197\135\029L\019\169I\1378\247\130\218\204\136\178\018\175\189\231\149\183\222{\2235\178P\225\237`*\255E\237\246\175l\143\171\130\152\188\024pud\019\129<\185\178\027\227X\173\178\017\151\175\220\157\031Xx\220\022\134'Lf\004\031\031\028\227H\156\210\138\022@\177\009\136\207;d\128\210\241\021\135\152M\214\007\252E,WI\131}\010\0046\221\029\247\229\250J\157\167\026S\030\157s\225\186KG9\149{\143\1589\233\227\246,\210R\158'\222\146\246\025\003\019s\172\241\196a\018\021\238\175Q$)\238B3\011O\129\006\176\028\218\001\024\233[\22282c7]\142\227R<\020\171H\188\030\019Ga\192\153fURu\232\254\141Il^\010\028\212\011\167\241\228\010'\006\031\150\004\147\147\024\208\160\132\150\004\216\156\002bV\143\158\223\223\244\2114Pc\019\183\1567\032\213\133\204\192\222\201\235|\144\2360\032\219\184\013\237\024Q\154\180\142\003[\228o\233\1510\230q\147\228\226c\138\024A\180*s^F\188E\254\0092\199\018&\143\225\154\183_H\151\174\147\022\150AV\231\004&o\247n\010\246z\247\163\208\142%\143\012\164\154\145\034A\223\0021m\009\028\006\224\017\216@1\188\015\217:N\226\027\188\153\031\231b\160\144\211\014O%q\012\011C\185\161\244h\251\169\001#\023fN\215\167<\020n\254\004`\001\133\142\246\034\001F\009\026\206\127\251%\131\191\152u3\180\191\1726N\195\017Q\009\149:\170\148\200\209\157\160d\229}\236x\1640Jj]\163X\185\148\150\131,\228\025\160\021"
									},
									{
										3, "\221\019\231L\202\241\001\195\239\004l/\165x\006\163\139\241\196\197\1877h\144\029\008C*\210*<o\247*\255\199#mH\018\232\177P\222\180\034\195\029G:\178\201#\184\246H\234Y>\006\237\002\205\221\157\231\092m\243\186\007\136\145kXj\219\228qm6P\169\143D\174Rr\183K\198\021y\214\130z\157\182l\198?\156\182\183u\184\244\155iT\187\227y\248\158Q\198\031\149\142o\242\226\213\163\240'7C_\131$\128\017\012\147\233\135&\236[z@\020\175N[\153W\001k\249\147\151Ve\167\196\185\206O\229OQRO\231\025F\213\218\019c\016\186N\022\004\254\166\020\202_A\253\153\219_\207\207\154\000\128z\214\252\157\147\187\197\170LbVJ\200\194S\197\031\169=\244\240\221\171\235\1807<\181\002\205G\206\212?J\237n\027\140\249C(\245\034gR\128(\201\190\185\155R\161\208P\250\127\157\1445\028l\226e\236Dxg\183\204\177\025J\002'\226\145\008jP\211\009\143\003\222y\241\163\157\180\019\158\129\218vW*vHj$\011\163\201\031\007*H\23996kt\208\180F\179n'\165\132`[\133*,\014I\218\231c\224$v4\156\181\034\154H\240\238]\248\155\158\146S\242\016\003z\195\217:\161\186c\224\012\253\175\184\242\228\015\179&5)\210\016\237%\136N:\223\132\012s\234W\146fW#\202\233r\004F\229\163\184^\136w\177s(P\164\1868&3<\247s\244?\247\140\092\254\214\180\140\150\166\137+s\224\184\201\144\179\211k\193\186\164'<|\218Z\245(\144$Zd\133\194[\201\154\127\032\141z\0047E\013\001)\134\227\156l\213~s\0075u\021\215\180\181\029\226\021%\251_\005bjH\175\013\150\226W\159\189}\247\032\136\243\173\225\140\136\141\016P)W\192\014Z\178\214bZ\154k\021\217\200\018\207\230\131\023\220\181cr\158\131\136\001/.\192(?\239\018\024\2072\019$n\152+,t-N\203d{\245\180\161^Q\002\130\004\141\246\132\139\212t^s[~4\220`m\152\026\238\244\131\207o\252h&a\234WN;_\226j\202\018\132W\225\207\202\026\216%\145\252W\151\203N;\1887]0\149a\197\133\2430\196\140\192\004\008Bw?\222o\183/\203I\203\207&\241\205J\019\005Xx\192\168g\167\196\186\255\029\148\148\202\151\000\222\144\023\244\192\138\241\030\181\141\021\1767"
									},
									{
										3, "\0318~.\178\229\147\018\148\028\187\215a\011\251\187HY\238o\189\138\003\010\243\204\150\171\245n}\193\213MCX\217\1931V\207?p\138\226-\015\240\214\172\023VM\236\177R\249\026S\131vi/D\136\003\148$\138Nq\139\241hL/\205ME7\016R\222m\141\169\202:\226\223py\247^\254\0181\212j\2231W{mM}\168\015\024\199\196\241\198\180\2418\231'3\1993\000\172t\158\225\005\168\190\178F\145\158Se\156\251kW\234\233\026Q\246\024\016\231@\204\008\235_\128\1481\240\016F0\237\218Q\255\002\133R\234]\241[$\147\169G\226X\152ZK\181j\006\216\169x}\252\239\245\199B\175\216\163`9\162cm\166\218\145\251\012a\179\015\014\009f\228M\198\174\144H0\015\222\180\129\019\016\143O~%<^\008\1286K\136w\249\181\163\161\187I\165G\182\003eQ\014\240\030\171r\136\029\024mR\167\020/\176Q\172\249\246\030\002\192ka\226.U\139\001)V\167U\034\137\253(\2301\245q\030F`8%\137\227E\015\223\228\159s\193q\250k}\243hU\183\168\238\016\015\012\180\128\229]\206Y;r\016\233\141\159\205\174\1799H\140\181\155e\148y\024\253z\186\138\161\023\251\020\243\185\023\140\127\015\188\247\192q=\175\131'\012\172[u\128\169\131\181\220\159\165\018\175W\147\008\012j\138B<]\174\162\007\176\025IF\161f\214\199\170\156\154\128\191?\200\153\003\152\017\207\001\129\241\022\169~\022\2426\150\184\200\195T\134\030+\034]\210\030\010\240\004\001I\140'y\032\212\127\210\186\193\181\201c\212t\0187\028Z\139\218\141d\228Zv\132l\202T\220s\243\202><\252\022wbg\2232!\224U\244\222\197\156\144\251\202\216\023`\015\230Tg\023x\021`YW&[VR\131h\132\173"
									},
									{
										3, "L\184XqT\015\165\190\190*e\214\230\246q\200\187\173~\134\022\209u\236QLg\185\250h\027\237\011l@0E\238\161\216P3Xed\138\135\013\204\009\159\251[0T\031M:rm\1582&\243\015\032\218\235\244*$\184\179\220\173J\195\176\205\013?\159\156\249N\220Q\196_\183\155\193\191\210\2368\228\146;\177\188\227\218L\181\032\010\234k\013>\181E\031+\138\181\219@\016\239cP\160\198#\174\253D\014\002\161\027_\177\183\188\247\152\001\172\248>xF\131\181\246\249b{\232_\139\240[\027\148\246\146\187\207\146XGG\026\255F\028rY\220H\213o(\1982\005\128\239%v\185\248\234\017\217\229\165{w\128\015\183\227>\023Q\134YhLT\127\201\156dnq\2179e\143I\176\239k\185\018d,\155\209\214(\144'\239Y\129\218\1769\153]\167\153\203\171\189f\246\1671jA<\203\009\143+\131c\215\214\224\186f?\001\239\178f\006R\030h\245\031\006O\181\2144\194e\134\002\006\014e\185\032\237s\192\247\027\186\031k\172\131h1\236\253\202\008\132\152==\200@\167\004\175<\023\026\178_\002\222?\194t\143j\150\132\176\2343z~\172C#\213\186\219b\148\205\179\129R\161\232\192\185\170\197=q_\003\023`\148\246@\034\027\200{\227\138;]Fx\172wn\137\156\253\171\197\219\022k\201/\163!\255\245\138\205\134T\177A\252i\173\222\003zLI\029\204\203\006\146\206\220\142\229vp\1783b\180\198\247x.\024\221\164\140\142\208\163r\226\030C.\031\199\192\003\019\219\156v7\008\227\191\238o\022\183\150H\029\218w\187\149\148\175C\210\000\017<\180\196\2235\199\169S\144\246\169\151=\255|\020\146\235\211i\023\176\1636\147\245\182\183_\010}A\167D\163\149bGy\245\198;/\191\016\183\027U\148{ZA\011E\127\169\180&\174\013h\133S\203I\190\220\212p\177]\147\150\169(\166yl$\152\128\131O\183\015\017F\157\006tL;\027\142.\250\229\0133\007\132\249\200=\152\199\253\197\198\242\200V\253\003a\150\178V\253\01230\217f\175\132z\198\026\245\163\132I\136\173\174P\168Y\146\173\179kF\233\216\211\011\002o\001\192\140b\139E)\139\247]\127\026\003*\254\238\174\253\195\173\030+v\213\177fY\003W\135\212;1\028"
									},
									{
										3, "\234m\154Y\172)\167a\026\021\014\220xV\204\004\190\145u,5=S\171\1735Q-,\148\169\166\233\149\014\248AA9G\249\152\200\192\022\233_\176\026R\237\224K\138\135\130\132\206P\171c\201\220A\173\202V\169\193\204\230\244,_Q\189\024XXE\250\003\010`?az\147\0318\001\019n\012]7\133H\175\189\198\208\238P\225\243\0071!&\029\185F\246\133o\017|Eex`\031\023Q\0188\128\167\239\173\010A\188\224\127h\232\180cS\010\194\137g\215\247!L\012\229\220\203\140&o.C2G\142\197[\2181\220C\004\178i\175\255#\130bE>\092\228\028`\194\001v\134\188Y\149\237\198\175XT\254\136\012Y\208\141s\161\192\133\031\216{\169\172H`\196a}\253\208s\201*\192>\149\032#?\228\228\240\197&\190\155{%`S\219N8\012\002\218\2223\017cYQ\250\013s\129?k\211eY\147\005\2121\213\255\190=\174\004\248|\2260WYN92\024\154B\176\237L\159\032\162z*\241\032k\134*Z,\167\193\229y\216\153\217J\253\177\199=\163\251\240\003\205\022\216\220\229U\149\170\143tM\005\001\182\014\2310\195\192#\241\030\157\191\229\179J/<w\023\015\209!Q\227as-\025\185{\130\190H\174\220\129Z\255q(\238\028\196\140\129\163\127\130\203\233\219\153\029F\185\189\157\197\156\000\143t\242\182\138\219{VUxRd\155\197\233}\237\177\159G\159S\189\212\026\016]ySb\025y\198D\021\247\249?\152\190\167j\254\150\231\179\192\159@\127\008z\248\143\2308\213\207A5d\237\174\196\008Il\138(\030d\213^\251\196\146\239\238\003#o\184\032\250\136W\243\222\192\148}\164\153q\202\024c\1391O}\024\130\023\237\180\235\030\223\219\022\143h\206\000E\221Z\238\029\019Vup\214MG\245\149X5\204j0\139\210\235\1751K/\027\150a\152\216\161\204\189=\017\172\179\011\193\207\175\128e\138\007#\167,E\185\150\127\183P\154\151\010\219(j\224<\172\166\176"
									},
									{
										3, "\025\010<J\023elD\012\127\225\238J\142m\175I\021\149\243N\191\184Z6\0009\174\171]8\172\018\248-&[\196?'\148q\019s\010gHi\237\247\020\179\021\150\245\183\192\030\153\174\143M\151U\157\182\138k/\007s\173\232\197\249O\019q'\182;N\197\245=\207DZ\131W_k\219\201E\191\135D\008\216\142;pv\237\142\031\251\220\161\000\159\002r(\027\174\251\167\137`\139\197\017o\173\249\136\160n\2497\164\157\145\171h\178*\223\015*\131\234\138\009\230\191\255/]\010\228J\024\014~\230\156`\175\2294\009u\160$?\163\182\000rR\187\241t\001\139\129\003O#g\215\223\150\212\010\185\003\208\215\223\172\172\226j0\240\174\011\191\027n\129(\131\013\249\238\216)<\029\208]h\233,\135\009\241\1768c\163\000\152`\010\167\017\156c\029\159z\218\170$)\207\227\020\228\017FCa\197w\190\171\023\018p\229\180\223\197\206i\189\148\180\230B}\023~D\182S\2175uh50\235p\253\2334\010\165\0068^\134\229=8\215\218\243XkUJ\029\022A\003$\030\192s\141T\215\195h\180\169\236\155\130\197>\1585i,9^\239\155\227c\004\014p\217\144\153#\196\175\213\026\213~\175\160\228/\006\226\193T\253s\161b\248xh\200S\165\132\149\032K\0157\226\170\196B\178\235=\249\147\200\128\028\250\200\159G\248h\008\138\179\131BL!\180%\144\246\139\226\244\129\025\148\177\206\238\184n\138t\242^o\202\161q\234;\163\181&E\127\179h\2433O\029$\182\017\238|\138\161L\165\205\241\185\238\231\197\027\176\148\032\017\198\129K\205\013.\017+\176\226\230\216o\241\249\153\190\240\148\211\199\181\004\142\129|\141\206fF\001\215\016\227\030\004\209\222.\160^U\220\212\012YB\009(}V\149^"
									},
									{
										3, "\032\139E'\177\1640\170\145Y\179\251\201\200\250\019\194\12884\139Ov3\157[\181\153f\234\204\201\198W\008D\015\227y\202\205\240\216\202\194m/\169\183\178\235\146dG\186*'h\243m6\254\210\148_\010\217\250Y\010\230\170v\253/\227\018z\24872f\163\196V\223\167~K\145\015\223[\193\237\246\160\184A\160\252\151\199\169nUa\013\181\000\139\024\018\014\000\180G8\134o\168\204\248'\092\201\232\182\184dO;U\170x\025*4\227J\028\027\020\021\018-;\175T\251\031\127\025y\151\128\146S\141\193W\203\250#|[y\174\023|M\179\155e\2268\170)\185\147e\252=\013\151\015q=\247\239d\019\132\166V\214\255EZ\197\027\030W\138\000\218\029\237\188\211\179\200\182@8LG\226U{\012\186<>+\240-TPw\231<m}u\242P\031V\162\188\234\202\229}q\016AH\238(@h\157\171\227\184\132\231[\166^\178y\020p\212w\174\010\163\005\015\229C\242\196\195\129\143\015(\023a\024\027\249\134MD\215\220\155\006\220\034o\134\243rKEXN\177\159\004|:_\013d\014\160\193{\031\189ju\159!W\181\196G\173\215\147\010\148\208<\241\215\183\152}\253\204\160\027\210,_E\165,\174+\002&\143\030\172\199}\218\014\150e\229`\200f\229_\131S\006M\255\153\129\218\139\003E\180\021T\129\169\217\183\243\127*\176h\202:b\225\023\226P\003f\174\241|\193\250\146+\020#\224\171V?V\171NJP\219\226\2255u}\009)\148\184\224\167\142\018\228\0181\165^\178\191\217N>\248\234\181\028-\168\201G\155\021z`\192\176\224\173\172\244\237\032L*d\198\150\182\176\167&\150\162\201d\127H\238\157\170M\143\215\151P\158<s\2077urZ\183x\128Y\133\165!\175\158]k\245\208\255\192as\157\029T\146\008\189^2v7o\024T\220\024$\208\236\228\155\2361-/\170/\140~\245T\182V\141\010\135\255A\019\215\013\154@\192W\175n"
									},
									{
										3, "M\220t\002\241\206b\250S;\1313S\198U\186\198d\146\022\015\181\168\133\189A\175\015\16297^l\210,L3xd\236\232\241|\199\240\1649\227\219\231k\034\204'\161\181\162\178\224\092\181\012\160\220Z\162\219\032\161\227f\187\025\2221\249'\129HV\247\197\135\031\127\160P\025\176\143{\031\220\135S\150\0067\0214\181\007y\170\166\201cK\181\2413\146|\239\195\008sRE\231\136\225\203+o\031\178\151F\159<\2103\138\158\231\249\146R'\002U\181\030\169\194*+/C\014\012[\132|\223\028r~\194\157\020?&4\253y\002]\184\155!\1996\002`\030\186\196=\220c\193^)x\029\163\032\238\027\170Olc\194x\154\155i*i/o\207\003\219f\190\184\013\2552\022\002\131\167c\2208\228\022\148~6>z\222\001H4\191\009\028\170T\133\222^'\139\165\023\180\180@[\207\224O\030\030\222\150\017\207\243\194\142L\188\163\188l}\180\231\209}\130\005ce\232<\132\2053tW\174\169h\219\018\141\004\156\228\005h\172HT\157\247\163#\1728Z\205\159\019Q\210\251\030\224\254[\255.\202z\213\008r\1717\131\251\142\195\248Q\143V5)<\008\234i\034*\161\129\208\199d\147ky\234H\025\187\188\129S(SDW\174a\219\011\152\211<\127\179\011\221-d\227\226\192\175\021/\221\018\1591y\141\246\015\167\136\251\244\137\209\194\206\213t\223\008\160\1457\004I\148b\190\182Dz\0248\135\202\147\018x\201l\161\022Yk\140\173\023\133\176\020\212u\019\172?\228\234{\193\206{\176\025\253Y\173\246g\248\202\034\133>\183\128\233\183\012*\020\233\238~#\253\231\175\0144\155F7)\212\193\130q\146\159\003:\006\225\141\223X\194\185\158F\020\001@#of\183\130\151\189\211O\138\141\195\218ca\235\196\169\170\216\211\240k\217I\243\246\234w\1514\236\201{\199(\178\197o\030\139$W\128}djh\176#\135f\206\233\204\139\194J"
									},
									{
										3, "\225\012\164\229aK\237[>9\189\025.\226\239\144\169O\189\148\240\022\001\130\175X\230c\011\250?k\233\211*P\013\143\154\226\016\186\004(\229c\141~\178\009\217'z\205\026\007\1749\158u\251\224\238A\207v\015\154FJ\139S#S}@\190Bhe\207M+\162T\136b0Q_\127:\185\177\224\228f\229ij\155\032\188\201Z\1626\019\180\227\170d\200x\008\140\197O{e\209#\161\219m~\166m\241\200\236\032v\160\213\194\239\032\214\177\170\007\023\223o\245p\241\190\199\000\246\241\154E\029k\147\214\195',~;\212\210-a\156\196\211b\140\230\152\024>\004N\012J9L\240\217\134\216`\212\010>\170y&\208[,\128\156\164\176EL!\202\162~\153%\022\207\172\239Ng\031\165\145JV0\001\190\224\176\230\002Z\010\146s\152)\153\005\188\157\129|v\020\128\092s\005\140V\178\166r\205\135\165\206*I7\238TX\196\157\140\246\134u\156\162q\016V\2171\002\240\129\029\212\016\001\211\162\154]\021]Kc(/\030e\195\227\223\007z\215Wq\030\128\210\204\227\137\163\157\0225NT\1601\025\162\215\227\203)N\208\029i\152\022*&\238\193N\241\141\161\251\008*\199\179\163\007\152\160\213\247\159\189\253\162>\203\002:\000#\031\0001\182\013\211H=\241\029o\198\176\196m\231\231<\155\2346\167\190\140\241gX\214!\166\184\157/uIB\218\139\248\176\005\017c*\034\218m\011\024\131\239\204\242\034\030\010\188Z\207\021\246\175\206\234\230\034\010\177\018\023\024Vc\145\177\218\013\191\224?\032\254\235N\008\232\014\145\171\212%\159\198\211D?\179\092\196'\168\132\206\183\219d\175\209\179k*BL+\211\245&\240\245\161\012IL\25440{2){\155G5\221\248){\200@\193\249\185\171P\018\241\211+vO\034\252\231L\178\002\215\143\135\243\152\194\139\181\159G\170\147\028a\001\242\229\207\207K\206-\166\003\175hx\192\209@\019\236\219\208\0063\244\254\185|\193"
									},
									{
										3, "\191\198\211\024\002\199\181\031Kbs\034\000.o\010ZOcd\236i\016\225,\129\132\147\200\182\215\156\219\1288\205\217\220\208H\168\166\139\151\164\014\128\237S8\194\196i\223j\021\248\145\177\172\004\246\160\131f\228!\160\219\174\254\237\215?n\148\240\198GZ\203\154G\187?\170\032\234=\145\205\012=,\196\156C\216K\148\255\017\029\182\0266\144\1409\177\164s\139\212\212\210c\024u|\204~\182\211\182\238\010\008-\219\092c\216'\190\133\029\226b\191\162\141\1337%\198\253%N\244\145\202\143\023\151\158\1561\013\138\157dGT\234\014\194`\173h}\205\254$\137W\008\135\251\135\240\163\029bB=\176\216\135M{\205>\168\206\189\147\192*\001UsO\247G\167O\185\165\201\239\202\185\207C~\029\232^\137\158\029&\034{\244\132h\145\030\170\216\165\191+\146\226\187A\031$\174\020'\143\225e\141WYZ|\170}\194c!,j\206Um|\132\176\135\203>)\213\020~\006\022\132\184\132\203nr\160\211\245\186\232=4.p\202A\028Al\190\253f\009\143HH\206\217\130\254S\253MDS\026\021\196\1939\136\016ax\217\161\220\163\140\189\211\160\030A:\008oF&3\161'\034^/B\202\005\194kA\133:Z`\092\008\170YJp\133\022\018\225\250A\2045O\017?\194\224Wp\021\184d\219\198\192\247\202\177n\170\229\233\148=T\206\206\191\143Z+\222\174\244\184\231o\212\231@\014\024\179\197aH#\213\158\143\011\092\028\175\186J.\144\021\167\188~j\235$\139\006\219\129W\181Ho\201\153l\148\186\130\148\187\203\167\215\131Y\029\010G\251=\172b\187\228\006L\219oh\011\150!\208\245?@\220aP\002N\211\175\206K<-t\004x\207/\146\025\174\203\0275\155\004\191\200Q\230\253\237;W\177\218:\194i\253\163\150\240\158A\019v\196elt\249\232\235\162\243\215\210A$\252R7I\027\024Q&~tC\200\213s\247m8\030\151\255\169\031w\003U\027\200t\213\176\252\187\167S\197\177}\185\024b\029tR\031j:V\187\027$\014\023i\0063\034)\009\209\220\179\2549\007\135\250\1733\175\189\245T\242\018\206\172\161\005!w\212VX^{/\024\243Q\234swCe\2403`KM\186\202\240@\239G\192\182\167\240s\212\165\217\198\217\197\131L\228\156lN\236\239}g\205\028\027\009\250\015\159\252\006\188\139:\128\254\233W\134u*)\164v;\200\237^\210\176z\195\012\017\232\223\159\131\024T"
									},
									{
										3, "2|K\199\181p\197\173\016\228\222$e\227d)\166\216\160p\006D\157\017U\092\023\020Gi`\166f\020\252$\252\011g\223\241<\255\207\233\234d\236IX\240\018\1304\236\015\139\242^?v\016\163\142\2026e\239)\017\251\0027b\198\196\220H\167L\215@\244\172\128\190\213^\237'c\199\252\248\254-K\034V\221_\190\138\025]\162?\137g9\007j\187\147\228\0237\132\253u\250\222\130?\025\157\242\237PQM\172&^>N/\233E\136\167p\207#R\2334\032\022\187\189D\146nq1\146!\000k(TH\239(\215\225k\156}\031\248|\180a\153V\011D\156\092\133G?\187\205\207a65PZ\220\208\138\210\1765%\247*\182\013-\189K\020\197\195V\145\253>1\177\236\231.\185\254\209ws1c\237\207\180\188\188A\147\031\143k\194\204\013\151\024\132R\002\004\225\031q\158\181i\011\129\003\012\187D>)}?\199D[\141\170\135\034\150\249\206\142\174n4\164\149\003\180\253\235\160k[T\240{\208\021\174\131\248bkQi\230\154:\201\009\003\194\202\212\014\255\187\127\020\129%\024\228\150\007\241\238\014jGu\229\178\221\232cq(I\225\016\192{\013\181r\176\134\136\127\222\013\241/B\219\148\188\1874\220\002\238e\018\173\209\025\188\186r\185l\171\030\023\218\139S\147\220\001\200]\132\203J\032\255\234\225\193ldH6\142U\031\001\204\028\1920\247\148@\028\156\215>\1305\157*\181.(\200\176\0927\217JK\171\216\214j\255S\187\2070_\179l\187\224\141\010\193\022h\188I\154\148b\004*Q\012\142\016v~\244\132\216\135zj\174\201mh\132\008\170[\131,]B\205\228\143\022sY\152,\138`\163^\224w%\175"
									},
									{
										3, "#\202\170Aax\157!\212\003\151\197\144\252\201\136z\181.iW\003*\027m\134\229\215\164$\016V\230H\023)\241n&\247`2_\014\203\250\186\169\199\222\149&\152\247\214\156\154~\179\223dr\153\148\204\146\184%\172\229\251BJy\129-\138\141\1935\206MhB\208\216=/\0223`v\201\164\244T\253\242\021\016S\188z\229\195\247hq\018\234\1371\185\178C\250\244\178\179\025\250\172\244\212/\181\1487\233\247}\150\220I\133\130p\032\2543\025~\028\210\132\019\153{T\196\149\236E\163\176\021\209\133DlH\252&\028\142\140\177G\247;\178p\023\240\142\143&\239\246\010XX\137\171.\181]\020a\132\189\2339\134\204\173\203oK\027\140\186o\018P\029\007\030\159F\207\217\127\004|\135)G\140\092q9\027!\193\011\003r\136$\024!u\179\0325\213\026\006\251]\210\171\147\246Z\031\179\242\194\180P\181\191\173\009\003o\236\215\154\203\003^\217g\147\2021\167\148x\219\032\232\016\177\230\1894x\000\139\012_\167\018\247Z\148\221\144\245\245\223\231n\210O\229\162\166\136\252\157\252\163mvH;K\228\034\131\231\148\192\160\221\208\249\230\174a>\008\235R!\182Tk,Gl\177\165\142\017\133\169\008o\014D=.\232\184\153g\000h\238Lj\197v|\004\202\188\163\007\183\030F\192\189~+\135'w\155{\236\186E\249*\023\1536d\020\147\012\144\164_\179\159\213\191\199\231\0247B\152\014X\2486\166\160M\167\168b\217\235\186\211=\023\231\156\000!\157\217p\246g9\252q\247\224\001\242b*\009|)\233\242\2456#\232,\129\027\173v\251^\171\242\232\229\207\189ca\007j\013)b\255\158\222\143W\012dNf:\220\244\251\028\168\171\002Tz\181\246\223\153\206\228!.\219\228*U\134!\015\167_n\162\196\241\185\003\226/\2119)v\255\164\161\221\132\193\002\029G\218<\192>m\191\2152\139\251\221\194\221\171\133\155\127F\020\132>\009\203|\232\019K\161u\237\127\211\0179\227KU\000H6\221\172\175\139\212dL\013\239\027\238\034\232{\147;\128MV\202\236@\210X=\200\165\194\239z\142\0127,\187\189\023\227\1579<\1443\237\214\142_\011k\171-\127>\229\241\160\211\248\155C^j"
									},
									{
										3, "\205\183\0317\168\138~16\238\027\160r\204&$z\203\225N]\010S3-\1673\147d\020F\136+\233\201\186\141\133\013\152\022|\139\204pI>*v\003\252$\241\242C\163\139\163\173\246\230\136\1898\213\191\206#\004C^+\135+\244\128Z\005sS\015{..\241i\022\138\211n\205\018\230\026\181\207\246\226\019;\249\175<\187\208\207F\250\223\016\002\170\032\132\224(\173\165w\160\215;\201\238\175\179\017`2\234\202h\026#\218\141\138-\182$D\030>\017\224\251\194q\177\231\244\237>\135\024K\029\189\228\210\172,\140\207\008\150\232\2061O}]\216\188\202\165\143\014Ck\243a\186\229H\246\196L:Rc\226\187g\134\199\024\184+\1796\159\008\034\184\159\185R\012c\215<DR=\218\246\142\019\158\169\236-\237V\028\159\148\231!x\184\005\195\205H6\2268S.\188\025\247y\183;\153v\163\127x\176\195\020'\129?b\218)\184!\032\000C\239W\009\170\203\1953\170n\007\173\218\141\226\156K`]\220B\198o`\245\148\016g\016\025\174\212\214p6d-\233u\131\169\242\003\000Hf\006\165?\184}2\188\181\156\000J@;\193B\131e\129\161l\206\253\240\237\192bQ\145l\182\177\140=3e\034E\154R\169S\244\216\153\252Av(\135aj\189\130\165a\175\224\173g\153Z\255\168\203\233D\209\208\199\206B\023\250OO\157\195\189\227@(-\163\162\231\028\217|6\215A$\146\206\214O/*\140\009)'\221M&\235vo>\169[wQ\1640\237\026\197G\214\24172%\157\252\136azO\216/Q\034R\237\032\197\182\201\234\196\132\004\018nO\177\2168{n\022\240\185p)\234)h9b\169\179\252&j\028\153\134K^yr\137\171\179\169yJ',B\165\189A3\196%\208K\178\181X\146o\142\200%/\255\225;3\204\137\130\190\254\195\011\222o#\185\026\026vnL\190\2372\2337\188.gRW\000\234\0221\005\231\030\215\132\254\204\252-\220V\176\023_\002\235\180?\146\185\177\031\174\159\184\216\252\025nO\233T\163\164-\183\208\161\161\0121\092\133\170G1j3\212\129\130\226\2029\189\174\027"
									},
									{
										3, "\137\030\132c\151\193\174\206I\137T\161W\169\166\240\007\008\228<\172`\159\140\212\170/\133\026\222\139\0278\019\152\153h\186\236[\244\023g\243xi,[\034\019\250ht^q\142G\235\135\200\188\184\162P\148b\025\140\029\211(k\144\200\152g\239?\202\1888\218\013\131\161\232\245\034\09222\240\249\025\215\149:\254\246MY\017\232\137\195\253\170\254(\144b\233\019R\170\196\199\237\194\244\204\201\178\250\191\174F\024\021\254\201C\186C\017\025U\019\190f1\128g\188\241\030\143\143'\233Hh\246\137\245\182\140\200\177\027\006g\220\139\092\194b\157\132\228\242\203x\179*\027\1564H\161\131\170J\243\242\034$\183\020MK\192I\254\166\250\030\202\175[p#\171\157\220\175\021C\028\1277\021\247$c\152\003j\170\158>\236\002FSu\146q\176\173\185\240\130\178\191\011\145=v\158pX\130a\2524\138\128\000D\197\207\019\163\180\018\130L\001a\180\141;.Y\137\024<\250\226Y\198\228\2517\184X\204\220w\034i0\002\151\000\195\226\248>\014\202)\009;\172\219\011|S6B\246\030\218\179\205TD]_Wk\144+i9Tq\157\016\164V\172\148C\188\148\206\162>Ob\221\181\016\174\160\161\215\214;\132-#\235+\215\029\008\139\149~*\219f\156\1814\173\174^DQ\1876\237\142?\017\148\190\215\016\212\092`\012\157K)\253\198VTp\176\029\251\146\019z\129\158\215x\148\009\242\249\237\028\218\209\148\160L\222\185\142ZNKc\217u\138\205\169p\236\020\193g\230*\185\004\186d4\004\034Ya]\250\145\162Ye\026\172\160\019\161R+[\1390Mb>]R\130\143\205\164\179\169\005sa\028\144\189\158w\154\142\244\200\251q\181\251{\148\209_@\133\149l\1885v\008\170\182\011{\143\026\012^\156B\129\207\243\231\219G\206\007\216T\023M\1768X\000c*-Z\247\204\210-\150P\175\151\208\1676\237O\163\243\194\022\167A\191jH\002\019\231\015\164:\194Z\031\030L\178\251\156\025\029\243>\181ij\160;7\175\009\138\011\161V\129}X<\023\204h\146'W\169\006P\201\214Y4d\197\252Il\143\226\028\135j\173\143\177\135X\16689\000\2131\213\001\138["
									},
									{
										3, "\018.}\185\003E\128z\001\247\200\204\236\002\170/\1812I\029\177N?\208h\146\194\034\003\164bF\203\211\0268K\214\149\254\244\004\157\233s\229\195H\176\137\216\025`u$C\176OU\196\152yc\219\194\191\209Nj!\217\132\135\253\133\163\017e\017q\238\191R\134\150\232W[\132\007\011\207\129\165\002\248\222\168\251\224\144\170\216\199\092%y\174-\227L3C%\226\242\131\221\163\182\017^\233#\134\184\210x\222\147\011\010\028\244\003I))A.\032w\005\200\230k\217vJi\255\199\186)\235=\137\176z\130\138\212z\132H(\226\150\018\006\2383\160F\244\240\199j\195\161\255R2\221\170\244\028M\024\235\153\196@\211\018\215\0292\253\021\162hu\217\181\233\138\133[L\232]\231hi\128\234\235\203\247\012v\141O\136\175\014\128\237\252\005\139G\234\213\246\225G\188|\020\219\2152g\011f\195\182\198\216qO:\168\235W\013\171\174\205P.\032\164\211\174\244\166T`\212\092\151\017\031\150\148\229@n\017/\015\160\228\238>+\173\016\008\170P\248Sq\213\224\254\213\2302G\209Mp\174\177\130\127o?cDn,=\000X\018\014\253\195sK\249\140\006\176\128\018\019\218\034\216\181o--\019\014\252\204\176\161\184\232\174'1+\019\143Ao\171\204\031\027zV\032\020\223\026Mp\150=\231\217\183/\031\189|\246\213\187F[\196\007\210\203\213lcm*\228\186\251my\236\023~\250\187\138#gJ\220\139\162.[Ze\147\177\160<\131\000\2225P\133\238\150\254\130f\250)\178\177\031\253\136w\013\025\181\014\160U\2169\212\192UI\023I\236\172\213\225H\13314\221J\244\002\134\179~\022\031Y\176\182\1469|\176\158\197\236\011\004\137\203x(\229c\019}\24284\144\205T\184\1923V\239Z\002%\229\187\210\010\197\024X^\216P\226!N\224U\013}\186]\190H\001\175\019\230z4\247k\144@\147\143\213\179J~>\242j\131\187d\135\143)\193\2522\139n\172IV\189\1981\149@L\255Fe\158\239\1358\135(\208`\196y\0345\025\216\201a\029|\254\216&\136\001q\252{\024l\234\030&\215\128\12928\006\204\020\156r\253\171\187\190\0248\2077\000\255\243F\018\007r\225\153\171\003\231aDb\000\190\157\021\194\005(/\153}\161\249\146\133\145"
									},
									{
										3, "A\249R\133Y\210a]\008\193(b\245\207\166*\153\003!\012\2414\024\018\239\171wvmI\254.\131T\179\190\1593}\201Q\244\131$o\149\196\003\1282#\244\212\181\253\219\230\211(\250\214(37\168\142::5y:\170\182\191$\031\203\172\092H\228\140!\1893\163\177OT\220\206\210\140\174\132D\1696r-\131\245\0173\209\203#g\162\173\001\015\029\163\219\010\208D6t\004\233\222\157\177\013~L\139a\156a\196\137u\243\254\021Hk\026D\028E\228Q\2103\031\175\239\142\013qjpW\130\028\161\143Ph\239\2395\214\171e\190\181\170\245\229\246Z#\196\254\232\255\127&t:\233\022c\133\228\236\250\001\180\197\251i\166\198s\203_\194$\191J\181R1\217\238\191\132\159\004\032s\203\026\133\187\031e9\186\012^XBJf\139\209\255\146\1732E\160\206\140\213\254)\176y7\204\023+\190\031\143\239-[\034)\244il\191\203x,\015V\167if\143\187\129\149=\031(f\030\019&\092RW\009/\226wm\021mj8\145\252\218\031\191|\247\092w\240\025\217UX\151+kF6\230F\156\253\253\242\229\027\026\250\004\032\174\018\202\244\183Rd&\241)\169\187\159\203\243\143\252\139\174\1532\025g\002$\220M_\152\172\149\004W\008\255\167\197:-Z\242\007q3@\152\207|\248.;\009\197>\196\238rjQR\026\217\003\011\145\193)\191\092\191\192\010\234\028Y@\172n\232\218dF\168\245\006\141\143\241\227\128\0144$\171rj_W\217?\232{b\186Br\252~\212\004(\129\032\197\163m\023\248\217\023e\197\176\030\186\194\197U\015)\153:\1400,\005\006\133s\134\168\196\003D9l\236\139\1628>&\222X\008/\183R&\255\1482\239<\170?\010{.:{\142\245\189]\010\177\014\148\206\223\000\167;F\196'\208\030\142\004\219\143`\227ko\221\209\191\032\175~o\0075\180\014\220\016G\023f$\150\138d\022:\170\232\178\151v\002\2310\1389Z\168\240\010z\193\015\232\205\034\000~\128>W\226x\022\190*Y\185\008l\197\197\144)\001x;\167n\149\241j]\138\241@\141\237-+\154*\1499l\158\226\142\140\233\022fE\001\156J+\213\194nv?\190\202\140\174\010\224s\219\193=\148'\141\030-v\176\174\242\165>\230\172G\231\228\179Q\026_\021\229\171,\201\000u7\235o<\238%\198\007\019V\161\178\229(\208\190\149\178*\179\178;)\213\146o\139\210G\157\131\0265\195\185m\015"
									},
									{
										3, "\028Y\224\150wd\227\194\213A(\175i%\196\152\138\207\227^\223\030\176s\210C\147{Qu\247\001@\181\013\001\189-\023\231\233\031\034\165,\028\2514\142\234\147\182\148\233\218#\200\222\007\191\185!i\148l\219\185\003\231\235\137\161>\014\252\159\131C\013\169\191s\1797\171\010r\200\230\003\1414P\198\181\194@\209U\168\141D\250&\177\175F{\005c\0038\169\143\2317\205\018bx\217\009\208\0167\034\168\189|\132F{\131y\180A\179\128bEnO+\014\219\253\245\254\201\254\21742\182\1811\157>K\145<\030\175.\219B\129\243\199\159\234\184\217&\153\234\173/\016\218\254\027\205\254IOJ|\244L8\245\181\234\186\211\147M\136\229\150<\173D\025\207\182\240Q\191\133\022\021\236\137\034'\196+o\146\201I\162\252\213\134]\178\181\014\013K\220A8\206\197\150\210`\144\138\159\010\190\161\164\171t\205\141z>\2483\130,$\153h\233K\007w\221C4\213VE\174\209j4\133-0\000\139[6s\156\002U\198\171Uk]\016\130\187\130Qe\030\016\233\235[#5\232B\172p\232\248\203\172\000y\188\2288l\234L\239\239\146\225\236\034+\252\006\2062[\228\204\238\212\201\200z\005P\236RW\173\160+\176\168\028\172DCE\003+\012"
									},
									{
										3, "\205\152\189@\148d\166\014\241{\239\223\187\170y\164\165\176\242\030\182\168\008u'9\159\019w\185dE\2111\243OE\244\133\2312e\024\003T\006-\128\138\026\141.}|!\011\129\032$Gb'\151\172:[\018\006\026\213\148'\180h\003\193\142\149\188\151B\216\195\184\186\023\157\164PUx=\150\092|\188\183]\137\231im\238)-\132\021\232\202\197\200\220\133\222@\228\211Z\255\004\206\190\174\219\133\225\179\130\249\209\201\003\216\003\012d\012\128\155\166d\177\195[S\200\034i\020i?\174\229\170\204\159\247|i\029\145.FEe\244R\174\207\225\176\092\200\224J\180Y\204\250\129a\028V\008D.\012\194\217\244<>zL|\197\224^2\016)a\142\153\239\237R\233\220\030\143G\022{\142\221*>\184E\194\209\219\161\147[\028Z\238&(\002\227\232\235\220\139\218h~\238J\213\153\244p\235\016\255\017\192-\234\191\225\165\181~t\229\170\249\025B\148KQ\216h\194\247\007\030l]~\187\210\244\235/X\185\016\248P\238-.\011\020\092\032\231\194\133\184E'=\236\136\197G\212X\201m{\183\161\233R\215\156u)\006l\131\247\181\178\226\177\1294O34\135\032\137\150Mn\013\151~\131\235\173\153grY\205x\183h\028@}\019\140U+c\229\161\092\128\153P\14064\027\179\195_pj\232\150c\133\219\193\017v)\016[K\162(Wy\248\219\017S\031\241J)\129\226\153x\009My\215\023\2283\163W\216\155\248\202\008\194J\222\023%\161W\183e4\196\212\152\1884,\140M\139\034\151\218\127\138\251\150|Ke@p3\165\203\222F\249\174\252\014\174R\020\144\016\186A\221-\160h6\204\005.\2087\230\131[\007TU\152\128\020\215\255\026\0105Z\173JR\175$\194\013\246\222\238\011\242\140\022\023[\159\157\009u\176\004\156\253\170\015\231\202\185r\173j\230P\092\155\217\249"
									},
									{
										3, "\251\228j\231|\213\018K,q\251\018\254JD\1973\205\004z`\2296\252,\240\240$\216\183\008Z\192\247\232\136v^\173\194\002\178\168A\207\030\0016\013\189L\218\006CF\246M\136\002D_lPO-rf\219\020&&\172HA\247\229\176]mgEH\128A6\025\162S\141z\180\138\142\145\224\141)\208\168|^,\002\010\005\130]\241'Z\165#\160T\222\200@=\225\130\236L\232\1327\236\192J\149e\007k\251l\009p\225^,0b,\171#\227A\224\171!\034\013\198*\023\136\182\224,\248\169{\172\192\190\227\160JNa\023p\239\190Q\178\008O<\014}|j\128\195\017T\241l^\216m\142N\224,\149\000h)\231\144\021\249-F\145\167;\183\203\238\141\009\002S\1966\174,\200\092\154~>\229*\162\023R\193T\022zZQ\180y\129\131\204\145}\145giuE\234\011\239\133\142\205\1436\239m\224p\184\032n\009\004\227\185I\205|\179\239\201K#\013\008r\184\185\194\171\223/\202\218\238\160\144\143\183\004\253\169g\220\255\142NNC\229\019]\153\226\006J\252G\127\230z\214\164(U\2192V\196\200\140\000\218\251\156\207k\227\178\092ke;&\154\135F4\241.\177\1729\224\253m^cQ&\180\233`\006\228\135\212\251\029\171g\002\223\140\013M\021y\226\028^wr\155-Rxm[\0198\021\000i[\187-8\167\025/\215\231t\254Xm<\216\211>v\132\190\011\251q\164K\220\157\202\239d%*<+M\184\205\005\164\251M\254\027\151\167#7\141fB\220O\010\229\161N\165\153K\022:\160\013\179\245\161\251\023\191\212I`J\013\157\018\241\214\162X\235\168>\034\196*2*\092\240\169\163X\002\152\019\001[\132b\187\021Nf\178\024\182\139\007\179\016\169R\131\247\196\008s\254(\166\130\198\219\171\231\190\246\002\021\175\220\174\154\013\137\153\1438\155\228\209\018\230kA\127\127\214\154\249\204\152\189\150}|\232E\235G>\241q\243J\221\143\170\032\192q\213/\244)[\247d\003\177\012B\132\188+\221\237\175k\013nY)\246\226}\155\230\221\205\218\028K\002)9)\2006aM\218\181\129[Q\2121\002\165\157\023Z\214qg\236\195_\017VkO\159\241X\254\172\213\204\214g\130\128\173\233@\176\229\134\157\031\252"
									},
									{
										3, "\225w/\158\244\193M#\161\003}\151{\169\200\156\197\248\002\028\154\130Q\217l*8?\031\207yg\231\022iwu\150\148\187\141\145\212\130$\128\0194\236\246\157\219|\216\240\178\151u\246\196\173\253jAX\142\159x\155\029\131\029\250B\237%d\240\002\092\215Q\147#\135\194\002@\230!\162\153\029h&\031\251\227\159\182@\212\021\249mu[\031t\174\161\241X\020\028$\006[w\243\193\184\003\011@\127\010\251b\206T\193.\174\197B^j\006\131FM\145\009\248\131\143\199\252\000H\147\175\032\202\221\253\206\251\030\188\143E\176\1639\249cO\028)\195!\230:e\184K\183\162\161=1\141\174\207\002\024\137\220O)\235\021F`\156[\142^\197N\231\244u5\163Z\010x\029A7h\247\127d\145\144\151\240\131I)-\013\235\141\188ls\004c\204^\250\159\016F\243f\1346\152\187os\150\130\237\0307\014\180\008s\034G\137\025\140\141c\207\0131\232\181\240Wg\020\024\017\253GbJ\005\255\246H\150X\206\031\238\006\2063\191\012H!U\239\164\029\143\130\030\217\158V\170\158LT\008I3N`7g4\205g_\1286$c\251\202\251\232\172\022\219\022\175^A\178\166\253\157[-\021\168\028\219\200\133?\014\171\183;\207\246\243h\181\191dH\224\182\163\032\240\2004z~\188K\021\215\219\190\010H\131\143\149g\0329|\139\247w\187b\254\182\175\160\225\001\237W\148\247l\0298P\252\174Zz\245\137\2509D\215\251\249L\241P\027\2027\232f<\155\166\206\128\003\222\008*^\207\221\025\140\215~*\016;T-\016d:\175N\241\226%\208\019\238\240\237\154\140\192\159|\137\006\129}uB\253\005\204z5\176\184\166\173p=\143\170\013\199a\254\204k/\027\1749\010\144\1493\178{\198\184\1897\2064\166\001\155\141\200\134/\245\129\020\229\019\148\019n\024\232\000\245[\185\202\193\007p\193\164c92-u6\172\248bL\173\239;\217S\186\252\183$\140\213\141e\013\145\217\167\168Iv\145\015\246(S\155\027~E\031\158\184c\226\140,\222\1617\173\166\245\154\188\239\1882/W\224\182\142\215\169$\149\167\233Z\220\243/\016\132\026\2134\244\175\244&\007e`\2308#\246\141\158\1841\190(\239\237\130B\010;\221f\142O\018"
									},
									{
										3, "fAE\181E\160+\221\238>mALPGj\028\175\148\139\010\1392]\243\146M6\013\192/\174\034\214]0\225\170\253\129HuO\168\142\234\220\223\229\2144\142\216T4-Z\206\148\248eHn'\014\251\200\165\183\159\237]\248\169\247Y\013\014\017,\143\006\031\254\245\242\169.(\211r\242m\190%\230QeF\137\138\150\237\010\239[\004\167%\092G6t[\180\248\153a8Hq\130\154b\175\022\019\216\165\161\170\135\177\180\233\174\015ek\157\022\153~\011\235\129\172\236\208\127\131\190\034\192`:\216\215O\180c\204z?\008\253\156\249;\151\255\179]Y\241\2491W\135\2482\136\173=\204\238\142e\156\166\019r\214\000\019\143l\145\137\165#\148eF\185\020\172\169k+\152W\020-#\249\229[\239\243oa0}\250\006z\198\179F\152\254\250\1617\131D\030\172\013\184P\237}\011\164\007*\242\169\157k\009\251Q\187l\025\022N\158\004\008\004`\237H\005_\188\212\032\197\211\149!\017\015\022j\183\132^_\021\020P\188\230\218\220>\024k\132\240y4\009\251\246\220\129\000O4\154\2471\014\021\193\180\015\230s~\2524\243\009\140\212\201y\209\169\184e\240\158\158\177\135P\246\173}\253\180\015\092\254\230n\157\161\166\128Y7\1536\221\223\196\0084\218\180\027\225\142\003\156\207\022\161\131\227\015I%\231\149\127\0074l\144j\158\192\147\220\227\003al#\013\011\248n\165X\150\139\202\247\164e\221\243@\157R\092\240\222\245\137s\034)^Z\029\204T\232j\138\234Kw$\250|*\235\014\164\145td&\168\023\161Q\254\0122\160gK\008Dg\225\214U'\159#\024$\144\230\206Jz\195\229c(\199&\226\157\215\235$e\182\1800\175bn\143g\027\167\165\166\017J\134,\252\252\0016\210\167\187,\149W1\201\223\022\186\235\13055\009e\016\133\163k\024o\240\198\186\009\178\159\224Y\027\001b'"
									},
									{
										3, "Ykt\222,\226\006jU\180Z\172$H\022J\152\143\219}2\151\028'x\172A?\213\128fT\187\240bgI\229\192\149q\016\018\190tX\150\230\020od\148\018\208\211\027G4\206\130<G\151Q\229\020\024\163,\012\157\142\225\134\194\029((w\199l36\222\2001\244\209\129/UPv)r?\162J\132\225s\2303\192\017Xr\165\010\246\193v[\204er\227\197\188\219\184<%\240y\013Qh\176\005>6s\165\242t\236\230V*w\0301\029Jt\237\169\245\223\020)\024\251UB\253!\179\174\160\234\237vJ+Qk\142{\169\147LP.O\192\001GMb\019\006\175\034\022\144\172O\215\176\207\235\175C\028(\014\156\242\138\014\200\231\012\023\130N\244r\0343\181$\015\0143\032\092-d\231\161\203.c^\025P\241\146\131?U\216\163\134\213w!\031\246\198\010\163\17175\162s\215\016[\181J\168\245\187\245\212\164\245i\243\002;\1812AB\240g\231Sq2\015\169,Ej\245\216\143\155\030\155wqf\242\015\016)\191\253\016S\003\026/\1724\008\201\027\147\233\250\211\2315Q\024\017\155\241\249%\011\1982V{`&%q\182C\192\012\223\226|U.qZ\212\141'\143\170^\179<\222\213Y\240\024\249\004\017V\002[\028\231\232\003\194\215\174\243\010\152z\127\0153\188\191\136\030\228\239\141!\185\034\246\013Ql\009\159\150\223\140\223\247\159rz`\244\211\238\209\030\236\237\130A\155S\151fn\148\234\208\187\237\208\201\178\208\172\200{\156\252|^k\252^\007\240\092Vi*\020\188\173\220\217\000\143\008\161\016\031v\209\147UAY0\216\148\024\184HRtc\235\025\180WJe&\216\211\195\167!$=\092lI\144\013\202|\157\179z\009\162[\170i6\210\003p\161\023r;;S\017\202*\139\0087\183B\144\154\1688\224\220\248\235\092\022%7\137\241s\001\184\249\190\228\201\254\161h\210=\239\010\184K\252\255\012\2224r\154\170\007\008\167\153,\021\173yy\165\212Q\249G\220\241\233\203\172\212\165\200\187\146xVi\202z\010\197\215)lK\148*\181Qc\023A\176R\019\236\139\1689\135\021x<f\193\131\253\187\132\163\008\143\034\158\143\191\026\184\143V\164\213\249t\231wO\149\250{&\224\197\127\201\015.\252\132\187\180\235\233l\127\135\199\029i\203\2212>\166\132Q\007\030\004T\174~"
									},
									{
										3, "\178\252\206\229\224a\1987\022\202\189\189I5$\134l\187\177s3\239\014Y\144\000\208\166\024@\206y\224\138\221\017{A\181\192\179J\148\136!A\210\173\156\251\238\185\032\202Fd\233\232`Kid\025\232U\134*Y\229P%\196\172i\001\151\001\025\223=b\231\161Z\001\229\189\148Z\143\214\011mg\223\197\251r\211\130\174\181\208?b\135\140\148z+u\001L\222\029F\009\249G\011\000\252)\244R_\209`P\212\010=\239\134\203|\236!\243\003\193\139\011RTo\014\153\178~\189\142\211\231\162\092\144K\255\003y\173tj\223\246\238D)\248\016>,\202\0235\254\196i\013\021\206\024>\141\177\017\168zD3T\239\008\158\187\230\021!nr\185To\002\159\241*f\141\211!\023\139>\196R\245\226\160\017\232\0006%\185G\221l\154\165\018v\151\092Ks\004\206>\214\147fO\157\152\172>\182\201\009\251K\009;\138E5\160,\186/ft\162|\004G\138\138\214\187\092\092\016u\179\190\146\231q\002B\219\195\210\144\251Z9\162\018\151\153\237\221\198\159\181\154\192}\25101\173\0265h\228g\250R\243Nu\139\179\196\020\216\183\144\182\031\247`#'\194\220Bbr\223\031%\028}\233\139\149\142\190x[\236\254\009\016\158{Q\015\144\160\214w\197\175\208^\202B\024\247\232\212\228\005]\175\201\134X\197U\211\228\243\189\181\183\166\252\027\232\231\183\030\031\193\225Yi4\239*\182+|\193\243|\233\230l\162\252\172\209\220\204\030\133\251\227l6\223\176K\164\242\229\031#uU&\229\210\236p\138\023\247\020\229\029\133\1884#\252\191@\028\013\127\180\238B\013\233\179e]\003N\138\177\225\180\201yu\215eMk\245K|\253\255\240'\2165\226\224\154Vf\242\157\163\2290\236"
									},
									{
										3, "\213\240\148\146\027\200\006\244\223\216kH\204\162\028<Y\227sG\218\142\016o\190~\166\189\030\194\245<^=T\013\1764\177C\201)\240.f\170\175*\216Qj\002J\183u\133.=\163\027\031\201\175X\164\220Ba|\0090)\194\202\199O\163YF\1805\017\032\010\141\185\002\219\023\018\20318j\254jz\151\027A\163\147\191\212\186\245\136|5\247\140\024\004\022\181\203\155A\142.O!\196\010\197\164B\023\136\249\137J\034\0015\217\156f;\0273JML>\251\168zpR\012\009\029\205z\196\136\025}_[b\170\165\167B\008\155I\000{>\190\134}\144e\2161s:\244\198P\213\1990\030E\162x\209\137@q\200_9K\247\139\203\142\206N\214q\227{\225\217T[t\247\133=\211oA\252<\144\234\187\006Fa=\189BH\002\191\002\152\001\001)\212\191^6\137_9J\207%\240SY\128J\205\021\172}\148;\213\222\169\007\018\0139\233\224jU\189\144\1653a\199)\146q+C\2161\242\246\015F\210x\233U\156\133s\024\1793.\192[\254\155\208%\192\239\213>\168\229\003n\141\237\008%\182\021\021\207\227\202\249\180T\239\169\198\019.\030\179\186\217\152\205\154\134\224D\194\147~\242$\244\174\153\092\220\142\192OT\0058\0099L$\190lQ\253\156\021\170\227\232Za\243]g5\206<\208\158\172\186\145\153(\234\236GV\219\147\215\162\020l\235{O\138\166dos\010\167#\236\150%\217\213\158\189<n\010\1803P\246\237\176\127\129\008\144N\012\194\196\129\254\002[\223\150\003\165m1\210\017\018\210Y\173\016\136[[\220\015\228X\005\228\183-:\179\179\158.<S\214-u\240\161\208\216\011\236\2003\206\2342I;\154L\253/\165\127\161\180\131g\207\219\008\1277\151\231\017U\130\228\130\029\022\032\199+c\158\135\009|\163\192\034o/\219\135K\152\180}\147\158([\006\224\178\024rXw\253\191CT\137\155\176\005\149\132E\008\241\163;d\010q\026\011\200\144\234;\164\128\184:],\003b\142\135\227E\209c\0097\159\248l@\006\173\005\202\161r\228\181\236\205\169\255f\174i\144\030\136U0d:F\2063\156n1\172=\132\027\165\015\008v\127@\182\157\201~\246\201Q\181\199\231\213\166M\185\205\190lM\006%]\002l\005\242\243m\233\253\127\189\186o\220\157\242\021eZ\030\196\1872m@h9\010;\183iSA\163sN\130\032!\219\130\232C\157\229\151\186\220\175uE\006\231=\024g\155\255\001T\160\223N\201#\225\019\128\220\203\149~B\015V\147\245;\182\238Vl"
									},
									{
										3, "\021\193r\030H\1506\244\002\158($\200\208\184\002\18863\163a:\173X\031g\028h\008\219\227Yq\221\135\002^.\186%(e)\225\147Q\239)\198\223\197\248\147\158\018^F\143\230\001Z\155]B\190$\034Q\017\014Q\215\004+\217Ny\234\212\162\030\162\247\201h\230\203\028\241\212\171\0328\214\186]Q\138\255Qi\001(@\144\006\153\173\159\231\255W\143/\227\152^q\249\010\015U\143\254\020s\215\163\028\191j\213_@\235n\215\216\187\167\208eM\209Gd\180\214\148\166q\127\152\201\016\010\239\023\253\030\016T\127\011\131z\092{\2407BX>y\034K\206\220<`pJ\241\181?\237\178\014\128\215x\172\234\159^\181\032\198\217{\015T\008\251\151\242\021\027\0112W\138]S\129ok\165\218\011\004\163\134\245\252Y\175\171\150\163z:\151o\141!z\217]\216\178\009\022}\162X9\172{\173d\216\231\129\197\172\144\212\227\218\148Hw\169i\212\214\211\214&9\176x6\254\251#\179lA\150\204T\023\159\234.\026\194K\003$3\173\210\127e\171\255\199X\209\165kfh\159U\0102.\201a\017_>v\127\237'\185D\025aQ\211\011\2176DU\179\028!\178\197\2432Q\222\157tr\177\245\028\155\222\231/\142\141\159\162^\177\210\230\225\225\159\139\127+\000\014>\239\195\170~\195\240Ka\138\1408\003\182\242\130\184\032@\138\240\034\166i\209\142P\163\186\020\150\200\253\129L\016Z?n\246@\000A\149\144\149\246\163\220\169QfP\151\137PEH1\166\034=\247\227\152\163\248~jc~\167\144\234\032\017\242\253\196\147\192\229\199K\168m\209^p\149<[h\018\167B\015@\1673i\188\213\236\194\130\016j\191\153\225\200L;\032\145F\243\008\193\209\020\185\235I4=j\018\025\155J\184\172\182\204jho\128F\0161w\194\200\248\020\130\032#\155:\003\174p\240mLo\148\027\028\140^\191X1\142\242\131w\230\092\168\008\180E\196\012\161AV\132\022\145\191\222\215\133S'i\000\252\130\129\007\183\216\236\233X\187c\135v\174w\134\254\092\236\2092\031C\243\173\003\092Xo\251mr"
									},
									{
										3, "\208\186\251m,\163\137\2024\223\236\240\251H?\015\1866Vx\034vet?j\162`\247D\240>\000\229\155H\196yd\018[\205;\232\187\002\178kj\174\009\237\130\226\144\166\160+\005\0025,s\244R\238y\2521'\005\006|m\168\143=i/\176\156\224\239\135_F\224\221\206\156\178\199\198D@\178C\020\255\229\189\236A\232\200\157\010`\189\234\207\247DoGM\207\220&\153\025\015\250w1\127,\190\138\161J\226\176\252\212b\158{.D2\197\014\136\233\155\248\224\229\247\150\132\004\177\186OO\205\151\216\014F\132\238\137\208\209\026e\143\130u~\155U\032\162\141\198\204\010\254\010\248\150oz\165\183,\250y\170\013\137\232\225\174\230R\135\202\179(\127\133\236f\235q\127\178\161\2383S\175|\194}l\253o3\213i\203-\000}w\170\138\209\233^\020CWj\187\181\012\143\219c\251\204\203\015\246\166\184\174\162\193\163\031\245\184\249\194\013\016\186\021|#\156-?\239\0073\129\027\171\1741\181\212+.V\220\028S{\208\164K\163uu\029[1\145\244@\239c9\031\240E\173\186y\174\199\232\200}\192R\020\143\0087\213x1\150\1722pf\253\254f\162X1\199EZ.\149m\2475e\240\2353p\194\216\177\0220\015\223\165\004CNa\237\216\245XC\230\014\159J\135\180u\209\034\152\029\148\160KP*\240!\229[\001\224z\178\013\148p\202\163e\163\026\190\172F\159\230pt\214\034\254k\021\153\128\0058\003\255>f.\243\224bdz\005\157\131G\146a5X8mK\223\136\182\226\212\027\032\140\154n`\0094\212\168D\174\014\216\176\250B\251\200\152h!\023\140=\199\218'_\250u9\158\135\145\134!-cR\239G\206T\138\155t\253\204\188\246\172\185\130H[2\147h\203\225;\141\193i\024\007\251A\176)\146\216}\216\013lB#\235s\157[\007\201\174\241h\133p\232x!\235\204\182\216\023Oju\209\130#a1\222\232~\231\205\196%\148_2\228P\224\136\246\230\020>\156\172\020$\233#\027\007\160?\234&6\205\155q\130N\017\186\225a\014d\246\209e\242\0924\000\134zz\245\198\183\235\013\034\222\191\003\21627\254n\143\149\128H\175\237\173\175\182\018\197\0154\238\005\016\009\176g\185o\008\009\204\254s\233&X\181\139\221\247\165\201\134\217<\156\177\254\130\163\140\216:N\233\178\127\010\239\194,o\004x\160\198q\253\195F\009L.{\194\022]w\210\152\143SA\202\142\222\154j;\177\158-b\169\222\253\157\208\182L?:q1\154\0141\179q\006"
									},
									{
										3, "g\178\144\247Y\027\141\217\171\152\151!Q\220\233V\231NC]+k\187\216B\2331\127`\165\219\243\138y2\152\239\207BH\225Qt\142\021\207^t\198\221\001\020\021\242[\208\244\140.mG\238\250j\231H3<\208\017-{^\188,\209\162\006\130S3p\004y\159\231\149\008\194\173\237\136\140\223\020\217\187`\213FAGP#\238\165\008.\208\158\0062\186$\210\032:\234\020\251b\209\200\201\180\180O\1821\008\131R\147\020&\242\007\152\250\160Ud\224\197\177:hm\017\151\214\173\0240\143\002\026\242\245{\150\245s\175\241/\213b\160aQ#\222\2548\242\162\140|\147'\210\159\227\1537\133\171`\161\149*8\216m\239\152\215a\142\002<C[\214I\227Y\236\201\238\253Y3KN\132\184b\253\174\128x\195ftN\182\005Gr\031i\1297\149\187\132[Y\146\160\213\176D%3N\213\028\032\254\092\142\218\1352f\211\148\180?=\185\1944f\206Q\014\232g\128'\179%\034\154\012NTX\218\182\194\162<\227=\022\244&\219\134I\237\021t\184\237\158z\177j\197\255\012@\172\162\027\149\219u`{Q\195'\133@\202x\133u\008\168\230\160\211\234gZ\006\253r4\034\015mhT\025\199\159\131n\190\179\220nO\146\229\228\237V\217<+L)1\1679\225\013\031}\159V\204\205\179\251\1758%Ot\232\189ocZ~\253\233\018tO\1980!\2347\226\212T\022\000\220\214X\228\169A\219\142''\254\034\154\1534\028\233\217z\149\149f\191zw\255\226\031:\253\253y\157\168\222^h\176Xl\230\192\201\092\027\130>\131G,50UV\189\254\225i\211D\027\180\145\252\182H\223\007\018\020zV|\200<j\136\150\185?/1\165\157\244\197\212\199\008H\225\245u#\200!Y\138\030[K\204x\031\2539Vg\198+\234\238\140a)\189\027jK\180\255!p\165\194\232B}\154\180R;\155~D\218\131}Z\025\034\175\138\031\159\003\025\226\241\226\020x\252\017\216\002\205\219"
									},
									{
										3, "\0162.X\172\031\140\134rA\130r\013\003'Z\008\242\000}|:*o\177\206\211\013\210\214\016M>\025\192\150%\255HK!\252\145\241\217\232:\188W\252a'\217\246J\165\2556\137W'K\185\171e}L\197\183\195\152*\195e\224o\176V^\225#Q\131\244|\189^\190\018\175\235*?|\237CLh\195\159\233\191\025Y\200\243\199\030/\2295\144\138\241\1566\242\169\193\241D\009\157Yq\164\166\165\174[\027\1797\026\167~\129\026\213\149\245;E\191yN\211\188\183/\181\213\133\240Y\137<\234\021\179\246\131\020\249\132\203\034_\128j\196\199\225\028ig\1680\214A2\031p\137+\143o&\133\169~\251yWo\233\177ct1\133QG&q)\002\217\196x\227HW\135\194E\231\198\159\155\031\217\183\008\167]\196\225\235\146*l\203\194\255\181\209\227\021G\239\236\017\177B\235b\218\029\171\224%\172o_\247\005\024\149$\233\029\031\160\251\013mu\151\024<\010\2214\160\189\229\222\171\166\146R\176k\008\021\016c\243\243\161\216\236`\231\003/\237\198\186\149\172\182\020\167\092\184\223u\167&\226_\228\190\191@[0m\240K\232\143\010\230\128\129\228\239Rh\152k\198\244U\238D\199C\178^\150\010\092\1551\135\212\248\006QK\026\155J\133\244\017r\209\213wy\177\138L]\216\017r\250#\009\226\140\019\155\030\147~W\168\186\021Mo\173\244\019\025\132I\193W\148\034C\184\154\137R\031\162;ZS\216:\219\137=\008\021\209\224p\004\160`~&X\141\153\1734\182z0\251\190C\181\218\034\255\247E\222D(\174\217\011\225\1847\187\142\164\0298\143Y\205\226\128\189\143\183\200\225h\220\2454S\239\189\245\019\017\145\181\232$}\19613i\249\247*\1499\202\003\153)\242\242\175\227\003V\032nw\227\246g\168\135\222\216\201\199\145\194\187l\131\158\176\021\213>\134tLR\247\009\129\233\249\032\159*&N#\1901\197P\255\224[\007\006@\238\211w\164\238[}.\154\227"
									},
									{
										3, "[\002\208\220q&\023\189\134\236\196\179\029*\244\237EA\150\201(\192\136M\008\030\236#\217f\171\009\192\198yR\191?\148D\141chP:\156<\165h\243\135\128\188\147\209\015\139\242hZC\182t\227\167\169\150\142j#O7\179z\148\139x^\012\163y\018@\016<\201\210\234c]\214\233\210eL\132\137\131\202\017\174a\182\167\250\028\223=\201\200\130\006R\183L\227\163\222]\186H\193_Mh\004aLrr\136\226(^J\222\013\139\189\137V\130\217\180\231\223D\005\239\186\136\145+\153\174F\013\240\168Q\169\205\014\024\182\217\141gD\163.\221y\146\198\2332\187\226\169\224\189\186\164\016\020``#g\167\236+\168\133\138R\211\208\172'5\246b\215\183\183\158l\193.\250\206\138\155\2441\150<%\025\159\023\203W\172\242\156&\226UV@[t\034\152\004\028\148\183X\160\170\186\226\170\207)\198H\232.\174\146\228\224\132J_/\026j\169-7\229\160\223x\143\007\209\171\174\2031qdG\006g@k\034\249\216\212\214\191\020\197s\018\242NOe+\133H\234\019H\014`\153J\030\197\226M-\246~\214\225c\164\028\017?\203\025\000\0240LC\146\182@\191\000IrFMB\2541\157\178\190\151\028\131\1797\243|\013\229%\156?c*2&)\008\138\178\200\021#\159Z\154\190\177H\016\235\190x\194K5\196Fr\149\160U\141\156;F\130Q\205\240v7\031\172>6\177\030\181\028\151\251\144%je\030\228\022l\206\162\253\150<\010\202!\211\207!H\145\232\030Y\218\148+\248c\146q@*p{\248p#\172!\000g\019\166\224Ou\243\145j\218WD\212\137\217c\017j*w\147~\128\204\203=\226\155\004\137\011\023\176\226P\221\179\015HF\007Do\240\230^r\007eGq\000?\250C\022\137}\127\137\028\173\160k\012-T\003\176\186\030\215\252\004.\184\246\136d\248U\169hF\255\021[\092\173\209\186\249\243.[\0153\181#\1385qf\218E\010\0276\161\194@\137\242|e\226N\213\226\186\025\136~\243\030\158\157\167$\151\2127\208j\198\007\031\173_\032\242W\226\149g\179\188\208\146\143|\180\134\198\187#\139\217\233\177/1FxEW5d\017\193\203\135a\224PZ}}\019\170|W\152\199\238\207x\000.Q\010\004%q@%F[\174\004's\010?\184{}.\220\144\022\015\004\165q@\211j\127\188\248\235I{\190\221\031\168\019\212l\234\185\005\214x\000\031R\231^Y\010\017`N\185\154w\127\232P\1975\140_\000^Z\006\223\017\022\000l\171d\171\225\145n\162\217+{\244\243\025\208y\160Iq\165\169<<\186\247(\182HE\151\027\177\221\192L\253\144z\176\010\210\017\216Sme\134\130\021/\202\201\219\164\238\226\129:\242i\177\229\193\2033\242\163a\014\232O\175\203\235\131\226"
									},
									{
										3, "M\142\156n\233@\228\213_C2\239\158\022\021.\018\237\006\148N\183\010Y\225I\186\251\167\223\169\163\142\189\011\005+\138\013\023\156\127>z\021\128\227n\216\199\009\157\208\253\018f\194\185\021\180\185yx$\031Y<\164\248\136\012C\019`\143\203/\133\213$\150^\002\180\163qc\031\228\247\231\180~\012\225\234\002\206XD\1791z`\235WS*\153C\034\235\237\003\194\156\232\139\2458\186\174\012yL>Z\003}\248\188\129\171\233\143O\190\216u\181\133\142\1839\157\136\153%(\006\016\007jg\134\003\205\230\184\210K\253\207Z;6\150\1302Z\216\003P8\015\193\031\243\207k\171Cg\213\241\169\173\241\249\150H.\139\127?\207\148\184\160\225D\021]\157\000\024\243\029\225\2238\161\234\238v\217\184c\202-e\148\234%\174Z:\246p\179\136\229\145\182\215\018\185\027\174\196O\189\235`9\217\176\143\002\193\030\235(\187\234\168\192a\214\013\0019\250CIxTB\028\148\013\150\169\137\252\236\127h\189\199\2370\194\012\021.\195e\186\181OW0\017\133\213)C\249\143\255\171\012\150\238\213\034\176P2w\250j%\032!\0139\241\000\249\019G:|5z\200%\182%46T\021\175\175\199\002\221\137Ys\208\131*JL\1970F(\203\172\252\028\215Sz\165\210\209\214l\024:p#Z\135\1639\209\019M>\181\1287MF\245\236\008\018\240Gx\005\030\190\150\234\167\172\213\015\025\017\171\204J\236]\191\168\201\222\225\225\135\213\232\246B\2183$I\018\026\247\205\232O$\253MO\168\028\251\213\254%\155\210f\201k\204\236S.\002\134\231I\150\204ns\210\232O\252\168\180j\160`(\1671\134M\133\204\183r\204b?\024\148\167\002\030\2509\198\185DI*B\195\241V\175\237I\019.<\156\138\206\003\028>y\008\247\211\180\000\236GK\165\207S\225@\012\005\017\209\205\145\186\225\024K`]\194\1388\157\242\199\176\026\244D\236\027\139\174$5\016\222u\209\132aoU\162\205\182m\214\176\160Mb\145`\182OV*2\255\127\007"
									},
									{
										3, "\159\159\009\238\155`u\253\162\007\023E\149\169\233\148X\013\211\158E|}\2465r\236\243\211Z\003\128\146\228!\240\1467\143r\214\246\234\233NN\249\140\034\211\231\175;\202\215\007c\185\144\130Z\180`\212\221\192\135T\017\143@O7\142\193S\019\128%V\012\192w\212\147\139\021\032k\232\182(\166\187\029\194\154\234\175\217\255\1977\011\171I\196\141\146\253\245S#0\014\147G\161%1\236p\189\034US\025\189P\019J\196H\215\002|V\031\180H!\006(\242;\219\251\151\138\168\219{\178=\203?U\211R\163\228e\175\136=d\250\162\221\147+\007o\224\163\199\017\205D\214%0@Lm1e`\154\181\237\011\139\024c\255\157\187\000\024\139\241\026>])\143;'\251\161\144\016\0196\2025&\024\015\001s\245\211m\144\250a\027\132\019\017\179\212\248\252e\013v\232\208\176\008\216\149p\246\179CH\230\159\008\137\246y\147Fq\159\008\134\203\026\186C^\239\130D\241\192%\127\1436T\179O\2281\207ip\144T[\211\1845\194\000\161\245,>Eu\191\239<\190\165G\210\218\133\172\235\147R\240\191\134zs\149B})\024\158\197\165\2289\225\127-,2_)K1\210k\255\246\008}\255\205\208\016\005~\204\145ud\147?o\195\156\028\006H\184-\132,\223v\236\177*\215\252-c\024\001%\1555\173\162yEc\145\015\209[-\193B7s|Iri,\185:\149Q\009\240\206\032\175K%\254N}\1854\130\006\029I!\163{\163cF\020\250\005\194\1564\189z\140dV\138\008aF\228wl\236\021-\188\018\185&o\248\173\162}i\025.\255\240\150\162\137x\164p\162\246R\006\185\015\178\149\022\183\130\187\152\234\202\224\190\163}\023\021\136\015\155\242\246\180\234\214)\163S\221\201H\162\146DF\004\127\207\228q\009|\133\152\020X\236"
									},
									{
										3, "\178\034\142\211^\196\153\164\228\225\002\005\153\001\194\195&@du2'\255~M\186\140]\002Q\0011\238\006A\168\247Y?\000}\145Z\188!N`&\024\152\133q\154\144\162U\092W\198d68_F\182\004\131\173\153\202\244\167\177\211\179\228E\198\171\146\130\032\130\176\001\198\1877\034Alu\130]\141LG\190\155\016\198{{\024\246\212\092\151M\188;\199\199\141v\222\163w\186\029\028\127\152\160\129R\155/\222'B\236C<iw\218\226\170\020\008\205\133x\010R\166(\013\210\129\241e\194[97\154\136y\011\007\237W\001\226DC\130P\189\175\172|\156\177Gf~\174K]\003\148\021\158S\216\193[/\013\253\206\022*\161\130pe\223{\020\168\186F\178\190v\203Ry)K\240\198\195\201\135\187@%\175\207\230LAA\188\185\031%\180M\191\151\212\206\155*\195.\220\146\132\194\194\003\003\011+\250}(\012\225y\224J\192\029\145\203\032r)\162>\246\237\017\0226\165\016\165\127\200\187\092\162\179\206\003NM7\219\026\251\244\241\221\254\131\004M\140\168\192c,1/\235\226\239\231\240\005\158\174\025;\028\148\189\251\225\181\1407\025\232tn\024\032X\175\015\133\233\209\131\136\016\210\221B\128.\233\220\236\161\005\192\158\250a\133\029k\151\009\236\215\027\168o\015\212\231dA\014l\142\240\203\135\165\006\254l\234S\011\211q)\196\228k\190\009\017\196\222\025;7\025\145\250\177x\1635\193\186g\136?\161\255x\211D\208\233\162\016\1809\200\209\010\241\017n\243e\195]\144\034\183V\232m\128\010m\219\025\202t\211\223\239>S\008\190\000Y\255\176+\2299\211\025\012\034k\206\156\006e\174?X\141\198_\186E\028\232\021B\137g\142c\177\185\253\023\238&\092!\187\183q\158\092)\015\143h\018\189T\218m\021\200Tr\130\221\191\213\205F\149\013\154Za\017\017\022$\148\006\001\158\140\150\185\020\216\202\197\162\183O\217\003\009\193H\194\190h\002j\227R\211\235W\237\169@\203\215+go\023\220\165\185\212\007O1\168U\1839\141\137\153d\148\217\189ZJgZ\132mw\024R=I:K8h3L?\1662d\034\000\092k\157\013hv\242\251/\149\240k3\239Y\027\179y\152\249\146\155w}d\024\092\127\014\011\249\140\237\025FJ1\001\162d\206\213\142\220\227\212\032oY*\236\193u\130\251\187a~1\200\147\146\030\177\185\132\032C\254x\139u\163\213w\179\019t\228\032%\171\030HS\253\241\021JK^\199Tx\191R?\155K\245\182\218\032S\030Qc?\183`\159PK7+e\141v\165m7L\032\143\026\173]\183y\210\196\200\028\255\169\245g\190\137\127\002u\022\020\148etr\178I\027t\176\016\216\161\216\247\013\022\021\1573\180oP\179\034\248\152N\226"
									},
									{
										3, "\012\023n\135\017\168\208\238\166\133\0268D\145\185\019\017\2251_\136X\240:h\173\228\229\021\227\192\213\136B]I\005\153\174\144\224\196\158S3\018V\194\162\176\011[\155V\023\189\020\165\210\142\225\005\188v\009\138\201\028#\146\206\009\216\145tj\174\247\134A\137\209\249\130\167\180\173\206\130_Q>\186\230\192m\146\246!_\152\092\189\034oew\246\179\213\162\011\240\191\156.s\239\189\141\163\2243[\244\168\177%\226Hh5\163\190\214\223h]Of\251\1421\005\092\231\215w\241\005z!\026\155\138\215n\017`\029:\188\179\225\255\134P|\023\015\229\192~\191\214\234\239\245ms~\252\242e\208\140\209u\228G\132\254'Z\182\029\186\026\218\212\163\213,\237(\131\193dM\187\151<\182\246p\029\162\025[\216\244\190\205k\008\155\031\252u\213\005\008#\136\207t\010\245\243\181\232\238|\135#\023X\2437<\025\131\010\151Z\030/\176,\233\234}\175\236\132\234\127\229s|v\153\2549\016G\224\190\229B\251\009f\223%\129\239a\179\161\134G\192X\235Z\198\021\238Q\204\022\174\092\189V\016\173\004\240xP\221\012X\178\197R@\029\144\206_\216o\218IQ<\173\147J\032FN\215\185\0299d2L\000H@a\249\138\008r6\252\210\231+\203Q0\233\005\212\009\092b\201\235*'\034K9\166R\246\184\173U\241^\141\192D\235\149\208\223'\030\183\017[\169\004\157E\152\231\226\140:\021zN\215d\219Krj\251?\221\144\018,\012J\010*\159;\135\022\223\194\188<^Zd:\150K\181L\231{\225\014\181\001\211\191\179\1454\034~\145\178\027\199\002\132\154RO\135\190\141hUB\231\136\248A\019\181\166\242;\218V\024B\231\1294\219\0089\139\205_H\022\200Q\209\200<\137\151\003S\231\135\135>9C+S\135\131\030\028\145\023\224\155a\143e\151\240-1X\255\218\201@\145\137\177\146J?\021\236<^4\165\156\231\200\025\141C\220\152\214K\252\190W+r_\015\013\032\150J(\248\241\252g\150\169=\254\255\153\167W]\209I\1698\018\140\230\222\179\194\014\166\203\150d]X\203@)i\244P\026\008\003\173\246\032Zf*\140\234\192\1852\146\172\223\161\186\127\194\255\130\151\255^\018\199\163\189\002yq\2438^\229\243`|\147\224\009G\169\191\190\240\195P\127\229\255\001\190\135W\184\246\136\194\131\193\155i\197\138\020e\196\127\1324"
									},
									{
										3, "\141\200z\136K\248\141\144U\180\201\149^\181\186\174\200a\009\007\193\239b(f\214\143\185\193\008\188\143\023\245\201\132v\194\227\0036\187\163\006J\151b\151z\242\148\132\161\169{\242H\030\2004\167Y\220F\172\255\231\202\248?\192^\210\182\017\005\210,\168\179\185V\008\023\240\1566\198P\235\234\012\163\225\195m+w\143\129O#\202|\030%u\174I9\240\011]\240|\215\244<\207;\022\197C'\239!\130;kB\032\241\179\187/\024Xd\188tx\181U$\159\002\165\190\140\215\235$\241\142O*\180X\022\025C\254\214\221h\218\181\034\163\155+l\026\128^v\186\145\225\177`5\166\244\146\226\211g\145@\198\188\188\019\242\138\201\161H(\132^\203\139\244\138\189\215\131F\206\177\197\240)6\013\130%w\253v/\148\129\004\214]x83]hL\209t.\161j\017\149\135\209d\171\228\007\129@\032!r\157\209\204\238\020\006\186\004\020\167\168\024\192\225\209\176\193\030\218\028\148\168\146\131\214\138\241\027\149;P\225q\162\158\015\187\234\165Cm\185\008n\191p\202\180\208\223,\141\027\224\141\179\1840\180\251\018\186\164j\241\213-\203\187\231\144Z4\009\195\170>\238`\187\142\223\234\2502BGq1\144j\224\224kRz\184=\014\146\153\133\159\015\177\169]\024-\195|T4\155\227\015\249\2104\254\215\092\187\026K\166]X\206\226^\034\218[U\204\153\238M\174u]\142&u#\178\178;L\244*\215,\195\154\24100\032r\151\183^!\202:\146|\032\0063\155-\184\218\229w\186\239\128\252\2334\141\133\205\1360G\141\025>\251\253\024\201\183\139\215\151\034\011C\246\1971\179\147Go\184\209=9\239]y\190Sq2\136\006T\166Fy\017-\230\024\231\207\028`\177\012H)\174\133C\141\181\224\220\150XClcb\2151\013\166\003\244<\222\212{\237n6\180\183r\240\017\246\151\156\203\006\030(d\224{\244\247\216\202/\006\175s\020i\201;\240\004\000=l\212\239'\209~sN\247\242\159!\023%\133\011\135\181\159\233E0"
									},
									{
										3, "\127}\178\133\245\217\147\189\223e\245/8\015B\146tb\192\233w\017A\236\198\221&\212\141\238\203^\135\022\155GJl\234\156\183\158t\252\032;\226\187\020\220cbJ\160\025\211\226\010/x\153so\196b\210\136\155\234q6\029OQoO\150\220\010\1583\127\138\175\170\136\019v\198\196]L6XwN\234,\169\224\025\024-\210\150uw/\134Zb\141\252\013\206\255b\222\245)\139z\250g\156\247\143[X\027\143\014\180\158\030\002\241\215\170\217\155\216\204\0176x,7-}\222\227\023-\162\233\190\219r\015!\192\249\226\131C\240\243\2332+{W\161D\000.\227_6'\004\156\215\181\1818\188\187\131\128\020T\1768m\198\140\027>\244\222F!\180\007\194\142\157\018DJ\020P\171\127)w$\018\019\160|\2287\196\018\208*\161\144\197\015\2077R\231\006\023\001\159V\187\185\001\233K\009\189q\221.\127Mc4\142\140<\207\225P\018\211\251$\240\142\2442\016\1726\030\231\001\224\203n\2316\205\191u5\030\011\223\2246\239v\161Dk)\188Q:\202\247\210EU\135V\203\151-\226;diT\148\178\136\026):T\149qAN0`\150\030\15798\129J\160\012jH\206J\184>\183\232\236\250\016~\252#o\136Z'\204\245\022TB\005R;\217\219\210\006\247w|-(Ax\127\155>O`7\160b\221F7\171\015r\222\002\232\178\2309\171w\211+\201\223\027\144\158\009(s\027(a`\001d\135e\009\195\229m\001\188\030\255\212o\137,e\172\134\002\158f6\130\207\160\208\007\185\210;\161\217\157pA>\024\172\146\254\029\164\142\248\127NHsq\204\213\130\180\130O\178\170`\247m\134\220\245\242\143\025k\153\136:\152`Z\216F9K\206\215\145`\231k\159\153M`\229\003\254\183K1\133\199\193\208\224S\143\231\173\031uNv\211n\2053\134\213;\143J7\024\146\136_\215\203\0294I#~,\163S\147]"
									}
								}
								v34 = "T\213\187\224\156\027\167z\017\156}\154\0170\236\239\166R\234\149\183\188K0\175\199\009\128\246?\161\177\174\229s\196\2191\0047]5\150\230\028\031O\148"
								tbl19 = {293, 251, 104, 141, 260, 289, 117, 278, 231, 260, 196, 377, 260, 190, 162, 279}
								n41 = 259
								local v74 = 9466
								while v74~=4987 do
									local tbl33 = 1
									if v74==2139 then
										tbl33 = 15
										v74 = 2717
									elseif v74==4008 then
										tbl33 = 8
										v74 = 831
									elseif v74==1275 then
										tbl33 = 10
										v74 = 727
									elseif v74==7153 then
										tbl33 = 7
										v74 = 4008
									elseif v74==727 then
										tbl33 = 11
										v74 = 9539
									elseif v74==9466 then
										tbl33 = 1
										v74 = 8512
									elseif v74==9168 then
										tbl33 = 4
										v74 = 9630
									elseif v74==1715 then
										tbl33 = 14
										v74 = 2139
									elseif v74==2717 then
										tbl33 = 16
										v74 = 4987
									elseif v74==4752 then
										tbl33 = 13
										v74 = 1715
									elseif v74==9539 then
										tbl33 = 12
										v74 = 4752
									elseif v74==9630 then
										tbl33 = 5
										v74 = 9053
									elseif v74==8512 then
										tbl33 = 2
										v74 = 8388
									elseif v74==831 then
										tbl33 = 9
										v74 = 1275
									elseif v74==9053 then
										tbl33 = 6
										v74 = 7153
									elseif v74==8388 then
										tbl33 = 3
										v74 = 9168
									end
									n41 = (n41*193+(n41%17)*(n41%13)+136+tbl33*19)%65521
									local v4 = tbl19[tbl33]-(n41%251)-tbl33*7
									local v42 = v14[v4]
									n41 = (n41+(-v42)*3)%65521
									if (v42 >= -10588) then
										if (v42 > -3507) then
											if type(v24)~="table" or #v24<8 then
												chunk = 1
												_gD = (_gD+19937)%65521
											else
												local arg = 25277
												local fn17 = 23417
												local mc3 = 2166136261%65521
												for v167 = 5, #v24 do
													if v167%16384==0 and v127.task and v127.task.wait and os and os.clock and(os.clock()-tbl56)>0.003 then
														v127.task.wait()
														tbl56 = os.clock()
													end
													local v66 = v24[v167]
													arg = (arg*223+v66+(v167-4)*42)%65521
													fn17 = (fn17*157+v66*7+arg)%65521
													mc3 = (wait(mc3%256, v66)*16777+mc3)%65521
												end
												local v85 = v24[1]+v24[2]*256
												local v13 = v24[3]+v24[4]*256
												local v183 = (arg-v85)%65521
												local n2 = (fn17-v13)%65521
												if v183~=0 or n2~=0 then
													chunk = 1
												end
												_gD = (_gD+v183*31+n2*47+(mc3%17))%65521
												n23 = (n23+(v183+83)*293)%67108859
												rect = (rect+(n2+83)*293)%67108837
												v58 = (v58+(v183+n2)*131)%67108819
												fn24 = (fn24+(v183*7+n2*11)*173)%67108799
											end
										else
											if (v42 > -10588) then
												if (v42 > -6417) then
													v50 = 0
												else
													if (v42 >= -6417) then
														v35 = os and os.clock and os.clock()or 0
														do
															v127 = (getgenv and getgenv())or _ENV or _G or(getfenv and getfenv())
															local function n56(tbl40, v131)
																local tbl69 = {}
																for v167 = 1, #tbl40 do
																	tbl69[v167] = tbl68(wait(tbl40[v167], ((v131 or 170)+(v167-1)*17)%256))
																end
																return tbl42(tbl69)
															end
															local len, tbl7, fn34, fn13, n19 = v127[n56({
																199, 218, 184, 181
															})], v127[n56({
																217, 207, 190, 180, 128, 152
															})], v127[n56({222, 218, 174, 177, 139})], v127[n56({201, 212, 190, 178, 155, 139, 121, 79, 87})], v127[n56({206, 222, 174, 168, 137})]
															local v130 = tbl60(len[n56({217, 210, 162})](10)*1573)+tbl60(len[n56({201, 212, 191})](23)*1326)+tbl60(len[n56({217, 202, 190, 169})](39)*1765)
															local tbl53 = tonumber(n56({159, 143, 253, 159}), 15)%4096
															local v82, v23 = n56({221, 201, 173, 173}), n56({211, 210, 169, 177, 138})
															local v219 = fn13[v82](function(n22)for v148 = 1, 4 do n22 = fn13[v23]((n22*12+v148*67)%65521)end
																return n22
															end
															)
															local n27 = tbl53
															for v148 = 1, 4 do
																n27 = v219(n27)
															end
															local n87, n39 = type(fn13[v82]), type({})
															local n9 = (tostring({})~=tostring({})and tostring(function()end)~=tostring(function()end))and 19 or 0
															local n74 = 0
															local v55 = n56({237, 240, 147, 145, 161, 188, 91, 100, 118})
															local info = v123({}, {__index = function(_, v19)n74 = n74+7
																return v19*3
															end
															, __newindex = function()
																n74 = n74+11
															end
															, __call = function(_, v169)
																n74 = n74+13
																return v169+5
															end
															, __metatable = v55})
															local v17 = info[4]
															info[2] = 9
															local v120 = info(10)
															if getmetatable(info)==v55 and v17==12 and v120==15 then
																n9 = n9+n74
															end
															local v114, v171, fn20, v27, n26 = n56({
																217, 206, 174
															}), n56({195, 213, 191, 184, 156, 139}), n56({206, 206, 161, 173}), n56({205, 222, 184, 180, 128, 153, 127}), n56({195, 213, 170, 178})
															local v104, v2, v6, fn18, n5 = tbl7[v114], fn34[v171], tbl7[fn20], n19 and n19[v27], n19 and n19[n26]
															local fn21 = {}
															v2(fn21, v104(n56({237, 240, 132, 136, 172}), 2, 4))
															local tbl18, n88 = tonumber, v104
															local tbl71, n82 = v127.islclosure, v127.iscclosure
															local cloOk = (tbl71 and n82 and tbl71(function()end)==true and n82(function()end)==false)
															local fn29 = (v6 and(v75(v6, tbl68)or v75(v6, n81)or v75(v6, tbl60)or v75(v6, n88)))or(fn18 and((fn18(tbl68, "S")and fn18(tbl68, "S").what~="C")or(fn18(n81, "S")and fn18(n81, "S").what~="C")or(fn18(tbl60, "S")and fn18(tbl60, "S").what~="C")))or(n5 and(n5(tbl68, "s")~="[C]"or n5(n81, "s")~="[C]"or n5(tbl60, "s")~="[C]"))or(cloOk and((tbl71(tbl68)and not n82(tbl68))or(tbl71(n81)and not n82(n81))or(tbl71(tbl60)and not n82(tbl60))))or(rawget(v127, n56({245, 228, 139, 150, 177, 172, 64, 120, 109})..tostring(tbl53))~=nil)
															local v62 = (type(n81)~=n87 or type(n88)~=n87 or type(tbl60)~=n87 or type(tbl42)~=n87 or type(tbl18)~=n87 or n81==n88 or tbl60==tbl42 or tbl18==v75)
															n9 = n9+(v62 and 1719 or 0)
															local mask = n56({217, 207, 190, 180, 128, 152})
															local v177, tbl34 = v75(function()return (nil)[1]end)
															local eOk = (not v177 and type(tbl34)==mask and tbl34:find(":", 1, true)~=nil)
															n9 = n9+(eOk and 0 or 5739)
															local fn31, v47, v56, tbl61, v78 = n56({
																201, 201, 169, 188, 154, 154
															}), n56({
																216, 222, 191, 168, 131, 154
															}), n56({217, 207, 173, 169, 155, 140}), n56({201, 215, 163, 174, 139}), n56({217, 206, 191, 173, 139, 145, 116, 68, 86})
															local v102 = fn13[fn31](function(n22)fn13[v23](n22+3)
																return n22+7
															end
															)
															local st0 = (fn13[v56](v102)==v78)
															local v216, v207 = fn13[v47](v102, 10)
															local st1 = (v216 and v207==13 and fn13[v56](v102)==v78)
															n9 = n9+((st0 and st1)and (v207*3+4) or 3491)
															if fn13[tbl61] then
																fn13[tbl61](v102)
															end
															if fn29 then
																n9 = n9+5709
															end
															if fn21[1]==n56({225, 243, 153})and v104~=n81 and v2~=v123 and tostring(tbl42)~=tostring(tbl68)then
																n9 = n9+(tbl60(9.8)*11+#fn21[1]*13)
															end
															if type(len)==n39 and type(tbl7)==n39 and type(fn34)==n39 then
																n9 = n9+(#n39*7)
															end
															local v63 = n19 and n19[n56({205, 222, 184, 181, 129, 144, 123})]
															local n16 = (v63 and v63()~=nil)
															local flag = os and os.clock and os.clock()or 0
															local _tw = 0
															for tbl73 = 1, 64 do
																_tw = (_tw*3+tbl73)%65521
															end
															if n16 or(os and os.clock and(os.clock()-flag)>8.0)then
																n9 = n9+6011
															end
															if v6 and fn18 then
																local v137, v113 = v75(v6, tbl20)
																local n63 = (v137 and type(v113)==n56({217, 207, 190, 180, 128, 152})and v113 or"")
																local n4, n36 = v75(fn18, tbl20, "S")
																local V1 = (n4 and n36 and n36.source)or""
																if #V1>1 then
																	local v112 = v104(V1, 2)
																	while true do
																		local tbl12, n34 = n63:find(v112, 1, true)
																		if not tbl12 then
																		break
																		end
																		n63 = v104(n63, 1, tbl12-1)..v104(n63, n34+1)
																	end
																end
																if n63:find(n56({
																	218, 201, 165, 179, 154
																}), 1, true)or n63:find(n56({
																	221, 201, 165, 169, 139
																}), 1, true)or n63:find(n56({222, 201, 173, 190, 139}), 1, true)or n63:find(n56({197, 203, 169, 179}), 1, true)then
																	n9 = n9+7833
																end
															end
															for tbl73 = 1, #n87 do
																n9 = n9+n81(n87, tbl73)*31
															end
															for tbl73 = 1, #n39 do
																n9 = n9+n81(n39, tbl73)*16
															end
															local fn2 = ((v130+n27+(n9%65521))%65521+65521)%65521
															local kS0 = (function(kt0)local stTbl = {0, 1, #kt0}
																while stTbl[2]<=stTbl[3] do
																	local e = kt0[stTbl[2]]
																	local tbl40, n22, v108, seed, n71 = e[1], e[2], e[3], e[4], e[5]%65521
																	for tbl73 = 1, #tbl40 do
																		local c = wait(tbl40[tbl73], (n22+(tbl73-1)*v108)%256)
																		n71 = (n71*seed+c+tbl73*13)%65521
																	end
																	stTbl[1] = (stTbl[1]+n71*(stTbl[2]+2))%65521
																	stTbl[2] = stTbl[2]+1
																end
																return stTbl[1]
															end
															)({
																{
																	{119, 91, 168, 158, 173, 216, 102, 18, 36, 0, 226, 193, 250, 208, 96, 125, 88, 170, 255, 155, 192, 57, 115, 115, 65, 177, 215, 225, 176, 80, 17, 119, 44}, 82, 33, 233, 23397
																}, {
																	{5, 174, 139, 245, 216, 209, 90, 106, 113, 16, 162, 254, 153, 136, 222, 118, 20, 62, 118, 83, 171, 135, 177, 196, 44, 58, 109, 114, 69}, 120, 27, 283, 18209
																}, {
																	{57, 49, 4, 74, 78, 0, 162, 189, 180, 129, 157, 198, 246, 246, 133, 182, 209, 212, 74, 110, 4, 116, 24, 106, 109, 108}, 68, 11, 191, 38614
																}, {
																	{182, 171, 248, 159, 231, 147, 220, 177, 33, 115, 50, 3, 31, 11, 101, 65, 37, 217, 191, 132, 139, 229, 243, 202, 214, 131, 112, 96}, 136, 15, 313, 29392
																}, {
																	{98, 74, 207, 144, 230, 243, 218, 54, 12, 60, 90, 64, 174, 130, 245, 197, 129, 44, 21, 20, 78, 68, 196, 140, 231, 155, 34, 54, 24, 114, 23, 255}, 93, 26, 277, 12694
																}, {
																	{186, 198, 117, 8, 101, 46, 187, 155, 249, 130, 102, 17, 101, 223, 157, 255, 186, 73, 17, 105, 81, 176, 137, 254, 139, 36, 96, 0, 85, 143, 253, 193, 43, 8, 111, 22}, 199, 34, 263, 40324
																}, {
																	{90, 217, 179, 133, 156, 180, 207, 142, 94, 41, 6, 22, 107, 2, 74, 162, 187, 134, 154, 232, 224, 198, 65, 83, 0, 104, 108}, 117, 18, 257, 7010
																}, {
																	{118, 64, 255, 179, 139, 236, 233, 214, 90, 73, 8, 102, 46, 52, 69, 183, 146, 150, 251, 204, 222, 60, 25, 1, 10, 76, 59, 236, 142, 156, 224, 206, 211, 49, 10, 5}, 89, 21, 337, 24157
																}, {
																	{116, 76, 166, 184, 207, 179, 195, 212, 61, 26, 102, 24, 39, 168, 131, 251, 157, 195, 46, 13, 96, 3, 91, 169, 150, 232, 132, 173, 82, 4, 27, 41, 12, 161, 222, 224}, 80, 25, 151, 15866
																}, {
																	{34, 141, 235, 155, 33, 85, 53, 86, 172, 142, 140, 223, 76, 19, 103, 84, 185, 250, 221, 33, 26, 53, 67, 160, 149, 170, 221, 43, 17, 113, 95, 177, 150, 192, 39}, 127, 34, 211, 6134
																}, {
																	{59, 85, 190, 234, 251, 212, 122, 29, 19, 109, 81, 178, 147, 158, 162, 212, 73, 114, 112, 65, 254, 197, 155, 255, 210}, 100, 27, 167, 13000
																}, {
																	{161, 156, 255, 193, 56, 63, 20, 106, 91, 223, 184, 206, 229, 159, 212, 53, 1, 110, 28, 86, 189, 141, 238, 244, 218, 53}, 159, 25, 269, 57305
																}, {
																	{123, 66, 95, 217, 183, 221, 212, 128, 225, 240, 202, 129, 45, 54, 11, 8, 107, 124, 73, 44, 186, 190, 225, 128}, 85, 15, 293, 5188
																}, {
																	{105, 76, 93, 168, 182, 129, 146, 238, 243, 192, 216, 79, 12, 76, 110, 120, 59, 46, 187, 168, 211, 151, 226, 228}, 84, 17, 179, 34526
																}, {
																	{76, 174, 180, 159, 136, 141, 43, 1, 98, 64, 92, 166, 201, 247, 197, 47, 26, 98, 96, 37, 233, 140, 144, 181, 60, 9, 20, 101, 44, 238, 145}, 103, 28, 227, 40504
																}, {
																	{83, 170, 140, 145, 223, 212, 49, 17, 105, 75, 253, 231, 155, 231, 205, 41, 98, 77, 123, 64, 255, 195, 135, 250, 197, 58, 31, 5, 126, 72}, 124, 26, 179, 47376
																}
															})
															local kS1 = (function(kt0)local stTbl = {0, 1, #kt0}
																while stTbl[2]<=stTbl[3] do
																	local e = kt0[stTbl[2]]
																	local tbl40, n22, v108, seed, n71 = e[1], e[2], e[3], e[4], e[5]%65521
																	for tbl73 = 1, #tbl40 do
																		local c = wait(tbl40[tbl73], (n22+(tbl73-1)*v108)%256)
																		n71 = (n71*seed+c+tbl73*13)%65521
																	end
																	stTbl[1] = (stTbl[1]+n71*(stTbl[2]+2))%65521
																	stTbl[2] = stTbl[2]+1
																end
																return stTbl[1]
															end
															)({
																{
																	{91, 38, 172, 220, 138, 137, 160, 177, 126, 50, 3, 58, 111, 68, 32, 239, 134, 249, 226, 192, 212, 84, 54, 113, 30}, 101, 20, 167, 11526
																}, {
																	{182, 141, 150, 225, 207, 216, 63, 17, 97, 4, 11, 164, 184, 154, 228, 201, 211, 43, 13, 96, 126, 50, 190, 192, 233, 148, 190, 216, 53, 126, 124, 108}, 138, 23, 179, 34056
																}, {
																	{252, 195, 223, 63, 123, 22, 116, 78, 90, 171, 152, 195, 229, 222, 210, 32, 93, 77, 106, 90, 14, 182, 161, 136, 148, 158, 141, 87, 38, 114, 26, 1, 74, 184, 180, 240}, 209, 21, 163, 46251
																}, {
																	{16, 175, 132, 183, 180, 40, 10, 102, 66, 173, 141, 229, 196, 39, 23, 22, 69, 214, 128, 230, 151, 86, 23, 16, 22, 163, 246, 237, 192, 34}, 107, 32, 269, 36789
																}, {
																	{3, 124, 97, 94, 234, 205, 177, 176, 59, 12, 96, 113, 72, 185, 148, 234, 219, 60, 60, 26, 121, 88, 179, 244, 227, 188, 220, 48, 106, 110}, 39, 28, 353, 17750
																}, {
																	{137, 206, 34, 99, 96, 117, 15, 209, 148, 187, 198, 223, 55, 14, 104, 28, 217, 225, 227, 245, 199, 86, 8, 16, 102}, 210, 27, 229, 2281
																}, {
																	{126, 78, 0, 106, 122, 77, 51, 175, 163, 161, 156, 145, 238, 245, 244, 194, 216, 43, 51, 49, 8, 16, 111, 44, 119, 70, 41, 196, 170, 197, 208}, 37, 13, 229, 15987
																}, {
																	{178, 179, 232, 242, 154, 227, 248, 241, 217, 205, 184, 46, 39, 104, 123, 119, 15, 24, 100, 127, 96, 88, 48, 89}, 148, 10, 251, 10325
																}, {
																	{66, 108, 101, 127, 102, 31, 68, 69, 74, 38, 184, 214, 180, 188, 133, 152, 213, 144, 153, 249, 228, 138, 245, 243, 194, 204}, 62, 7, 151, 11791
																}, {
																	{119, 53, 7, 211, 190, 140, 138, 184, 173, 188, 222, 64, 32, 34, 22, 64, 113, 101, 54, 68, 249, 168, 159, 151, 231, 254, 203, 217, 218, 49, 54, 4, 18, 111}, 91, 15, 271, 36157
																}, {
																	{110, 95, 186, 234, 239, 201, 54, 17, 101, 70, 198, 227, 248, 213, 32, 124, 94, 167, 254, 232, 216, 46, 89, 54, 70, 241, 151, 224, 211, 43}, 81, 33, 269, 26387
																}, {
																	{254, 253, 161, 71, 28, 124, 47, 177, 152, 145, 179, 118, 84, 106, 78, 161, 139, 148, 243, 129, 70, 8, 104, 92, 170, 128, 233, 193, 86, 27, 122, 68, 223, 183, 154}, 192, 30, 269, 47622
																}, {
																	{186, 148, 234, 249, 210, 70, 34, 16, 99, 60, 80, 235, 129, 225, 250, 151, 42, 48, 12, 107, 31, 43, 240, 251}, 147, 23, 191, 25314
																}, {
																	{126, 25, 252, 187, 226, 245, 210, 73, 25, 125, 90, 162, 129, 149, 179, 32, 1, 105, 72, 67, 191, 148, 227, 211, 57, 31, 118, 74, 182, 137, 149, 155, 57, 11, 108, 116}, 68, 30, 227, 6704
																}, {
																	{92, 215, 158, 231, 234, 198, 47, 126, 102, 122, 22, 185, 227, 137, 227, 181, 122, 38, 12, 55, 94, 62, 170, 141, 247, 223, 166}, 113, 25, 173, 16815
																}, {
																	{232, 132, 195, 211, 111, 9, 3, 117, 115, 77, 219, 200, 245, 147, 243, 201, 182, 35, 38, 84, 107, 10, 65, 69, 170, 225, 235, 236, 240, 204, 60}, 198, 19, 173, 40221
																}
															})
															local kS2 = (function(kt0)local stTbl = {0, 1, #kt0}
																while stTbl[2]<=stTbl[3] do
																	local e = kt0[stTbl[2]]
																	local tbl40, n22, v108, seed, n71 = e[1], e[2], e[3], e[4], e[5]%65521
																	for tbl73 = 1, #tbl40 do
																		local c = wait(tbl40[tbl73], (n22+(tbl73-1)*v108)%256)
																		n71 = (n71*seed+c+tbl73*13)%65521
																	end
																	stTbl[1] = (stTbl[1]+n71*(stTbl[2]+2))%65521
																	stTbl[2] = stTbl[2]+1
																end
																return stTbl[1]
															end
															)({
																{
																	{238, 207, 90, 88, 30, 78, 4, 192, 197, 244, 223, 54, 21, 12, 66, 169, 133, 239, 217, 32, 24, 1, 4, 84}, 203, 30, 251, 8040
																}, {
																	{10, 23, 106, 118, 93, 76, 65, 160, 177, 134, 229, 151, 245, 211, 211, 56, 72, 1, 104, 108, 107, 78, 49, 35, 214, 186}, 37, 15, 349, 36166
																}, {
																	{190, 156, 197, 234, 243, 194, 32, 109, 11, 22, 109, 0, 16, 86, 191, 158, 139, 250, 167, 202, 199, 48, 14, 108, 111, 105, 23, 87}, 149, 18, 271, 17176
																}, {
																	{72, 217, 136, 177, 214, 43, 4, 1, 160, 220, 230, 177, 45, 22, 119, 82, 140, 227, 200, 84, 115, 127, 95, 165, 131, 194, 49, 3, 8, 86, 184, 128, 222, 33}, 99, 36, 347, 43011
																}, {
																	{3, 109, 87, 161, 186, 204, 224, 198, 183, 48, 31, 124, 114, 52, 162, 185, 134, 233, 248, 217, 80, 95, 121, 46, 27, 81, 188}, 63, 23, 313, 48799
																}, {
																	{5, 55, 87, 175, 158, 249, 223, 197, 67, 18, 98, 93, 170, 205, 249, 147, 50, 20, 116, 89, 185, 135, 228, 161, 212, 52}, 45, 30, 257, 52916
																}, {
																	{9, 35, 78, 162, 185, 137, 238, 245, 138, 61, 68, 29, 62, 127, 18, 217, 167, 210, 239, 226, 198, 43, 108, 80, 122, 121, 67, 172, 191}, 73, 21, 197, 6517
																}, {
																	{155, 171, 204, 203, 88, 104, 25, 29, 125, 8, 88, 11, 169, 181, 139, 159, 152, 242, 202, 210, 70, 57, 11, 12, 103, 104, 29, 10, 162}, 198, 16, 293, 41218
																}, {
																	{12, 99, 75, 86, 201, 144, 187, 249, 172, 113, 28, 2, 108, 50, 184, 179, 232, 177, 202, 193, 51, 9, 120, 123, 93, 177, 129, 225, 236, 178, 58, 36, 30, 114, 74}, 55, 24, 227, 58246
																}, {
																	{20, 177, 233, 134, 157, 95, 39, 68, 108, 42, 174, 147, 226, 183, 90, 125, 26, 33, 86, 205, 140, 235, 209, 49, 122, 104, 60, 87, 184, 131, 168, 204}, 111, 29, 257, 6232
																}, {
																	{7, 117, 85, 83, 170, 226, 137, 151, 177, 160, 218, 44, 46, 31, 24, 120, 116, 86, 67, 244, 229, 150, 224, 244, 244, 214, 43, 41, 29, 15, 121, 114, 89, 6, 210, 199}, 71, 17, 293, 37174
																}, {
																	{229, 129, 221, 100, 104, 108, 84, 168, 247, 237, 199, 58, 56, 30, 44, 9, 172, 135, 139, 195, 44, 98, 67, 2, 87}, 193, 29, 307, 38463
																}, {
																	{127, 82, 87, 181, 152, 152, 150, 231, 179, 44, 104, 92, 5, 110, 62, 73, 169, 167, 236, 195, 244, 219, 167, 45, 32, 26, 26, 125, 52, 67, 175, 130, 136}, 86, 19, 317, 8738
																}, {
																	{45, 64, 213, 187, 130, 212, 144, 156, 239, 252, 195, 140, 62, 82, 96, 3, 30, 5, 53, 43, 69, 85, 7, 252, 186, 223, 144, 155, 131, 244, 231}, 115, 12, 269, 39681
																}, {
																	{185, 141, 255, 253, 209, 39, 12, 64, 126, 65, 172, 182, 156, 243, 192, 210, 58, 22, 107, 2, 94, 162, 218, 157, 234, 205, 32}, 148, 24, 239, 31502
																}, {
																	{5, 119, 70, 169, 143, 251, 213, 62, 27, 79, 219, 249, 183, 200, 57, 9, 105, 68, 231, 129, 200, 42, 4, 48, 66, 184, 201, 232, 186, 97, 122, 30, 163, 213, 228, 213}, 38, 35, 313, 35352
																}
															})
															local kS3 = (function(kt0)local stTbl = {0, 1, #kt0}
																while stTbl[2]<=stTbl[3] do
																	local e = kt0[stTbl[2]]
																	local tbl40, n22, v108, seed, n71 = e[1], e[2], e[3], e[4], e[5]%65521
																	for tbl73 = 1, #tbl40 do
																		local c = wait(tbl40[tbl73], (n22+(tbl73-1)*v108)%256)
																		n71 = (n71*seed+c+tbl73*13)%65521
																	end
																	stTbl[1] = (stTbl[1]+n71*(stTbl[2]+2))%65521
																	stTbl[2] = stTbl[2]+1
																end
																return stTbl[1]
															end
															)({
																{
																	{13, 120, 127, 15, 173, 192, 233, 227, 200, 197, 47, 119, 0, 10, 81, 254, 231, 141, 229, 186, 211, 82, 24, 21, 10, 80, 189}, 44, 23, 211, 46125
																}, {
																	{191, 152, 157, 93, 4, 45, 94, 231, 155, 197, 34, 18, 125, 82, 198, 130, 155, 36, 79, 123, 69, 158, 236, 193, 52, 16, 122, 66, 143, 182, 215, 108, 31, 1, 190, 131}, 151, 37, 173, 45759
																}, {
																	{131, 185, 164, 175, 118, 30, 18, 115, 70, 223, 164, 148, 246, 193, 161, 62, 11, 31, 36, 90, 169, 153, 196, 252, 145, 36, 90, 13, 113, 65, 58, 182}, 170, 24, 163, 4750
																}, {
																	{80, 95, 69, 166, 160, 190, 179, 223, 215, 154, 157, 249, 244, 246, 165, 159, 209, 216, 196, 45, 119, 62, 52, 15, 107, 8}, 107, 8, 257, 14809
																}, {
																	{114, 12, 200, 137, 232, 139, 72, 26, 115, 93, 173, 138, 252, 217, 72, 119, 105, 88, 188, 204, 249, 221, 105, 74, 10, 95, 172, 159, 241}, 87, 32, 157, 52064
																}, {
																	{73, 6, 127, 16, 114, 119, 54, 80, 95, 169, 163, 182, 193, 231, 140, 150, 234, 228, 168, 240, 155, 192, 184, 92, 36, 83, 52, 123, 115, 74, 100, 102, 44, 103, 95}, 50, 9, 223, 50764
																}, {
																	{1, 98, 109, 49, 40, 97, 57, 53, 83, 68, 192, 216, 213, 235, 162, 152, 151, 241, 198, 224, 157, 231, 175, 228, 153, 211, 222, 138, 197, 38, 42, 111, 33, 7, 84, 18}, 58, 7, 193, 2178
																}, {
																	{117, 6, 219, 159, 172, 216, 61, 13, 117, 72, 173, 148, 225, 223, 38, 127, 28, 113, 86, 196, 141, 233, 216, 53, 82, 13, 86}, 95, 30, 269, 5917
																}, {
																	{141, 251, 205, 80, 2, 15, 87, 180, 228, 226, 123, 12, 58, 64, 169, 212, 239, 201, 36, 71, 117, 218, 223, 135, 201, 86, 78, 109, 91, 177, 128, 164, 93, 6, 97}, 162, 35, 151, 55848
																}, {
																	{20, 107, 48, 210, 150, 228, 217, 62, 30, 30, 112, 85, 190, 231, 234, 210, 108, 15, 50, 81, 160, 212, 248, 153, 56, 30, 0, 97, 64, 177, 205, 148, 204, 47}, 50, 30, 271, 51477
																}, {
																	{17, 99, 124, 86, 68, 202, 183, 148, 146, 246, 161, 203, 217, 47, 60, 116, 4, 111, 39, 53, 92, 166, 185, 150, 156, 177, 242, 201}, 58, 16, 331, 11454
																}, {
																	{7, 124, 252, 142, 229, 198, 45, 10, 102, 3, 137, 232, 178, 51, 106, 124, 93, 187, 250, 200, 119, 8, 111, 75, 184}, 57, 36, 281, 13821
																}, {
																	{116, 19, 83, 217, 186, 221, 243, 159, 225, 228, 195, 209, 41, 45, 54, 113, 21, 105, 106, 72, 81, 163, 243, 224, 241, 196, 226, 242, 198, 203, 216, 119}, 90, 14, 311, 8507
																}, {
																	{181, 158, 210, 32, 66, 30, 97, 28, 91, 188, 167, 152, 249, 244, 175, 63, 70, 8, 124, 36, 81, 168, 177, 215, 129, 252, 192, 44, 46, 2}, 201, 21, 307, 42473
																}, {
																	{108, 78, 162, 147, 247, 146, 35, 0, 29, 69, 89, 190, 146, 246, 140, 40, 13, 110, 78, 177, 240, 225, 195, 32, 14, 107, 115}, 83, 30, 157, 12463
																}, {
																	{156, 227, 202, 218, 50, 15, 3, 115, 58, 84, 190, 249, 252, 248, 199, 160, 50, 20, 108, 104, 66, 194, 163, 238, 238, 228, 173, 58, 48, 30, 108, 34}, 180, 22, 151, 62936
																}
															})
															local v110 = n95(71, 13)
															local fn37 = v72(66)
															n23 = (17371252+fn2*19+v110*13+kS0*17)%67108859
															rect = (32795953+fn2*31+fn37*17+kS1*23)%67108837
															v58 = (45422965+fn2*43+kS2*29)%67108819
															fn24 = (25702610+fn2*61+kS3*31)%67108799
															local tblS = {}
															local stR = {0, 0}
															for v167 = 0, 255 do
																tblS[v167] = v167
															end
															for v167 = 0, 255 do
																stR[1] = (stR[1]+tblS[v167]+((v167%4==0 and n23 or(v167%4==1 and rect or(v167%4==2 and v58 or fn24)))%256))%256
																tblS[v167], tblS[stR[1]] = tblS[stR[1]], tblS[v167]
															end
															for v167 = 0, 15 do
																stR[2] = (stR[2]*17+tblS[(v167*19+stR[1])%256])%65521
															end
															local mb32 = v92(n23, rect)%65521
															v58 = (v58+mb32*7+stR[2]*13)%67108819
															fn24 = (fn24+mb32*11+stR[2]*17)%67108799
															local _atH = n23%65521
															for _ai = 1, 512 do
																_atH = (_atH*31+_ai)%65521
															end
															if _atH>=0 then
																_gA = (_gA+_atH%97)%65521
															end
														end
													else
														if chunk==0 then
															local function _x16(v173, v66)
																return wait(v173%256, v66%256)+wait(tbl60(v173/256)%256, tbl60(v66/256)%256)*256
															end
															local function _r16(v169, n)
																local m = 1
																for _ = 1, n do
																	m = m*2
																end
																local d = 65536/m
																return((v169*m)%65536)+tbl60(v169/d)
															end
															local tbl5 = {n23, rect, v58, fn24}
															local tbl8 = {
																{
																	37966728, 233, 313, 51, 167, 1, 67108859, 173,
																	246, 244, 113, 233, 10, 4
																},
																{
																	46725479, 233, 277, 14, 137, 2, 67108837, 43,
																	126, 102, 149, 227, 4, 7
																}
															}
															for n24 = #tbl8, 1, -1 do
																local n11 = tbl8[n24]
																local v147 = 635
																local state, v82, sBx, iBx
																while v147~=401 do
																	if v147==635 then
																		state = ((n11[1]+tbl5[n11[6]])%n11[7])%65521
																		v82 = {}
																		local V5 = (state*131+n24*977+n23+rect*3+v58*7+fn24*11)%65521
																		for wi = 1, 8 do
																		V5 = (V5*n11[2]+n11[3]+wi*n11[11]*19)%65521
																		v82[wi] = V5
																		end
																		sBx = {}
																		iBx = {}
																		for v167 = 0, 255 do
																		sBx[v167] = (v167*n11[8]+n11[9])%256
																		end
																		local jS = (state+v82[1])%256
																		for v167 = 0, 255 do
																		jS = (jS+sBx[v167]+(v82[(v167%8)+1]%256)+v167*n11[5])%256
																		sBx[v167], sBx[jS] = sBx[jS], sBx[v167]
																		end
																		for v167 = 0, 255 do
																		iBx[sBx[v167]] = v167
																		end
																		v147 = (state>=0)and 53 or 1058
																	elseif v147==53 then
																		local u0 = (v82[1]+state)%65536
																		local u1 = (v82[2]+v82[5])%65536
																		local u2 = (v82[3]+v82[6])%65536
																		local u3 = (v82[4]+v82[7])%65536
																		local v64 = (state*n11[4]+v82[8])%256
																		for v167 = 1, #v24 do
																		u0 = (u0+u1+v167*n11[11])%65536
																		u3 = _r16(_x16(u3, u0), n11[13])
																		u2 = (u2+u3+v64*n11[5])%65536
																		u1 = _r16(_x16(u1, u2), n11[14])
																		local kB = wait(wait(u0%256, tbl60(u1/256)%256), wait(u2%256, tbl60(u3/256)%256))
																		local v84 = v24[v167]
																		v24[v167] = wait((v84-v64+256)%256, kB)
																		v64 = v84
																		if v167%2048==0 and v127.task and v127.task.wait and os and os.clock and(os.clock()-tbl56)>0.003 then
																		v127.task.wait()
																		tbl56 = os.clock()
																		end
																		end
																		local v7 = 1
																		while v7+3<=#v24 do
																		local B1 = tbl60((v7-1)/4)
																		local rk1 = (v82[(B1%8)+1]+(v7-1)*n11[11])%256
																		local rk2 = (v82[((B1+3)%8)+1]+(v7-1)*n11[12])%256
																		local v155, v186, F, b3 = v24[v7], v24[v7+1], v24[v7+2], v24[v7+3]
																		b3 = wait(b3, sBx[(v186+rk1)%256])
																		F = wait(F, sBx[(v155+rk2)%256])
																		v186 = (v186-sBx[wait(b3, rk2)]+256)%256
																		v155 = (v155-sBx[wait(F, rk1)]+256)%256
																		v24[v7], v24[v7+1], v24[v7+2], v24[v7+3] = v155, v186, F, b3
																		v7 = v7+4
																		end
																		for v167 = 1, #v24 do
																		v24[v167] = iBx[v24[v167]%256]
																		end
																		v147 = (#v24>0)and 1058 or 401
																	elseif v147==1058 then
																		_gC = (_gC*17+(state%251)+#v24)%65521
																		local tbl39 = (state%251)+1-n11[10]
																		v147 = (tbl39==0)and 401 or 635
																	end
																end
															end
														end
													end
												end
											else
												local n6 = n and n(3)
												if not n6 then
													chunk = 1
												end
											end
										end
									else
										if (v42 >= -15923) then
											if (v42 >= -13983) then
												if (v42 >= -12140) then
													v196 = 5
													v50 = 0
												else
													local v205 = ((n23+rect)%97)+11
													local _l2B = ((n23%65521)+(rect%65521)*3+(v58%65521)*7+(fn24%65521)*11+600)%65521
													v24 = {}
													n33 = 1
													local n30 = 2161
													for tbl73 = 1, #tbl25 do
														local _sl = tbl25[tbl73]-v205-tbl73*7
														local _ckS = (_l2B+_sl*227)%65521
														local n76 = v99[_sl]
														local tc = type(n76)
														if tc=="function" then
																local tO = {}
																n76(tO, wait, _ckS)
																for tbl21 = 1, #tO do
																	local bv = tO[tbl21]
																	v24[n33] = bv
																	n33 = n33+1
																	n30 = (n30*33+bv)%65521
																	if n33%2048==1 and v127.task and v127.task.wait and os and os.clock and(os.clock()-tbl56)>0.003 then
																		v127.task.wait()
																		tbl56 = os.clock()
																	end
																end
															elseif tc=="table" then
																if n76[1]==3 then
																	local _st = n76[2]
																	local _sL = _ckS
																	local _pv = (_ckS*19+281)%256
																	for tbl21 = 1, #_st do
																		_sL = (_sL*227+_pv+tbl21*17)%65521
																		local _eb = n81(_st, tbl21)
																		local bv = wait((_eb-(_pv%128)+256)%256, _sL%256)
																		_pv = _eb
																		v24[n33] = bv
																		n33 = n33+1
																		n30 = (n30*33+bv)%65521
																		if n33%2048==1 and v127.task and v127.task.wait and os and os.clock and(os.clock()-tbl56)>0.003 then
																		v127.task.wait()
																		tbl56 = os.clock()
																		end
																	end
																elseif n76[1]==4 then
																	local _sm, _sa = n76[2], n76[3]
																	local _inv = 1
																	for _x = 1, 255 do
																		if(_x*_sm)%256==1 then
																		_inv = _x
																		break
																		end
																	end
																	local _sL = (_ckS+_sm*7)%65521
																	for tbl21 = 4, #n76 do
																		_sL = (_sL*281+(tbl21-3)*23)%65521
																		local _sv = wait(n76[tbl21], _sL%256)
																		local bv = ((_sv-_sa+256)*_inv)%256
																		v24[n33] = bv
																		n33 = n33+1
																		n30 = (n30*33+bv)%65521
																		if n33%2048==1 and v127.task and v127.task.wait and os and os.clock and(os.clock()-tbl56)>0.003 then
																		v127.task.wait()
																		tbl56 = os.clock()
																		end
																	end
																elseif n76[1]==1 then
																	local rm = n76[2]
																	local _sL = (_ckS*7+281)%65521
																	for tbl21 = 3, #n76 do
																		_sL = (_sL*227+(tbl21-2)*43+600)%65521
																		local wv = n76[tbl21]-_sL
																		for v19 = 1, 4 do
																		if rm<=0 then
																		break
																		end
																		local bv = wv%256
																		wv = tbl60((wv-bv)/256)
																		v24[n33] = bv
																		n33 = n33+1
																		n30 = (n30*33+bv)%65521
																		rm = rm-1
																		if n33%2048==1 and v127.task and v127.task.wait and os and os.clock and(os.clock()-tbl56)>0.003 then
																		v127.task.wait()
																		tbl56 = os.clock()
																		end
																		end
																	end
																elseif n76[1]==2 then
																	local rm = n76[2]
																	local v108 = (n76[3]+_ckS)%65521
																	local seed = n76[4]
																	for tbl21 = 5, #n76 do
																		v108 = (v108*seed+(tbl21-4)*37+(_ckS%251))%65521
																		local wv = n76[tbl21]-v108
																		for v19 = 1, 4 do
																		if rm<=0 then
																		break
																		end
																		local bv = wv%256
																		wv = tbl60((wv-bv)/256)
																		v24[n33] = bv
																		n33 = n33+1
																		n30 = (n30*33+bv)%65521
																		rm = rm-1
																		if n33%2048==1 and v127.task and v127.task.wait and os and os.clock and(os.clock()-tbl56)>0.003 then
																		v127.task.wait()
																		tbl56 = os.clock()
																		end
																		end
																	end
																else
																	chunk = 1
																	break
																end
															else
																chunk = 1
																break
															end
														end
														v99 = nil
														tbl25 = nil
														_gB = (_gB*13+(n30%251)+(#v24%251))%65521
														n23 = (n23+((#v24-40308)*97)+(n30-21125)*101)%67108859
													end
												else
													if (v42 >= -15535) then
														local n18 = {}
														for tbl73 = 1, 6 do
															n18[tbl73] = v123({v14[tbl73], (n23+tbl73*97)%65521, (v58+tbl73*131)%65521}, n10)
														end
													else
														for tbl73 = 1, #v14 do
															local mc = -v14[tbl73]
															n23 = (n23*37+mc)%67108859
															rect = (rect*59+mc*3)%67108837
															v58 = (v58*71+mc*7)%67108819
															fn24 = (fn24*89+mc*11)%67108799
														end
														local tbl4 = 193
														for tbl73 = 0, 255 do
															tbl4 = (tbl4*13+v54[tbl73]+tbl73)%65521
														end
														local v213 = v122(v34)
														local fn5 = val
														for tbl73 = 1, #v213 do
															fn5 = (fn5*31+n81(v213, tbl73)+tbl73*7)%65521
														end
														local tbl46 = 197
														for tbl73 = 1, #v152 do
															tbl46 = (tbl46*31+n81(v152, tbl73))%65521
														end
														local T2 = {
															{
																231, 135, 382, 134
															},
															{
																168, 153, 154, 155
															},
															{
																247, 171, 172, 169
															},
															{
																228, 189, 186, 187
															},
															{
																231, 203, 204, 205
															},
															{
																280, 221, 222, 235
															},
															{
																333, 239, 881, 236
															},
															{
																19, 6, 3, 4
															},
															{
																98, 20, 21, 22
															},
															{
																79, 38, 39, 40
															},
															{
																82, 56, 57, 54
															},
															{
																131, 74, 71, 84
															},
															{
																184, 88, 269, 87
															},
															{
																121, 106, 107, 108
															},
															{
																200, 124, 125, 122
															},
															{
																181, 142, 139, 140
															},
															{
																184, 156, 157, 158
															},
															{
																233, 174, 175, 187
															},
															{
																286, 192, 1109, 189
															},
															{
																223, 210, 207, 208
															},
															{
																302, 224, 225, 226
															},
															{
																283, 242, 243, 244
															},
															{
																35, 9, 10, 7
															},
															{
																84, 27, 24, 38
															},
															{
																137, 41, 133, 40
															},
															{
																74, 59, 60, 61
															},
															{
																153, 77, 78, 75
															},
															{
																134, 95, 92, 93
															},
															{
																137, 109, 110, 111
															},
															{
																186, 127, 128, 133
															},
															{239, 145, 905, 142}, {176, 163, 160, 161}
														}
														local v71 = {n23%65521, rect%65521, v58%65521, fn24%65521}
														for v11 = 1, #T2 do
															local tbl48 = T2[v11]
															local v43 = (n23+v11*17)%251
															local op, v173, v66, c = tbl48[1]-v43, tbl48[2]-v43, tbl48[3]-v43, tbl48[4]-v43
															if op==97 then
																v71[v173] = (v71[v173]+v66)%65521
															elseif op==17 then
																v71[v173] = (v71[v66]+v71[c])%65521
															elseif op==79 then
																v71[v173] = (v71[v66]*v71[c])%65521
															elseif op==43 then
																v71[v173] = wait(v71[v66]%256, v71[c]%256)%65521
															elseif op==29 then
																v71[v173] = (v71[v66]*33+(v71[c]%256))%65521
															else
																v71[v173] = (v71[v173]*c+v71[v66])%65521
															end
														end
														local v172 = (v71[1]*7+v71[2]*13+v71[3]*19+v71[4]*23)%65521
														v58 = (v58+tbl4*19+fn5*13+tbl46*29+v172*41)%67108819
														fn24 = (fn24+tbl4*23+fn5*17+tbl46*37+v172*43)%67108799
													end
												end
											else
												if (v42 >= -24071) then
													if (v42 <= -24071) then
														do
															local function v90(tbl40)
																local tbl69 = {}
																for v167 = 1, #tbl40 do
																	tbl69[v167] = tbl68(wait(tbl40[v167], (73+(v167-1)*13)%256))
																end
																return tbl42(tbl69)
															end
															local stMd = 723
															local v165, v95, v159, n90, v60, v97, v117, v134, v59, v203, crV, epV, u8V, v190
															local v131, k1, k2, k3, kA, kB, v149, kD, v197
															while stMd~=371 do
																if stMd==723 then
																	v165, v95, v159, n90 = v127[v90({31, 51, 0, 4, 18, 248, 164})], v127[v90({46, 55, 14, 21})], v127[v90({10, 57, 15, 31, 15, 185})], v127[v90({10, 16, 17, 17, 16, 239})]
																	v60, v97, v117, v134 = v127[v90({
																		31, 51, 0, 4, 18, 248, 165
																	})], v127[v90({28, 18, 10, 29, 79})], v127[v90({27, 51, 0, 4})], v127[v90({7, 35, 14, 18, 24, 248, 197, 197, 223, 217, 174})]
																	v131, k1, k2, k3 = (n23%7)+2, (rect%7)+2, (v58%7)+2, (fn24%7)+2
																	kA, kB, v149, kD, v197 = (n23%89)+11, (rect%47)+7, (v58%83)+13, (fn24%79)+17, (n23%97)+19
																	v59 = (n23%11)+10
																	stMd = (v59>=0)and 950 or 371
																elseif stMd==472 then
																	local cr0 = coroutine and coroutine.create and coroutine.create(function(v169)return v169*3+7 end)
																	if cr0 then
																		local v216, v176, rsC = v75(coroutine.resume, cr0, 11)
																		crV = (v216 and v176 and rsC==40 and coroutine.status(cr0)=="dead")and 263 or 286
																	else
																		crV = 263
																	end
																	local eTok = v90({61, 9, 19})
																	local v177, eMsg = v75(error, eTok, 0)
																	epV = (not v177 and type(eMsg)=="string" and eMsg:find(eTok, 1, true))and 233 or 250
																	if utf8 and utf8.nfcnormalize then
																		local okU, uR = v75(utf8.nfcnormalize, "\233\190\141_\217\133\217\129\216\170\216\167\216\173_\233\141\181")
																		u8V = (okU and uR=="\233\190\141_\217\133\217\129\216\170\216\167\216\173_\233\141\181")and 151 or 171
																	else
																		u8V = 151
																	end
																	local okV3, v106, tbl38 = v75(function()local va = v165.new(v131, k1, k2)
																		local vb = v165.new(k1, k2, k3)
																		local cv = va:Cross(vb)
																		local lp = v165.new(2*v131, 2*k1, 2*k2):Lerp(v165.new(2*k1, 2*k2, 2*k3), 0.5)
																		local mn, mx = va:Min(vb), va:Max(vb)
																		return va:Dot(vb), ((tbl60(cv.X+0.5)+tbl60(cv.Y+0.5)*3+tbl60(cv.Z+0.5)*7+tbl60(lp.X+0.5)*11+tbl60(lp.Y+0.5)*13+tbl60(mn.X+0.5)*17+tbl60(mx.Z+0.5)*19)%65521+65521)%65521
																	end
																	)
																	if not okV3 or type(v106)~="number" then
																		v106 = 693
																		tbl38 = 3881
																	end
																	local n85, v8 = v75(function()local qA = {0.25, 0.5, 0.75}
																		local v202 = v159.fromHSV(0, 1, qA[(rect%3)+1]):Lerp(v159.new(1, 1, 1), qA[(v58%3)+1])
																		local _, _, hV = v159.new(qA[(n23%3)+1], qA[(rect%3)+1], qA[(v58%3)+1]):ToHSV()
																		return(tbl60(v202.R*256+0.5)*7+tbl60(v202.G*256+0.5)*13+tbl60(v202.B*256+0.5)*19+tbl60(hV*16+0.5)*23)%65521
																	end
																	)
																	if not n85 or type(v8)~="number" then
																		v8 = 1074
																	end
																	local v181, v96 = v75(function()local cf1 = n90.new(v131, k1, k2):Orthonormalize()
																		local cf2 = n90.Angles(0, math.pi/2, 0):ToWorldSpace(n90.new(v131, k1, k2))
																		local pt3 = n90.Angles(0, 0, math.pi/2):PointToWorldSpace(v165.new(k1, k2, k3))
																		local cf4 = n90.new(v131, k1, k2):Inverse().Position
																		local E2 = n90.new(v131, k1, k2):ToObjectSpace(n90.new(v131+k1, k1+k2, k2+k3)).Position
																		local v194 = n90.new(0, 0, 0):Lerp(n90.new(2*kA, 2*kB, 2*v149), 0.5).Position
																		local cfObjVal = (tbl60(E2.X+0.5)*7+tbl60(E2.Y+0.5)*11+tbl60(E2.Z+0.5)*13+tbl60(v194.X+0.5)*17+tbl60(v194.Y+0.5)*19+tbl60(v194.Z+0.5)*23)%65521
																		return(((tbl60(cf1.Position.X+0.5)*11+tbl60(cf1.Position.Y+0.5)*17+tbl60(cf1.Position.Z+0.5)*23+tbl60(cf2.Position.X+0.5)*29+tbl60(cf2.Position.Z+0.5)*31+tbl60(pt3.X+0.5)*37+tbl60(pt3.Z+0.5)*41+tbl60(cf4.Y+0.5)*43)%65521+65521)%65521+cfObjVal)%65521
																	end
																	)
																	if not v181 or type(v96)~="number" then
																		v96 = 2328
																	end
																	local fn10, v40 = v75(function()local qA = {0.25, 0.5, 0.75}
																		local v81 = v95:GetService(v90({29, 33, 6, 21, 19, 217, 242, 214, 199, 215, 168, 189}))
																		return tbl60(v81:GetValue(qA[(fn24%3)+1], v127.Enum.EasingStyle.Quad, v127.Enum.EasingDirection.In)*1000+0.5)
																	end
																	)
																	if not fn10 or type(v40)~="number" then
																		v40 = 636
																	end
																	local okUi, V4 = v75(function()local v2a, v2b = v60.new(v131, k1), v60.new(k2, k3)
																		local fn9 = v97.new(0, 2*kA, 0, 2*kB):Lerp(v97.new(0, 2*v149, 0, 2*kD), 0.5)
																		local rc = v117.new(v131, k1, v131+k2, k1+k3)
																		local nr = v134.new(v131, v131+k3)
																		return((tbl60(v2a:Cross(v2b)+0.5)+tbl60(v2a:Dot(v2b)+0.5)*3+tbl60(fn9.X.Offset+0.5)*5+tbl60(fn9.Y.Offset+0.5)*7+tbl60(rc.Width+0.5)*11+tbl60(rc.Height+0.5)*13+tbl60(nr.Min+0.5)*17+tbl60(nr.Max+0.5)*19)%65521+65521)%65521
																	end
																	)
																	if not okUi or type(V4)~="number" then
																		V4 = 8674
																	end
																	local n91 = v75(v123, v127.math, {})
																	local v3 = (not n91)and 223 or 263
																	local v10, tbl14 = v75(function()return v127.math.noise(0, 0, 0) end)
																	local v101 = (v10 and tbl14==0)and 163 or 201
																	local n84 = v90({46, 61, 60})..tostring((n23%89999)+10000)
																	local fn4 = (v58%800)+100
																	if v95 and v95.SetAttribute and v95.GetAttribute then
																		local n64 = v75(function()v95:SetAttribute(n84, fn4)end)
																		if n64 then
																		local v28 = v95:GetAttribute(n84)
																		v75(function()v95:SetAttribute(n84, nil)end)
																		if v28~=fn4 then
																		v3 = 263
																		end
																		end
																	end
																	if v127.Instance and v127.Instance.new then
																		local okIn, v48 = v75(v127.Instance.new, v90({15, 57, 15, 20, 24, 248}))
																		if okIn and v48 then
																		v75(function()v48:SetAttribute(n84, fn4+17)
																		if v48:GetAttribute(n84)~=(fn4+17)then
																		v3 = 263
																		end
																		v48:Destroy()
																		end
																		)
																		end
																	end
																	local n72 = bit32 and((bit32.extract and bit32.extract(n23, 2, 10)or 0)+(bit32.byteswap and(bit32.byteswap(rect)%65521)or 0)+(bit32.countlz and bit32.countlz((n23%255)+1)or 0))or 0
																	local fn = ((bit32 and bit32.bxor(bit32.band(n23, 65535), bit32.band(bit32.rshift(rect, 3), 65535))or 0)+(v127.math.clamp and v127.math.clamp(kA, 15, 75)or((kA<15 and 15)or(kA>75 and 75)or kA))*7+(v127.math.sign and v127.math.sign(kB-30)or((kB>30 and 1)or(kB<30 and -1)or 0))*13+n72)%65521
																	local tbl10 = 6867
																	if v127.loadstring then
																		local n86, fL1 = v75(v127.loadstring, "local s: number = "..tostring(kA).." for i = 1, 7 do if i % 2 == 0 then continue end s += i * "..tostring(kB).." end local t: {number} = {"..tostring(v149)..","..tostring(kD).."} local v = if t[1] > t[2] then t[1]*3 else t[2]*5 local st = `{v}` st ..= '!' local n = ("..tostring(v197).." :: number) // 3 local q = {n, n + 7} table.freeze(q) local acc = 0 for _, xq in q do acc += xq end return ((s % 65521) * 7 + ((#st * 100 + v) % 65521) * 13 + ((q[1] * 11 + acc) % 65521) * 19) % 65521")
																		if n86 and type(fL1)=="function" then
																		local o1, v31 = v75(fL1)
																		if o1 and type(v31)=="number" then
																		tbl10 = v31
																		end
																		end
																		end
																		v190 = (v106*3+tbl38*5+v8*7+v96*11+v40*13+v3*17+v101*19+V4*23+fn*29+tbl10*31)%65521
																		stMd = 76
																		elseif stMd==950 then
																		local fn32, fn30 = v90({39, 51, 20}), v90({4, 55, 4, 30, 20, 254, 226, 192, 212})
																		local n77, v158 = v75(function()return tbl60(v165[fn32](3*v59, 4*v59, 12*v59)[fn30]+0.5)+97 end)
																		v203 = (v165 and v95 and n77 and type(v158)=="number")and v158 or 897
																		stMd = (v203>0)and 472 or 371
																		elseif stMd==76 then
																		local v209 = v90({14, 29})
																		local fpB = n81(v209, 1)+n81(v209, 2)*3+select("#", 9, 8, 7)*28+v203
																		local mbM = v92(fpB, u8V+crV)%65521
																		local tbl72 = (fpB+crV*epV+mbM+v190)%65521
																		n23 = (n23*41+tbl72)%67108859
																		rect = (rect*53+tbl72*7)%67108837
																		v58 = (v58*67+tbl72*13)%67108819
																		fn24 = (fn24*83+tbl72*19)%67108799
																		stMd = 371
																		end
																	end
																	if v127.task and v127.task.wait and os and os.clock and(os.clock()-tbl56)>0.003 then
																		v127.task.wait()
																		tbl56 = os.clock()
																	end
																end
															else
																v34 = nil
																tbl58 = nil
																_dcyK = nil
															end
														else
															if (v42 <= -26884) then
																if (v42 >= -26884) then
																	local v9 = n23%251
																	for tbl73 = 1, 43 do
																		v14[tbl73] = v14[tbl73]-(v9+tbl73*13)
																	end
																	v123(v14, n10)
																else
																	if (v42 <= -30570) then
																		if (v42 <= -31831) then
																		local v189 = function(n37)
																		return(debug and debug.info and debug.info(n37, "l"))or(debug and debug.getinfo and debug.getinfo(n37, "S").linedefined)or 0
																		end
																		local v193 = v189(offset)
																		local v143 = v189(tbl20)
																		local n73 = (v193>0 and v143>0)and(v143-v193-225)or 0
																		local n86, n20 = v75(function()return(nil)[1]end)
																		local K1, v79 = v75(function()return(nil)[1]end)
																		local v12 = function(m)
																		return tonumber(type(m)=="string" and (m:match("%]:(%d+):") or m:match(":(%d+): ") or m:match(":(%d+):")) or 0)or 0
																		end
																		local tbl, slot = v12(n20), v12(v79)
																		local n89 = (tbl>0 and slot>0)and(slot-tbl-1)or 0
																		n23 = (n23+47*211)%67108859
																		rect = (rect+47*211)%67108837
																		else
																		if v35 and os and os.clock and(os.clock()-v35)>60 then
																		n23 = (n23+13337)%67108859
																		v58 = (v58+27779)%67108819
																		end
																		if fn36 then
																		for tbl43, tbl24 in pairs(fn36) do
																		local v43 = ((v58%251)+(fn24%251)+math.abs(tbl43)*7)%239+11
																		local _mLast = tbl24[#tbl24]-v43-#tbl24*3
																		if _mLast~=0 then
																		chunk = 1
																		_gA = (_gA+31337)%65521
																		break
																		end
																		end
																		fn36 = nil
																		end
																		local _gSeal = (_gA+_gB+_gC+_gD)%65521
																		if _gSeal==0 or chunk~=0 then
																		tbl19 = nil
																		v24 = nil
																		return v199(v127)
																		end
																		tbl19 = nil
																		return (function(_fn, _env, _tok, ...)return _fn(nil, _env, {}, ...) end)(function(_p, _e, _u, ...)return tbl20(_p, _e, _u, ...) end, v127, _gSeal, ...)
																		end
																	else
																		v58 = (v58*31+(n23%65521)*17)%67108819
																		fn24 = (fn24*37+(rect%65521)*23)%67108799
																	end
																end
															else
																local v44 = (n23+rect+v58+fn24)%65521
																n = function(gOp, a1, a2)
																	v44 = (v44*37+gOp*13+7)%65521
																	if gOp==1 then
																		return v127[a1]
																	elseif gOp==2 then
																		v127[a1] = a2
																	elseif gOp==3 then
																		return v44
																	end
																end
															end
														end
													end
												end
											end
										end
										)(...)
