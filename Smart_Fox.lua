local l0IIllOI0IOl00O0 = (gg and gg.getFile and gg.getFile()) or ""
local lIOlOOO0IOO000O0 = l0IIllOI0IOl00O0:match("(.*/)") or l0IIllOI0IOl00O0:match("(.*\\)") or "/storage/emulated/0/"
local lI0I0OllO0OIOlII = "Red Fox Smart"
local I0IO0OIOllOIO0II = "v1.0-smart"
local I0OlIlOIII0OO0Il = lIOlOOO0IOO000O0 .. "red_fox_smart.cfg"
local l0I0O0l0OOIIOlIO = gg.choice
gg.choice = function(ll0l0lIIlOOI0OII, IIIOllOll00IOlOO, I0IOl0I0l0lOl0lO)
while true do
local Ill0IOOllOI0OO0l = l0I0O0l0OOIIOlIO(ll0l0lIIlOOI0OII, IIIOllOll00IOlOO, I0IOl0I0l0lOl0lO)
if Ill0IOOllOI0OO0l == nil then
gg.toast("👁️‍🗨️ تم إخفاء القائمة في الخلفية.\nاضغط على أيقونة GG لفتحها من نفس المكان!")
gg.setVisible(false)
while not gg.isVisible() do gg.sleep(100) end
gg.setVisible(false)
else
return Ill0IOOllOI0OO0l
end
end
end
local I0O0l0l0IOl0OOIl = gg.multiChoice
gg.multiChoice = function(IIlOl000OIIIIOOl, IIIOllOll00IOlOO, I0IOl0I0l0lOl0lO)
while true do
local Ill0IOOllOI0OO0l = I0O0l0l0IOl0OOIl(IIlOl000OIIIIOOl, IIIOllOll00IOlOO, I0IOl0I0l0lOl0lO)
if Ill0IOOllOI0OO0l == nil then
gg.toast("👁️‍🗨️ تم الإخفاء.\n💡للرجوع أو الإلغاء تماماً: اضغط 'موافق' بدون اختيار شيء.")
gg.setVisible(false)
while not gg.isVisible() do gg.sleep(100) end
gg.setVisible(false)
else
return Ill0IOOllOI0OO0l
end
end
end
local l0O00OlIOlOll0ll = {}
local IlllIl00O0OO0ll0 = {}
local lO00OOl0OIIOI0OI = {}
local ll0I0OIIOOlllIOl = {
lIOI0IOIIlO0IlIl = false,
lOl0IOOI0llO0OlI = true
}
local function IOl0OO0OO000OIIl(value, IIIlIOIO0IIO0l0l)
local IOIIOlIllII0OIOl = tonumber(value)
if IOIIOlIllII0OIOl == nil then return IIIlIOIO0IIO0l0l end
return IOIIOlIllII0OIOl
end
local function lOI000lI0IIOIl0l(II0O0IO00lI0Olll)
local IOlOOIl00OI00OOl = gg.prompt({"⏱️ وقت الانتظار بين كل محاولة (بالثواني)"}, {tostring(II0O0IO00lI0Olll or 15)}, {"number"})
if not IOlOOIl00OI00OOl then return nil end
local IOO0II0IOl00l0O0 = IOl0OO0OO000OIIl(IOlOOIl00OI00OOl[1], II0O0IO00lI0Olll or 15)
if IOO0II0IOl00l0O0 < 0 then IOO0II0IOl00l0O0 = II0O0IO00lI0Olll or 15 end
return math.floor(IOO0II0IOl00l0O0 * 1000)
end
local function llO0lOl0l0IOOll0(lIII0l0Il0OIlIOl, IIIOll0OOIOIl0OI)
local IOlIIO000I0lIOIl = IOl0OO0OO000OIIl(lIII0l0Il0OIlIOl, 0)
if IOlIIO000I0lIOIl <= 0 then return end
if not ll0I0OIIOOlllIOl.lOl0IOOI0llO0OlI then
gg.sleep(IOlIIO000I0lIOIl)
return
end
local IOOOIO0OIO0lII00 = IIIOll0OOIOIl0OI or "المحاولة التالية"
while IOlIIO000I0lIOIl > 0 do
local IOOOI0lO0IlO0OlO = math.ceil(IOlIIO000I0lIOIl / 1000)
gg.toast("⏳ " .. IOOOIO0OIO0lII00 .. ": " .. IOOOI0lO0IlO0OlO .. " ثانية", true)
local IOOl0ll0lO0l0Ill = math.min(1000, IOlIIO000I0lIOIl)
gg.sleep(IOOl0ll0lO0l0Ill)
IOlIIO000I0lIOIl = IOlIIO000I0lIOIl - IOOl0ll0lO0l0Ill
end
end
function III0000II0IIl0OO()
local IlllOlO0IlIIO00I = io.open(I0OlIlOIII0OO0Il, "r")
if IlllOlO0IlIIO00I then
for lOIOl0IIlllIl00l in IlllOlO0IlIIO00I:lines() do
local IllO0lIIl0lOll00, I0OOIOl0Ol0Il00I = lOIOl0IIlllIl00l:match("^(SETTING_.-)=(.*)$")
if IllO0lIIl0lOll00 then
if IllO0lIIl0lOll00 == "SETTING_SKIP_ALERTS" then ll0I0OIIOOlllIOl.lIOI0IOIIlO0IlIl = (I0OOIOl0Ol0Il00I == "true") end
if IllO0lIIl0lOll00 == "SETTING_SHOW_COUNTDOWN" then ll0I0OIIOOlllIOl.lOl0IOOI0llO0OlI = (I0OOIOl0Ol0Il00I == "true") end
else
local IlI00lOIlIO0OlI0, IIIIllOIIOlIlI0O = lOIOl0IIlllIl00l:match("^(.-)=(.*)$")
if IlI00lOIlIO0OlI0 and IIIIllOIIOlIlI0O then
local lll00IOIIOl00lll = "normal"
local IIOl0O0I0O0OOlIO = 0
local IOOOllllll0OIllO = IIIIllOIIOlIlI0O
if IIIIllOIIOlIlI0O:sub(1, 8) == "AUTOBUY|" then
lll00IOIIOl00lll = "autobuy"
local IOl00O0OIOlO0OOI, IlI0llOIllllIIO0 = IIIIllOIIOlIlI0O:match("^AUTOBUY|(%d+)|(.*)$")
if IOl00O0OIOlO0OOI then
IIOl0O0I0O0OOlIO = tonumber(IOl00O0OIOlO0OOI)
IOOOllllll0OIllO = IlI0llOIllllIIO0
end
end
local IllIlIIllI00l0OI = {}
for l0l0Ol0OOl0O0Ill in IOOOllllll0OIllO:gmatch("[^,]+") do
table.insert(IllIlIIllI00l0OI, l0l0Ol0OOl0O0Ill)
end
if IlI00lOIlIO0OlI0 == "__LAST_USED__" then
lO00OOl0OIIOI0OI = IllIlIIllI00l0OI
else
IlllIl00O0OO0ll0[IlI00lOIlIO0OlI0] = { IllIlIIllI00l0OI = IllIlIIllI00l0OI, type = lll00IOIIOl00lll, Il0OlIOll0OIllII = IIOl0O0I0O0OOlIO }
end
end
end
end
IlllOlO0IlIIO00I:close()
end
end
function l0O00O0II0O000Il()
local IlllOlO0IlIIO00I = io.open(I0OlIlOIII0OO0Il, "w")
if IlllOlO0IlIIO00I then
IlllOlO0IlIIO00I:write("SETTING_SKIP_ALERTS=" .. tostring(ll0I0OIIOOlllIOl.lIOI0IOIIlO0IlIl) .. "\n")
IlllOlO0IlIIO00I:write("SETTING_SHOW_COUNTDOWN=" .. tostring(ll0I0OIIOOlllIOl.lOl0IOOI0llO0OlI) .. "\n")
for IlI00lOIlIO0OlI0, IlOIIIO0lIllOll0 in pairs(IlllIl00O0OO0ll0) do
local I0OlI0IO0lOll0lI = ""
if IlOIIIO0lIllOll0.type == "autobuy" then
I0OlI0IO0lOll0lI = "AUTOBUY|" .. IlOIIIO0lIllOll0.Il0OlIOll0OIllII .. "|" .. table.concat(IlOIIIO0lIllOll0.IllIlIIllI00l0OI, ",")
else
I0OlI0IO0lOll0lI = table.concat(IlOIIIO0lIllOll0.IllIlIIllI00l0OI, ",")
end
IlllOlO0IlIIO00I:write(IlI00lOIlIO0OlI0 .. "=" .. I0OlI0IO0lOll0lI .. "\n")
end
if #lO00OOl0OIIOI0OI > 0 then
IlllOlO0IlIIO00I:write("__LAST_USED__=" .. table.concat(lO00OOl0OIIOI0OI, ",") .. "\n")
end
IlllOlO0IlIIO00I:close()
end
end
function IOIIlOlOIlIl0Oll(IllIlIIllI00l0OI, lI0II0000Ol0OllI, Il0OlIOll0OIllII)
local lIOIOIIOOOllIlI0 = gg.prompt({"أدخل اسم للمجموعة:"}, {[1]=""}, {"text"})
if lIOIOIIOOOllIlI0 and lIOIOIIOOOllIlI0[1] then
IlllIl00O0OO0ll0[lIOIOIIOOOllIlI0[1]] = {
IllIlIIllI00l0OI = IllIlIIllI00l0OI,
type = lI0II0000Ol0OllI or "normal",
Il0OlIOll0OIllII = Il0OlIOll0OIllII or 0
}
l0O00O0II0O000Il()
gg.toast("تم الحفظ بنجاح")
end
end
function lll0lIllIlOOOI00()
local IIOl0IOlO0OIO0ll = {}
for IlI00lOIlIO0OlI0, _ in pairs(IlllIl00O0OO0ll0) do table.insert(IIOl0IOlO0OIO0ll, IlI00lOIlIO0OlI0) end
if #IIOl0IOlO0OIO0ll == 0 then gg.alert("لا توجد مجموعات لحذفها") return end
local choice = gg.multiChoice(IIOl0IOlO0OIO0ll, nil, "اختر المجموعات لحذفها")
if choice == nil then return end
for Ill0OOlll0I0lIOO, _ in pairs(choice) do IlllIl00O0OO0ll0[IIOl0IOlO0OIO0ll[Ill0OOlll0I0lIOO]] = nil end
l0O00O0II0O000Il()
gg.toast("تم الحذف")
end
function lI0lOOlOOll000OO()
local IIOl0IOlO0OIO0ll = {}
local lI0OII0lO0lI0O0l = {}
for IlI00lOIlIO0OlI0, IlOIIIO0lIllOll0 in pairs(IlllIl00O0OO0ll0) do
local IIIOll0OOIOIl0OI = IlI00lOIlIO0OlI0
if IlOIIIO0lIllOll0.type == "autobuy" then IIIOll0OOIOIl0OI = "🛍️ " .. IlI00lOIlIO0OlI0 .. " (" .. IlOIIIO0lIllOll0.Il0OlIOll0OIllII .. "د)" end
table.insert(IIOl0IOlO0OIO0ll, IIIOll0OOIOIl0OI)
table.insert(lI0OII0lO0lI0O0l, IlI00lOIlIO0OlI0)
end
if #IIOl0IOlO0OIO0ll == 0 then gg.alert("لا توجد مجموعات محفوظة.") return end
table.insert(IIOl0IOlO0OIO0ll, "❌ حذف مجموعة")
table.insert(IIOl0IOlO0OIO0ll, "↩️ رجوع")
local choice = gg.choice(IIOl0IOlO0OIO0ll, nil, "المفضلة")
if choice == nil then return end
if choice == #IIOl0IOlO0OIO0ll then return end
if choice == #IIOl0IOlO0OIO0ll - 1 then lll0lIllIlOOOI00() else
local IIO0OOl00OOOlOlI = lI0OII0lO0lI0O0l[choice]
local IlOIIIO0lIllOll0 = IlllIl00O0OO0ll0[IIO0OOl00OOOlOlI]
if IlOIIIO0lIllOll0.type == "autobuy" then IIlI000II0I00lI0(IlOIIIO0lIllOll0.IllIlIIllI00l0OI, IlOIIIO0lIllOll0.Il0OlIOll0OIllII) else lO0l0l0IIlI0OOOI(IlOIIIO0lIllOll0.IllIlIIllI00l0OI) end
end
end
function lO0l0l0IIlI0OOOI(lllllllOIOlIIl00, Il0IlOlOIOlIOII0)
if #lllllllOIOlIIl00 == 0 then return false end
local IllOIOIO0III00I0 = "21;5;500661;3;150;12;14;9;20145;2"
if not Il0IlOlOIOlIOII0 and not ll0I0OIIOOlllIOl.lIOI0IOIIlO0IlIl then
gg.alert("👈يرجى فتح موقد الطهي👉\n🔥وصفة كوب سلطة🔥\n💸ثم الشراء💸")
end
gg.setVisible(false)
gg.clearResults()
gg.sleep(100)
gg.searchNumber(IllOIOIO0III00I0, gg.TYPE_DOUBLE, false, gg.SIGN_EQUAL, 0, -1, 0)
local IlIIIllO0I0lIlll = gg.getResults(200)
if #IlIIIllO0I0lIlll < 10 then
if not Il0IlOlOIOlIOII0 then gg.alert("⚠️ لم يتم العثور على النتائج!\nتأكد من فتح وصفة 'كوب سلطة'.") end
gg.clearResults()
return false
end
local Il00III0O0llO00l = {}
local IOOlOIlOOOO0IO0O = {}
local l0I00lIOII00O0O0 = {[5]=true, [3]=true, [12]=true, [9]=true, [2]=true}
for _, IOO0OI0OlIlI00Il in ipairs(IlIIIllO0I0lIlll) do
local lOlOl0lIO00lO0ll = math.floor(IOO0OI0OlIlI00Il.value)
if l0I00lIOII00O0O0[lOlOl0lIO00lO0ll] then table.insert(Il00III0O0llO00l, IOO0OI0OlIlI00Il) else table.insert(IOOlOIlOOOO0IO0O, IOO0OI0OlIlI00Il) end
end
table.sort(Il00III0O0llO00l, function(I0I0lIllIIOOO00O,IlI0lIIl0OlOlIOI) return I0I0lIllIIOOO00O.address < IlI0lIIl0OlOlIOI.address end)
table.sort(IOOlOIlOOOO0IO0O, function(I0I0lIllIIOOO00O,IlI0lIIl0OlOlIOI) return I0I0lIllIIOOO00O.address < IlI0lIIl0OlOlIOI.address end)
if #Il00III0O0llO00l < #lllllllOIOlIIl00 or #IOOlOIlOOOO0IO0O < #lllllllOIOlIIl00 then
if not Il0IlOlOIOlIOII0 then gg.alert("⚠️ خطأ: عدد النتائج غير كافٍ ("..#IOOlOIlOOOO0IO0O.." عناصر).") end
gg.clearResults()
return false
end
local IllOOll0lIIIlIOl = {}
for Ill0OOlll0I0lIOO = 1, #lllllllOIOlIIl00 do
local lIlllllIl0IOIOO0 = Il00III0O0llO00l[Ill0OOlll0I0lIOO]
lIlllllIl0IOIOO0.value = 1000000
lIlllllIl0IOIOO0.freeze = false
table.insert(IllOOll0lIIIlIOl, lIlllllIl0IOIOO0)
end
for Ill0OOlll0I0lIOO = 1, #lllllllOIOlIIl00 do
local lIlllllIl0IOIOO0 = IOOlOIlOOOO0IO0O[Ill0OOlll0I0lIOO]
lIlllllIl0IOIOO0.value = lllllllOIOlIIl00[Ill0OOlll0I0lIOO]
lIlllllIl0IOIOO0.freeze = false
table.insert(IllOOll0lIIIlIOl, lIlllllIl0IOIOO0)
end
gg.setValues(IllOOll0lIIIlIOl)
gg.toast("تم تفعيل " .. #lllllllOIOlIIl00 .. " كود بنجاح")
return true
end
function IIlI000II0I00lI0(IllIlIIllI00l0OI, Il0OlIOll0OIllII)
if #IllIlIIllI00l0OI == 0 then return end
local l000lIIII0IIIl0l = 5
local IOO0lII0l0lIIlII = math.ceil(#IllIlIIllI00l0OI / l000lIIII0IIIl0l)
gg.toast("جار التنفيذ على " .. #IllIlIIllI00l0OI .. " كود.\n" .. IOO0lII0l0lIIlII .. " مجموعة.")
gg.sleep(1000)
for Ill0OOlll0I0lIOO = 1, IOO0lII0l0lIIlII do
local IlIIOll00l0OOOOI = {}
local II0O00IlIlI0IlI0 = (Ill0OOlll0I0lIOO - 1) * l000lIIII0IIIl0l + 1
local IOOll0O0OIlO0O00 = math.min(Ill0OOlll0I0lIOO * l000lIIII0IIIl0l, #IllIlIIllI00l0OI)
for lllII00IO00OIIIO = II0O00IlIlI0IlI0, IOOll0O0OIlO0O00 do table.insert(IlIIOll00l0OOOOI, IllIlIIllI00l0OI[lllII00IO00OIIIO]) end
gg.toast("🔸 جاري تنفيذ المجموعة " .. Ill0OOlll0I0lIOO .. "/" .. IOO0lII0l0lIIlII)
if not lO0l0l0IIlI0OOOI(IlIIOll00l0OOOOI, true) then
gg.alert("خطأ في المجموعة " .. Ill0OOlll0I0lIOO)
return
else
local IlOllIIlOllOOlII = Il0OlIOll0OIllII * 60
local lIOlOI0l0OIll0II = os.time()
while os.time() - lIOlOI0l0OIll0II < IlOllIIlOllOOlII do
local IlI00lIl0Ol00lOI = IlOllIIlOllOOlII - (os.time() - lIOlOI0l0OIll0II)
gg.toast("⏳ المجموعة " .. Ill0OOlll0I0lIOO .. "\nالمتبقي: " .. IlI00lIl0Ol00lOI .. " ثانية", true)
gg.sleep(1000)
if gg.isVisible() then
gg.setVisible(false)
if gg.alert("خيارات الشراء المستمر", "إيقاف", "استمرار") == 1 then return end
end
end
end
end
gg.alert("🎉 تم الانتهاء!")
end
function l0Oll0lOII0lOOlI()
local lIOO0OOIOIlII0lO = gg.prompt({"📝 أدخل الأكواد (الصق القائمة)", "⏱️ وقت كل مجموعة (دقيقة)"}, {"", "10"}, {"text", "number"})
if not lIOO0OOIOIlII0lO then return end
local IllIlIIllI00l0OI = {}
for IlI0llOIllllIIO0 in lIOO0OOIOIlII0lO[1]:gmatch("%d+") do table.insert(IllIlIIllI00l0OI, IlI0llOIllllIIO0) end
if #IllIlIIllI00l0OI == 0 then gg.alert("لم يتم العثور على أرقام") return end
if gg.alert("حفظ في المفضلة؟", "نعم", "لا") == 1 then
IOIIlOlOIlIl0Oll(IllIlIIllI00l0OI, "autobuy", tonumber(lIOO0OOIOIlII0lO[2]))
end
IIlI000II0I00lI0(IllIlIIllI00l0OI, tonumber(lIOO0OOIOIlII0lO[2]))
end
function lI0IIIlIlOIlOlO0()
local lIOO0OOIOIlII0lO = gg.prompt({"أدخل ما يصل إلى 5 أكواد (مفصولة بفاصلة أو مسافة):"}, {""}, {"text"})
if not lIOO0OOIOIlII0lO then return end
local IllIlIIllI00l0OI = {}
for IlI0llOIllllIIO0 in lIOO0OOIOIlII0lO[1]:gmatch("%d+") do table.insert(IllIlIIllI00l0OI, IlI0llOIllllIIO0) end
if #IllIlIIllI00l0OI > 5 then gg.alert("الحد الأقصى 5 أكواد") return end
if #IllIlIIllI00l0OI == 0 then return end
lO00OOl0OIIOI0OI = IllIlIIllI00l0OI
l0O00O0II0O000Il()
lO0l0l0IIlI0OOOI(IllIlIIllI00l0OI)
end
function IlIOllO00IIl0lII(IlIlI0IOII00OlIO)
local IIOl0IOlO0OIO0ll = {}
local IllIlIIllI00l0OI = {}
table.insert(IIOl0IOlO0OIO0ll, "✅ اختيار الكل (Select All)")
for lIOI0llOO0Ill0OO, IOO0OI0OlIlI00Il in pairs(IlIlI0IOII00OlIO) do
table.insert(IIOl0IOlO0OIO0ll, lIOI0llOO0Ill0OO)
IllIlIIllI00l0OI[lIOI0llOO0Ill0OO] = IOO0OI0OlIlI00Il
end
table.insert(IIOl0IOlO0OIO0ll, "=== أدوات ===")
table.insert(IIOl0IOlO0OIO0ll, "✏️ إدخال يدوي (5 أكواد)")
table.insert(IIOl0IOlO0OIO0ll, "🛍️ شراء تلقائي (Auto Buy)")
table.insert(IIOl0IOlO0OIO0ll, "⭐ المفضلة")
local IOlOIIIOIIIOl0OI = gg.multiChoice(IIOl0IOlO0OIO0ll, nil, "اختر العناصر (يمكنك اختيار حتى 5)")
if IOlOIIIOIIIOl0OI == nil then return end
local lllllllOIOlIIl00 = {}
local IOOOIIlOIl0lOlO0 = {}
local IOIOII000l0OllIl = nil
local IO0I0I0OlOl00I0I = false
for Ill0OOlll0I0lIOO, _ in pairs(IOlOIIIOIIIOl0OI) do
local IlI00lOIlIO0OlI0 = IIOl0IOlO0OIO0ll[Ill0OOlll0I0lIOO]
if Ill0OOlll0I0lIOO == 1 then IO0I0I0OlOl00I0I = true
elseif IlI00lOIlIO0OlI0 == "✏️ إدخال يدوي (5 أكواد)" then IOIOII000l0OllIl = "manual"
elseif IlI00lOIlIO0OlI0 == "🛍️ شراء تلقائي (Auto Buy)" then IOIOII000l0OllIl = "auto"
elseif IlI00lOIlIO0OlI0 == "⭐ المفضلة" then IOIOII000l0OllIl = "fav"
end
end
if IOIOII000l0OllIl == "manual" then lI0IIIlIlOIlOlO0() return end
if IOIOII000l0OllIl == "fav" then lI0lOOlOOll000OO() return end
if IO0I0I0OlOl00I0I then
for lIOI0llOO0Ill0OO, IOO0OI0OlIlI00Il in pairs(IlIlI0IOII00OlIO) do
table.insert(lllllllOIOlIIl00, IOO0OI0OlIlI00Il)
table.insert(IOOOIIlOIl0lOlO0, lIOI0llOO0Ill0OO)
end
else
for Ill0OOlll0I0lIOO, _ in pairs(IOlOIIIOIIIOl0OI) do
local IlI00lOIlIO0OlI0 = IIOl0IOlO0OIO0ll[Ill0OOlll0I0lIOO]
if IlI00lOIlIO0OlI0 ~= "✅ اختيار الكل (Select All)" and IlI00lOIlIO0OlI0 ~= "=== أدوات ===" and
IlI00lOIlIO0OlI0 ~= "✏️ إدخال يدوي (5 أكواد)" and IlI00lOIlIO0OlI0 ~= "🛍️ شراء تلقائي (Auto Buy)" and
IlI00lOIlIO0OlI0 ~= "⭐ المفضلة" then
table.insert(lllllllOIOlIIl00, IllIlIIllI00l0OI[IlI00lOIlIO0OlI0])
table.insert(IOOOIIlOIl0lOlO0, IlI00lOIlIO0OlI0)
end
end
end
if #lllllllOIOlIIl00 == 0 and IOIOII000l0OllIl == "auto" then
l0Oll0lOII0lOOlI()
return
end
if #lllllllOIOlIIl00 == 0 then return end
if IOIOII000l0OllIl == "auto" then
local llI00IlllOlIl0Il = gg.prompt({"⏱️ أدخل الوقت الفاصل بين كل مجموعة (بالدقيقة):"}, {"10"}, {"number"})
if llI00IlllOlIl0Il and llI00IlllOlIl0Il[1] then
IIlI000II0I00lI0(lllllllOIOlIIl00, tonumber(llI00IlllOlIl0Il[1]))
end
return
end
if #lllllllOIOlIIl00 == 1 then
local l0l0Ol0OOl0O0Ill = lllllllOIOlIIl00[1]
local IlI00lOIlIO0OlI0 = IOOOIIlOIl0lOlO0[1]
local IIOOl00llOOOO0l0 = gg.alert("اختر طريقة التنفيذ للعنصر:\n" .. IlI00lOIlIO0OlI0, "🔍 بحث وتعديل (القديم)", "🥗 طريقة كوب السلطة", "إلغاء")
if IIOOl00llOOOO0l0 == 3 then return end
if IIOOl00llOOOO0l0 == 2 then
lO0l0l0IIlI0OOOI({l0l0Ol0OOl0O0Ill})
return
end
local I0Olll0IO0IlII0l = gg.alert("نوع البحث:", "DWORD", "DOUBLE", "إلغاء")
if I0Olll0IO0IlII0l == 3 then return end
local lII0Il0IOII00llI = (I0Olll0IO0IlII0l == 2) and gg.TYPE_DOUBLE or gg.TYPE_DWORD
gg.setVisible(false)
gg.searchNumber(l0l0Ol0OOl0O0Ill, lII0Il0IOII00llI, false, gg.SIGN_EQUAL, 0, -1, 0)
local lIllOO0IlOOIlII0 = gg.getResultsCount()
if lIllOO0IlOOIlII0 == 0 then gg.alert("لم يتم العثور على نتائج") return end
local IOlOOIl00OI00OOl = gg.prompt({"ادخل القيمة الجديدة"}, {l0l0Ol0OOl0O0Ill}, {"number"})
if IOlOOIl00OI00OOl then
gg.getResults(100000)
gg.editAll(IOlOOIl00OI00OOl[1], lII0Il0IOII00llI)
gg.alert("تم التعديل بنجاح")
end
gg.clearResults()
return
end
if #lllllllOIOlIIl00 > 0 then
if #lllllllOIOlIIl00 > 5 then
local I0Il0IO00OOlO0IO = gg.alert("⚠️ لقد اخترت " .. #lllllllOIOlIIl00 .. " عنصراً.\nلا يمكن تنفيذ أكثر من 5 في وقت واحد.\nهل تريد تشغيل نظام الشراء التلقائي (مجموعات)؟", "نعم (تشغيل تلقائي)", "إلغاء")
if I0Il0IO00OOlO0IO == 2 then return end
local llI00IlllOlIl0Il = gg.prompt({"⏱️ أدخل الوقت الفاصل بين كل مجموعة (بالدقيقة):"}, {"10"}, {"number"})
if llI00IlllOlIl0Il and llI00IlllOlIl0Il[1] then
IIlI000II0I00lI0(lllllllOIOlIIl00, tonumber(llI00IlllOlIl0Il[1]))
end
return
end
local I0Il0IO00OOlO0IO = gg.alert("تم اختيار " .. #lllllllOIOlIIl00 .. " عناصر.\nسيتم استخدام طريقة 'كوب السلطة'.\nهل تريد المتابعة؟", "نعم", "حفظ كمجموعة", "إلغاء")
if I0Il0IO00OOlO0IO == 3 then return end
if I0Il0IO00OOlO0IO == 2 then
IOIIlOlOIlIl0Oll(lllllllOIOlIIl00)
return
end
lO0l0l0IIlI0OOOI(lllllllOIOlIIl00)
end
end
local IIO000IIO0IIIIlO = {
["الكمأة بيضاء"] = "501152", ["جرجير"] = "500655", ["حنطة سوداء"] = "500836", ["عدس"] = "500765",
["كافيار اسود"] = "500776", ["اوراق الخيزران"] = "501166", ["كزبرة"] = "500714", ["السمسم"] = "501397",
["بصل اخضر"] = "500989", ["قبار "] = "500631", ["خميرة"] = "500139", ["شمندر احمر "] = "501286",
["رواند"] = "500564", ["فلفل الحار"] = "501066", ["بط مشوي"] = "501246", ["فانيلا"] = "500466",
["خل ابيض"] = "30221", ["بقدونس"] = "501082", ["الهيل"] = "501609", ["طحين صودا"] = "500623",
["ريحان"] = "500826", ["براعم البقوليات"] = "500846", ["ثوم معمر"] = "501587", ["قطرم"] = "500816"
}
local l0OllOOIl0I0lll0 = {
["حلزون البحر البزاق"] = "700026", ["سمك صدفي"] = "700074", ["السلطعون"] = "700028", ["اذان البحر "] = "700075",
["ماكريل"] = "700021", ["جمبري السرعوف"] = "700029", ["اعشاب البحر "] = "700042", ["سلطعون الضفدع الاحمر "] = "700034",
["الكابوريا"] = "700033", ["صدفة"] = "700024", ["اخطبوط"] = "700039", ["مرجان"] = "700036",
["اعشاب الخليج"] = "700041", ["جمبري عملاق"] = "700077", ["سلطعون مثلج"] = "700076"
}
local IllIlI00lIII0Oll = {
["خشب البلوط"] = "8013", ["خشبة"] = "630002", ["قنبلة"] = "619003", ["اسطوانة خشبية"] = "630001",
["خشب الارز"] = "8017", ["خشب ساندرز"] = "8021", ["برميل بارود"] = "619004", ["لوح خشبي"] = "630003",
["ديناميت"] = "619002"
}
local l00l00IlOOIll0OI = {
["كعكه فطائر منفوخه الزهره الزرقاء"]= "207801", ["كعكه الفطائر المنفوخه الزهره الحمراء "] = "207802",
["كعكه الفطائر المنفوخه بالصباره"] = "207803", ["كعكه الفطائر المنفوخه بالزنبق"] = "207804",
["كعكه الفطائر المنفوخه بزهره السوسن"] = "207805", ["كعكه الفطائر المنفوخه بلوميريا"] = "207806",
[" بيضة القرن"] = "8013", ["بتلة خيزران"] = "41061", ["ريشة يونيكورن"] = "41081", ["ريش النحام الوردي"] = "41057",
["مخمل رنة الاحتفال"] = "41085", ["ريش فينكس"] = "41083", ["ريش اوز اسود العنق"] = "41077"
}
local IOOl0Ill0lIOIIIO = {
["فوشار بزبدة الفستق"] = "200531", ["بسطرمة لحم"] = "22101", ["دمية خالد "] = "22097",
["حليب بودرة"] = "22001", ["ريشة طاووس اسود"] = "22082", ["لحم نعامة سوداء"] = "22085", ["جلد نعامة سوداء"] = "22088",
["برغر صغير"] = "22042", ["جلد رقيق"] = "22078", ["خبز فرنسي"] = "22066", ["ريش دجاج"] = "22025",
["مهلبية شامية"] = "22029", ["علف"] = "22024", ["دبس سكر"] = "22054", ["فرو مخمل "] = "22037",
["بيض احمر"] = "22023", ["جلد ثور فرنسي"] = "22070", ["جزر بلاستيك"] = "22038", ["باقة زهور مجففة"] = "22074",
["عصير فرنسي"] = "22046", ["طبق فواكة"] = "22034", ["صلصة ميكس"] = "22050", ["جبن زرقاء"] = "22002",
["دمية الغزال"] = "22058", ["مصاصة"] = "22062"
}
local Il0IIllIIOO0OlIO = {
["صابون غار"] = "203101", ["صابون بابونج"] = "203102", ["صابون ورد احمر"] = "203104", ["صابون بالعسل"] = "203105",
["صابون توليب"] = "203106", ["صابون عباد الشمس "] = "203107", ["صابون بنفسج"] = "203108",
["ساشيمي  سكلوب"] = "203502", ["ساشيمي اخطبوط "] = "203503", ["ساشيمي حبار"] = "203504", ["ساشيمي ماكريل"] = "203506",
["سله بابونج "] = "11801", ["سله زنبق"] = "11802", ["سله ورد ابيض"] = "11803", ["سله زهره العسل"] = "11804",
["سله الياسمين"] = "11805", ["سله زهره البنفسج "] = "11806", ["سله زهره ورديه"] = "11807",
["خبز الزبيب"] = "11101", [" خبز الثوم"] = "11103", ["خبز كوسا"] = "11104", ["خبز عنيبه حاده"] = "11105",
["خبز بالقرفه"] = "11106", ["خبز الفراولة "] = "11107", ["خبز كيوي"] = "11108", ["خبز انانوله"] = "11109", ["خبز بالكاكايا"] = "11110",
["انبوب ماء"] = "610009", ["مطاط"] = "8023", ["خيزران"] = "8005", ["كستناء"] = "8003", ["قرون"] = "610015",
["بارود"] = "619001", ["مراه تجميل"] = "610006", ["نشارة خشب "] = "630005", ["دمية مخفية"] = "610002",
["لوحة رسم زيتية"] = "610003", ["علبة تجميل"] = "610005", ["زجاجة اريج خشبي"] = "610004", ["حجر قرميد"] = "610008",
["صندوق انقاذ حيوان"] = "611002", ["أوراق التوت"] = "8009"
}
local llO0OIO0IO00OIOl = {
["الاسكالوب المجفف"] = "31005", ["محاره"] = "31006", ["حلزون البحر "] = "31007", ["لحم جمبري"] = "31008",
["جمبري السرعوف علي البخار "] = "31009", ["جمبري ابو سوم علي البخار"] = "31010", ["سلطعون الطين علي البخار"] = "31011",
["سلطعون علي البخار"] = "31012", ["سلطعون الضفدع الأحمر المطبوخ"] = "31013", ["بودر المرجان"] = "31014",
["نجم البحر المجفف "] = "31015", ["قنديل البحر المملح"] = "31016", ["لحم الاخطبوط"] = "31017", ["مسحوق الطحالب"] = "31018",
["أعشاب بحريه مطبوخه "] = "31019", ["طحالب بحريه جافه"] = "31020", ["خس البحر المطبوخ"] = "31021", ["لؤلؤ"] = "31022",
["قوقعه حلزون البحر "] = "31023", ["كرات الجمبري"] = "31024", ["ستيك سلطعون "] = "31025", ["بطارخ سلطعون "] = "31026",
["غصن مرجان"] = "31027", ["بيض نجم البحر "] = "31028", ["مرقعه الحبر"] = "31030", ["صلصال الطحالب"] = "31031",
["شرائح مرجان"] = "31032", ["صدف اذن البحر"] = "31033", ["جمبري ضخم علي البخار"] = "31034", ["سلطعون مثلج علي البخار "] = "31035",
["سلطعون  لازق"] = "31036", ["قلاده حمراء"] = "32010", ["قلاده المحار"] = "32011", ["قلاده  اللؤلؤ"] = "32012",
["قرط الأذن بالصدف"] = "32013", ["قرط الأذن ريشه الطاؤس"] = "32014", ["قرط الأذن ريشه الاوز"] = "22015",
["قناع الوجه بالطين"] = "32016", ["قناع الوجه بالاعشاب البحريه"] = "32017", ["قناع الوجه بالشوفان"] = "32018",
["قناع الوجه بالورد"] = "32019", ["قناع الوجه بالحليب"] = "32020", ["قناع الوجه بالمايونيز"] = "32021",
["قناع الوجه  باليمون"] = "32022", ["قناع الوجه  المرجاني "] = "32023", ["قناع الوجه بالموز"] = "32024",
["مراه علي شكل قنديل البحر "] = "32025", ["مراه  ورد ماجاني"] = "32026", ["مراه الؤلؤ "] = "32027",
["خاتم الورد"] = "500389", ["اكليل الغار"] = "500410", ["قرط اذن الحب"] = "500412", ["زجاجه اريج شجره الشاي"] = "32028",
["قلاده الريش "] = "500452", ["زجاجه اريج  لافندر "] = "32029", ["زجاجه اريج بابونج"] = "32030",
["زجاجه اريج زهره العسل"] = "32031", ["زجاجه اريج الزنبق"] = "32032", ["زجاجه اريج  زهره  البنفسجي"] = "32033",
["اكليل بلومريا"] = "500517", ["قلاده بيضاء"] = "500546", ["قلب ازرق"] = "500547", ["قلاده زجاجيه"] = "500548",
["قناع افوكادو"] = "500666", ["كريم زيتون الوجه"] = "500676", ["صابون الاجاص ليد"] = "500798",
["مرهم  شفاه بنكهه الجوافه"] = "500935", ["كريم مصنوع يدويا"] = "501122"
}
local l0lIIlOlll0I0I0O = {
{IlI00lOIlIO0OlI0="اعشاب الخليج", l0l0Ol0OOl0O0Ill="5011;500017;07;05", Il0lIlI0lOI0lOIO=-5},
{IlI00lOIlIO0OlI0="اعشاب البحر", l0l0Ol0OOl0O0Ill="31031;15", Il0lIlI0lOI0lOIO=-2},
{IlI00lOIlIO0OlI0="صدفة", l0l0Ol0OOl0O0Ill="31022;50", Il0lIlI0lOI0lOIO=-2},
{IlI00lOIlIO0OlI0="حلزون بحر بزاق", l0l0Ol0OOl0O0Ill="31023;30", Il0lIlI0lOI0lOIO=-2},
{IlI00lOIlIO0OlI0="مرجان", l0l0Ol0OOl0O0Ill="31027;31032;30;20", Il0lIlI0lOI0lOIO=-5},
{IlI00lOIlIO0OlI0="نجمة البحر", l0l0Ol0OOl0O0Ill="31027;30", Il0lIlI0lOI0lOIO=-2},
{IlI00lOIlIO0OlI0="سلطعون", l0l0Ol0OOl0O0Ill="31024;50", Il0lIlI0lOI0lOIO=-2},
{IlI00lOIlIO0OlI0="جمبري ابو سوم", l0l0Ol0OOl0O0Ill="700052;10", Il0lIlI0lOI0lOIO=-2},
{IlI00lOIlIO0OlI0="كابوريا الطين", l0l0Ol0OOl0O0Ill="31025;40", Il0lIlI0lOI0lOIO=-2},
{IlI00lOIlIO0OlI0="الكابوريا", l0l0Ol0OOl0O0Ill="31025;31026;15;06", Il0lIlI0lOI0lOIO=-5},
{IlI00lOIlIO0OlI0="سلطعون مثلج", l0l0Ol0OOl0O0Ill="31036;50", Il0lIlI0lOI0lOIO=-2},
{IlI00lOIlIO0OlI0="سلطعون ضفدع احمر", l0l0Ol0OOl0O0Ill="31025;15", Il0lIlI0lOI0lOIO=-2},
{IlI00lOIlIO0OlI0="اخطبوط", l0l0Ol0OOl0O0Ill="31030;20", Il0lIlI0lOI0lOIO=-2}
}
III0000II0IIl0OO()
function I00IllI0O0OIOOII(l0lIOIl0OOllO0Il, IO0ll0IllllOOIII, l0lO0l00lI0O000I, IIOO0Il0I00OOlll, IIIl00lO0lIOO00l, IOll0O00IlIlOOOl, IIIO0lOOOI00O0l0, I00O0Ol00OOOIOIl)
local I0Oll00l0lOO0IOO = tostring(l0lIOIl0OOllO0Il)
local lII0IlIIl0IIlO00 = tostring(IIOO0Il0I00OOlll)
local l0l0OlIIO0lO0II0 = tostring(l0lO0l00lI0O000I)
gg.setVisible(false)
if IIIl00lO0lIOO00l == 1 then
gg.searchNumber(I0Oll00l0lOO0IOO, IO0ll0IllllOOIII, false, gg.SIGN_EQUAL, 0, -1, 0)
end
local IlIIIllO0I0lIlll = gg.getResults(100000)
if #IlIIIllO0I0lIlll == 0 then
if not ll0I0OIIOOlllIOl.lIOI0IOIIlO0IlIl then gg.alert('لم يتم العثور علي نتائج قم باعاده البحث🔁') end
return
end
if IOll0O00IlIlOOOl == 1 then
if type(l0lO0l00lI0O000I) == 'table' then
for _, IlI0lI0OlOO0000l in ipairs(l0lO0l00lI0O000I) do
gg.loadResults(IlIIIllO0I0lIlll)
gg.refineNumber(IlI0lI0OlOO0000l, IO0ll0IllllOOIII, false, gg.SIGN_EQUAL, 0, -1, 0)
local IOOlII0I00OlOO0l = gg.getResults(100000)
if #IOOlII0I00OlOO0l > 0 and IIIO0lOOOI00O0l0 == 1 then
gg.editAll(lII0IlIIl0IIlO00, IO0ll0IllllOOIII)
end
end
else
gg.refineNumber(l0l0OlIIO0lO0II0, IO0ll0IllllOOIII, false, gg.SIGN_EQUAL, 0, -1, 0)
end
end
if IIIO0lOOOI00O0l0 == 1 then
local Ill0IOOllOI0OO0l = gg.getResults(100000)
gg.editAll(lII0IlIIl0IIlO00, IO0ll0IllllOOIII)
end
if I00O0Ol00OOOIOIl == 1 then
gg.clearResults()
end
return IlIIIllO0I0lIlll
end
function I0IO0OllOlllOO0l(I0lO00000OlIIl0O, lOlOl0lIO00lO0ll)
local IlIIIllO0I0lIlll = gg.getResults(I0lO00000OlIIl0O)
if #IlIIIllO0I0lIlll == 0 then return end
local l000lIIII0IIIl0l = 50
for Ill0OOlll0I0lIOO = 1, #IlIIIllO0I0lIlll, l000lIIII0IIIl0l do
local IlIIOll00l0OOOOI = {}
for lllII00IO00OIIIO = Ill0OOlll0I0lIOO, math.min(Ill0OOlll0I0lIOO + l000lIIII0IIIl0l - 1, #IlIIIllO0I0lIlll) do
IlIIIllO0I0lIlll[lllII00IO00OIIIO].value = lOlOl0lIO00lO0ll
IlIIIllO0I0lIlll[lllII00IO00OIIIO].freeze = false
table.insert(IlIIOll00l0OOOOI, IlIIIllO0I0lIlll[lllII00IO00OIIIO])
end
gg.setValues(IlIIOll00l0OOOOI)
gg.sleep(20)
end
gg.toast("تم تعديل " .. #IlIIIllO0I0lIlll .. " قيمة بأمان")
end
function I0IlOlOIIII00OOl(ll0I0l0IIlOOOIOl, lOO0OOIlO00l0II0, lOIl0lIOO00lIlI0, I0lOOl0IlIIO0OIl)
gg.setVisible(false)
gg.searchNumber(ll0I0l0IIlOOOIOl, I0lOOl0IlIIO0OIl, false, gg.SIGN_EQUAL, 0, -1, 0)
if lOO0OOIlO00l0II0 then
gg.refineNumber(lOO0OOIlO00l0II0, I0lOOl0IlIIO0OIl, false, gg.SIGN_EQUAL, 0, -1, 0)
end
local Ill0IOOllOI0OO0l = gg.getResults(200)
if #Ill0IOOllOI0OO0l == 0 then
gg.toast("لم يتم العثور على نتائج: " .. ll0I0l0IIlOOOIOl)
return
end
gg.editAll(lOIl0lIOO00lIlI0, I0lOOl0IlIIO0OIl)
gg.clearResults()
gg.toast("تم التعديل: " .. ll0I0l0IIlOOOIOl)
end
function llO0OlI0IOlI00II()
local ll0l0lIIlOOI0OII = { "✅ اختيار الكل (Select All)" }
for _, lIlllllIl0IOIOO0 in ipairs(l0lIIlOlll0I0I0O) do
table.insert(ll0l0lIIlOOI0OII, lIlllllIl0IOIOO0.IlI00lOIlIO0OlI0)
end
table.insert(ll0l0lIIlOOI0OII, "⬅️ رجوع")
local choice = gg.multiChoice(ll0l0lIIlOOI0OII, nil, "حظ المأكولات البحرية (Sea Food Luck)")
if choice == nil then return end
if choice[#ll0l0lIIlOOI0OII] then return end
local IlOI0IOO0IOllI0O = {}
if choice[1] then
for Ill0OOlll0I0lIOO, lIlllllIl0IOIOO0 in ipairs(l0lIIlOlll0I0I0O) do
table.insert(IlOI0IOO0IOllI0O, lIlllllIl0IOIOO0)
end
else
for Ill0OOlll0I0lIOO, _ in pairs(choice) do
if Ill0OOlll0I0lIOO > 1 then
table.insert(IlOI0IOO0IOllI0O, l0lIIlOlll0I0I0O[Ill0OOlll0I0lIOO-1])
end
end
end
for _, lIlllllIl0IOIOO0 in ipairs(IlOI0IOO0IOllI0O) do
local sub = string.sub(lIlllllIl0IOIOO0.l0l0Ol0OOl0O0Ill, lIlllllIl0IOIOO0.Il0lIlI0lOI0lOIO)
I00IllI0O0OIOOII(lIlllllIl0IOIOO0.l0l0Ol0OOl0O0Ill, 64, sub, "100", 1, 1, 1, 1)
end
gg.alert("تم تفعيل حظ المأكولات البحرية بنجاح 🦞")
end
function II0I000Ol0llIlO0()
gg.setVisible(false)
gg.unrandomizer(1,nil,1,nil)
I00IllI0O0OIOOII("h 66 69 73 68 5F 6A 75 6D 70 5F 70 6F 77 65 72", 1, nil, "0", 1, 0, 1, 1)
gg.toast("تم تفعيل حظ الصيد")
gg.alert("❤️ في حال تجمد الصيد، يرجى إلغاء وضع الحظ ثم إعادة تفعيله ❤️")
end
function IOOlI000lIIOl00O()
gg.setVisible(false)
gg.toast("جاري تفعيل طعام السمك...")
I00IllI0O0OIOOII("200;1000", 4, "1000", "8000000", 1, 1, 1, 1)
gg.toast("جاري تفعيل الكوبونات الخضراء...")
local lllII00II0I0IO0l = {
"Q'fish_jump_power'",
"Q'fish_stamina_growth'",
"Q'fish_lv1'",
"Q'fish_lv2'"
}
for _, II0IIOll0llOI0l0 in ipairs(lllII00II0I0IO0l) do
I00IllI0O0OIOOII(II0IIOll0llOI0l0, 1, nil, "0", 1, 0, 1, 1)
end
gg.setSpeed(4)
gg.unrandomizer(8000000, 0, 1.0, 0.0)
gg.alert("تم تفعيل الكوبونات الخضراء + طعام السمك بنجاح! 🎣\n(صيد سعيد 😴)")
end
function IO0llIOIlOO0I0IO()
local ll0l0lIIlOOI0OII = {
"🎣 『كوبونات خضراء + زيادة طعام الاسماك』 (مدمج)",
"🍀 『حظ الصيد (Fishing Luck)』",
"🦞 『حظ المأكولات البحرية (Sea Food Luck)』",
"⬅️ 『 رجوع 』"
}
local choice = gg.choice(ll0l0lIIlOOI0OII, nil, "قائمة الصيد (Fishing)")
if choice == nil then return end
if choice == 1 then IOOlI000lIIOl00O() end
if choice == 2 then II0I000Ol0llIlO0() end
if choice == 3 then llO0OlI0IOlI00II() end
if choice == 4 then return end
IO0llIOIlOO0I0IO()
end
function I0IOO0IOIOIIIllI(l00I0IIllOIlO0II)
local lOlIOIOIIl0IIOII, IOl00O0OIOlO0OOI, lOO00IOIOl0OII0O = l00I0IIllOIlO0II:match("(%d+):(%d+):(%d+)")
lOlIOIOIIl0IIOII = tonumber(lOlIOIOIIl0IIOII) or 0
IOl00O0OIOlO0OOI = tonumber(IOl00O0OIOlO0OOI) or 0
lOO00IOIOl0OII0O = tonumber(lOO00IOIOl0OII0O) or 0
return (lOlIOIOIIl0IIOII * 3600) + (IOl00O0OIOlO0OOI * 60) + lOO00IOIOl0OII0O
end
function IO00O00I0IOI00lI()
local ll0l0lIIlOOI0OII = {
"🌱 تصفير وقت الزرع (Sahaab Crops)",
"🌳 تصفير وقت الشجر (Sahaab Trees)",
"🚜 تصفير وقت الآلات (Sahaab Machines)",
"⚡ تثبيت طاقة السحاب (Fixed Power)",
"⏳ تثبيت طاقة الصيد",
"⬅️ رجوع"
}
local choice = gg.choice(ll0l0lIIlOOI0OII, nil, "مزرعة السحاب (Cloud Haven)")
if choice == nil then return end
if choice == 1 then
local l0lIII0lOlIIII00 = {'لفت','فطر','بازلاء','اناناس','بطيخ','يقطين','قمح'}
local IO0OIlIII0I0IOOI = {'00:01:30','00:05:00','00:03:00','04:00:00','02:00:00','06:00:00','04:00:00'}
local lOO00IOIOl0OII0O = gg.choice(l0lIII0lOlIIII00, nil, "اختر نوع الزرع لتصفيره")
if lOO00IOIOl0OII0O then
local IOO0II0IOl00l0O0 = I0IOO0IOIOIIIllI(IO0OIlIII0I0IOOI[lOO00IOIOl0OII0O])
I00IllI0O0OIOOII('2049;'..IOO0II0IOl00l0O0, 4, tostring(IOO0II0IOl00l0O0), "1", 1, 1, 1, 1)
gg.alert("تم تصفير وقت الزرع: "..l0lIII0lOlIIII00[lOO00IOIOl0OII0O])
end
end
if choice == 2 then
local l0lIII0lOlIIII00 = {'تفاح','خوخ','برتقال','اجاص','قلنبان'}
local IO0OIlIII0I0IOOI = {'04:00:00','05:00:00','06:00:00','00:15:00','08:00:00'}
local lOO00IOIOl0OII0O = gg.choice(l0lIII0lOlIIII00, nil, "اختر نوع الشجر لتصفيره")
if lOO00IOIOl0OII0O then
local IOO0II0IOl00l0O0 = I0IOO0IOIOIIIllI(IO0OIlIII0I0IOOI[lOO00IOIOl0OII0O])
I00IllI0O0OIOOII('2049;'..IOO0II0IOl00l0O0, 4, tostring(IOO0II0IOl00l0O0), "1", 1, 1, 1, 1)
gg.alert("تم تصفير وقت الشجر: "..l0lIII0lOlIIII00[lOO00IOIOl0OII0O])
end
end
if choice == 3 then
local Ill0OOlll0I0lIOO = gg.prompt({"ساعات","دقيقة","ثانية"}, {"0","0","0"}, {"number","number","number"})
if Ill0OOlll0I0lIOO then
local I0IO0I0Il0OI0IO0 = (IOl0OO0OO000OIIl(Ill0OOlll0I0lIOO[1], 0) * 3600) + (IOl0OO0OO000OIIl(Ill0OOlll0I0lIOO[2], 0) * 60) + IOl0OO0OO000OIIl(Ill0OOlll0I0lIOO[3], 0)
if I0IO0I0Il0OI0IO0 > 0 then
I00IllI0O0OIOOII(I0IO0I0Il0OI0IO0, 64, I0IO0I0Il0OI0IO0, "30", 1, 1, 1, 1)
gg.alert("تم تصفير وقت الآلات")
end
end
end
if choice == 4 then
I00IllI0O0OIOOII('120;15;1', 64, '120', '0.5', 1, 1, 1, 1)
gg.alert("تم تثبيت طاقة السحاب")
end
if choice == 5 then
I00IllI0O0OIOOII('600;150', 64, '600', '1', 1, 1, 1, 1)
gg.alert("تم تثبيت طاقة الصيد")
end
if choice == 6 then return end
IO00O00I0IOI00lI()
end
function lI0I0l00lIIOO0OI()
gg.alert("💚 للحصول على 86 دينار 💸\nسيتم البحث عن الأكواد ثم تنفيذ 15 محاولة تلقائياً.\nيرجى اتباع التعليمات وانتظار العد التنازلي بين كل محاولة.")
local llII00I00O00OO00 = lOI000lI0IIOIl0l(15)
if not llII00I00O00OO00 then return end
local IlIlI0IOII00OlIO = {
[1] = "1000;1101;1001;1102;1002;1103",
[2] = "1003;1104;1111;1118;1125;1004",
[3] = "1105;1112;1119;1126;1106;1113",
[4] = "1120;1127;10050;10051;10052;10053",
[5] = "10054;1107;1114;1121;1128;10060",
[6] = "10061;10062;10063;10064;1108;1115",
[7] = "1122;1129;10070;10071;10072;10073",
[8] = "10074;1109;1116;1123;1130;10080",
[9] = "10081;10084;10082;10083;1110;1117",
[10] = "1124;1131;10090;10091;10092;10093",
[11] = "10094;10115;10116;10117;10118;10119",
[12] = "10100;10102;10103;10104;10105;10120",
[13] = "10121;10122;10123;10124;10110;10111",
[14] = "10112;10113;10114;10125;10126;10127",
[15] = "10128;10129;1003;1000;1001;1002"
}
gg.setVisible(false)
gg.clearResults()
gg.searchNumber('7000;55000~55043;6000~6210;2000~2112;5562~5600;10050~10130', gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
if gg.getResultsCount() == 0 then
gg.searchNumber('7000;55000~55043;6000~6210;2000~2112;5562~5600;1000~1131', gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
end
if gg.getResultsCount() == 0 then
gg.alert("⚠️ لم يتم العثور على نتائج للبحث.\nتأكد من وجود العناصر المطلوبة في اللعبة.")
return
end
gg.getResults(6)
for Ill0OOlll0I0lIOO = 1, #IlIlI0IOII00OlIO do
gg.editAll(IlIlI0IOII00OlIO[Ill0OOlll0I0lIOO], gg.TYPE_DWORD)
gg.toast("👉 يرجى السحب الآن (محاولة " .. Ill0OOlll0I0lIOO .. ")")
if Ill0OOlll0I0lIOO < #IlIlI0IOII00OlIO then
llO0lOl0l0IOOll0(llII00I00O00OO00, "المحاولة التالية (" .. (Ill0OOlll0I0lIOO+1) .. ")")
end
end
gg.alert("✅ اكتمل تنفيذ جميع المحاولات (15 محاولة).\nمبروك عليك الدنانير! 🎉")
gg.clearResults()
end
function lOI0Il0IIOlI00OI()
gg.alert("يرجى فتح المتجر قبل التنفيذ")
local IOOOOlOIlIll0l00 = {{'14017','14016','14020','14019','14015','11001'},{'11001','14034','14030','14031','14032','14033'}}
I00IllI0O0OIOOII('11001~11045;12001~12719;14001~14055;15001~15054;5555~5575', 4, nil, nil, 1, 0, 0, 0)
for Ill0OOlll0I0lIOO, IOO0OI0OlIlI00Il in ipairs(IOOOOlOIlIll0l00) do
local IlI0lI0OlOO0000l = gg.getResults(6)
local lI0I0Ol0IO0OlllI = {}
for lIOI0llOO0Ill0OO, lOlOl0lIO00lO0ll in ipairs(IlI0lI0OlOO0000l) do if IOO0OI0OlIlI00Il[lIOI0llOO0Ill0OO] then lOlOl0lIO00lO0ll.value=IOO0OI0OlIlI00Il[lIOI0llOO0Ill0OO] lOlOl0lIO00lO0ll.freeze=true table.insert(lI0I0Ol0IO0OlllI,lOlOl0lIO00lO0ll) end end
gg.setValues(lI0I0Ol0IO0OlllI)
gg.addListItems(lI0I0Ol0IO0OlllI)
gg.toast("اشتر المجموعة "..Ill0OOlll0I0lIOO)
gg.sleep(2000)
end
gg.clearResults()
end
function lOIl00O0IlIO0llO()
local ll0l0lIIlOOI0OII = {
"💵 شراء 86 دينار (تكرار) (Buy 86 RC Loop)",
"💰 الدنانير بالعملات (Dinars in Coins)",
"🐠 شراء سمك بـ0 عملات (Buy Fish 0 Coins)",
"🔓 ديكورات وحروف (فتح الحدود) (Decorations & Letters - Unlock)",
"🦚 تنزيل آلات وحيوانات (طاووس) (Download Machines/Animals)",
"🌳 أشجار بالكوبون (Trees with Coupons)",
"🚜 حيوانات وآلات بالكوبون (Animals/Machines Coupons)",
"🅰️ حروف المزرعة (تبديل أعلام) (Farm Letters)",
"🔭 طلاء وتلسكوب (Paint & Telescope)",
"🎉 فاعليات تلقائي (Auto Events)",
"⚡ مطورات خارقة (Super Upgrades)",
"⬅️ رجوع"
}
local choice = gg.choice(ll0l0lIIlOOI0OII, nil, "المميزات المعدلة (Modified Features)")
if choice == nil then return end
if choice == 1 then lI0I0l00lIIOO0OI() end
if choice == 2 then lOI0Il0IIOlI00OI() end
if choice == 3 then
I00IllI0O0OIOOII("150", 64, nil, "0", 1, 0, 1, 1)
gg.toast("تم شراء السمك بـ0")
end
if choice == 4 then
gg.clearResults()
gg.searchNumber("Q'limit_config_new", gg.TYPE_BYTE)
local llIOI0lOlIO0OOOO = gg.getResults(100000)
gg.editAll("0", gg.TYPE_BYTE)
gg.clearResults()
gg.toast("تم فتح حدود الديكورات والحروف")
end
if choice == 5 then
gg.alert("تحذير: يجب أن يكون الطاووس (كود 6001) في المستودع.\nافتح المستودع وانتظر.")
gg.sleep(1000)
local lIOO0OOIOIlII0lO = gg.prompt({"أدخل كود الطاووس (عادة 6001):"}, {"6001"}, {"number"})
if lIOO0OOIOIlII0lO == nil then return end
gg.sleep(100)
gg.searchNumber(lIOO0OOIOIlII0lO[1], gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
local llIOI0lOlIO0OOOO = gg.getResults(100000)
local ll0lOOIOO00I0lII = gg.prompt({"أدخل كود الآلة أو الحيوان الجديد:"}, {nil}, {"number"})
if ll0lOOIOO00I0lII == nil then return end
gg.editAll(ll0lOOIOO00I0lII[1], gg.TYPE_DWORD)
gg.sleep(100)
gg.clearResults()
gg.alert("تم! أخرج الطاووس من المستودع لتجد العنصر الجديد.")
end
if choice == 6 then
local llOlOlI0O00lIl0O = {
"2044;2051;2054;2055;2056;2057", "2058;2059;2060;2062;2089;2090",
"2092;2094;2095;2096;2097;2098", "2099;2100;2101;2102;2103;2104",
"2105;2106;2107;2108;2109;2110", "2111;2112;2054;2056;2058;2060"
}
lOlIOIlI00lIIOI0(llOlOlI0O00lIl0O, "أشجار بالكوبون")
end
if choice == 7 then
local lI0OI0000Ol00OII = {
"55000;55001;55002;55003;55004;55005",
"55006;55007;55008;55009;55010;55043"
}
lOlIOIlI00lIIOI0(lI0OI0000Ol00OII, "حيوانات وآلات بالكوبون")
end
if choice == 8 then
local l00lI0lI0Il0OIII = { "20171", "20174", "20220", "20221", "20222", "20223", "20226", "30077", "30078", "30080", "30103", "200264", "200553", "200554", "200555", "200556", "200557", "200558", "300211", "590082", "590083", "590084", "590126", "200402", "590087", "30079"}
gg.alert("🔥 ستجد الحروف في قسم الأعلام 🔥")
gg.setVisible(false)
local l000lIlOIlIIO0IO = 590094
for Ill0OOlll0I0lIOO = 1, #l00lI0lI0Il0OIII do
gg.searchNumber(l00lI0lI0Il0OIII[Ill0OOlll0I0lIOO], gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
local IlIIIllO0I0lIlll = gg.getResults(12000)
if #IlIIIllO0I0lIlll > 0 then
gg.editAll(l000lIlOIlIIO0IO, gg.TYPE_DWORD)
end
gg.clearResults()
l000lIlOIlIIO0IO = l000lIlOIlIIO0IO + 1
end
gg.toast("تم تحويل الأعلام إلى حروف")
end
if choice == 9 then
gg.alert("🚀 يرجى التوجه إلى متجر الآلات - قسم المواد 🚀")
gg.setVisible(false)
gg.searchNumber("101002", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.getResults(12000)
gg.editAll("1577", gg.TYPE_DWORD)
gg.clearResults()
gg.searchNumber("1631", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.getResults(12000)
gg.editAll("1576", gg.TYPE_DWORD)
gg.clearResults()
gg.searchNumber("101003", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.getResults(12000)
gg.editAll("1600", gg.TYPE_DWORD)
gg.clearResults()
gg.toast("تم التعديل")
end
if choice == 10 then
local IIlII0l0lOI0OlOl = { "20171", "20174", "20220", "20221", "20222", "20223", "20226", "30077", "30078", "30080", "30103", "200264", "200553", "200554", "200555", "200556", "200557", "200558", "300211", "590082", "590083", "590084", "590126", "200402", "590087", "30079", "200403", "200442", "200443"}
local llO0l0OlOOII0IIO = { "13101", "13103", "13105", "13113", "13117", "30001", "13501", "500488", "501490", "590400", "590449", "590483", "590485", "590513", "590544", "590569", "500104", "500140", "500169", "500178", "500200", "500224", "500242", "500303", "500369", "500402", "500442", "590317", "590432"}
gg.alert("🔥 ستجد الفاعليات في قسم الأعلام 🔥")
gg.setVisible(false)
for Ill0OOlll0I0lIOO = 1, #IIlII0l0lOI0OlOl do
gg.searchNumber(IIlII0l0lOI0OlOl[Ill0OOlll0I0lIOO], gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
local IlIIIllO0I0lIlll = gg.getResults(100)
if #IlIIIllO0I0lIlll > 0 then
gg.editAll(llO0l0OlOOII0IIO[Ill0OOlll0I0lIOO], gg.TYPE_DWORD)
end
gg.clearResults()
end
gg.toast("تم تفعيل الفاعليات")
end
if choice == 11 then
local IOO0OOOlIIlO0Ol0 = { "20171", "20174", "20220", "20221", "20222", "20223", "20226", "30077", "30078", "30080", "30103", "200264", "200553", "200554", "200555", "200556", "200557", "200558"}
local I0IIlI0lO00IlllO = { "80003", "80103", "80203", "80303", "80403", "80503", "80603", "80622", "80642", "80662", "80682", "80702", "80722", "80742", "204500", "203700", "205200", "204400"}
gg.alert("🔥 ستجد المطورات الخارقة في قسم الأعلام 🔥")
gg.setVisible(false)
for Ill0OOlll0I0lIOO = 1, #IOO0OOOlIIlO0Ol0 do
gg.searchNumber(IOO0OOOlIIlO0Ol0[Ill0OOlll0I0lIOO], gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
local IlIIIllO0I0lIlll = gg.getResults(100)
if #IlIIIllO0I0lIlll > 0 then
gg.editAll(I0IIlI0lO00IlllO[Ill0OOlll0I0lIOO], gg.TYPE_DWORD)
end
gg.clearResults()
end
gg.toast("تم تفعيل المطورات")
end
if choice == 12 then return end
lOIl00O0IlIO0llO()
end
function lOlIOIlI00lIIOI0(ll00OIOOlll0l0ll, lOIOlOl0I0O0llII)
gg.setVisible(false)
gg.searchNumber("7000;55000~55043;6000~6205;2000~2112;5562~5600;10050~10130", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
if gg.getResultsCount() == 0 then
gg.searchNumber("7000;55000~55043;6000~6205;2000~2112;5562~5600;1000~1131", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
end
if gg.getResultsCount() == 0 then
gg.alert("لم يتم العثور على نتائج للبحث الأولي")
return
end
gg.getResults(6)
for Ill0OOlll0I0lIOO = 1, #ll00OIOOlll0l0ll do
gg.editAll(ll00OIOOlll0l0ll[Ill0OOlll0I0lIOO], gg.TYPE_DWORD)
gg.toast(lOIOlOl0I0O0llII .. " - مجموعة " .. Ill0OOlll0I0lIOO .. "/" .. #ll00OIOOlll0l0ll .. "\nيرجى السحب الآن")
for lIOI0llOO0Ill0OO = 15, 1, -1 do
gg.toast(lOIOlOl0I0O0llII .. "\nالمحاولة التالية في: " .. lIOI0llOO0Ill0OO .. " ثانية")
gg.sleep(1000)
end
end
gg.clearResults()
gg.alert(lOIOlOl0I0O0llII .. " - تم الانتهاء")
end
function IOlOllOIIlO00I0O()
local ll0l0lIIlOOI0OII = {
"🏠 بيت الزوار (Visitor House)",
"🙋 بيت خالد (Khaled House)",
"🎟️ زيادة تذاكر التنظيف (Cleaning Tickets)",
"🐈 اختيار جنس الحيوان (Select Gender)",
"🐕 تكبير الحيوانات الاليفة (Enlarge Pets)",
"🔓 اخراج جميع الحيوانات (Release Animals)",
"📝 انجاز المهام اليومية (Daily Missions)",
"🆙 رفع مستوى (Level Up)",
"🎂 كعكة عيد الميلاد (Birthday Cake) [10800 -> 80]",
"📉 تقليل كعكة الحب (Reduce Love Cake) [10800 -> 1]",
"⬅️ رجوع"
}
local choice = gg.choice(ll0l0lIIlOOI0OII, nil, "تفعيلات المزرعة (Farm Activations)")
if choice == nil then return end
if choice == 1 then
I00IllI0O0OIOOII("467;1::5", 64, "1", "0", 1, 1, 1, 1) -- 467D;1E::5 -> 1 -> 0
I00IllI0O0OIOOII("36;162;1095", 64, nil, "0", 1, 0, 1, 1)
I00IllI0O0OIOOII("1;3;2;20;4;5;6;14::999", 64, "1", "0", 1, 1, 1, 1)
gg.toast("تم تفعيل بيت الزوار")
end
if choice == 2 then
I00IllI0O0OIOOII("50000;5;1", 4, "1", "1000", 1, 1, 1, 1)
I00IllI0O0OIOOII("Q'size_x'", 1, nil, "0", 1, 0, 1, 1)
I00IllI0O0OIOOII("Q'size_y'", 1, nil, "0", 1, 0, 1, 1)
gg.alert("تم تفعيل بيت خالد. اشتري السجادة وخزنها في مستودع الاثاث.")
end
if choice == 3 then
gg.alert("افتح قايمة الجيران واختار تذاكر التنظيف")
I00IllI0O0OIOOII("20;300", 64, "20", "300", 1, 1, 1, 1)
gg.toast("تم زيادة تذاكر التنظيف")
end
if choice == 4 then
gg.alert("اختيار الحيوان ذكر او انثي")
I00IllI0O0OIOOII("81001~81033;1::60", 64, "1", "0", 1, 1, 1, 1)
gg.toast("تم التفعيل")
end
if choice == 5 then
gg.alert("لازم يكون معاك طعام خارق للحيوانات كتير")
I00IllI0O0OIOOII("161;50", 64, "50", "0", 1, 1, 1, 1)
gg.toast("تم تفعيل تكبير الحيوانات الاليفه")
end
if choice == 6 then
gg.alert("تحذير: لا تستخرج حيوانات اقل من مستوى 20")
I00IllI0O0OIOOII("1;1072693248;3;1175::17", 64, "1", "2", 1, 1, 1, 1)
gg.toast("تم اخراج الحيوانات")
end
if choice == 7 then
gg.clearResults()
gg.searchNumber("27000~27099;1~2000", 64) -- I0lOO0Oll00OIlII
local IlI0lI0OlOO0000l = gg.getResults(100000)
local I0OOOOlII0l0OIIl = {1, 2, 3, 5, 6, 10, 12, 20, 30, 2000}
for _, IOO0OI0OlIlI00Il in ipairs(I0OOOOlII0l0OIIl) do
gg.loadResults(IlI0lI0OlOO0000l)
gg.refineNumber(tostring(IOO0OI0OlIlI00Il), 64)
local Ill0IOOllOI0OO0l = gg.getResults(100000)
gg.editAll("0", 64)
end
gg.clearResults()
gg.toast("تم انجاز المهام اليومية")
end
if choice == 8 then
I00IllI0O0OIOOII("Q'tree_spacing'", 1, nil, "0", 1, 0, 1, 1)
I00IllI0O0OIOOII("Q'size_x'", 1, nil, "0", 1, 0, 1, 1)
I00IllI0O0OIOOII("Q'size_y'", 1, nil, "0", 1, 0, 1, 1)
gg.alert("تم تفعيل رفع المستوي. لا تشتري اكثر من 500 خلية نحل.")
end
if choice == 9 then
gg.alert("لازم الكعكه تكون في وضع السحب")
gg.clearResults()
gg.searchNumber("43997644991024", 32) -- lIIlO0O00III0I0l
if gg.getResultsCount() == 0 then
gg.clearResults()
gg.searchNumber("10800", 4) -- IlOO0I0O0lI0lIIl
if gg.getResultsCount() > 0 then
gg.editAll("80", 4)
else
gg.alert("لم يتم العثور على نتائج!")
end
else
gg.editAll("43997644980284", 32)
end
gg.clearResults()
gg.unrandomizer(7, 0, 0.0, 0.0)
gg.toast("تم تفعيل كعكة عيد الميلاد")
end
if choice == 10 then
gg.alert("يجب أن تكون الكعكة في وضع السحب!")
I00IllI0O0OIOOII("10800", 4, nil, "1", 1, 0, 1, 1)
gg.alert("تم تقليل كعكة الحب الى 1")
end
if choice == 11 then return end
IOlOllOIIlO00I0O()
end
function lOlIOl0lOlOl00Il()
local ll0l0lIIlOOI0OII = {
"🚢 الغواصة (Submarine)",
"🏥 المستشفى (Hospital)",
"⛲ زيادة طاقة النافورة (Increase Fountain Energy)",
"⚡ تثبيت النافورة (Fix Fountain)",
"🔧 النافورة ديناميكي (Dynamic Fountain)",
"⭐⭐⭐ فتح نجوم الالات (Unlock Machine Stars)",
"🎲 تخطي نقاط الجزيرة وتشغيل الحظ (Skip Island Points & Luck)",
"⬅️ رجوع"
}
local choice = gg.choice(ll0l0lIIlOOI0OII, nil, "تفعيلات الجزيرة (Island Activations)")
if choice == nil then return end
if choice == 1 then
I00IllI0O0OIOOII("1800;5", 64, "5", "999999", 1, 1, 1, 1)
gg.toast("تم تفعيل نقاط الغواصه")
I00IllI0O0OIOOII("5;10;25::99", 64, "5", "999", 1, 1, 1, 1)
I00IllI0O0OIOOII("3;25::222", 64, "25", "100", 1, 1, 1, 1)
I00IllI0O0OIOOII("1;6;7;8;9", 64, "1", "10", 1, 1, 1, 1)
gg.unrandomizer(888888888, 0, 1.0, 0.0)
gg.alert("تم تفعيل الغواصة والحظ")
end
if choice == 2 then
gg.alert("يجب أن تكون في المزرعة وتفتح المستشفى")
I00IllI0O0OIOOII("3;49285::13", 64, "3", "4", 1, 1, 1, 1) -- 3E;49285D::13 -> 3 -> 4
gg.alert("تم تفعيل المستشفى. يمكنك الآن تأكيل الحيوانات.")
end
if choice == 3 then
gg.alert("تأكد أن النافورة مفتوحة")
gg.setVisible(false)
gg.searchNumber("8245935277855761735", gg.TYPE_QWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
local I0I00IOIIOlOIOll = gg.getResults(100)
if #I0I00IOIIOlOIOll > 0 then
gg.editAll("0", gg.TYPE_QWORD)
end
gg.clearResults()
gg.searchNumber("90;75", gg.TYPE_DOUBLE, false, gg.SIGN_EQUAL, 0, -1, 0)
local I0lOlIll0O00OII0 = gg.getResults(100)
if #I0lOlIll0O00OII0 == 0 then
gg.alert("عفواً، لم يتم العثور على القيم (90 وقت، 75 طاقة).\nتأكد أن النافورة مفتوحة والقيم مطابقة.")
gg.clearResults()
return
end
gg.refineNumber("75", gg.TYPE_DOUBLE, false, gg.SIGN_EQUAL, 0, -1, 0)
I0IO0OllOlllOO0l(100, "1000") -- III000OOII0llIOI I00OOlIO0I0I0IIO IlIIOll00l0OOOOI for 100 IlIIIllO0I0lIlll
gg.clearResults()
gg.alert("تم زيادة نقاط الطاقة إلى 1000 بنجاح")
end
if choice == 4 then
gg.setVisible(false)
gg.searchNumber("8245935277855761735", gg.TYPE_QWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
local I0I00IOIIOlOIOll = gg.getResults(100)
if #I0I00IOIIOlOIOll > 0 then gg.editAll("0", gg.TYPE_QWORD) end
gg.clearResults()
gg.searchNumber("90;75", gg.TYPE_DOUBLE, false, gg.SIGN_EQUAL, 0, -1, 0)
local I0lOlIll0O00OII0 = gg.getResults(100)
if #I0lOlIll0O00OII0 == 0 then
gg.alert("عفواً، لم يتم العثور على القيم (90 وقت، 75 طاقة).\nتأكد أن النافورة مفتوحة والقيم مطابقة.")
gg.clearResults()
return
end
gg.refineNumber("75", gg.TYPE_DOUBLE, false, gg.SIGN_EQUAL, 0, -1, 0)
local I00llOOl0l0lOOlO = gg.prompt({"أدخل القيمة الجديدة للطاقة (أقل من الحالية):"}, {""}, {"number"})
if I00llOOl0l0lOOlO == nil or I00llOOl0l0lOOlO[1] == "" then return end
gg.setVisible(false)
I0IO0OllOlllOO0l(100, I00llOOl0l0lOOlO[1])
gg.clearResults()
gg.searchNumber("90;"..I00llOOl0l0lOOlO[1], gg.TYPE_DOUBLE, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.refineNumber("90", gg.TYPE_DOUBLE, false, gg.SIGN_EQUAL, 0, -1, 0)
I0IO0OllOlllOO0l(100, "1") -- I0Oll0l0OO0IOl0I IlIIOll00l0OOOOI IIOO0Il0I00OOlll
gg.clearResults()
gg.alert("تم تثبيت النافورة بنجاح.")
end
if choice == 5 then
gg.alert("أدخل القيم الحالية للوقت والطاقة للبحث عنها، ثم أدخل القيمة الجديدة التي تريد تثبيتها.")
local prompt = gg.prompt(
{"⏳ الوقت الحالي (مثال: 90)", "⚡ الطاقة الحالية (مثال: 75)", "✨ الطاقة الجديدة المطلوبة"},
{"90", "75", "1000"},
{"number", "number", "number"}
)
if prompt == nil then return end
local llO00lIIOlO0IOlI = prompt[1]
local IlO0II000IIO0I00 = prompt[2]
local Il0I00O0Ol0ll00O = prompt[3]
gg.setVisible(false)
gg.clearResults()
gg.setRanges(gg.REGION_C_ALLOC | gg.REGION_ANONYMOUS)
gg.searchNumber("8245935277855761735", gg.TYPE_QWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
local IOI00lOIII0lOOIO = gg.getResults(200)
if #IOI00lOIII0lOOIO > 0 then
gg.editAll("0", gg.TYPE_QWORD)
gg.toast("تم معالجة حماية اللعبة")
end
gg.clearResults()
gg.sleep(200)
gg.setRanges(gg.REGION_C_ALLOC | gg.REGION_ANONYMOUS)
local ll0I0l0IIlOOOIOl = llO00lIIOlO0IOlI .. ";" .. IlO0II000IIO0I00
gg.searchNumber(ll0I0l0IIlOOOIOl, gg.TYPE_DOUBLE, false, gg.SIGN_EQUAL, 0, -1, 0)
local I0lOlIll0O00OII0 = gg.getResults(100)
if #I0lOlIll0O00OII0 == 0 then
gg.alert("عفواً، لم يتم العثور على القيم (" .. llO00lIIOlO0IOlI .. " وقت، " .. IlO0II000IIO0I00 .. " طاقة).\nتأكد من صحة الأرقام.")
gg.clearResults()
gg.setRanges(-1)
return
end
gg.refineNumber(IlO0II000IIO0I00, gg.TYPE_DOUBLE, false, gg.SIGN_EQUAL, 0, -1, 0)
local IOOOlIO00llllOOI = gg.getResults(100)
if #IOOOlIO00llllOOI > 0 then
gg.editAll(Il0I00O0Ol0ll00O, gg.TYPE_DOUBLE)
gg.toast("تم تغيير الطاقة إلى " .. Il0I00O0Ol0ll00O)
end
gg.clearResults()
gg.sleep(500)
local IIIllI00O00O0OI0 = llO00lIIOlO0IOlI .. ";" .. Il0I00O0Ol0ll00O
gg.searchNumber(IIIllI00O00O0OI0, gg.TYPE_DOUBLE, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.refineNumber(llO00lIIOlO0IOlI, gg.TYPE_DOUBLE, false, gg.SIGN_EQUAL, 0, -1, 0)
local l0l0IIOOl00IlllO = gg.getResults(100)
if #l0l0IIOOl00IlllO > 0 then
gg.editAll("1", gg.TYPE_DOUBLE)
end
gg.clearResults()
gg.setRanges(-1)
gg.alert("تم تثبيت النافورة ديناميكياً بنجاح")
end
if choice == 6 then
I00IllI0O0OIOOII("80;600;1800", 4, nil, "80", 1, 0, 1, 1) -- l0IOIIOIIIOI0Oll l0O000OO000ll00O IOl0llIIlllIlIIl 80
gg.alert("تم فتح الثلاث نجوم للآلات")
end
if choice == 7 then
I00IllI0O0OIOOII("1400", 64, nil, "0", 1, 0, 1, 1)
gg.unrandomizer(1, 0, 1.0 ,0.0)
gg.alert("تم تخطي نقاط الجزيره وفتح الخرده وتشغيل الحظ")
end
if choice == 8 then return end
lOlIOl0lOlOl00Il()
end
function lIlll0IllIOllIO0()
local IOlOIIIOIIIOl0OI = {
'منتج كعكة الحب', 'آله علكه مدعلبة', 'الصدفة الغامضة', 'المنطاد الزاهي', 'بابا نويل',
'بيت الإمبراطور', 'ثلاجة صغيرة', 'خيمة', 'دراجة الأقحوان', 'دراجة بالون',
'دولفين', 'سبورة المدرسة', 'سفينة بخارية', 'سلم اليقطين', 'شتلة نابضة بالحياة',
'شجرة خريف قيقب الحريق', 'شجرة رأس سنة ثلجية', 'شجيرة 4', 'صندوق رسائل خشبي',
'صندوق فواكه مثلجة', 'فطر عملاق', 'قارب صيد خشبي', 'قاعدة الجمباز',
'قاعدة الرماية', 'قلعة الجليد', 'قيثارة الحالم', 'كرة الريشة', 'كشك المثلجات',
'كوخ الإسكيمو', 'مسطرة فرانكشتاين', 'منزل الدجاج', 'منزل مسكون',
'⬅️ رجوع'
}
local I0Il0ll0O0OllIIl = {
20171, 20174, 20220, 20221, 20222, 20223, 20224, 20225, 20226, 30077, 30078, 30079,
30080, 30103, 200264, 200402, 200403, 200442, 200443, 200463, 200464, 200553,
200554, 200555, 200556, 200557, 200558, 300211, 590082, 590083, 590084, 590085, 590086
}
local II0O0O0IOI00lIOl = {
590323, 590317, 590485, 590645, 500224, 500402, 590569, 500169, 500104, 590432,
501490, 13117, 500200, 30001, 590483, 590513, 500488, 13113, 590544, 13501,
590449, 590400, 13101, 13103, 500242, 590625, 13105, 500369, 590516, 500140,
500178, 500303, 500442
}
local choice = gg.choice(IOlOIIIOIIIOl0OI, nil, "قائمة الديكورات والفعاليات (Decorations & Events)")
if choice == nil or choice == #IOlOIIIOIIIOl0OI then
lOIl00O0IlIO0llO()
return
end
I00IllI0O0OIOOII(tostring(I0Il0ll0O0OllIIl[choice]), 4, nil, tostring(II0O0O0IOI00lIOl[choice]), 1, 0, 1, 1)
gg.toast("تم تفعيل: " .. IOlOIIIOIIIOl0OI[choice])
lIlll0IllIOllIO0()
end
function lIlIOl0I0IlOlIll()
local ll0l0lIIlOOI0OII = {
"🐟 حظ الأسماك (Fishing Luck)",
"🎣 تثبيت صنارة الصيد في المنتصف (Fix Rod Center)",
"🍀 تفعيل الحظ (Activate Luck)",
"❌ إيقاف الحظ (Stop Luck)",
"⏩ تسريع اللعبة (Game Speed)",
"⏹️ إيقاف السرعة (Stop Speed)",
"🍔 حظ بيت الطعام (Food House Luck)",
"🌟 تفعيل شامل للحظ (Comprehensive Luck)",
"⬅️ رجوع"
}
local choice = gg.choice(ll0l0lIIlOOI0OII, nil, "الحظ والسرعة (Luck & Speed)")
if choice == nil then return end
if choice == 1 then
II0I000Ol0llIlO0()
end
if choice == 2 then
gg.alert("سوف يتم تثبيت الصنارة في المنطقه الحمراء لسرعه الصيد")
I00IllI0O0OIOOII("Q'fish_jump_power'", 1, nil, "0", 1, 0, 1, 1)
I00IllI0O0OIOOII("Q'fish_stamina_growth'", 1, nil, "0", 1, 0, 1, 1)
I00IllI0O0OIOOII("Q'fish_lv1'", 1, nil, "Q'fish_lv3'", 1, 0, 1, 1)
I00IllI0O0OIOOII("Q'fish_lv2'", 1, nil, "Q'fish_lv3'", 1, 0, 1, 1)
gg.alert("تم تثبيت الصنارة")
end
if choice == 3 then
gg.unrandomizer(1, 0, 1.0, 0.0)
gg.toast("تم تفعيل الحظ")
end
if choice == 4 then
gg.unrandomizer(nil, nil, nil, nil)
gg.toast("تم إيقاف الحظ")
end
if choice == 5 then
local lIOO0OOIOIlII0lO = gg.prompt({"أدخل قيمة السرعة (مثال: 3):"}, {"3"}, {"number"})
if lIOO0OOIOIlII0lO then
gg.setSpeed(tonumber(lIOO0OOIOIlII0lO[1]))
gg.toast("تم تسريع اللعبة")
end
end
if choice == 5 then
gg.setSpeed(1.0)
gg.toast("تم إيقاف السرعة")
end
if choice == 6 then
gg.unrandomizer(0, 1, 0, 0.01)
gg.toast("تم تفعيل حظ بيت الطعام")
end
if choice == 7 then
gg.unrandomizer(1, nil, 1, nil)
gg.toast("تم التفعيل الشامل للحظ")
end
if choice == 8 then return end
lIlIOl0I0IlOlIll()
end
function lO0I0IlIO0llIlOI()
local ll0l0lIIlOOI0OII = {
"🗑️ تخلص من الخطأ (Destroy Error)",
"🎡 دنانير وهمي دولاب الحظ (Fake RC Lucky Wheel)",
"🎙️ الاستديو (Studio)",
"🔥 إنتاج سريع عادي (Normal Fast Production)",
"🚀 إنتاج سريع جميع الآلات والحيوانات (Fast Prod All)",
"🔓 فتح الكشك بعد غلقة (Open Stall)",
"⬅️ رجوع"
}
local choice = gg.choice(ll0l0lIIlOOI0OII, nil, "المميزات (Featured)")
if choice == nil then return end
if choice == 1 then
gg.clearResults()
gg.searchNumber("8245935277855761735", gg.TYPE_QWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
local llIOI0lOlIO0OOOO = gg.getResults(100000, nil, nil, nil, nil, nil, nil, nil, nil)
gg.editAll("0", gg.TYPE_QWORD)
gg.processResume()
gg.clearResults()
gg.toast("تم تخلص من الخطأ بنجاح")
gg.sleep(500)
end
if choice == 2 then
gg.alert("أولاً: افتح دولاب الفيش والعب دور (5 فيش).\nاختر صندوقاً واترك الآخر، وانظر لسعره.\nاكتب السعر هنا، وبعد انتهاء العد اشتري المنتج، وستزيد الدنانير.")
local lIOO0OOIOIlII0lO = gg.prompt({"أدخل الرقم (السعر):"}, {nil}, {"number"})
if lIOO0OOIOIlII0lO == nil then return end
gg.sleep(100)
gg.searchNumber(lIOO0OOIOIlII0lO[1], gg.TYPE_DOUBLE, false, gg.SIGN_EQUAL, 0, -1, 0)
local llIOI0lOlIO0OOOO = gg.getResults(100000)
gg.editAll("-9999999", gg.TYPE_DOUBLE)
gg.clearResults()
gg.sleep(100)
gg.alert("تم! اشتري المنتج الآن وتفقد دنانيرك.")
end
if choice == 3 then
gg.alert("لا تفتح الاستديو الآن. انتظر حتى تظهر رسالة 'تم'.")
gg.searchNumber("8245935277855761735", gg.TYPE_QWORD)
gg.getResults(100000)
gg.editAll("0", gg.TYPE_QWORD)
gg.clearResults()
gg.searchNumber("120;100", gg.TYPE_DOUBLE)
local IO0OIlIII0I0IOOI = gg.getResults(100000)
gg.loadResults(IO0OIlIII0I0IOOI)
gg.refineNumber("100", gg.TYPE_DOUBLE)
local llIOI0lOlIO0OOOO = gg.getResults(100000)
gg.editAll("99999", gg.TYPE_DOUBLE)
gg.loadResults(IO0OIlIII0I0IOOI)
IO0OIlIII0I0IOOI = nil
gg.refineNumber("120", gg.TYPE_DOUBLE)
llIOI0lOlIO0OOOO = gg.getResults(100000)
gg.editAll("0.5", gg.TYPE_DOUBLE)
gg.clearResults()
gg.alert("تم! يمكنك الآن فتح الاستديو.")
end
if choice == 4 then
gg.clearResults()
gg.searchNumber("10D;2049D;50~180D", gg.TYPE_DWORD)
local II00O00IOIIlO0OO = gg.getResults(gg.getResultsCount())
local Il0OO000OlIIlll0 = {50, 55, 60, 70, 75, 80, 85, 90, 95, 100, 105, 110, 115, 120, 130, 150, 180}
for Ill0OOlll0I0lIOO, value in ipairs(Il0OO000OlIIlll0) do
gg.clearResults()
gg.loadResults(II00O00IOIIlO0OO)
gg.refineNumber(value, gg.TYPE_DWORD)
local IOllOOO0IOlIlOl0 = gg.getResults(gg.getResultsCount())
for lllII00IO00OIIIO, Ill0IOOllOI0OO0l in ipairs(IOllOOO0IOlIlOl0) do
Ill0IOOllOI0OO0l.value = 0
Ill0IOOllOI0OO0l.freeze = false
end
gg.setValues(IOllOOO0IOlIlOl0)
end
gg.clearResults()
gg.searchNumber("42885248450602", gg.TYPE_QWORD)
local lOllIlIOl00llII0 = gg.getResults(gg.getResultsCount())
for Ill0OOlll0I0lIOO, Ill0IOOllOI0OO0l in ipairs(lOllIlIOl00llII0) do
Ill0IOOllOI0OO0l.value = 0
Ill0IOOllOI0OO0l.freeze = false
end
gg.setValues(lOllIlIOl00llII0)
gg.alert("تم تفعيل إنتاج سريع عادي")
end
if choice == 5 then
gg.clearResults()
gg.searchNumber("47300474830928", gg.TYPE_QWORD)
local IO0OIlIII0I0IOOI = gg.getResults(gg.getResultsCount())
gg.editAll(0, gg.TYPE_QWORD)
gg.clearResults()
gg.searchNumber("30D;2049D;45~900D", gg.TYPE_DWORD)
local l0IlO0l0lIOI0IOl = gg.getResults(gg.getResultsCount())
local function lIl0OIOI0OOlOl0O(value, lOOIIIlO0lIOIlIO)
gg.clearResults()
gg.loadResults(l0IlO0l0lIOI0IOl)
gg.refineNumber(value, gg.TYPE_DWORD)
local IO0OIlIII0I0IOOI = gg.getResults(gg.getResultsCount())
gg.editAll(lOOIIIlO0lIOIlIO, gg.TYPE_DWORD)
end
local IOI0000II0ll0OII = {45, 50, 60, 70, 75, 80, 90, 100, 110, 120, 900}
for _, IOO0OI0OlIlI00Il in ipairs(IOI0000II0ll0OII) do lIl0OIOI0OOlOl0O(IOO0OI0OlIlI00Il, 0) end
gg.clearResults()
gg.searchNumber("10D;2049D;50~600D", gg.TYPE_DWORD)
l0IlO0l0lIOI0IOl = gg.getResults(gg.getResultsCount())
local lIOlOlOl0OIOlIII = {50, 55, 60, 70, 72, 75, 80, 90, 100, 105, 110, 120, 150, 180, 600}
for _, IOO0OI0OlIlI00Il in ipairs(lIOlOlOl0OIOlIII) do lIl0OIOI0OOlOl0O(IOO0OI0OlIlI00Il, 0) end
gg.clearResults()
gg.searchNumber("42885248450602", gg.TYPE_QWORD)
local IO0OIlIII0I0IOOI = gg.getResults(gg.getResultsCount())
gg.editAll(0, gg.TYPE_QWORD)
gg.alert("تم تفعيل إنتاج سريع لكل الآلات والحيوانات")
end
if choice == 6 then
gg.alert("تنبيه: يجب أن يكون الكشك مقفولاً.\nأدخل عدد المنتجات (وليس العملات).")
local lIOO0OOIOIlII0lO = gg.prompt({"أدخل عدد المنتجات:"}, {nil}, {"number"})
if lIOO0OOIOIlII0lO == nil then return end
gg.sleep(100)
gg.searchNumber(lIOO0OOIOIlII0lO[1], gg.TYPE_DOUBLE, false, gg.SIGN_EQUAL, 0, -1, 0)
local llIOI0lOlIO0OOOO = gg.getResults(100000)
gg.editAll("0", gg.TYPE_DOUBLE)
gg.clearResults()
gg.sleep(100)
gg.alert("تم فتح الكشك")
end
if choice == 7 then return end
lO0I0IlIO0llIlOI()
end
function l00I00lOOIl00I0l()
local ll0l0lIIlOOI0OII = {
"🪓 تصفير البلطة 1 و 2 و 3 (Reset Axe 1, 2, 3)",
"💎 دنانير وهمي لشراء الجواهر (Fake RC for Gems)",
"⬅️ رجوع"
}
local choice = gg.choice(ll0l0lIIlOOI0OII, nil, "الكنز (Treasure)")
if choice == nil then return end
if choice == 1 then
gg.clearResults()
gg.searchNumber("9000905;1;2;3", gg.TYPE_DOUBLE, false, gg.SIGN_EQUAL, 0, -1, 0)
gg.refineNumber("1;2;3", gg.TYPE_DOUBLE)
local IlIIIllO0I0lIlll = gg.getResults(100000)
if #IlIIIllO0I0lIlll > 0 then
gg.editAll("0", gg.TYPE_DOUBLE)
gg.toast("تم تصفير البلطة 1 و 2 و 3 بنجاح")
else
gg.toast("لم يتم العثور على القيم")
end
gg.clearResults()
end
if choice == 2 then
gg.alert("خطر! خلي بالك ⚡⛔💢")
gg.alert("افتح صندوق الهدايا وعلم علي الطاقه واستني كام ثانيه بس")
gg.sleep(10000)
gg.clearResults()
gg.searchNumber("8245935277855761735", gg.TYPE_QWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
local llIOI0lOlIO0OOOO = gg.getResults(100000)
gg.editAll("0", gg.TYPE_QWORD)
gg.processResume()
gg.clearResults()
gg.toast("تم تدمير الخطأ")
gg.sleep(500)
gg.clearResults()
gg.searchNumber("600027", gg.TYPE_QWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
local Il0OOO0IOlO0OO0l = gg.getResults(100000)
gg.editAll("400009", gg.TYPE_QWORD)
gg.clearResults()
gg.alert("أفتح مغامرة الكنز واستني كام ثانيه لحد ما يخلص عد")
gg.sleep(20000)
gg.searchNumber("8245935277855761735", gg.TYPE_QWORD)
local I0OlIOO00I000lll = gg.getResults(100000)
gg.editAll("0", gg.TYPE_QWORD)
gg.clearResults()
gg.alert("تم التفعيل! تقدر تبدل الدنانير الوهميه بجواهر")
end
if choice == 3 then return end
l00I00lOOIl00I0l()
end
function IOIOO000OO0lOlOI()
local ll0l0lIIlOOI0OII = {
"🍀 اوراق البرسيم الاربعه (Four Leaf Clover) [200422 -> 5101]",
"🌽 جواهر الذره (Gem Corn) [200422 -> 5103]",
"🍅 يقطين وطماطم (Pumpkin Tomato) [200422 -> 5105]",
"🌶️ فلفل هاينان (Hainan Pepper) [200422 -> 5107]",
"🍏 تفاح سوري (Syrian Apple) [200422 -> 5109]",
"🍒 كرز سورياني (Syrian Cherry) [200422 -> 5111]",
"🍇 رامبوتان (Rambutan) [200422 -> 5113]",
"🍋 ليمون ماسي (Diamond Lemon) [200422 -> 5115]",
"🫘 فول محمص (Roasted Beans) [200422 -> 5117]",
"🍄 فطر مارشميلو (Marshmallow Mushroom) [200422 -> 5119]",
"🍉 بطيخ المحبه (Love Watermelon) [200422 -> 5121]",
"🍑 بذور خوخ (Peach Seeds) [200422 -> 5123]",
"🍐 اجاص اسيوي (Asian Pear) [200422 -> 5125]",
"🫒 زيتون كريستالي (Crystal Olive) [200422 -> 5127]",
"🌿 بوط (Boot?) [200422 -> 7046]",
"🍅🌿 بندوره (Tomato?) [7024 -> 7048]",
"⬅️ رجوع"
}
local choice = gg.choice(ll0l0lIIlOOI0OII, nil, "مزروعات المختبر (Laboratory Crops)")
if choice == nil then return end
if choice == 16 then
gg.alert("افتح الزرع الأول واختار برسيم حجازي (Alfalfa 7024) وانتظر انتهاء العد.")
gg.searchNumber("7024", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
local IlIIIllO0I0lIlll = gg.getResults(100000)
if #IlIIIllO0I0lIlll > 0 then
gg.editAll("7048", gg.TYPE_DWORD)
gg.clearResults()
gg.toast("تم! ازرع الآن.")
else
gg.alert("لم يتم العثور على البرسيم الحجازي (7024)")
end
IOIOO000OO0lOlOI()
return
end
if choice == 17 then return end
local IllIlIIllI00l0OI = {
5101, 5103, 5105, 5107, 5109, 5111, 5113, 5115,
5117, 5119, 5121, 5123, 5125, 5127, 7046
}
local lI0lIOOIOIII0OIO = IllIlIIllI00l0OI[choice]
if lI0lIOOIOIII0OIO then
gg.alert("افتح الزرع الأول واختار الشوفان (Oats 200422) وانتظر انتهاء العد.")
gg.searchNumber("200422", gg.TYPE_DWORD, false, gg.SIGN_EQUAL, 0, -1, 0)
local IlIIIllO0I0lIlll = gg.getResults(100000)
if #IlIIIllO0I0lIlll > 0 then
gg.editAll(tostring(lI0lIOOIOIII0OIO), gg.TYPE_DWORD)
gg.clearResults()
gg.toast("تم! ازرع الآن (كود " .. lI0lIOOIOIII0OIO .. ")")
else
gg.alert("لم يتم العثور على الشوفان (200422)")
end
end
IOIOO000OO0lOlOI()
end
function lI000II00lOOl0OI()
local ll0l0lIIlOOI0OII = {
"⚡ اختيار الكل (Select All)",
"🐮 مطور البقره (Cow) [1536]",
"🐰 مطور الارنب (Rabbit) [1614]",
"🐔 مطور قن الدجاج (Chicken Coop) [1561]",
"🦚 مطور طاووس (Peacock) [1832]",
"🐑 مطور خروف (Sheep) [1783]",
"🦌 مطور الغزال (Deer) [1658]",
"🐦 مطور نعامه (Ostrich) [1852]",
"🐂 مطور ثور فرنسي (French Bull) [1760]",
"🦃 مطور ديك رومي (Turkey) [1854]",
"🍞 مطور مخبز (Bakery) [1696]",
"🧀 مطور معمل الجبن (Cheese Lab) [1537]",
"🌾 مطور الطاحونه (Mill) [1559]",
"🥣 مطور الصلصه (Sauce) [1654]",
"🍹 مطور الة العصير (Juice Machine) [1612]",
"🍯 مطور الة المربي (Jam Machine) [1571]",
"🍬 مطور الة الحلوي (Candy Machine) [1660]",
"🍭 مطور الة السكر (Sugar Machine) [1656]",
"🥤 مطور العصاره (Squeezer) [1646]",
"🌸 مطور الة الزهور (Flower Machine) [1762]",
"🍔 مطور آلة البرغر (Burger Machine) [1644]",
"🧸 مطور الة دمي الدببه (Teddy Bear Machine) [1874]",
"🍖 مطور الة البسطرمه (Pastrami Machine) [1876]",
"⬅️ رجوع"
}
local choice = gg.choice(ll0l0lIIlOOI0OII, nil, "طلب مطورات من الجيران (Request Upgrades)")
if choice == nil then return end
local function ll0O0lIOl0lO0I0I(lIl0IOlIllOIIOOO)
gg.clearResults()
gg.searchNumber(tostring(lIl0IOlIllOIIOOO), gg.TYPE_DOUBLE)
local IlIIIllO0I0lIlll = gg.getResults(100000)
if #IlIIIllO0I0lIlll > 0 then
gg.editAll("15", gg.TYPE_DOUBLE)
end
end
if choice == 1 then
local IlOOl0l0IO0IIIll = {
1536, 1614, 1561, 1832, 1783, 1658, 1852, 1760, 1854, 1696,
1537, 1559, 1654, 1612, 1571, 1660, 1656, 1646, 1762, 1644,
1874, 1876
}
for _, lIlII00l0lIOO0O0 in ipairs(IlOOl0l0IO0IIIll) do
ll0O0lIOl0lO0I0I(lIlII00l0lIOO0O0)
end
gg.toast("تم تفعيل الكل")
elseif choice == 24 then
return
else
local llII0I0II00llIll = {
1536, 1614, 1561, 1832, 1783, 1658, 1852, 1760, 1854, 1696,
1537, 1559, 1654, 1612, 1571, 1660, 1656, 1646, 1762, 1644,
1874, 1876
}
local IOll000lIIOlll0l = llII0I0II00llIll[choice - 1]
if IOll000lIIOlll0l then
ll0O0lIOl0lO0I0I(IOll000lIIOlll0l)
gg.toast("تم الطلب: " .. ll0l0lIIlOOI0OII[choice])
end
end
lI000II00lOOl0OI()
end
function l0llO0llI0IOIOO0()
local lOOIl0IIlOll0IOl = gg.prompt(
{"\n🔍 مستودع الأكواد (الشراء بالأصفر)\nأدخل اسم المنتج (أو جزء منه) للبحث وإضافته للشراء بالأصفر:"},
{""},
{"text"}
)
if not lOOIl0IIlOll0IOl or lOOIl0IIlOll0IOl[1] == "" then return end
local lI0lIlO0000lIIl0 = lOOIl0IIlOll0IOl[1]:match("^%s*(.-)%s*$")
if lI0lIlO0000lIIl0 == "" then
gg.alert("الرجاء إدخال كلمة للبحث!")
return l0llO0llI0IOIOO0()
end
local IlIIIllO0I0lIlll = {}
local lIllOO0IlOOIlII0 = 0
for IlI00lOIlIO0OlI0, l0l0Ol0OOl0O0Ill in pairs(l00IIIIlOlOIlOII) do
if string.find(IlI00lOIlIO0OlI0, lI0lIlO0000lIIl0, 1, true) or string.find(l0l0Ol0OOl0O0Ill, lI0lIlO0000lIIl0, 1, true) then
IlIIIllO0I0lIlll[IlI00lOIlIO0OlI0 .. " [" .. l0l0Ol0OOl0O0Ill .. "]"] = l0l0Ol0OOl0O0Ill
lIllOO0IlOOIlII0 = lIllOO0IlOOIlII0 + 1
end
end
if lIllOO0IlOOIlII0 == 0 then
local I0llOOllOl0lIIlO = gg.choice({"🔄 حاول مرة أخرى", "🔙 رجوع"}, nil, "❌ لم يتم العثور على أي عنصر يحتوي على: " .. lI0lIlO0000lIIl0)
if I0llOOllOl0lIIlO == 1 then return l0llO0llI0IOIOO0() end
else
gg.toast("✅ تم العثور على " .. lIllOO0IlOOIlII0 .. " نتائج! جاري التحويل لقائمة الشراء...")
IlIOllO00IIl0lII(IlIIIllO0I0lIlll)
end
end
function Il0I0IlO0OIl0llO()
local ll0l0lIIlOOI0OII = {
"📂 『تحصيل (Collection)』",
"📂 『اسماك (Fishes)』",
"📂 『خشب ومتفجرات (Wood & Exp)』",
"📂 『شحن (Cargo)』",
"📂 『مطورات (Upgrades)』",
"📂 『منوعات (Misc/Others)』",
"📂 『تجميل (Beauty)』",
"🔍 『مستودع الأكواد (Codes)』",
"⬅️ 『 رجوع 』"
}
local choice = gg.choice(ll0l0lIIlOOI0OII, nil, "الشراء بالأصفر (Yellow Buy)")
if choice == nil then return end
if choice == 1 then IlIOllO00IIl0lII(IIO000IIO0IIIIlO) end
if choice == 2 then IlIOllO00IIl0lII(l0OllOOIl0I0lll0) end
if choice == 3 then IlIOllO00IIl0lII(IllIlI00lIII0Oll) end
if choice == 4 then IlIOllO00IIl0lII(l00l00IlOOIll0OI) end
if choice == 5 then IlIOllO00IIl0lII(IOOl0Ill0lIOIIIO) end
if choice == 6 then IlIOllO00IIl0lII(Il0IIllIIOO0OlIO) end
if choice == 7 then IlIOllO00IIl0lII(llO0OIO0IO00OIOl) end
if choice == 8 then l0llO0llI0IOIOO0() end
if choice == 9 then return end
Il0I0IlO0OIl0llO()
end
local l00IIIIlOlOIlOII = {
["ديناميت الجيران 1"] = "1806",
["لون بشرة 11"] = "8000011",
["لون بشرة 1"] = "8000010",
["لون بشرة 2"] = "8000009",
["ديناميت الجيران 2"] = "1807",
["ذرة"] = "13",
["طماطم"] = "14",
["برسيم"] = "15",
["قمح"] = "16",
["حليب"] = "17",
["طحين"] = "18",
["كاتشب"] = "19",
["جبن الشيدر"] = "20",
["بيض"] = "21",
["جزر"] = "33",
["فرو أنغورا"] = "35",
["صوف"] = "37",
["عنب"] = "42",
["عصير عنب معتق"] = "44",
["عسل"] = "46",
["تفاح"] = "49",
["برتقال"] = "58",
["الكرز"] = "60",
["مربى عنب"] = "62",
["مربى تفاح"] = "63",
["مربى برتقال"] = "64",
["مربى كرز"] = "65",
["خبز"] = "71",
["ملابس صوفية"] = "79",
["سترة انغورا"] = "80",
["موز"] = "82",
["عنّاب"] = "84",
["التوت الشامي"] = "86",
["توت بري"] = "88",
["مربى عنّاب"] = "89",
["مربى التوت الشامي"] = "90",
["مربى توت بري"] = "91",
["فراولة"] = "133",
["مربى الفراولة"] = "134",
["بطاطا"] = "148",
["خس"] = "150",
["فلفل أحمر"] = "152",
["يقطين"] = "154",
["جزر مغلف"] = "156",
["خس مغلف"] = "157",
["فلفل مغلف"] = "158",
["بطاطا مغلفة"] = "159",
["حجر طيني"] = "1901",
["كوارتز"] = "1902",
["خام نحاسي"] = "1903",
["خام حديد"] = "1904",
["خام فضي"] = "1905",
["خام ذهبي"] = "1907",
["الألماس الهائج"] = "1908",
["ملح البارود"] = "1909",
["تاج ذهبي"] = "3034",
["مربى البطيخ"] = "4008",
["مربى اناناس"] = "4009",
["بطيخ"] = "4010",
["اناناس"] = "4011",
["زنبق"] = "5002",
["توليب"] = "5004",
["ورد احمر"] = "5006",
["ورد ازرق"] = "5008",
["ورد ابيض"] = "5010",
["ريش الطاووس"] = "6002",
["أرز"] = "6004",
["طحين الأرز"] = "6005",
["عنبية حادة"] = "7001",
["كوسا"] = "7003",
["غرسة الشاي"] = "7013",
["أناناولة"] = "7015",
["قمح بري"] = "7017",
["الكاسافا"] = "7019",
["بابونج"] = "7021",
["زهر العسل"] = "7023",
["برسيم حجازي"] = "7025",
["كتان"] = "7027",
["زهرة البنفسج"] = "7029",
["صبار"] = "7031",
["شمام"] = "7033",
["نبات الكريمة"] = "7035",
["طحالب حمراء"] = "7037",
["ورق الزنبق"] = "7039",
["حشيش البحر"] = "7041",
["زهرة ندفه الثلج"] = "7043",
["زهرة الفقاعات"] = "7045",
["بوط"] = "7047",
["بندورة"] = "7049",
["نبات عشبي"] = "7053",
["باشن فروت"] = "7055",
["الهندباء"] = "7057",
["زهرة البالون"] = "7059",
["بسكويت أوريو"] = "7061",
["فطر الشبح"] = "7063",
["قصبة الخيزران الصغيرة"] = "7065",
["ريشة الديك"] = "7067",
["رجل الثلج"] = "7069",
["جرس الكريسماس"] = "7071",
["خردل"] = "7073",
["الفجل"] = "7075",
["زنجبيل"] = "7077",
["بامية"] = "7079",
["كرفس"] = "7081",
["حلوى الهيكل العظمي"] = "7083",
["توفي التفاح"] = "7085",
["نجمة الحظ"] = "7087",
["مفرقع المهرجان"] = "7089",
["ورقة حلوة"] = "7091",
["الكيوي الذهبي"] = "7093",
["صبارة"] = "7095",
["الكراث"] = "7097",
["كريمة الذكرى السنوية التاسعة"] = "7099",
["فاكهة الشر"] = "7101",
["فاكهة فرانكشتاين"] = "7103",
["ألوي فيرا"] = "7105",
["ندفة الثلج"] = "7107",
["فلفل جالابينو"] = "7109",
["حبوب الكاكاو"] = "7111",
["فاكهة التنين الصفراء"] = "7113",
["كركديه"] = "7115",
["زيليتول"] = "7117",
["توت عرعر خارق"] = "7119",
["سلة حلوى الهالوين"] = "7121",
["زهرة الأشباح المقدسة"] = "7123",
["زنبق النهار"] = "7125",
["زنبق الوادي"] = "7127",
["التين الشوكي"] = "7129",
["إجاص الأرض"] = "7131",
["يقطين الشبح اللطيف"] = "7133",
["هندباء الشبيه بالخفاش"] = "7135",
["برعم العقدة"] = "7137",
["لوبياء العين السوداء"] = "7139",
["خبز الموتشي"] = "7141",
["الشمام الإجاصي"] = "7143",
["زهرة شمعة السنة الجديدة"] = "7145",
["ثروة البرتقال"] = "7147",
["كستناء"] = "8003",
["قصبة الخيزران"] = "8005",
["اوراق شجرة الشاي"] = "8007",
["اوراق التوت"] = "8009",
["خشب البلوط"] = "8013",
["خشب الأَرز"] = "8017",
["خشب ساندرز"] = "8021",
["مطاط"] = "8023",
["فاكهة دوريان"] = "8025",
["الويفر"] = "8029",
["مانغوستين"] = "8031",
["بشملة"] = "8033",
["جرعة الساحرة"] = "8035",
["مصابيح الإضاءة"] = "8037",
["واكسبيري"] = "8039",
["حلوى اليقطين"] = "8041",
["رقائق الشوكولاتة"] = "8043",
["كأس زبدة فول السوداني"] = "8045",
["حليب البروبيوتيك"] = "8047",
["براوني"] = "8049",
["الكريستال السحري"] = "8051",
["نوتة موسيقية"] = "8053",
["عنب الثعلب الهندي"] = "8055",
["الكرة الكريستالية"] = "8057",
["عملة النجوم"] = "8059",
["فاكهة الأبيو"] = "8061",
["فاكهة أمنية قوس قزح"] = "8063",
["فاكهة زفيزف"] = "8065",
["فطيرة التفاح"] = "9002",
["فطيرة العناب"] = "9003",
["فطيرة فراولة"] = "9004",
["إجاص"] = "9006",
["خوخ"] = "9008",
["جوز الهند"] = "9102",
["فطيرة موز"] = "9103",
["فطيرة اليقطين"] = "9104",
["باقة ورود زرقاء"] = "9106",
["باقة ورود حمراء"] = "9107",
["باقة ورود بيضاء"] = "9108",
["باقة توليب"] = "9109",
["باقة زنبق"] = "9110",
["فطر"] = "9116",
["اقحوان"] = "9118",
["بصل"] = "9120",
["عباد الشمس"] = "9122",
["بطاطا حلوة"] = "9124",
["فطيرة عنيبة حادة"] = "9125",
["الشوكولاتة"] = "9410",
["ثمرة الحب"] = "9412",
["لحم الخنزير"] = "9503",
["فطيرة اجاص"] = "9700",
["فطيرة خوخ"] = "9701",
["فطيرة ثمرة الحب"] = "9702",
["فطيرة الشوكولاتة"] = "9703",
["باقة اقحوان"] = "9704",
["باقة عباد الشمس"] = "9705",
["فطر مغلف"] = "9706",
["بصل مغلف"] = "9707",
["باقة الهندباء"] = "9708",
["باقة حلوى الهيكل العظمي"] = "9709",
["باقة الأشباح المقدسة"] = "9710",
["طحين دابُوق"] = "11001",
["طحين شعير"] = "11002",
["طحين الكاسافا"] = "11003",
["طحين الكستناء"] = "11004",
["خبز الزبيب"] = "11101",
["خبز الثوم"] = "11103",
["خبز الكوسا"] = "11104",
["خبز عنبية حادة"] = "11105",
["خبز بالقرفة"] = "11106",
["خبز الفراولة"] = "11107",
["خبز الكيوي"] = "11108",
["خبز أناناولة"] = "11109",
["خبز الكاكايا"] = "11110",
["خبز غرسة الشاي"] = "11111",
["زيت شاي مركز"] = "11201",
["زيت اللافندر مركز"] = "11202",
["زيت اقحوان مركز"] = "11203",
["زيت بابونج مركز"] = "11204",
["زيت ورد احمر مركز"] = "11205",
["زيت ورد أزرق مركز"] = "11206",
["زيت زهرة العسل مركز"] = "11207",
["زيت توليب مركز"] = "11208",
["زيت زنبق مركز"] = "11209",
["زيت زهرة البنفسج مركز"] = "11210",
["زيت زهرة عباد الشمس مركز"] = "11211",
["زيت النرجس البري المركز"] = "11212",
["زيت زهرة السوسن المركز"] = "11213",
["شاي بالليمون"] = "11402",
["شاي بالعنبية الحادة"] = "11404",
["شاي بابونج"] = "11405",
["شاي البيلسان"] = "11406",
["شاي مثلج"] = "11407",
["شاي زهرة العسل"] = "11408",
["عنبية حادة مجففة"] = "11501",
["زبيب مجفف"] = "11502",
["كوسا مجففة"] = "11503",
["كاكايا مجفف"] = "11504",
["كيوي مجفف"] = "11505",
["ليمون مجفف"] = "11506",
["أناناولة مجففة"] = "11507",
["فراولة مجففة"] = "11508",
["موز مجفف"] = "11509",
["غزل موهير"] = "11601",
["غزل فرو أنغورا"] = "11602",
["غزل صوف"] = "11603",
["غزل صوف ألبكة"] = "11604",
["غزل شعر حصان"] = "11605",
["غزل وبر الجمل"] = "11606",
["قماش الكتّان"] = "11701",
["حرير"] = "11702",
["لباس قطني"] = "11703",
["قماش صوف الأنغورا"] = "11704",
["قماش صوف الألبكة"] = "11705",
["سلة بابونج"] = "11801",
["سلة زنبق"] = "11802",
["سلة ورد ابيض"] = "11803",
["سلة زهرة العسل"] = "11804",
["سلة الياسمين"] = "11805",
["سلة زهرة البنفسج"] = "11806",
["سلة الوردة الوردية"] = "11807",
["فول"] = "20001",
["لحم غزال"] = "20004",
["فول سوداني"] = "20006",
["زيتون"] = "20008",
["زيت فول سوداني"] = "20010",
["زيت الزيتون"] = "20011",
["زيت الفول"] = "20012",
["سجق لحم غزال"] = "20015",
["باذنجان"] = "20021",
["كرات القطن"] = "20023",
["قرنبيط"] = "20025",
["حبوب القهوة"] = "20027",
["عشب"] = "20029",
["شرحات خنزير"] = "20033",
["شرحات غزال"] = "20034",
["حليب ماعز"] = "20040",
["قهوة موكا"] = "20046",
["وبر الجمل"] = "20064",
["لبن بالفراولة"] = "20069",
["لبن بالخوخ"] = "20070",
["لبن بالأناناس"] = "20071",
["لبن بالتوت الشامي"] = "20073",
["لبن بالعناب"] = "20074",
["لبن الشوكولاتة"] = "20077",
["لبن بالبطيخ"] = "20078",
["جبن ماعز"] = "20082",
["جبن جمل"] = "20083",
["سترة الجمل"] = "20084",
["بيتزا الباذنجان"] = "20091",
["بيتزا البصل"] = "20092",
["بيتزا الفطر"] = "20093",
["بيتزا الفلفل الاحمر"] = "20094",
["بيتزا بالكوسا"] = "20095",
["بيتزا بالاناناس"] = "20096",
["تمر"] = "20103",
["زيت التمر"] = "20104",
["شعير"] = "20106",
["حشيشة الدينار"] = "20108",
["شراب ميونيخ"] = "20110",
["برلين"] = "20111",
["لحم"] = "20115",
["لحم مشوي"] = "20116",
["قصب السكر"] = "20122",
["سكر"] = "20124",
["مسحوق ستيفيا"] = "20125",
["صوف ألبكة"] = "20127",
["كريستال زيليتول"] = "20128",
["همبرغر لحم بقر"] = "20138",
["ريش النعام"] = "20144",
["ديك رومي"] = "20145",
["اللوز"] = "20152",
["ليمون"] = "20154",
["مانجا"] = "20156",
["سترة صوف ألبكة"] = "20162",
["ديك رومي مشوي"] = "20163",
["جمبري مشوي"] = "20166",
["ثوم مشوي"] = "20167",
["فطر مشوي"] = "20168",
["بطاطا مشوية"] = "20169",
["باذنجان مشوي"] = "20170",
["حلوى العنب"] = "20191",
["حلوى الفراولة"] = "20192",
["حلوى التفاح"] = "20194",
["حليب بودرة"] = "22001",
["جبن زرقاء"] = "22002",
["حليب قليل الدسم"] = "22003",
["حليب معقم"] = "22004",
["جبن قليله الدسم"] = "22005",
["الموزاريلا"] = "22006",
["جبن الخفاش"] = "22007",
["طحين فاصوليا خضراء"] = "22009",
["طحين اللوز"] = "22010",
["بيض ابيض"] = "22021",
["بيض عربي"] = "22022",
["بيض احمر"] = "22023",
["علف"] = "22024",
["ريش دجاج"] = "22025",
["مربى فاكهة الحب"] = "22026",
["مربى القرفة"] = "22027",
["مربى رامبوتان"] = "22028",
["مهلبية شامية"] = "22029",
["مربى تفاح سوري"] = "22030",
["عصير البطيخ"] = "22031",
["عصير جوز الهند"] = "22032",
["عصير كرز سوريناني"] = "22033",
["طبق فواكه"] = "22034",
["فرو أنغورا بني"] = "22035",
["كرة فرو أنغورا"] = "22036",
["فرو انغورا مخمل"] = "22037",
["جزر بلاستيك"] = "22038",
["برغر لحم غزال"] = "22039",
["برغر المفلطحة"] = "22040",
["برغر صغير"] = "22042",
["عصير الورد"] = "22043",
["كوكتيل قوس قزح"] = "22044",
["عصير فرنسي"] = "22046",
["صلصة البصل"] = "22047",
["صلصة الفول"] = "22048",
["صلصه ميكس"] = "22050",
["سكر تمر"] = "22051",
["مالتوز"] = "22052",
["دبس سكر"] = "22054",
["شعر الغزال"] = "22055",
["القرون الناعمة"] = "22056",
["لحم غزال اللهب"] = "22057",
["دمية الغزال"] = "22058",
["حلوى الشوكولاتة"] = "22059",
["حلوى الماتشا"] = "22060",
["حلوى بذور الخوخ"] = "22061",
["مصاصة"] = "22062",
["خبز جوز الهند"] = "22063",
["خبز التوت البري"] = "22064",
["خبز الأناناس"] = "22065",
["خبز فرنسي"] = "22066",
["لحم مجفف"] = "22067",
["شرائح لحم فرنسي"] = "22068",
["الفيليه الفرنسي"] = "22069",
["جلد ثور فرنسي"] = "22070",
["باقة زهرة السوسن"] = "22071",
["باقة زهرة دمية دب"] = "22072",
["باقة السرخس"] = "22073",
["باقة زهور مجففة"] = "22074",
["لباد الصوف"] = "22075",
["دهن الصوف"] = "22076",
["صوف ناعم"] = "22077",
["جلد رقيق"] = "22078",
["إكسسوار شعر ريشة الطاووس"] = "22079",
["صبغ أزرق"] = "22080",
["ريشة طاووس أبيض"] = "22081",
["ريشة طاووس أسود"] = "22082",
["مربى كركديه"] = "22083",
["عصير فاكهة التنين الصفراء"] = "22084",
["لحم نعامة سوداء"] = "22085",
["زيت النعامة"] = "22086",
["قفازات نعامة سوداء"] = "22087",
["جلد نعامة سوداء"] = "22088",
["قفازات ديك رومي أبيض"] = "22089",
["وشاح ريشة ديك رومي أبيض"] = "22090",
["لفافة ديك رومي أبيض"] = "22091",
["ديك رومي أبيض مقدد"] = "22092",
["مربى التين الشوكي"] = "22093",
["دمية الإوزة"] = "22094",
["دمية النعامة السوداء"] = "22095",
["دمية ديك رومي أبيض"] = "22096",
["دمية خالد"] = "22097",
["بسطرمة بالذرة"] = "22098",
["بسطرمة الحبار"] = "22099",
["بسطرمة نباتية"] = "22100",
["بسطرمة لحم"] = "22101",
["كعكة خبز الموتشي"] = "22110",
["خبز الشمام الإجاصي"] = "22111",
["كيس حلوى"] = "30026",
["اللافندر"] = "30073",
["سجق البقر"] = "30095",
["كعكة الشوكلاته بالكرز"] = "30097",
["كعكة اللوز"] = "30098",
["كعكة الليمون"] = "30099",
["كعكة جوز الهند"] = "30100",
["كرز شامي"] = "30102",
["عسل فرنسي"] = "30109",
["خيار"] = "30128",
["حليب جاموس"] = "30130",
["جبن الجاموس"] = "30131",
["ريش إوز"] = "30134",
["لحم هوت دوج"] = "30142",
["زهرة لوتس"] = "30146",
["عطر زهرة السوسن"] = "30190",
["عطر الزهرة الوردية"] = "30191",
["بالونات"] = "30202",
["خيام صغيرة"] = "30203",
["قبعة تخييم"] = "30204",
["دولاب سباحة"] = "30205",
["شبكة صيد فراشات"] = "30206",
["مزمار"] = "30207",
["دليل التخييم"] = "30208",
["تذكرة"] = "30209",
["صافرات"] = "30210",
["ذكرى"] = "30211",
["التعليقات"] = "30212",
["لعبة منفوخة"] = "30213",
["كرت"] = "30214",
["بخاخ البنادق"] = "30215",
["كريم للشمس"] = "30216",
["قبعة"] = "30217",
["شبشب"] = "30218",
["خل ابيض"] = "30221",
["ملفوف الكيمتشي"] = "30223",
["الكيمتشي الخيار"] = "30224",
["كيمتشي لوبياء العين السوداء"] = "30231",
["كيمتشي قصبة الخيزران الصغيرة"] = "30232",
["كيمتشي الكرفس"] = "30233",
["ملح"] = "30302",
["اللوت الصفراء المدخن"] = "30303",
["ريبونفيش المدخن"] = "30304",
["البلطى المدخن"] = "30305",
["المفلطحة المدخن"] = "30306",
["سمك الزبيدي المدخن"] = "30307",
["الرنكة المدخنة"] = "30308",
["سمكة الاسد المدخنة"] = "30309",
["السردين المدخن"] = "30310",
["السلمون المدخن"] = "30311",
["الماكريل المدخن"] = "30312",
["سمك الصوري مدخن"] = "30313",
["سمك قد مدخن"] = "30314",
["تونا مدخن"] = "30315",
["الإسكالوب المجفف"] = "31005",
["القوقع"] = "31006",
["حلزون البحر"] = "31007",
["لحم جمبرى"] = "31008",
["جمبري السرعوف على البخار"] = "31009",
["جمبري ابوسوم على البخار"] = "31010",
["سلطعون الطين على البخار"] = "31011",
["سلطعون على البخار"] = "31012",
["سلطعون الضفدع الأحمر المطبوخ"] = "31013",
["بودر المرجان"] = "31014",
["نجم البحر المجفف"] = "31015",
["قنديل البحر المملح"] = "31016",
["لحم الأخطبوط"] = "31017",
["مسحوق الطحالب"] = "31018",
["اعشاب بحرية مطبوخة"] = "31019",
["طحالب بحرية جافة"] = "31020",
["خس البحر المطبوخ"] = "31021",
["لؤلؤ"] = "31022",
["قوقعة حلزون البحر"] = "31023",
["كرات الجمبري"] = "31024",
["ستيك سلطعون"] = "31025",
["بطارخ سلطعون"] = "31026",
["غصن مرجان"] = "31027",
["بيض نجم البحر"] = "31028",
["رأس قنديل البحر"] = "31029",
["مفرقعة الحبر"] = "31030",
["صلصال الطحالب"] = "31031",
["شرائح مرجان"] = "31032",
["صدف أذن البحر"] = "31033",
["جمبري ضخم على البخار"] = "31034",
["سلطعون مثلج على البخار"] = "31035",
["سلطعون لازق"] = "31036",
["قلادة حمراء"] = "32010",
["قلادة القوقع"] = "32011",
["قلادة اللؤلؤ"] = "32012",
["قرط الآذن القوقع"] = "32013",
["قرط الآذن ريشة الطاووس"] = "32014",
["قرط الآذن ريشة الإوز"] = "32015",
["قناع الوجه بالطين"] = "32016",
["قناع الوجه بالأعشاب البحرية"] = "32017",
["قناع الوجه بالشوفان"] = "32018",
["قناع الوجه بالورد"] = "32019",
["قناع الوجه بالحليب"] = "32020",
["قناع الوجه بالمايونيز"] = "32021",
["قناع الوجه بالليمون"] = "32022",
["قناع الوجه المرجاني"] = "32023",
["قناع الوجه بالموز"] = "32024",
["مرآة على شكل قنديل البحر"] = "32025",
["مرآة ورد مرجاني"] = "32026",
["مرآة اللؤلؤ"] = "32027",
["زجاجة أرِيج شجرة الشاي"] = "32028",
["زجاجة أرِيج لافندر"] = "32029",
["زجاجة أريج بابونج"] = "32030",
["زجاجة أرِيج  زهرة العسل"] = "32031",
["زجاجة أرِيج الزنبق"] = "32032",
["زجاجة أريج زهرة البنفسج"] = "32033",
["زجاج"] = "32901",
["ماء مقطر"] = "32902",
["قرط آذن على شكل خطاف"] = "32903",
["بيض البط"] = "40009",
["لبن بالزبيب"] = "40068",
["لبن الكيوي"] = "40069",
["لبن عنبية حادة"] = "40080",
["فرو الرنة"] = "41001",
["موهير"] = "41025",
["سلة الخيزران"] = "41029",
["حرير طبيعي"] = "41031",
["شعر سنجاب"] = "41033",
["ريش ببغاء"] = "41035",
["بيض طائر السمان"] = "41037",
["صلصال"] = "41039",
["جوز الهند اليافع"] = "41041",
["قنفذ البحر"] = "41045",
["ريش نورس ميو"] = "41047",
["الحبار"] = "41049",
["العملاق الازرق"] = "41051",
["لحم ضأن"] = "41053",
["بيضة القرن"] = "41055",
["ريش مهرجان النحام الوردي"] = "41057",
["شعر كابياء"] = "41059",
["قصبة الخيزران النظيفة"] = "41061",
["عصير الكافور"] = "41063",
["حليب الكركدن"] = "41069",
["شعر ماشية الهايلاند"] = "41071",
["حليب غزال المحظوظ"] = "41073",
["طبعة حمار الوحش"] = "41075",
["ريشة البجعة"] = "41077",
["قدم ديك الرومي"] = "41079",
["ريشة يونيكورن"] = "41081",
["ريشة فينكس"] = "41083",
["مخمل رنة الاحتفال"] = "41085",
["شعر حصان عيد الحب"] = "41087",
["زيت سمك أعماق البحار"] = "41091",
["ذيل ثعلب الحظ"] = "41093",
["صوف ألبكة الوردية"] = "41095",
["سمكة مجمدة"] = "41097",
["وسادة الباندا الحمراء"] = "41099",
["نقشة نمر روح ساكورا"] = "41101",
["وسادة قضاعة البحر"] = "41103",
["الكركدن المنحوت"] = "41105",
["وسادة رقبة الفيل"] = "41107",
["حقيبة هدية الكريسماس"] = "41109",
["حلوى قصب الكريسماس"] = "41111",
["ريشة على شكل قلب"] = "41113",
["صوف متعدد الألوان"] = "41115",
["الريشة الملكية الجليدية"] = "41117",
["زهرة قلب زهري"] = "41119",
["فرو كابيبارا"] = "41121",
["جيلي حليب ملح البحر"] = "41123",
["ريشة بومة الساحرة"] = "41125",
["قلب كريستالي مزخرف بالريش"] = "41127",
["شعر الحصان"] = "52002",
["سجق لحم الخنزير"] = "52003",
["فطيرة التوت البري"] = "52004",
["شاي معبأ"] = "52005",
["هوت دوج لحم خنزير"] = "52006",
["علبة فول"] = "52007",
["علبة كرز"] = "52008",
["علبة عنب"] = "52009",
["علبة مانجا"] = "52010",
["علبة زيتون"] = "52011",
["علبة برتقال"] = "52012",
["علبة خوخ"] = "52013",
["علبة أناناس"] = "52014",
["علبة بطاطا"] = "52015",
["بيتزا السجق الإيطالية"] = "52016",
["بيتزا الفطر الإيطالية"] = "52017",
["بيتزا الفلفل الإيطالية"] = "52018",
["بيتزا الباذنجان الإيطالية"] = "52019",
["بيتزا الزيتون الإيطالية "] = "52020",
["بيتزا الأناناس الإيطالية"] = "52021",
["بيتزا البصل الإيطالية"] = "52022",
["بيتزا الذرة الإيطالية "] = "52023",
["زبدة الأناناس"] = "52024",
["زبدة العناب"] = "52025",
["زبدة التوت الشامي"] = "52026",
["زبدة الفراولة"] = "52027",
["ليتشي"] = "55006",
["نخالة"] = "65003",
["طحين النخالة"] = "65004",
["خبز النخالة"] = "65005",
["خبز الذرة"] = "65006",
["شجاع"] = "65007",
["شوكولاتة بيضاء"] = "65009",
["موكا بيضاء"] = "65010",
["قهوة بالكريمة"] = "65011",
["حلوى ليتشي"] = "65012",
["هوت دوج تركي"] = "65013",
["بسطرمة الديك الرومي"] = "65014",
["زبدة فول السوداني"] = "65015",
["حلوى التيراميسو"] = "65016",
["كعكة الحب"] = "65017",
["قميص بولو"] = "65018",
["كعكة أوريو"] = "65019",
["لحم غزال هوت دوغ"] = "65021",
["قهوة قيقب"] = "65022",
["قهوة هاواي"] = "65023",
["قهوة الكرز"] = "65024",
["كعكة فرانكشتاين"] = "65025",
["كعكة ندفة الثلج"] = "65026",
["كعكة مخملية حمراء"] = "65027",
["كعكة إجاص الأرض"] = "65028",
["كعكة القهوة بالقرفة"] = "65029",
["بوظة بنكهة التفاح"] = "100258",
["بوظة بنكهة العنب"] = "100259",
["بوظة بنكهة الموز"] = "100260",
["بوظة بنكهة الفراولة"] = "100261",
["بوظة بنكهة الليمون"] = "100262",
["بوظة بنكهة المانجا"] = "100263",
["بوظة بنكهة المشمش"] = "100264",
["بوظة بنكهة البرقوق"] = "100265",
["بوظة بنكهة جوز الهند"] = "100266",
["بوظة بنكهة الخوخ"] = "100267",
["بوظة بنكهة اجاص"] = "100268",
["قشطة"] = "101114",
["العنب الأخضر"] = "200002",
["عصير العنب الأخضر"] = "200003",
["فاكهة تنين"] = "200008",
["مربى فاكهة التنين"] = "200009",
["غيتار"] = "200012",
["كمان"] = "200013",
["الطنبور آلة موسيقية"] = "200014",
["قاروس"] = "200015",
["طبل"] = "200016",
["البانجو"] = "200017",
["بطاقة"] = "200018",
["كأس"] = "200020",
["صندوق الكعك"] = "200022",
["محرمة"] = "200023",
["كاميرا"] = "200024",
["مشبك الشعر"] = "200025",
["حزم معدنية"] = "200026",
["فانوس"] = "200100",
["أرومة الشجرة"] = "200102",
["طبق"] = "200103",
["كرسي"] = "200104",
["أدوات المائدة"] = "200105",
["مغرفة الحساء"] = "200106",
["اكواب"] = "200107",
["ملقعة"] = "200108",
["شوكة"] = "200109",
["وردة وردية"] = "200228",
["باقة وردة وردية"] = "200231",
["قرفة"] = "200234",
["نعناع"] = "200236",
["شاي بالقرفة"] = "200237",
["شاي مغربي بالنعناع"] = "200238",
["شاي محلى"] = "200239",
["شاي بالعسل"] = "200240",
["شاي بالحليب"] = "200241",
["سترة مُجَعَّدة"] = "200247",
["قرنفل"] = "200301",
["معطف مطري"] = "200317",
["مصباح يدوي"] = "200318",
["منديل ورقي"] = "200320",
["قبعة ريش الطاووس"] = "200328",
["قبعة ريش الإوز"] = "200329",
["قبعة ريش النعام"] = "200330",
["قبعة طفل"] = "200331",
["قبّعة"] = "200332",
["اللهاية"] = "200333",
["إبريق الشاي"] = "200334",
["نكاشة اسنان"] = "200335",
["قبعة القرصان"] = "200336",
["باقة اللافندر"] = "200338",
["كعكة الموز"] = "200339",
["فاكهة الكيوي"] = "200342",
["مربى الكيوي"] = "200343",
["المشمش"] = "200346",
["فطيرة المشمش"] = "200347",
["فانيلا"] = "200356",
["فوشار بنكهة الشوكولاتة"] = "200359",
["فوشار بالسكر"] = "200360",
["طعام سمك خارق"] = "200361",
["بوظة الفانيلا"] = "200365",
["زيت عباد الشمس"] = "200405",
["الشوفان"] = "200423",
["بسكويت بالشوكولاتة البيضاء"] = "200427",
["بسكويت بالشوفان"] = "200428",
["بسكويت بالزبيب"] = "200429",
["باقة القرنفل"] = "200436",
["المايونيز"] = "200437",
["صلصة حارة"] = "200438",
["طحين الشوفان"] = "200444",
["خبز الشوفان"] = "200445",
["بطاطا مقلية بالكاتشب"] = "200449",
["بطاطا مقلية بالمايونيز"] = "200450",
["بطاطا مقلية بالفلفل الحار"] = "200451",
["مشروب الجن"] = "200454",
["مشروب آكاف"] = "200455",
["مربى صبارة"] = "200456",
["عنب لبناني"] = "200458",
["عصير عنب لبناني"] = "200459",
["مشروب الكيوي الذهبي"] = "200460",
["عصير العنب"] = "200466",
["عصير تفاح"] = "200467",
["عصير برتقال"] = "200468",
["عصير مانجا"] = "200469",
["حاوية الفواكه"] = "200470",
["وعاء السلطة"] = "200471",
["بهلواني"] = "200472",
["كرة قدم"] = "200473",
["قالب"] = "200474",
["صندوق القبعة"] = "200475",
["سترة"] = "200476",
["عصير عنب حلوى الهالوين"] = "200477",
["بطاقات أونو"] = "200485",
["عصير الكرز"] = "200488",
["عصير فراولة"] = "200489",
["عصير الكرفس"] = "200490",
["عصير فاكهة الشر"] = "200491",
["عصير ألوي فيرا"] = "200492",
["ثوم"] = "200521",
["زبدة الثوم"] = "200523",
["شاي بالزنجبيل"] = "200526",
["شمندر سكري"] = "200528",
["كراميل"] = "200529",
["فوشار كراميل"] = "200530",
["فوشار زبدة فول سوداني"] = "200531",
["شراب القيقب"] = "200534",
["سكر القيقب"] = "200535",
["شاي القيقب"] = "200536",
["سلطة خضراء"] = "200543",
["سلطة فول سوداني"] = "200544",
["سلطة الفول"] = "200545",
["سلطة السويسرية"] = "200546",
["سلطة فلفل أحمر"] = "200548",
["سلطة البصل"] = "200549",
["سلطة العربية"] = "200550",
["سلطة البطاطا"] = "200551",
["شوكولاتة الزبيب"] = "200570",
["شوكولاتة اللوز"] = "200571",
["شوكولاتة بالفول سوداني"] = "200572",
["شوكولاتة بالكرز"] = "200573",
["شوكولاتة بالموز"] = "200574",
["شوكولاتة بالتين"] = "200575",
["شوكولاتة بالمشمش"] = "200576",
["سوشي البيض"] = "200588",
["صلصة فول سوداني"] = "200652",
["صلصة اليقطين"] = "200653",
["صلصة خردل"] = "200654",
["صلصة البامية"] = "200655",
["صلصة فطر الشبح"] = "200656",
["صلصة الكراث"] = "200657",
["برغر اللحم"] = "200709",
["برغر الديك الرومي"] = "200710",
["برجر حار"] = "200711",
["كاجو"] = "200954",
["خبز اليقطين"] = "201101",
["باقة هندباء الشبيه بالخفاش"] = "201102",
["قهوة مارشميلو"] = "203001",
["مارشميلو بالاناناس"] = "203002",
["مارشميلو عناب"] = "203003",
["مارشميلو بالخوخ"] = "203004",
["مارشميلو توت بري"] = "203005",
["مارشميلو بالنعناع"] = "203006",
["مارشميلو قوس قزح"] = "203007",
["صابون غار"] = "203101",
["صابون بابونج"] = "203102",
["صابون ورد احمر"] = "203104",
["صابون بالعسل"] = "203105",
["صابون توليب"] = "203106",
["صابون عباد الشمس"] = "203107",
["صابون بنفسج"] = "203108",
["شبشب الببغاء"] = "203201",
["شبشب الفراشة"] = "203202",
["شبشب النرجس"] = "203203",
["شبشب الألبكة"] = "203205",
["شبشب فرو أنغورا"] = "203206",
["شبشب عباد الشمس"] = "203207",
["مصاصة شمام"] = "203301",
["مصاصة جوز الهند"] = "203302",
["مصاصة دوريان"] = "203303",
["مصاصة فانيليا"] = "203304",
["مصاصة الازوكي"] = "203305",
["مصاصة أناناولة"] = "203306",
["مصاصة ماتشا"] = "203307",
["مصاصة شوكلاته"] = "203308",
["سرخس ضوئي"] = "203401",
["لوتس ضوئي"] = "203402",
["مصباح وردة وردية"] = "203403",
["زهرة بيضاء ضوئية"] = "203404",
["نرجس ضوئي"] = "203405",
["زهر العسل ضوئي"] = "203406",
["بابونج ضوئي"] = "203407",
["ساشيمي سلمون"] = "203501",
["ساشيمي سكلوب"] = "203502",
["ساشيمي الأخطبوط"] = "203503",
["ساشيمي حبار"] = "203504",
["ساشيمي سلطعون"] = "203505",
["ساشيمي الماكريل"] = "203506",
["ساشيمي أورشين"] = "203507",
["ساشيمي قريدس"] = "203508",
["قارب الاوزة"] = "203601",
["قارب نعامة"] = "203602",
["قارب الطاووس"] = "203603",
["قارب الببغاء"] = "203604",
["قارب النورس ميو"] = "203605",
["قارب بط اصفر"] = "203606",
["فخار لافندر"] = "203701",
["فخار ورد احمر"] = "203702",
["فخار نرجس برّي"] = "203703",
["فخار زهرة ساكورا"] = "203704",
["فخار زهرة زيزفون"] = "203705",
["فخار توليب"] = "203706",
["جيلي جوز الهند"] = "203801",
["جيلي فراولة جوز الهند"] = "203802",
["جيلي فول سوداني جوز الهند"] = "203803",
["جيلي أناناولة جوز الهند"] = "203804",
["جيلي الازوكي بجوز الهند"] = "203805",
["جيلي ماتشا بجوز الهند"] = "203806",
["قميص الوردة الوردية"] = "203901",
["قميص الزهور الزرقاء"] = "203902",
["قميص الدب"] = "203903",
["قميص عباد الشمس"] = "203904",
["قميص الطحالب الحمراء"] = "203905",
["قميص زهرة الفقاعات"] = "203906",
["قميص الحبار"] = "203907",
["مظلة الكيوي"] = "204001",
["مظلة الشمام"] = "204002",
["مظلة البطيخ"] = "204003",
["مظلة فاكهة قوس قزح"] = "204004",
["مظلة المحار العملاقة"] = "204005",
["مظلة ندفة المياه"] = "204006",
["مظلة عشب الماء"] = "204007",
["مظلة قنفذ البحر"] = "204008",
["شطيرة لحم صاج"] = "204101",
["شطيرة دجاج صاج"] = "204102",
["شطيرة خضروات صاج"] = "204103",
["شطيرة جبن صاج"] = "204104",
["شطيرة لحم غزال صاج"] = "204105",
["شطيرة لحم ضأن صاج"] = "204106",
["أناناس معلب"] = "204201",
["فصوليا خضراء معلبة"] = "204202",
["ذرة حلو معلب"] = "204203",
["فراولة معلبة"] = "204204",
["باشن فروت معلبة"] = "204205",
["كرز معلب"] = "204206",
["خوخ معلب"] = "204207",
["مشمش معلب"] = "204208",
["بالون الثعلب"] = "204301",
["بالون البط"] = "204302",
["بالون الضفدع"] = "204303",
["بالون القط"] = "204304",
["بالون البطيخ"] = "204305",
["بالون المخيف"] = "204306",
["ديك رومي مشوي تقليدي"] = "204401",
["لحم ضأن مشوي تقليدي"] = "204402",
["لحم غزال مشوي تقليدي"] = "204403",
["يقطين مشوي تقليدي"] = "204404",
["قبعة الكريسماس"] = "204501",
["جوارب الكريسماس"] = "204502",
["أحذية الكريسماس"] = "204503",
["قفازات بدون أصابع الكريسماس"] = "204504",
["وشاح الكريسماس"] = "204505",
["أجنحة دجاج مقلية"] = "204601",
["بطاطس مقلية"] = "204602",
["بصل مقلي"] = "204603",
["كرات لحم مقلية"] = "204604",
["سمك بان كيك مقلي"] = "204605",
["ستيك موزاريلا"] = "204606",
["كولا"] = "204701",
["صودا الليمون"] = "204702",
["صودا برتقال"] = "204703",
["شراب زنجبيل"] = "204704",
["بان كيك كراميل"] = "204801",
["بان كيك جبن"] = "204802",
["بان كيك شوكولاتة"] = "204803",
["بان كيك التوت"] = "204804",
["بان كيك عنبية"] = "204805",
["بان كيك قوس قزح"] = "204806",
["رقائق البطاطس"] = "204901",
["رقائق البطاطس الحلوة"] = "204902",
["رقائق البطاطس بطعم الموز"] = "204903",
["رقائق البطاطس بطعم الجمبري"] = "204904",
["رقائق البطاطس بطعم الباذنجان"] = "204905",
["دونات شكولاتة سادة"] = "205001",
["دونات شوكولاتة بيضاء"] = "205002",
["دونات أوريو"] = "205003",
["دونات الفراولة"] = "205004",
["دونات ساكورا"] = "205005",
["دونات قوس قزح"] = "205006",
["دولاب سباحة البطيخ"] = "205101",
["دولاب سباحة افوكادو"] = "205102",
["دولاب سباحة الإوزة"] = "205103",
["دولاب سباحة البطة"] = "205104",
["دولاب سباحة الأناناس"] = "205105",
["زي يقطين الهالوين"] = "205201",
["زي أفوكادو الهالوين"] = "205202",
["زي طاووس الهالوين"] = "205203",
["زي هيكل عظمي الهالوين"] = "205204",
["زي أرنب الهالوين"] = "205205",
["حلوى الدب بطعم الفراولة"] = "205301",
["حلوى الدب بطعم المانجو"] = "205302",
["حلوى الدب بطعم العناب"] = "205303",
["حلوى الدب بطعم العرقسوس"] = "205304",
["حلوى الدب بطعم العنب"] = "205305",
["حلوى الدب بطعم الأناناس"] = "205306",
["ماكرون بالكراميل"] = "205401",
["ماكرون بالليمون"] = "205402",
["ماكرون برالين"] = "205403",
["ماكرون بالتوت البري"] = "205404",
["ماكرون بالفستق"] = "205405",
["ماكرون قوس قزح"] = "205406",
["بتلة الوردة الحمراء"] = "205501",
["بتلة الوردة الزرقاء"] = "205502",
["بتلة الزنبق"] = "205503",
["بتلة زهرة السوسن"] = "205504",
["بتلة بلوميريا"] = "205505",
["بتلة زهرة ماغنوليا"] = "205506",
["معكرونة سريعة التحضير حارة"] = "205601",
["معكرونة سريعة التحضير بطعم ديك الرومي"] = "205602",
["معكرونة سريعة التحضير بطعم اللحم"] = "205603",
["معكرونة سريعة التحضير بطعم لحم الخنزير"] = "205604",
["معكرونة سريعة التحضير بطعم الكيمتشي"] = "205605",
["معكرونة سريعة التحضير بطعم الجمبري"] = "205606",
["صنداي بالفراولة"] = "205701",
["صنداي أوريو"] = "205702",
["صنداي بالجوز الهند"] = "205703",
["صنداي ماتشا"] = "205704",
["صنداي وايفر"] = "205705",
["صنداي رقائق البطاطا"] = "205706",
["برسيم الرمل"] = "205801",
["أناناس الرمل"] = "205802",
["برغر رمل"] = "205803",
["ألبكة رمل"] = "205804",
["كابياء رمل"] = "205805",
["سلطعون رمل"] = "205806",
["منحوتة رملية على شكل نجمة الحظ"] = "205808",
["تاكو بالخضروات"] = "205901",
["تاكو بالافوكادو"] = "205902",
["تاكو بالبقوليات"] = "205903",
["تاكو بالدجاج المشوي"] = "205904",
["تاكو ستيك مشوي"] = "205905",
["تاكو بالسمك"] = "205906",
["شمعة معطرة بالليمون"] = "206001",
["شمعة معطرة بجوز الهند"] = "206002",
["شمعة معطرة بالمانجو"] = "206003",
["شمعة معطرة بالورد"] = "206004",
["شمعة معطرة باللافندر"] = "206005",
["شمعة معطرة بالفانيليا"] = "206006",
["أومليت بالفطر"] = "206101",
["أومليت بالجبن"] = "206102",
["أومليت بالقيقب"] = "206103",
["أومليت بالموز"] = "206104",
["أومليت بالسجق"] = "206105",
["أومليت بالجمبري"] = "206106",
["وشاح فرو أنغورا"] = "206201",
["كنزة صوف"] = "206202",
["قبعة من ريش النعامة"] = "206203",
["وسادة كابياء"] = "206204",
["معطف شتوي"] = "206205",
["لحاف"] = "206206",
["زبادي مثلج بالأناناس"] = "206301",
["زبادي مثلج بالفانيلا"] = "206302",
["زبادي مثلج بالكرز"] = "206303",
["زبادي مثلج بالشوكولاتة"] = "206304",
["زبادي مثلج مع باشن فروت"] = "206305",
["زبادي مثلج بالقهوة"] = "206306",
["حبوب الذرة"] = "206401",
["حبوب الشوفان"] = "206402",
["حبوب أوريو"] = "206403",
["حبوب حنطة سوداء"] = "206404",
["حبوب بالعسل"] = "206405",
["حبوب الكينوا"] = "206406",
["سندويشة خضار"] = "206501",
["سندويشة افوكادو"] = "206502",
["سندويشة ديك رومي"] = "206503",
["سندويشة جبن مشوي"] = "206504",
["سندويشة ستيك"] = "206505",
["سندويشة تونا"] = "206506",
["الكب كيك بالتوت البري"] = "206601",
["الكب كيك بالقرفة"] = "206602",
["الكب كيك بالفراولة"] = "206603",
["الكب كيك بالشوكولاتة البيضاء"] = "206604",
["الكب كيك بالكيوي"] = "206605",
["الكب كيك بالرمان"] = "206606",
["علكة بالفراولة"] = "206701",
["علكة بالهيل"] = "206702",
["علكة بالباشن فروت"] = "206703",
["علكة بالبرتقال"] = "206704",
["علكة بالليمون"] = "206705",
["علكة بالبطيخ"] = "206706",
["وافل بالقيقب"] = "206801",
["وافل باليقطين"] = "206802",
["وافل بالأناناس"] = "206803",
["وافل بالآيس كريم"] = "206804",
["وافل دقيق الذرة"] = "206805",
["وافل بالشوكولاتة"] = "206806",
["نودلز سيتشوان الحار"] = "206901",
["نودلز رامن"] = "206902",
["نودلز بالفاصولياء سوداء"] = "206903",
["نودلز الفيتنامي"] = "206904",
["فيتوتشيني بالكريمة"] = "206905",
["فوزيلي بالخردل"] = "206906",
["ثلج مجروش بالجبن والبطيخ"] = "207001",
["ثلج مجروش بالجبن والعنب"] = "207002",
["ثلج مجروش بالجبن وعنب الثور"] = "207003",
["ثلج مجروش بالجبن والكيوي"] = "207004",
["ثلج مجروش بالجبن والملح الصخري"] = "207005",
["ثلج مجروش بالجبن والشوكولاتة"] = "207006",
["كعكة سويسرية بمربى الفراولة"] = "207101",
["كعكة سويسرية بالتوت الشامي والليمون"] = "207102",
["كعكة سويسرية بشوكولاتة الكرز"] = "207103",
["كعكة سويسرية بجبن وردة حمراء"] = "207104",
["كعكة سويسرية بكراميل اللوز"] = "207105",
["كعكة سويسرية بكريمة قوس قزح"] = "207106",
["قناع يقطين الهالوين"] = "207201",
["قناع فرانكشتاين"] = "207202",
["قناع العين المخيف"] = "207203",
["قناع الفضائي المبتسم"] = "207204",
["قناع ريش الطاووس"] = "207205",
["قناع الوردة الحمراء"] = "207206",
["سميط دوغ"] = "207301",
["سميط بالقرفة والسكر"] = "207302",
["سميط زبدة فول سوداني"] = "207303",
["سميط بالسمسم"] = "207304",
["سميط باللوز اللذيذ"] = "207305",
["سميط بالشوكولاتة البيضاء"] = "207306",
["خبز الزنجبيل شجرة الكريسماس"] = "207401",
["خبز الزنجبيل جورب الكريسماس"] = "207402",
["حلوى خبز الزنجبيل بقصب السكر"] = "207403",
["خبز الزنجبيل رجل الثلج"] = "207404",
["خبز الزنجبيل بندفة الثلج"] = "207405",
["خبز الزنجبيل كوخ الكريسماس"] = "207406",
["منحوت صبارة جليدية"] = "207501",
["منحوت جبن جليدي"] = "207502",
["منحوت وردة جليدية"] = "207503",
["منحوت رنة جليدية"] = "207504",
["منحوت السلعطون الجليدي"] = "207505",
["منحوت القلب الجليدي"] = "207506",
["حساء إندومي دجاج"] = "207601",
["حساء اللحم والخضروات"] = "207602",
["حساء البطاطا والكرات"] = "207603",
["حساء فلفل محشي"] = "207604",
["حساء الزفاف"] = "207605",
["حساء البروكلي والجبن"] = "207606",
["تشيرو بالقرفة"] = "207701",
["تشيرو بالجبن"] = "207702",
["تشيرو بالفراولة"] = "207703",
["تشيرو بالشوكولاتة"] = "207704",
["تشيرو بالكراميل"] = "207705",
["تشيرو بالبطيخ الحامض"] = "207706",
["كعكة الفطائر المنفوخة الزهرة الزرقاء"] = "207801",
["كعكة الفطائر المنفوخة الزهرة الحمراء"] = "207802",
["كعكة الفطائر المنفوخة بالصبارة"] = "207803",
["كعكة الفطائر المنفوخة بالزنبق"] = "207804",
["كعكة الفطائر المنفوخة بزهرة السوسن"] = "207805",
["كعكة الفطائر المنفوخة بلوميريا"] = "207806",
["لوح القيقب"] = "207901",
["لوح الأناناس"] = "207902",
["لوح زبدة فول سوداني"] = "207903",
["لوح الليمون الحامض"] = "207904",
["لوح اليقطين"] = "207905",
["لوح ماتشا موشي"] = "207906",
["شامبو بالزنجبيل"] = "208001",
["شامبو بالساكورا"] = "208002",
["شامبو بالخوخ"] = "208003",
["شامبو أكليل الجبل"] = "208004",
["شامبو بالجوز الهند"] = "208005",
["شامبو شجر شاي"] = "208006",
["عصير الفراولة المعتق"] = "208101",
["عصير باشن فروت المعتق"] = "208102",
["عصير إجاص المعتق"] = "208103",
["عصير جوز الهند المعتق"] = "208104",
["عصير العناب المعتق"] = "208105",
["عصير البرقوق المعتق"] = "208106",
["مشروب الطاقة بنكهة البرتقال"] = "208201",
["مشروب الطاقة بنكهة الأناناس"] = "208202",
["مشروب الطاقة بنكهة البطيخ"] = "208203",
["مشروب الطاقة بنكهة الفواكه"] = "208204",
["مشروب الطاقة بنكهة القهوة"] = "208205",
["مشروب الطاقة بنكهة نيتروجين"] = "208206",
["الأقحوانات الخالدة"] = "208301",
["اللوتس الخالد"] = "208302",
["زهرة البنفسج الخالدة"] = "208303",
["الوردة الوردية الخالدة"] = "208304",
["الياسمين الخالد"] = "208305",
["النرجس الخالد"] = "208306",
["مادلين بالحليب"] = "208401",
["مادلين بالليمون"] = "208402",
["مادلين باللوز"] = "208403",
["مادلين بالشوكولاتة"] = "208404",
["مادلين بالعناب"] = "208405",
["مادلين بالمكسرات البرازيلية"] = "208406",
["كرواسون بالتوت الشامي"] = "208501",
["كرواسون بالتوت البري"] = "208502",
["كرواسون بالفستق الحلبي"] = "208503",
["كرواسون بشوكولاتة اللوز"] = "208504",
["كرواسون بشوكولاتة الفول السوداني"] = "208505",
["كرواسون بالماتشا"] = "208506",
["حلوى الكريسماس بالحليب"] = "208701",
["حلوى الكريسماس بالفستق"] = "208702",
["حلوى الكريسماس بالكاكاو"] = "208703",
["حلوى الكريسماس بشراب زنجبيل"] = "208704",
["حلوى الكريسماس بثمرة الحب"] = "208705",
["حلوى الكريسماس شوكولاتة سادة"] = "208706",
["قفازات بدون أصابع من ريش الطاووس"] = "208801",
["قفازات بدون أصابع من صوف ألبكة"] = "208802",
["قفازات بدون أصابع من شعر الحصان"] = "208803",
["قفازات بدون أصابع من فرو الرنة"] = "208804",
["قفازات بدون أصابع من وبر الجمل"] = "208805",
["قفازات ريشة البجعة"] = "208806",
["مهلبية بالكراميل"] = "208901",
["مهلبية باليقطين"] = "208902",
["مهلبية بالفراولة"] = "208903",
["مهلبية باليوسفي"] = "208904",
["مهلبية بالياسمين"] = "208905",
["مهلبية بالشوكولاته"] = "208906",
["شاي ورد أحمر"] = "209001",
["شاي باشن فروت"] = "209002",
["شاي الأقحوان"] = "209003",
["شاي ساكورا"] = "209004",
["شاي الزنبق"] = "209005",
["شاي بذور المريمية الإسبانية"] = "209006",
["توست بالجبن"] = "209101",
["توست بالعناب"] = "209102",
["توست بالفراولة"] = "209103",
["توست بالأفوكادو"] = "209104",
["توست سلطة البيض"] = "209105",
["توست شوكلاته سادة"] = "209106",
["العصا السحرية ريش الطاووس"] = "209201",
["العصا السحرية ريش الإوز"] = "209202",
["العصا السحرية نجمة الحظ"] = "209203",
["العصا السحرية ريشة فينكس"] = "209204",
["العصا السحرية البيلسان"] = "209205",
["العصا السحرية العيون المخيفة"] = "209206",
["كويساديلا بالطماطم"] = "209301",
["كويساديلا بالدجاج"] = "209302",
["كويساديلا ستيك"] = "209303",
["كويساديلا بالموز"] = "209304",
["كويساديلا بالسلطعون"] = "209305",
["كويساديلا بالهليون"] = "209306",
["حلوى غزل البنات بنكهة أوريو"] = "209401",
["حلوى غزل البنات بنكهة الفراولة"] = "209402",
["حلوى غزل البنات بنكهة حلوى اليقطين"] = "209403",
["حلوى غزل البنات بنكهة كأس زبدة الفستق"] = "209404",
["حلوى غزل البنات بنكهة الماتشا"] = "209405",
["حلوى غزل البنات بنكهة شراب المجرة"] = "209406",
["حلوى الأرز المقرمش الأصلي"] = "209501",
["حلوى الأرز المقرمش بالمارشميلو"] = "209502",
["حلوى الأرز المقرمش بزبدة الفستق"] = "209503",
["حلوى الأرز المقرمش بالشوكولاتة"] = "209504",
["حلوى الأرز المقرمش بالكراميل"] = "209505",
["حلوى الأرز المقرمش قوس قزح"] = "209506",
["البارفيه بنكهة الأناناس"] = "209601",
["البارفيه بنكهة التوت البري"] = "209602",
["البارفيه بنكهة مربى العناب"] = "209603",
["البارفيه بنكهة الشوكولاتة"] = "209604",
["بارفيه السكر السحري"] = "209605",
["بارفيه الجيلي السحري"] = "209606",
["دمية الشبح الصغير"] = "209701",
["دمية فرانكشتاين"] = "209702",
["دمية وحش اليقطين"] = "209703",
["دمية شجرة مخيفة"] = "209704",
["دمية الهيكل العظمي"] = "209705",
["دمية مصاص الدماء"] = "209706",
["كريم باف بنكهة المانجو"] = "209801",
["كريم باف بنكهة الفراولة"] = "209802",
["كريم باف بنكهة الأفوكادو"] = "209803",
["كريم باف بنكهة كريم زبدة"] = "209804",
["كريم باف بنكهة مانغوستين"] = "209805",
["كريم باف بنكهة الكيوي الذهبي"] = "209806",
["كرة الثلج على شكل نجمة الحظ"] = "210001",
["كرة الثلج على شكل مفرقع المهرجان"] = "210002",
["كرة الثلج على شكل المصباح المضيء"] = "210003",
["كرة الثلج على شكل نوتة موسيقية"] = "210004",
["كرة الثلج على شكل لعبة الرنة"] = "210005",
["كرة الثلج على شكل قطرة النيتروجين"] = "210006",
["دوراياكي بنكهة قهوة موكا"] = "210101",
["دوراياكي بنكهة أناناولة"] = "210102",
["دوراياكي بنكهة مهلبية جوز الهند"] = "210103",
["دوراياكي بنكهة الازوكي"] = "210104",
["دوراياكي بنكهة جبن مالح"] = "210105",
["دوراياكي بنكهة بوميلو"] = "210106",
["معجون أسنان بزيت البابونج المركز"] = "210201",
["معجون أسنان بالنعناع"] = "210202",
["معجون أسنان بالخوخ"] = "210203",
["معجون أسنان بزهرة السوسن"] = "210204",
["معجون أسنان ساكورا"] = "210205",
["معجون أسنان بالياسمين"] = "210206",
["سوشي بالخيار"] = "210301",
["سوشي بالبيض وأعشاب البحر"] = "210302",
["سوشي باللحم"] = "210303",
["سوشي بالسلطعون"] = "210304",
["سوشي بالسلمون"] = "210305",
["سوشي بالتونا"] = "210306",
["سوشي بالجمبري"] = "210307",
["فطيرة الشوكولاتة بالكرز"] = "210401",
["فطيرة الشوكولاتة بالتوت البري"] = "210402",
["فطيرة الشوكولاتة لاتيه"] = "210403",
["فطيرة الشوكولاتة باشن فروت"] = "210404",
["فطيرة الشوكولاتة سوداء"] = "210405",
["فطيرة الشوكولاتة بالبطيخ"] = "210406",
["قبعة الساحر الشبح"] = "210501",
["قبعة الساحر الكريستالية"] = "210502",
["قبعة ساحر النعام"] = "210503",
["قبعة الساحر الطاووس"] = "210504",
["قبعة الساحر السنجاب"] = "210505",
["قبعة الساحر البعجة"] = "210506",
["وافل الفقاعة ثروة البرتقال"] = "210601",
["وافل الفقاعة بطاطا حلوة"] = "210602",
["وافل الفقاعة ليتشي"] = "210603",
["وافل الفقاعة النعناع"] = "210604",
["وافل الفقاعة ماكرون بالكراميل"] = "210605",
["وافل الفقاعة جيلي سحري"] = "210606",
["نشا البطاطا الحلوة"] = "210701",
["طحين الفاصوليا"] = "210702",
["مسحوق اليقطين"] = "210703",
["فراولة مُسكَّرة"] = "210801",
["أناناس مُسكَّر"] = "210802",
["كيوي مُسكَّر"] = "210803",
["أرز لزج مُسكَّر"] = "210804",
["زعرور مُسكَّر"] = "210805",
["دوريان مُسكَّر"] = "210806",
["حليب بنكهة التوت البري"] = "210901",
["قهوة بالحليب"] = "210902",
["حليب بنكهة الشمام"] = "210903",
["حليب بنكهة مربى الفراولة"] = "210904",
["حليب بنكهة الشوكولاتة"] = "210905",
["حليب بنكهة الموز"] = "210906",
}
function lOllOO00OlOlIOll()
while true do
local lOOIl0IIlOll0IOl = gg.prompt(
{"🔍 مستودع الأكواد\nأدخل اسم المنتج (أو جزء منه) أو كود العنصر للبحث عنه:"},
{""},
{"text"}
)
if not lOOIl0IIlOll0IOl or lOOIl0IIlOll0IOl[1] == "" then
return
end
local lI0lIlO0000lIIl0 = lOOIl0IIlOll0IOl[1]:match("^%s*(.-)%s*$")
if lI0lIlO0000lIIl0 == "" then
gg.alert("الرجاء إدخال كلمة للبحث!")
else
local IlIIIllO0I0lIlll = {}
local lIllOO0IlOOIlII0 = 0
local IllIllO0I0Ol0O0O = {}
local ll0OlIIOll0Ol0lI = {}
for IlI00lOIlIO0OlI0, l0l0Ol0OOl0O0Ill in pairs(l00IIIIlOlOIlOII) do
if string.find(IlI00lOIlIO0OlI0, lI0lIlO0000lIIl0, 1, true) or string.find(l0l0Ol0OOl0O0Ill, lI0lIlO0000lIIl0, 1, true) then
local IOOO0l000lOlOOlI = IlI00lOIlIO0OlI0 .. " [" .. l0l0Ol0OOl0O0Ill .. "]"
table.insert(ll0OlIIOll0Ol0lI, IOOO0l000lOlOOlI)
table.insert(IllIllO0I0Ol0O0O, l0l0Ol0OOl0O0Ill)
lIllOO0IlOOIlII0 = lIllOO0IlOOIlII0 + 1
end
end
if lIllOO0IlOOIlII0 == 0 then
gg.alert("❌ لم يتم العثور على أي عنصر يحتوي على '" .. lI0lIlO0000lIIl0 .. "'\nتأكد من كتابة الكلمة صحيحة أو استخدم الأرقام.")
else
table.insert(ll0OlIIOll0Ol0lI, "🔙 رجوع للبحث")
local choice = gg.choice(ll0OlIIOll0Ol0lI, nil, "✅ نتائج البحث (" .. lIllOO0IlOOIlII0 .. " عنصر):")
if choice and choice < #ll0OlIIOll0Ol0lI then
local l0ll0O0OOI00O0Il = IllIllO0I0Ol0O0O[choice]
gg.toast("تم تحديد الكود: " .. l0ll0O0OOI00O0Il)
gg.copyText(l0ll0O0OOI00O0Il)
gg.toast("📋 تم نسخ الكود: " .. l0ll0O0OOI00O0Il)
end
end
end
end
end
function II0l00lIO0I0Ol00()
while true do
local ll0l0lIIlOOI0OII = {
"🚀 تفعيل الفاعلية (بحث، تعديل، وتجميد)",
"🧹 تنظيف وفك التجميد (لجولة جديدة)",
"⬅️ رجوع للقائمة الرئيسية"
}
local choice = gg.choice(ll0l0lIIlOOI0OII, nil, "🎈 قائمة الفاعلية (Event)")
if choice == nil then return end
if choice == 1 then
lllI00OI0Il00Oll()
return
elseif choice == 2 then
gg.clearList()
gg.clearResults()
gg.toast("✅ تم فك التجميد وتنظيف الذاكرة.\nأنت الآن جاهز لجولة فاعلية جديدة بدون أخطاء!")
elseif choice == 3 then
return
end
end
end
function lllI00OI0Il00Oll()
gg.clearResults()
local IlllIOOlOlIl0I0O = nil
while true do
IlllIOOlOlIl0I0O = gg.prompt(
{"أدخل القيمة الحالية للفعالية (مثال: 5, 15, 20):"},
{[1]=""},
{"number"}
)
if IlllIOOlOlIl0I0O then
break
end
gg.toast("🚫 تم إلغاء بدء الفاعلية.")
return
end
local IOI0lIOOlIIOII00 = tostring(tonumber(IlllIOOlOlIl0I0O[1]))
gg.setVisible(false)
gg.toast("🔍 جاري البحث في الخلفية...")
gg.searchNumber(IOI0lIOOlIIOII00, gg.TYPE_DOUBLE, false, gg.SIGN_EQUAL, 0, -1, 0)
while true do
local IlIlO0llIOIOIIIO = gg.getResultCount()
if IlIlO0llIOIOIIIO <= 20 then
break
end
gg.alert("النتائج الحالية: " .. IlIlO0llIOIOIIIO .. "\n\n1. سيتم إخفاء السكربت مؤقتاً.\n2. ارجع للعبة واربح فاعلية إضافية لتغيير الرقم.\n3. اضغط على أيقونة GG مرة أخرى لترشيح الرقم الجديد.")
gg.processResume()
gg.setVisible(false)
while not gg.isVisible() do
gg.sleep(100)
end
gg.setVisible(false)
local lO0OIOll0llOI0Il = nil
while true do
lO0OIOll0llOI0Il = gg.prompt(
{"العدد الحالي (" .. IlIlO0llIOIOIIIO .. ")\nأدخل القيمة الجديدة بعد أن تغيرت في اللعبة:"},
{[1]=""},
{"number"}
)
if lO0OIOll0llOI0Il then
break
end
gg.toast("👁️‍🗨️ تم إخفاء السكربت مؤقتاً.\nالعب ثم اضغط على الأيقونة عندما تتغير القيمة.")
gg.setVisible(false)
while not gg.isVisible() do
gg.sleep(100)
end
gg.setVisible(false)
end
local lllIOIlllIO00l00 = tostring(tonumber(lO0OIOll0llOI0Il[1]))
gg.setVisible(false)
gg.toast("🔍 جاري التصفية في الخلفية...")
gg.refineNumber(lllIOIlllIO00l00, gg.TYPE_DOUBLE, false, gg.SIGN_EQUAL, 0, -1, 0)
if gg.getResultCount() == 0 then
gg.alert("⚠️ النتائج صفر!\nيبدو أن اللعبة غيرت مكان الذاكرة أو أن الرقم غير دقيق.\n\nنصيحة: تأكد من كتابة الرقم الجديد بدقة. سيتم الإلغاء للبدء من جديد.")
gg.clearResults()
return
end
end
local llIOI0lOlIO0OOOO = gg.getResults(gg.getResultCount(), nil, nil, nil, nil, nil, nil, nil, nil)
if not llIOI0lOlIO0OOOO or #llIOI0lOlIO0OOOO == 0 then
gg.alert("خطأ: تعذر جلب النتائج. حاول مجدداً الثبات في قيم اللعبة.")
gg.clearResults()
return
end
local IOOIII0IIOIIl0Ol = gg.prompt({"أدخل الرقم المراد التعديل والتجميد عليه:"}, {"750"}, {"number"})
if not IOOIII0IIOIIl0Ol then
gg.toast("🚫 تم الإلغاء في الخطوة الأخيرة (لم يتم التعديل).")
gg.clearResults()
return
end
local IlIOl0IO0OOl0llO = tostring(tonumber(IOOIII0IIOIIl0Ol[1]))
gg.setVisible(false)
gg.toast("⚙️ جاري التعديل والتجميد...")
local IIlOl000OIIIIOOl = {}
for Ill0OOlll0I0lIOO, IOO0OI0OlIlI00Il in ipairs(llIOI0lOlIO0OOOO) do
IIlOl000OIIIIOOl[Ill0OOlll0I0lIOO] = {address = IOO0OI0OlIlI00Il.address, flags = IOO0OI0OlIlI00Il.flags, value = IlIOl0IO0OOl0llO, freeze = true}
end
gg.addListItems(IIlOl000OIIIIOOl)
gg.clearResults()
gg.toast("🔥 مبروك! تم التعديل إلى " .. IlIOl0IO0OOl0llO .. " وتجميد القيمة!\nيمكنك إغلاق النافذة واللعب براحة..")
gg.processResume()
gg.setVisible(false)
while gg.isVisible() do
gg.sleep(100)
end
end
function IOllOlllIlOOOOll()
local ll0l0lIIlOOI0OII = {
"💛 『الشراء بالأصفر (Yellow Buy)』",
"🎣 『قائمة الصيد (Fishing)』",
"☁️ 『مزرعة السحاب (Cloud Haven)』",
"🛠️ 『المميزات المعدلة (Modified Features)』",
"🌾 『تفعيلات المزرعة (Farm Activations)』",
"🏝️ 『تفعيلات الجزيرة (Island Activations)』",
"🎲 『الحظ والسرعة (Luck & Speed)』",
"🌟 『مميز (Featured)』",
"⚱️ 『الكنز (Treasure)』",
"🧪 『مزروعات المختبر (Laboratory Crops)』",
"🏘️ 『طلب مطورات من الجيران (Neighbor Requests)』",
"📦 『مستودع الأكواد (Codes Repository)』",
"🎈 『الفاعلية (Event)』",
"❌ خروج"
}
local choice = gg.choice(ll0l0lIIlOOI0OII, nil, lI0I0OllO0OIOlII .. " " .. I0IO0OIOllOIO0II)
if choice == nil then return end
if choice == 1 then Il0I0IlO0OIl0llO() end
if choice == 2 then IO0llIOIlOO0I0IO() end
if choice == 3 then IO00O00I0IOI00lI() end
if choice == 4 then lOIl00O0IlIO0llO() end
if choice == 5 then IOlOllOIIlO00I0O() end
if choice == 6 then lOlIOl0lOlOl00Il() end
if choice == 7 then lIlIOl0I0IlOlIll() end
if choice == 8 then lO0I0IlIO0llIlOI() end
if choice == 9 then l00I00lOOIl00I0l() end
if choice == 10 then IOIOO000OO0lOlOI() end
if choice == 11 then lI000II00lOOl0OI() end
if choice == 12 then lOllOO00OlOlIOll() end
if choice == 13 then II0l00lIO0I0Ol00() end
if choice == 14 then os.exit() end
IOllOlllIlOOOOll()
end
local function IOIlOlOl0I0O0I0l()
III0000II0IIl0OO()
gg.setVisible(false)
IOllOlllIlOOOOll()
while true do
if gg.isVisible(true) then
gg.setVisible(false)
IOllOlllIlOOOOll()
end
gg.sleep(120)
end
end
IOIlOlOl0I0O0I0l()