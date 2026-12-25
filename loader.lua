-- School Hub: exact approved bootstrap, one native scheduler handoff.
local commit="52927add1bb29e843a8f6010f2d2cdba19069b06"
local addresses={"https://raw.githubusercontent.com/suzukir987/School-Hub/"..commit.."/bootstrap.lua",
 "https://cdn.jsdelivr.net/gh/suzukir987/School-Hub@"..commit.."/bootstrap.lua"}
local words={["download"]={["en"]="Could not download the hub. Check your internet and run the script again.",["ru"]="Не удалось скачать хаб. Проверь интернет и запусти скрипт ещё раз.",["es"]="No se pudo descargar el hub. Revisa tu conexión y ejecuta el script de nuevo.",["pt"]="Não foi possível baixar o hub. Verifique sua internet e execute o script de novo.",["id"]="Hub tidak dapat diunduh. Periksa internet lalu jalankan skrip lagi.",["vi"]="Không tải được hub. Hãy kiểm tra mạng rồi chạy lại script.",["th"]="ดาวน์โหลดฮับไม่ได้ ตรวจสอบอินเทอร์เน็ตแล้วรันสคริปต์อีกครั้ง",["tr"]="Hub indirilemedi. İnternetini kontrol et ve betiği yeniden çalıştır.",["fr"]="Impossible de télécharger le hub. Vérifie ta connexion et relance le script.",["de"]="Der Hub konnte nicht geladen werden. Prüfe dein Internet und starte das Skript erneut."},["place"]={["en"]="This game is not supported yet. The list of games is in our Discord.",["ru"]="Эта игра пока не поддерживается. Список игр есть в нашем Discord.",["es"]="Este juego aún no es compatible. La lista de juegos está en nuestro Discord.",["pt"]="Este jogo ainda não é compatível. A lista de jogos está no nosso Discord.",["id"]="Game ini belum didukung. Daftar game ada di Discord kami.",["vi"]="Trò chơi này chưa được hỗ trợ. Danh sách trò chơi có trong Discord của chúng tôi.",["th"]="เกมนี้ยังไม่รองรับ ดูรายชื่อเกมได้ใน Discord ของเรา",["tr"]="Bu oyun henüz desteklenmiyor. Oyun listesi Discord sunucumuzda.",["fr"]="Ce jeu n'est pas encore pris en charge. La liste des jeux est sur notre Discord.",["de"]="Dieses Spiel wird noch nicht unterstützt. Die Spieleliste findest du in unserem Discord."},["start"]={["en"]="The hub could not start. Run the script again. If it repeats, tell us in Discord.",["ru"]="Хаб не запустился. Запусти скрипт ещё раз. Если повторится, напиши нам в Discord.",["es"]="El hub no pudo iniciarse. Ejecuta el script de nuevo. Si se repite, avísanos en Discord.",["pt"]="O hub não conseguiu iniciar. Execute o script de novo. Se repetir, avise no Discord.",["id"]="Hub gagal dimulai. Jalankan skrip lagi. Jika berulang, beri tahu kami di Discord.",["vi"]="Hub không khởi động được. Hãy chạy lại script. Nếu vẫn lỗi, báo cho chúng tôi trên Discord.",["th"]="ฮับเริ่มทำงานไม่ได้ รันสคริปต์อีกครั้ง หากยังเป็นอยู่ แจ้งเราใน Discord",["tr"]="Hub başlatılamadı. Betiği yeniden çalıştır. Tekrarlarsa Discord'dan bize yaz.",["fr"]="Le hub n'a pas pu démarrer. Relance le script. Si cela se répète, préviens-nous sur Discord.",["de"]="Der Hub konnte nicht starten. Starte das Skript erneut. Passiert es wieder, melde dich im Discord."}}
local function say(kind)
 local language="en"
 pcall(function()language=game:GetService("Players").LocalPlayer.LocaleId:lower():match("^%a+")or"en"end)
 local text=words[kind][language]or words[kind].en
 warn("School Hub: "..text)
 task.spawn(function()
  for _=1,5 do
   if pcall(function()game:GetService("StarterGui"):SetCore("SendNotification",{Title="School Hub",Text=text,Duration=12})end)then return end
   task.wait(1)
  end
 end)
end
local start,problem
for attempt=1,4 do
 local loaded,source=pcall(function()return game:HttpGet(addresses[(attempt-1)%2+1])end)
 -- A cut download or an error page does not compile, so nothing but the complete file gets through.
 if loaded and type(source)=="string"and #source>100000 then start,problem=loadstring(source)else problem=loaded and "The download is incomplete."or source end
 if type(start)=="function"then break end
 if attempt<4 then task.wait(attempt*.5)end
end
if type(start)~="function"then say("download");warn("School Hub: "..tostring(problem):gsub("https?://%S+","[address]"):sub(1,200));return end
task.defer(function()
 local ran,hub,reason=pcall(start)
 if ran and hub then return end
 reason=tostring(ran and reason or hub)
 if reason:find("cancelled",1,true)then return end
 if reason:find("does not support",1,true)or reason:find("Unsupported",1,true)then say("place")else say("start");warn("School Hub: "..reason:sub(1,200))end
end)
