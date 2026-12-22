.class final Lhu/sajat/osb/Tr;
.super Ljava/lang/Object;
.source "Tr.java"


# static fields
.field private static final D:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final M:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final SYS:[[Ljava/lang/String;

.field private static final SYS_FRAG:[[Ljava/lang/String;

.field static lang:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .prologue
    const/4 v8, 0x4

    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 7
    const-string v0, "en"

    sput-object v0, Lhu/sajat/osb/Tr;->lang:Ljava/lang/String;

    .line 8
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    .line 9
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    .line 19
    const/16 v0, 0x12

    new-array v0, v0, [[Ljava/lang/String;

    new-array v1, v7, [Ljava/lang/String;

    const-string v2, "Nincs meg a f\u00e1jl."

    aput-object v2, v1, v4

    const-string v2, "The file is missing."

    aput-object v2, v1, v5

    const-string v2, "Die Datei fehlt."

    aput-object v2, v1, v6

    aput-object v1, v0, v4

    new-array v1, v7, [Ljava/lang/String;

    const-string v2, "Ezen a rendszeren nincs gsi_tool."

    aput-object v2, v1, v4

    const-string v2, "This system has no gsi_tool."

    aput-object v2, v1, v5

    const-string v2, "Auf diesem System gibt es kein gsi_tool."

    aput-object v2, v1, v6

    aput-object v1, v0, v5

    new-array v1, v7, [Ljava/lang/String;

    const-string v2, "Ebben a zipben nincs system.img. Teljes ROM-zipet nem lehet \u00edgy bet\u00f6lteni."

    aput-object v2, v1, v4

    const-string v2, "This zip has no system.img. A full ROM zip cannot be loaded this way."

    aput-object v2, v1, v5

    const-string v2, "Diese Zip-Datei hat kein system.img. Ein komplettes ROM-Zip l\u00e4sst sich so nicht laden."

    aput-object v2, v1, v6

    aput-object v1, v0, v6

    new-array v1, v7, [Ljava/lang/String;

    const-string v2, "Az xz kicsomagol\u00f3 nem tal\u00e1lhat\u00f3. Csomagold ki a f\u00e1jlt el\u0151bb."

    aput-object v2, v1, v4

    const-string v2, "The xz unpacker was not found. Extract the file first."

    aput-object v2, v1, v5

    const-string v2, "Der xz-Entpacker wurde nicht gefunden. Entpacke die Datei zuerst."

    aput-object v2, v1, v6

    aput-object v1, v0, v7

    new-array v1, v7, [Ljava/lang/String;

    const-string v2, "Csak .img, .img.gz, .img.xz vagy .zip j\u00f3."

    aput-object v2, v1, v4

    const-string v2, "Only .img, .img.gz, .img.xz or .zip works."

    aput-object v2, v1, v5

    const-string v2, "Nur .img, .img.gz, .img.xz oder .zip funktioniert."

    aput-object v2, v1, v6

    aput-object v1, v0, v8

    const/4 v1, 0x5

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "Ez \'sparse\' k\u00e9p. El\u0151bb raw k\u00e9pp\u00e9 kell alak\u00edtani (simg2img)."

    aput-object v3, v2, v4

    const-string v3, "This is a \'sparse\' image. It must first be converted to a raw image (simg2img)."

    aput-object v3, v2, v5

    const-string v3, "Das ist ein \'Sparse\'-Abbild. Es muss zuerst in ein Rohabbild umgewandelt werden (simg2img)."

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "Ez nem rendszerk\u00e9p (se ext4, se erofs)."

    aput-object v3, v2, v4

    const-string v3, "This is not a system image (neither ext4 nor erofs)."

    aput-object v3, v2, v5

    const-string v3, "Das ist kein Systemabbild (weder ext4 noch erofs)."

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/4 v1, 0x7

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "A f\u00e1jl s\u00e9r\u00fclt."

    aput-object v3, v2, v4

    const-string v3, "The file is corrupt."

    aput-object v3, v2, v5

    const-string v3, "Die Datei ist besch\u00e4digt."

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x8

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "M\u00e9ret kisz\u00e1mol\u00e1sa..."

    aput-object v3, v2, v4

    const-string v3, "Calculating size..."

    aput-object v3, v2, v5

    const-string v3, "Gr\u00f6\u00dfe wird berechnet..."

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x9

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "K\u00e9p m\u00e9rete: "

    aput-object v3, v2, v4

    const-string v3, "Image size: "

    aput-object v3, v2, v5

    const-string v3, "Abbildgr\u00f6\u00dfe: "

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0xa

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "\u00c1llapot: "

    aput-object v3, v2, v4

    const-string v3, "Status: "

    aput-object v3, v2, v5

    const-string v3, "Status: "

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0xb

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "Hib\u00e1s bzip2 adat."

    aput-object v3, v2, v4

    const-string v3, "Invalid bzip2 data."

    aput-object v3, v2, v5

    const-string v3, "Ung\u00fcltige bzip2-Daten."

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0xc

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "Hib\u00e1s bzip2 blokk."

    aput-object v3, v2, v4

    const-string v3, "Invalid bzip2 block."

    aput-object v3, v2, v5

    const-string v3, "Ung\u00fcltiger bzip2-Block."

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0xd

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "Nem t\u00e1mogatott bzip2 (randomised)."

    aput-object v3, v2, v4

    const-string v3, "Unsupported bzip2 (randomised)."

    aput-object v3, v2, v5

    const-string v3, "Nicht unterst\u00fctztes bzip2 (randomised)."

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0xe

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "A zip f\u00e1jl csonka."

    aput-object v3, v2, v4

    const-string v3, "The zip file is truncated."

    aput-object v3, v2, v5

    const-string v3, "Die Zip-Datei ist unvollst\u00e4ndig."

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0xf

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "Ez nem zip f\u00e1jl."

    aput-object v3, v2, v4

    const-string v3, "This is not a zip file."

    aput-object v3, v2, v5

    const-string v3, "Das ist keine Zip-Datei."

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x10

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "S\u00e9r\u00fclt zip."

    aput-object v3, v2, v4

    const-string v3, "Corrupt zip."

    aput-object v3, v2, v5

    const-string v3, "Besch\u00e4digtes Zip."

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/16 v1, 0x11

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "Ez a zip olyan t\u00f6m\u00f6r\u00edt\u00e9st haszn\u00e1l, amit nem ismerek."

    aput-object v3, v2, v4

    const-string v3, "This zip uses a compression I do not support."

    aput-object v3, v2, v5

    const-string v3, "Diese Zip-Datei verwendet eine Komprimierung, die ich nicht unterst\u00fctze."

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    sput-object v0, Lhu/sajat/osb/Tr;->SYS:[[Ljava/lang/String;

    .line 41
    const/16 v0, 0x8

    new-array v0, v0, [[Ljava/lang/String;

    new-array v1, v7, [Ljava/lang/String;

    const-string v2, " | 1024. b\u00e1jtt\u00f3l: "

    aput-object v2, v1, v4

    const-string v2, " | from byte 1024: "

    aput-object v2, v1, v5

    const-string v2, " | ab Byte 1024: "

    aput-object v2, v1, v6

    aput-object v1, v0, v4

    new-array v1, v7, [Ljava/lang/String;

    const-string v2, " | 1080.: "

    aput-object v2, v1, v4

    const-string v2, " | at 1080: "

    aput-object v2, v1, v5

    const-string v2, " | bei 1080: "

    aput-object v2, v1, v6

    aput-object v1, v0, v5

    new-array v1, v7, [Ljava/lang/String;

    const-string v2, " | els\u0151 b\u00e1jtok: "

    aput-object v2, v1, v4

    const-string v2, " | first bytes: "

    aput-object v2, v1, v5

    const-string v2, " | erste Bytes: "

    aput-object v2, v1, v6

    aput-object v1, v0, v6

    new-array v1, v7, [Ljava/lang/String;

    const-string v2, " | zip tartalma: "

    aput-object v2, v1, v4

    const-string v2, " | zip contents: "

    aput-object v2, v1, v5

    const-string v2, " | Zip-Inhalt: "

    aput-object v2, v1, v6

    aput-object v1, v0, v7

    new-array v1, v7, [Ljava/lang/String;

    const-string v2, "F\u00e1jl: "

    aput-object v2, v1, v4

    const-string v2, "File: "

    aput-object v2, v1, v5

    const-string v2, "Datei: "

    aput-object v2, v1, v6

    aput-object v1, v0, v8

    const/4 v1, 0x5

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, " b\u00e1jt, kicsomagolva: "

    aput-object v3, v2, v4

    const-string v3, " bytes, unpacked: "

    aput-object v3, v2, v5

    const-string v3, " Byte, entpackt: "

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, " b\u00e1jt"

    aput-object v3, v2, v4

    const-string v3, " bytes"

    aput-object v3, v2, v5

    const-string v3, " Byte"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    const/4 v1, 0x7

    new-array v2, v7, [Ljava/lang/String;

    const-string v3, "semmi"

    aput-object v3, v2, v4

    const-string v3, "nothing"

    aput-object v3, v2, v5

    const-string v3, "nichts"

    aput-object v3, v2, v6

    aput-object v2, v0, v1

    sput-object v0, Lhu/sajat/osb/Tr;->SYS_FRAG:[[Ljava/lang/String;

    .line 68
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "DSU V\u00e1lt\u00f3"

    const-string v2, "DSU Switcher"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Pr\u00f3b\u00e1lj ki egy let\u00f6lt\u00f6tt rendszert az Android DSU funkci\u00f3j\u00e1val. A mostani rendszered k\u00f6zben \u00e9rintetlen marad."

    const-string v2, "Try a downloaded system with Android DSU. Your current system stays untouched."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Megszak\u00edt\u00e1s"

    const-string v2, "Cancel"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Telep\u00edt\u00e9s"

    const-string v2, "Install"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "\u00c1llapot"

    const-string v2, "Status"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Rendszer"

    const-string v2, "System"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Adat az \u00faj rendszernek"

    const-string v2, "Data for the new system"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Ennyi t\u00e1rhelyet kap az \u00faj rendszer az adatainak."

    const-string v2, "This much storage is given to the new system for its data."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Rendszerk\u00e9p kiv\u00e1laszt\u00e1sa"

    const-string v2, "Choose system image"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Let\u00f6lt\u00e9s linkr\u0151l"

    const-string v2, "Download from link"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, ".img, .img.gz, .img.xz, .zip vagy .7z"

    const-string v2, ".img, .img.gz, .img.xz, .zip or .7z"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Rendszerk\u00e9pek a Let\u00f6lt\u00e9sek mapp\u00e1ban"

    const-string v2, "System images in the Downloads folder"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "K\u00e9sz\u00fcl\u00e9k \u00e1llapota"

    const-string v2, "Device status"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "K\u00e9sz\u00fcl\u00e9k adatai"

    const-string v2, "Device info"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Root ellen\u0151rz\u00e9se \u00fajra"

    const-string v2, "Check root again"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Ezekhez a funkci\u00f3khoz root hozz\u00e1f\u00e9r\u00e9s kell. Root n\u00e9lk\u00fcl a telep\u00edt\u00e9s a Telep\u00edt\u00e9s f\u00fcl\u00f6n, ADB-paranccsal megy."

    const-string v2, "These functions need root access. Without root, installing works from the Install tab with an ADB command."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "A bet\u00f6lt\u00f6tt rendszer"

    const-string v2, "The loaded system"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "M\u0171veletek"

    const-string v2, "Actions"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Telefon \u00fajraind\u00edt\u00e1sa"

    const-string v2, "Reboot phone"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "\u00dajraind\u00edtod a telefont?"

    const-string v2, "Reboot the phone?"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Ind\u00edt\u00e1s az \u00faj rendszerbe (\u00fajraindul)"

    const-string v2, "Boot into the new system (reboots)"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 89
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "A telefon most \u00fajraindul a bet\u00f6lt\u00f6tt rendszerbe, egy ind\u00edt\u00e1sra. A k\u00f6vetkez\u0151 \u00fajraind\u00edt\u00e1s visszahozza a mostanit."

    const-string v2, "The phone now reboots into the loaded system, for one boot. The next reboot brings back your current one."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Napl\u00f3"

    const-string v2, "Log"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Bet\u00f6lt\u00f6tt rendszer t\u00f6rl\u00e9se"

    const-string v2, "Delete loaded system"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "T\u00f6rl\u00f6d a DSU-val telep\u00edtett rendszert \u00e9s az adatait?"

    const-string v2, "Delete the system installed with DSU and its data?"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "M\u00e1s"

    const-string v2, "Other"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "V\u00e9gleg t\u00f6rl\u00f6d ezt a f\u00e1jlt?\n\n"

    const-string v2, "Delete this file permanently?\n\n"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "T\u00f6rl\u00e9s"

    const-string v2, "Delete"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Nem siker\u00fclt t\u00f6r\u00f6lni"

    const-string v2, "Could not delete"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Adat az \u00faj rendszernek (GB, 2\u2013128)"

    const-string v2, "Data for the new system (GB, 2\u2013128)"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "M\u00e9gse"

    const-string v2, "Cancel"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "K\u00e9sz"

    const-string v2, "Done"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Ezt a f\u00e1jlt nem tudom bet\u00f6lteni (.img, .img.gz, .img.xz, .zip vagy .7z kell)."

    const-string v2, "I cannot load this file (.img, .img.gz, .img.xz, .zip or .7z needed)."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Nem ind\u00edthat\u00f3"

    const-string v2, "Cannot start"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Valamelyik felt\u00e9tel hi\u00e1nyzik (l\u00e1sd a piros \u2716 jeleket), vagy nincs root enged\u00e9ly."

    const-string v2, "A requirement is missing (see the red \u2716 marks), or there is no root permission."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "\n\nAdat: "

    const-string v2, "\n\nData: "

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, " GB. Csak a processzorodhoz val\u00f3, megb\u00edzhat\u00f3 GSI-t t\u00f6lts be, \u00e9s el\u0151tte mentsd el az adataidat. A kor\u00e1bban bet\u00f6lt\u00f6tt rendszer t\u00f6rl\u0151dik."

    const-string v2, " GB. Only load a trusted GSI that matches your processor, and back up your data first. The previously loaded system will be deleted."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "M\u00e9g dolgozom, v\u00e1rj egy kicsit."

    const-string v2, "Still working, please wait a moment."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Ellen\u0151rz\u00e9s... (ha k\u00e9ri, enged\u00e9lyezd a root hozz\u00e1f\u00e9r\u00e9st)"

    const-string v2, "Checking... (allow root access if asked)"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Root hozz\u00e1f\u00e9r\u00e9s"

    const-string v2, "Root access"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Dinamikus part\u00edci\u00f3k"

    const-string v2, "Dynamic partitions"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "DSU telep\u00edt\u0151 a rendszerben"

    const-string v2, "DSU installer in the system"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Minden rendben, v\u00e1lassz egy k\u00e9pet."

    const-string v2, "All good, choose an image."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Ezen a k\u00e9sz\u00fcl\u00e9ken most nem haszn\u00e1lhat\u00f3."

    const-string v2, "Not usable on this device right now."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "XZ t\u00f6m\u00f6r\u00edtett k\u00e9p"

    const-string v2, "XZ compressed image"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 113
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "GZ t\u00f6m\u00f6r\u00edtett k\u00e9p"

    const-string v2, "GZ compressed image"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "ZIP csomag"

    const-string v2, "ZIP package"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "7z csomag"

    const-string v2, "7z package"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Rendszerk\u00e9p"

    const-string v2, "System image"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, " \u00b7 koppints a telep\u00edt\u00e9shez"

    const-string v2, " \u00b7 tap to install"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 118
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Nincs oper\u00e1ci\u00f3s rendszer a Let\u00f6lt\u00e9sek mapp\u00e1ban\n(GSI .img, .img.gz, .img.xz, .zip vagy .7z)."

    const-string v2, "No operating system in the Downloads folder\n(GSI .img, .img.gz, .img.xz, .zip or .7z)."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Root aj\u00e1nlott: azzal egy gombnyom\u00e1s a telep\u00edt\u00e9s \u00e9s az ind\u00edt\u00e1s. Root n\u00e9lk\u00fcl egy ADB-parancs is kell."

    const-string v2, "Root recommended: with it, installing and booting is one tap. Without root an ADB command is also needed."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Z\u00e1rt bootloader: csak a Google vagy a gy\u00e1rt\u00f3 \u00e1ltal al\u00e1\u00edrt rendszer indulhat el"

    const-string v2, "Locked bootloader: only a system signed by Google or the manufacturer can boot"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "?  A bootloader \u00e1llapot\u00e1t root n\u00e9lk\u00fcl nem l\u00e1tom. Nem hivatalos rendszerhez nyitottnak kell lennie."

    const-string v2, "?  I cannot see the bootloader state without root. It must be unlocked for an unofficial system."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "El\u0151k\u00e9sz\u00edtett k\u00e9p t\u00f6rl\u00e9se"

    const-string v2, "Delete prepared image"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "T\u00f6rl\u00f6d az el\u0151k\u00e9sz\u00edtett k\u00e9pet a Let\u00f6lt\u00e9sek mapp\u00e1b\u00f3l?"

    const-string v2, "Delete the prepared image from the Downloads folder?"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "T\u00f6r\u00f6lve"

    const-string v2, "Deleted"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Nincs mit t\u00f6r\u00f6lni"

    const-string v2, "Nothing to delete"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Root n\u00e9lk\u00fcli m\u00f3d. V\u00e1lassz egy f\u00e1jlt a \u201eF\u00e1jl kiv\u00e1laszt\u00e1sa\u201d gombbal."

    const-string v2, "No-root mode. Pick a file with the \u201cChoose file\u201d button."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Ezen a k\u00e9sz\u00fcl\u00e9ken nincs DSU telep\u00edt\u0151."

    const-string v2, "This device has no DSU installer."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "\n\nFIGYELEM: z\u00e1rt a bootloader. K\u00f6z\u00f6ss\u00e9gi GSI vagy port nem fog elindulni, csak hivatalosan al\u00e1\u00edrt rendszer."

    const-string v2, "\n\nWARNING: the bootloader is locked. A community GSI or port will not boot, only an officially signed system."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "\n\nEl\u0151k\u00e9sz\u00edtem a k\u00e9pet a Let\u00f6lt\u00e9sek mapp\u00e1ba. Ehhez t\u00f6bb GB szabad hely kell, \u00e9s percekig is eltarthat. K\u00f6zben haszn\u00e1lhatod a telefont, az el\u0151rehalad\u00e1st az \u00e9rtes\u00edt\u00e9sben l\u00e1tod."

    const-string v2, "\n\nI will prepare the image into the Downloads folder. This needs several GB of free space and can take minutes. You can use the phone meanwhile; progress shows in the notification."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "El\u0151k\u00e9sz\u00edt\u00e9s"

    const-string v2, "Preparing"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "El\u0151k\u00e9sz\u00edt\u00e9s..."

    const-string v2, "Preparing..."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "El\u0151k\u00e9sz\u00edt\u00e9s: "

    const-string v2, "Preparing: "

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Nem siker\u00fclt"

    const-string v2, "Failed"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "A k\u00e9p elk\u00e9sz\u00fclt. M\u00e1r csak a parancs hi\u00e1nyzik."

    const-string v2, "The image is ready. Only the command is left."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 135
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "A k\u00e9p elk\u00e9sz\u00fclt. Nyisd meg az appot a parancshoz."

    const-string v2, "The image is ready. Open the app for the command."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 136
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "1. Kapcsold be a Fejleszt\u0151i be\u00e1ll\u00edt\u00e1sokban az USB- vagy vezet\u00e9k n\u00e9lk\u00fcli hibakeres\u00e9st.\n\n"

    const-string v2, "1. In Developer options, turn on USB or wireless debugging.\n\n"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "2. Futtasd a parancsokat sz\u00e1m\u00edt\u00f3g\u00e9pr\u0151l (ADB), vagy telefonon egy ADB-alkalmaz\u00e1sb\u00f3l (pl. LADB).\n\n"

    const-string v2, "2. Run the commands from a computer (ADB), or on the phone from an ADB app (e.g. LADB).\n\n"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 138
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "3. Er\u0151s\u00edtsd meg a telep\u00edt\u00e9st, majd a v\u00e9g\u00e9n az \u00e9rtes\u00edt\u00e9sben nyomj az \u00fajraind\u00edt\u00e1sra.\n\n"

    const-string v2, "3. Confirm the installation, then tap restart in the notification at the end.\n\n"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Telep\u00edt\u00e9s root n\u00e9lk\u00fcl"

    const-string v2, "Install without root"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "M\u00e1sol\u00e1s (PC)"

    const-string v2, "Copy (PC)"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 141
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "M\u00e1sol\u00e1s (telefon)"

    const-string v2, "Copy (phone)"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Bez\u00e1r"

    const-string v2, "Close"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 143
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Parancs a v\u00e1g\u00f3lapon"

    const-string v2, "Command on the clipboard"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 144
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "K\u00f3dn\u00e9v"

    const-string v2, "Codename"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Rendszerverzi\u00f3"

    const-string v2, "System version"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Biztons\u00e1gi jav\u00edt\u00e1s"

    const-string v2, "Security patch"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 147
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Mem\u00f3ria"

    const-string v2, "Memory"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "T\u00e1rhely"

    const-string v2, "Storage"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 149
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "%.0f GB, ebb\u0151l szabad %.0f GB"

    const-string v2, "%.0f GB, %.0f GB free"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 150
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Akt\u00edv slot"

    const-string v2, "Active slot"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Ind\u00edt\u00e1s ellen\u0151rz\u00e9se"

    const-string v2, "Boot verification"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "\u00dcdv a DSU V\u00e1lt\u00f3ban"

    const-string v2, "Welcome to DSU Switcher"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "El\u0151sz\u00f6r megn\u00e9zem, mire k\u00e9pes a telefonod: van-e root, nyitott-e a bootloader, \u00e9s hogy n\u00e9z ki a k\u00e9sz\u00fcl\u00e9k."

    const-string v2, "First I check what your phone can do: whether it has root, whether the bootloader is unlocked, and what the device looks like."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 154
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Ellen\u0151rz\u00e9s"

    const-string v2, "Checks"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "K\u00e9sz\u00fcl\u00e9k"

    const-string v2, "Device"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 156
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Ellen\u0151rz\u00e9s..."

    const-string v2, "Checking..."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 157
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Bootloader: root n\u00e9lk\u00fcl nem l\u00e1tom biztosan"

    const-string v2, "Bootloader: I cannot tell for sure without root"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 158
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Z\u00e1rt bootloader"

    const-string v2, "Locked bootloader"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 159
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Nyitott bootloader"

    const-string v2, "Unlocked bootloader"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Minden rendben: a telefonod alkalmas rendszerek bet\u00f6lt\u00e9s\u00e9re."

    const-string v2, "All good: your phone can load systems."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Z\u00e1rt a bootloader: csak a gy\u00e1rt\u00f3 \u00e1ltal al\u00e1\u00edrt rendszer indulhat el. K\u00f6z\u00f6ss\u00e9gi GSI nem fog."

    const-string v2, "The bootloader is locked: only a system signed by the manufacturer can boot. A community GSI will not."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 162
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Root n\u00e9lk\u00fcl is haszn\u00e1lhat\u00f3, de a telep\u00edt\u00e9shez egy ADB-parancs is kell. Root aj\u00e1nlott."

    const-string v2, "Usable without root, but installing also needs an ADB command. Root is recommended."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Valami hi\u00e1nyzik, ez\u00e9rt nem biztos, hogy minden m\u0171k\u00f6dik. Az \u00c1llapot f\u00fcl\u00f6n k\u00e9s\u0151bb is megn\u00e9zheted."

    const-string v2, "Something is missing, so not everything may work. You can check again later on the Status tab."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Tov\u00e1bb az apphoz"

    const-string v2, "Continue to the app"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 165
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "\n\n\u26a0 Az akku "

    const-string v2, "\n\n\u26a0 The battery is at "

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "%. Tedd t\u00f6lt\u0151re, miel\u0151tt elkezded."

    const-string v2, "%. Plug in the charger before you start."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "\n\n\u26a0 Kev\u00e9s lehet a szabad hely: kb. %.0f GB kell, %.0f GB van."

    const-string v2, "\n\n\u26a0 Free space may be too low: about %.0f GB needed, %.0f GB available."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 168
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "\n\n\u26a0 Ez x86-os k\u00e9p, ARM-os telefonon nem indul el."

    const-string v2, "\n\n\u26a0 This is an x86 image, it will not boot on an ARM phone."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 169
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "\n\n\u26a0 Ez A-only k\u00e9p, a te telefonod A/B-s. Val\u00f3sz\u00edn\u0171leg nem j\u00f3."

    const-string v2, "\n\n\u26a0 This is an A-only image, your phone is A/B. Probably not suitable."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 170
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "\n\n\u26a0 Ez A/B k\u00e9p, a te telefonod nem A/B-s. Val\u00f3sz\u00edn\u0171leg nem j\u00f3."

    const-string v2, "\n\n\u26a0 This is an A/B image, your phone is not A/B. Probably not suitable."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Most az \u00faj rendszer fut"

    const-string v2, "The new system is running now"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 172
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Az \u00fajraind\u00edt\u00e1s visszahozza a mostanit."

    const-string v2, "A reboot brings back your current one."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 173
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Bet\u00f6lt\u00f6tt rendszer: ind\u00edt\u00e1sra k\u00e9sz"

    const-string v2, "Loaded system: ready to boot"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 174
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Az \u201eInd\u00edt\u00e1s az \u00faj rendszerbe\u201d gombbal ind\u00edthat\u00f3."

    const-string v2, "Start it with the \u201cBoot into the new system\u201d button."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Nincs bet\u00f6lt\u00f6tt rendszer"

    const-string v2, "No loaded system"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 176
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "V\u00e1lassz egy k\u00e9pet a Telep\u00edt\u00e9s f\u00fcl\u00f6n."

    const-string v2, "Choose an image on the Install tab."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, " Foglalt hely: "

    const-string v2, " Used space: "

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "R\u00e9gi el\u0151k\u00e9sz\u00edtett k\u00e9p t\u00f6r\u00f6lve"

    const-string v2, "Old prepared image deleted"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "K\u00f6zvetlen let\u00f6lt\u00e9si link"

    const-string v2, "Direct download link"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 180
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Let\u00f6lt\u00e9s"

    const-string v2, "Download"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Nem j\u00f3 link"

    const-string v2, "Bad link"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 182
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "A linknek http:// vagy https:// kezdet\u0171nek kell lennie."

    const-string v2, "The link must start with http:// or https://."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 183
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Let\u00f6lt\u00e9s indul..."

    const-string v2, "Starting download..."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "A szerver hib\u00e1t adott: "

    const-string v2, "The server returned an error: "

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 185
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Ez egy weboldal, nem f\u00e1jl. M\u00e1sold ki a k\u00f6zvetlen let\u00f6lt\u00e9si linket."

    const-string v2, "This is a web page, not a file. Copy the direct download link."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 186
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Let\u00f6lt\u00e9s: %d%% \u00b7 %d/%d MB \u00b7 %.1f MB/s"

    const-string v2, "Downloading: %d%% \u00b7 %d/%d MB \u00b7 %.1f MB/s"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Let\u00f6lt\u00e9s: %d MB \u00b7 %.1f MB/s"

    const-string v2, "Downloading: %d MB \u00b7 %.1f MB/s"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Let\u00f6ltve: "

    const-string v2, "Downloaded: "

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 189
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Let\u00f6ltve, de nem ismerem fel"

    const-string v2, "Downloaded, but I do not recognise it"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 190
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "\n\nEz nem .img, .img.gz, .img.xz, .zip vagy .7z f\u00e1jl, ez\u00e9rt nem tudom bet\u00f6lteni."

    const-string v2, "\n\nThis is not an .img, .img.gz, .img.xz, .zip or .7z file, so I cannot load it."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 191
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Let\u00f6lt\u00e9s megszak\u00edtva."

    const-string v2, "Download cancelled."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 192
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Let\u00f6lt\u00e9s sikertelen"

    const-string v2, "Download failed"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 193
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Nem siker\u00fclt el\u0151k\u00e9sz\u00edteni."

    const-string v2, "Could not prepare it."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 194
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Hiba"

    const-string v2, "Error"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 195
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "F\u00e1jl ellen\u0151rz\u00e9se..."

    const-string v2, "Checking file..."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 196
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "A f\u00e1jl nem t\u00f6lthet\u0151 be"

    const-string v2, "The file cannot be loaded"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 197
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Nincs root enged\u00e9ly?"

    const-string v2, "No root permission?"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 198
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Telep\u00edt\u00e9s indul..."

    const-string v2, "Starting installation..."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 199
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Telep\u00edt\u00e9s: "

    const-string v2, "Installing: "

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "A rendszer bet\u00f6ltve. Nyomd meg az \u201eInd\u00edt\u00e1s az \u00faj rendszerbe\u201d gombot. Egy \u00fajabb \u00fajraind\u00edt\u00e1s visszahozza a mostanit."

    const-string v2, "The system is loaded. Press \u201cBoot into the new system\u201d. Another reboot brings back your current one."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 201
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "A telep\u00edt\u00e9s nem siker\u00fclt"

    const-string v2, "Installation failed"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 202
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Hibak\u00f3d: "

    const-string v2, "Error code: "

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 203
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Nem kaptam root hozz\u00e1f\u00e9r\u00e9st."

    const-string v2, "I did not get root access."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 204
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Igen"

    const-string v2, "Yes"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 205
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Rendben"

    const-string v2, "OK"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 206
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Processzor: "

    const-string v2, "Processor: "

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 207
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Processzor"

    const-string v2, "Processor"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 208
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Modell"

    const-string v2, "Model"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 209
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Dolgozom..."

    const-string v2, "Working..."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 210
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Folyamatban"

    const-string v2, "In progress"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 211
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Elk\u00e9sz\u00fclt"

    const-string v2, "Done"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Ez teljes OTA ROM (payload.bin). Ilyet a DSU nem tud bet\u00f6lteni, GSI kell."

    const-string v2, "This is a full OTA ROM (payload.bin). DSU cannot load it, a GSI is needed."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 213
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Ebben a zipben nincs bet\u00f6lthet\u0151 rendszerk\u00e9p (system.img vagy GSI)."

    const-string v2, "This zip has no loadable system image (system.img or GSI)."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 214
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Csak .img, .img.gz, .img.xz, .zip vagy .7z j\u00f3."

    const-string v2, "Only .img, .img.gz, .img.xz, .zip or .7z work."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 215
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Ez nem rendszerk\u00e9p (se ext4, se erofs)."

    const-string v2, "This is not a system image (neither ext4 nor erofs)."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 216
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Nem tal\u00e1lom a csomagban, melyik k\u00e9sz\u00fcl\u00e9kre val\u00f3 (metadata). Biztons\u00e1gi okb\u00f3l nem t\u00f6lt\u00f6m be."

    const-string v2, "I cannot find which device this package is for (metadata). For safety I do not load it."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 217
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Ez a ROM m\u00e1sik k\u00e9sz\u00fcl\u00e9kre k\u00e9sz\u00fclt ("

    const-string v2, "This ROM is made for a different device ("

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 218
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "), a te telefonod: "

    const-string v2, "), your phone is: "

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 219
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, ". Nem t\u00f6lt\u00f6m be, mert csak a saj\u00e1t k\u00e9sz\u00fcl\u00e9kedhez val\u00f3 ROM indulna el."

    const-string v2, ". Not loading it, because only a ROM made for your own device would boot."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "A payload.bin t\u00f6m\u00f6r\u00edtett a zipben, ilyet nem tudok olvasni."

    const-string v2, "The payload.bin is compressed in the zip, I cannot read that."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Ebben az OTA-ban nincs system part\u00edci\u00f3."

    const-string v2, "This OTA has no system partition."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 222
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "A system part\u00edci\u00f3 nem ext4 \u00e9s nem erofs, nem tudom bet\u00f6lteni."

    const-string v2, "The system partition is neither ext4 nor erofs, I cannot load it."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 223
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Ebben a 7z-ben nincs bet\u00f6lthet\u0151 rendszerk\u00e9p (system.img vagy GSI)."

    const-string v2, "This 7z has no loadable system image (system.img or GSI)."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 224
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Megszak\u00edtva."

    const-string v2, "Cancelled."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 225
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "S\u00e9r\u00fclt payload."

    const-string v2, "Corrupt payload."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 226
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Ez nem payload.bin."

    const-string v2, "This is not a payload.bin."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 227
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Ez a payload verzi\u00f3 nem t\u00e1mogatott."

    const-string v2, "This payload version is not supported."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 228
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Ez az OTA ZSTD t\u00f6m\u00f6r\u00edt\u00e9st haszn\u00e1l, amit m\u00e9g nem ismerek."

    const-string v2, "This OTA uses ZSTD compression, which I do not support yet."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 229
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Ez nem teljes OTA (k\u00fcl\u00f6nbs\u00e9gi friss\u00edt\u00e9s). Teljes csomag kell."

    const-string v2, "This is not a full OTA (incremental update). A full package is needed."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 230
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "S\u00e9r\u00fclt payload (\u00e1tfed\u0151 blokkok)."

    const-string v2, "Corrupt payload (overlapping blocks)."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 231
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Ez nem 7z f\u00e1jl."

    const-string v2, "This is not a 7z file."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 232
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "S\u00e9r\u00fclt 7z fejl\u00e9c."

    const-string v2, "Corrupt 7z header."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 233
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "A 7z f\u00e1jl csonka."

    const-string v2, "The 7z file is truncated."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 234
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Nem t\u00e1mogatott 7z."

    const-string v2, "Unsupported 7z."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 235
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Ez a 7z olyan t\u00f6m\u00f6r\u00edt\u00e9st haszn\u00e1l, amit nem ismerek."

    const-string v2, "This 7z uses a compression I do not support."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 236
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "S\u00e9r\u00fclt 7z."

    const-string v2, "Corrupt 7z."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 237
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Ez a 7z olyan t\u00f6m\u00f6r\u00edt\u00e9st haszn\u00e1l, amit nem ismerek. Csak LZMA, LZMA2 vagy t\u00e1rolt j\u00f3."

    const-string v2, "This 7z uses a compression I do not support. Only LZMA, LZMA2 or stored work."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 238
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "S\u00e9r\u00fclt sparse k\u00e9p."

    const-string v2, "Corrupt sparse image."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 239
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "A sparse k\u00e9p csonka."

    const-string v2, "The sparse image is truncated."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 240
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Nem siker\u00fclt megnyitni: "

    const-string v2, "Could not open: "

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 241
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "(nyers kiolvas\u00e1s: flash.locked="

    const-string v2, "(raw reading: flash.locked="

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 242
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, ", verifiedbootstate="

    const-string v2, ", verifiedbootstate="

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 243
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, " \u2014 de root hozz\u00e1f\u00e9r\u00e9s csak nyitott bootloaderrel lehets\u00e9ges, teh\u00e1t val\u00f3j\u00e1ban nyitva van)"

    const-string v2, " \u2014 but root access is only possible with an unlocked bootloader, so it is actually unlocked)"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 244
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Parancsok"

    const-string v2, "Commands"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 245
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Be\u00e1ll\u00edt\u00e1sok"

    const-string v2, "Settings"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 246
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Az app \u00f6sszes parancsa"

    const-string v2, "All of the app\'s commands"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 247
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Ezeket a parancsokat haszn\u00e1lja az app a h\u00e1tt\u00e9rben. Koppints egy sorra, \u00e9s az app lefuttatja, majd ide \u00edrja az eredm\u00e9nyt."

    const-string v2, "The app uses these commands behind the scenes. Tap a row and the app will run it, then write the result here."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 248
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "K\u00e9sz\u00fcl\u00e9k-ellen\u0151rz\u00e9s (root, bootloader, part\u00edci\u00f3k, DSU, processzor)"

    const-string v2, "Device check (root, bootloader, partitions, DSU, processor)"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 249
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Bootloader-\u00e1llapot (AVB)"

    const-string v2, "Bootloader state (AVB)"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 250
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "DSU-\u00e1llapot lek\u00e9rdez\u00e9se"

    const-string v2, "Query DSU status"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 251
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "DSU napl\u00f3"

    const-string v2, "DSU log"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 252
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Bet\u00f6lt\u00f6tt rendszer m\u00e9rete"

    const-string v2, "Size of the loaded system"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 253
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "A telefon-\u00fajraind\u00edt\u00e1st, az \u00faj rendszerbe ind\u00edt\u00e1st \u00e9s a t\u00f6rl\u00e9st a Rendszer f\u00fcl\u00f6n tal\u00e1lod, mert azok megv\u00e1ltoztatj\u00e1k a k\u00e9sz\u00fcl\u00e9ket, ez\u00e9rt meger\u0151s\u00edt\u00e9st k\u00e9rnek."

    const-string v2, "You\'ll find rebooting, booting into the new system and deleting it on the System tab, because those change the device, so they ask for confirmation."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 254
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Koppints a futtat\u00e1shoz"

    const-string v2, "Tap to run"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 255
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "(\u00fcres kimenet)"

    const-string v2, "(no output)"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 256
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Megjelen\u00e9s"

    const-string v2, "Appearance"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 257
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "V\u00e1lassz kiemel\u0151sz\u00ednt az appnak."

    const-string v2, "Choose an accent color for the app."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 258
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "T\u00e9ma"

    const-string v2, "Theme"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 259
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Sz\u00fcrke"

    const-string v2, "Grey"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 260
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Fekete"

    const-string v2, "Black"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 261
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "V\u00e1lassz t\u00e9m\u00e1t az appnak."

    const-string v2, "Choose a theme for the app."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 262
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Tov\u00e1bb"

    const-string v2, "Continue"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 263
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Root aj\u00e1nlott, de nem k\u00f6telez\u0151. Root n\u00e9lk\u00fcl a telep\u00edt\u00e9shez egy ADB-parancs kell."

    const-string v2, "Root is recommended, but not required. Without root, installing needs an ADB command."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 264
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Parancsok eredm\u00e9nye"

    const-string v2, "Command results"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 265
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Root sz\u00fcks\u00e9ges."

    const-string v2, "Root needed."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 266
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Nyelv"

    const-string v2, "Language"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 267
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Bevezet\u0151"

    const-string v2, "Introduction"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 268
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Bevezet\u0151 \u00fajran\u00e9z\u00e9se"

    const-string v2, "Watch the introduction again"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 269
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "N\u00e9vjegy"

    const-string v2, "About"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 270
    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    const-string v1, "Verzi\u00f3"

    const-string v2, "Version"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 274
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "DSU V\u00e1lt\u00f3"

    const-string v2, "DSU Wechsler"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 275
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Pr\u00f3b\u00e1lj ki egy let\u00f6lt\u00f6tt rendszert az Android DSU funkci\u00f3j\u00e1val. A mostani rendszered k\u00f6zben \u00e9rintetlen marad."

    const-string v2, "Probiere ein heruntergeladenes System mit der Android-DSU-Funktion aus. Dein aktuelles System bleibt dabei unber\u00fchrt."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Megszak\u00edt\u00e1s"

    const-string v2, "Abbrechen"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 277
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Telep\u00edt\u00e9s"

    const-string v2, "Installation"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 278
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "\u00c1llapot"

    const-string v2, "Status"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 279
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Rendszer"

    const-string v2, "System"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 280
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Adat az \u00faj rendszernek"

    const-string v2, "Daten f\u00fcr das neue System"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Ennyi t\u00e1rhelyet kap az \u00faj rendszer az adatainak."

    const-string v2, "So viel Speicherplatz bekommt das neue System f\u00fcr seine Daten."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 282
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Rendszerk\u00e9p kiv\u00e1laszt\u00e1sa"

    const-string v2, "Systemabbild ausw\u00e4hlen"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 283
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Let\u00f6lt\u00e9s linkr\u0151l"

    const-string v2, "Von einem Link herunterladen"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 284
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, ".img, .img.gz, .img.xz, .zip vagy .7z"

    const-string v2, ".img, .img.gz, .img.xz, .zip oder .7z"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 285
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Rendszerk\u00e9pek a Let\u00f6lt\u00e9sek mapp\u00e1ban"

    const-string v2, "Systemabbilder im Downloads-Ordner"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 286
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "K\u00e9sz\u00fcl\u00e9k \u00e1llapota"

    const-string v2, "Ger\u00e4testatus"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 287
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "K\u00e9sz\u00fcl\u00e9k adatai"

    const-string v2, "Ger\u00e4teinformationen"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 288
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Root ellen\u0151rz\u00e9se \u00fajra"

    const-string v2, "Root erneut pr\u00fcfen"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 289
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Ezekhez a funkci\u00f3khoz root hozz\u00e1f\u00e9r\u00e9s kell. Root n\u00e9lk\u00fcl a telep\u00edt\u00e9s a Telep\u00edt\u00e9s f\u00fcl\u00f6n, ADB-paranccsal megy."

    const-string v2, "Diese Funktionen ben\u00f6tigen Root-Zugriff. Ohne Root funktioniert die Installation \u00fcber den Tab \u201eInstallation\u201c mit einem ADB-Befehl."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 290
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "A bet\u00f6lt\u00f6tt rendszer"

    const-string v2, "Das geladene System"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 291
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "M\u0171veletek"

    const-string v2, "Aktionen"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 292
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Telefon \u00fajraind\u00edt\u00e1sa"

    const-string v2, "Telefon neu starten"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 293
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "\u00dajraind\u00edtod a telefont?"

    const-string v2, "Telefon neu starten?"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 294
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Ind\u00edt\u00e1s az \u00faj rendszerbe (\u00fajraindul)"

    const-string v2, "In das neue System starten (Neustart)"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 295
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "A telefon most \u00fajraindul a bet\u00f6lt\u00f6tt rendszerbe, egy ind\u00edt\u00e1sra. A k\u00f6vetkez\u0151 \u00fajraind\u00edt\u00e1s visszahozza a mostanit."

    const-string v2, "Das Telefon startet jetzt einmalig in das geladene System neu. Der n\u00e4chste Neustart bringt dein aktuelles System zur\u00fcck."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 296
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Napl\u00f3"

    const-string v2, "Protokoll"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 297
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Bet\u00f6lt\u00f6tt rendszer t\u00f6rl\u00e9se"

    const-string v2, "Geladenes System l\u00f6schen"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 298
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "T\u00f6rl\u00f6d a DSU-val telep\u00edtett rendszert \u00e9s az adatait?"

    const-string v2, "Das mit DSU installierte System und seine Daten l\u00f6schen?"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 299
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "M\u00e1s"

    const-string v2, "Andere"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 300
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "V\u00e9gleg t\u00f6rl\u00f6d ezt a f\u00e1jlt?\n\n"

    const-string v2, "Diese Datei endg\u00fcltig l\u00f6schen?\n\n"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 301
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "T\u00f6rl\u00e9s"

    const-string v2, "L\u00f6schen"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 302
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Nem siker\u00fclt t\u00f6r\u00f6lni"

    const-string v2, "L\u00f6schen fehlgeschlagen"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 303
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Adat az \u00faj rendszernek (GB, 2\u2013128)"

    const-string v2, "Daten f\u00fcr das neue System (GB, 2\u2013128)"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 304
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "M\u00e9gse"

    const-string v2, "Abbrechen"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 305
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "K\u00e9sz"

    const-string v2, "Fertig"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 306
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Ezt a f\u00e1jlt nem tudom bet\u00f6lteni (.img, .img.gz, .img.xz, .zip vagy .7z kell)."

    const-string v2, "Diese Datei kann ich nicht laden (.img, .img.gz, .img.xz, .zip oder .7z n\u00f6tig)."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 307
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Nem ind\u00edthat\u00f3"

    const-string v2, "Kann nicht gestartet werden"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 308
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Valamelyik felt\u00e9tel hi\u00e1nyzik (l\u00e1sd a piros \u2716 jeleket), vagy nincs root enged\u00e9ly."

    const-string v2, "Eine Voraussetzung fehlt (siehe die roten \u2716-Zeichen), oder es gibt keine Root-Berechtigung."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 309
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "\n\nAdat: "

    const-string v2, "\n\nDaten: "

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 310
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, " GB. Csak a processzorodhoz val\u00f3, megb\u00edzhat\u00f3 GSI-t t\u00f6lts be, \u00e9s el\u0151tte mentsd el az adataidat. A kor\u00e1bban bet\u00f6lt\u00f6tt rendszer t\u00f6rl\u0151dik."

    const-string v2, " GB. Lade nur ein vertrauensw\u00fcrdiges GSI, das zu deinem Prozessor passt, und sichere vorher deine Daten. Das zuvor geladene System wird gel\u00f6scht."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 311
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "M\u00e9g dolgozom, v\u00e1rj egy kicsit."

    const-string v2, "Ich arbeite noch, bitte warte einen Moment."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 312
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Ellen\u0151rz\u00e9s... (ha k\u00e9ri, enged\u00e9lyezd a root hozz\u00e1f\u00e9r\u00e9st)"

    const-string v2, "Pr\u00fcfe... (erlaube den Root-Zugriff, falls gefragt)"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 313
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Root hozz\u00e1f\u00e9r\u00e9s"

    const-string v2, "Root-Zugriff"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 314
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Dinamikus part\u00edci\u00f3k"

    const-string v2, "Dynamische Partitionen"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 315
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "DSU telep\u00edt\u0151 a rendszerben"

    const-string v2, "DSU-Installer im System"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 316
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Minden rendben, v\u00e1lassz egy k\u00e9pet."

    const-string v2, "Alles in Ordnung, w\u00e4hle ein Abbild aus."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 317
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Ezen a k\u00e9sz\u00fcl\u00e9ken most nem haszn\u00e1lhat\u00f3."

    const-string v2, "Auf diesem Ger\u00e4t momentan nicht nutzbar."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 318
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "XZ t\u00f6m\u00f6r\u00edtett k\u00e9p"

    const-string v2, "XZ-komprimiertes Abbild"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 319
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "GZ t\u00f6m\u00f6r\u00edtett k\u00e9p"

    const-string v2, "GZ-komprimiertes Abbild"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 320
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "ZIP csomag"

    const-string v2, "ZIP-Paket"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 321
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "7z csomag"

    const-string v2, "7z-Paket"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 322
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Rendszerk\u00e9p"

    const-string v2, "Systemabbild"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 323
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, " \u00b7 koppints a telep\u00edt\u00e9shez"

    const-string v2, " \u00b7 zum Installieren tippen"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 324
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Nincs oper\u00e1ci\u00f3s rendszer a Let\u00f6lt\u00e9sek mapp\u00e1ban\n(GSI .img, .img.gz, .img.xz, .zip vagy .7z)."

    const-string v2, "Kein Betriebssystem im Downloads-Ordner\n(GSI .img, .img.gz, .img.xz, .zip oder .7z)."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 325
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Root aj\u00e1nlott: azzal egy gombnyom\u00e1s a telep\u00edt\u00e9s \u00e9s az ind\u00edt\u00e1s. Root n\u00e9lk\u00fcl egy ADB-parancs is kell."

    const-string v2, "Root wird empfohlen: damit sind Installation und Start nur ein Fingertipp. Ohne Root ist zus\u00e4tzlich ein ADB-Befehl n\u00f6tig."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 326
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Z\u00e1rt bootloader: csak a Google vagy a gy\u00e1rt\u00f3 \u00e1ltal al\u00e1\u00edrt rendszer indulhat el"

    const-string v2, "Gesperrter Bootloader: nur ein von Google oder dem Hersteller signiertes System kann starten"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 327
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "?  A bootloader \u00e1llapot\u00e1t root n\u00e9lk\u00fcl nem l\u00e1tom. Nem hivatalos rendszerhez nyitottnak kell lennie."

    const-string v2, "?  Ohne Root kann ich den Bootloader-Status nicht erkennen. F\u00fcr ein inoffizielles System muss er entsperrt sein."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 328
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "El\u0151k\u00e9sz\u00edtett k\u00e9p t\u00f6rl\u00e9se"

    const-string v2, "Vorbereitetes Abbild l\u00f6schen"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 329
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "T\u00f6rl\u00f6d az el\u0151k\u00e9sz\u00edtett k\u00e9pet a Let\u00f6lt\u00e9sek mapp\u00e1b\u00f3l?"

    const-string v2, "Das vorbereitete Abbild aus dem Downloads-Ordner l\u00f6schen?"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 330
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "T\u00f6r\u00f6lve"

    const-string v2, "Gel\u00f6scht"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 331
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Nincs mit t\u00f6r\u00f6lni"

    const-string v2, "Nichts zu l\u00f6schen"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 332
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Root n\u00e9lk\u00fcli m\u00f3d. V\u00e1lassz egy f\u00e1jlt a \u201eF\u00e1jl kiv\u00e1laszt\u00e1sa\u201d gombbal."

    const-string v2, "Modus ohne Root. W\u00e4hle eine Datei mit der Schaltfl\u00e4che \u201eDatei ausw\u00e4hlen\u201c."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 333
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Ezen a k\u00e9sz\u00fcl\u00e9ken nincs DSU telep\u00edt\u0151."

    const-string v2, "Dieses Ger\u00e4t hat keinen DSU-Installer."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 334
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "\n\nFIGYELEM: z\u00e1rt a bootloader. K\u00f6z\u00f6ss\u00e9gi GSI vagy port nem fog elindulni, csak hivatalosan al\u00e1\u00edrt rendszer."

    const-string v2, "\n\nACHTUNG: Der Bootloader ist gesperrt. Ein Community-GSI oder -Port wird nicht starten, nur ein offiziell signiertes System."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 335
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "\n\nEl\u0151k\u00e9sz\u00edtem a k\u00e9pet a Let\u00f6lt\u00e9sek mapp\u00e1ba. Ehhez t\u00f6bb GB szabad hely kell, \u00e9s percekig is eltarthat. K\u00f6zben haszn\u00e1lhatod a telefont, az el\u0151rehalad\u00e1st az \u00e9rtes\u00edt\u00e9sben l\u00e1tod."

    const-string v2, "\n\nIch bereite das Abbild im Downloads-Ordner vor. Daf\u00fcr werden mehrere GB freier Speicher ben\u00f6tigt, und es kann einige Minuten dauern. Du kannst das Telefon w\u00e4hrenddessen benutzen, den Fortschritt siehst du in der Benachrichtigung."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 336
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "El\u0151k\u00e9sz\u00edt\u00e9s"

    const-string v2, "Vorbereitung"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 337
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "El\u0151k\u00e9sz\u00edt\u00e9s..."

    const-string v2, "Wird vorbereitet..."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 338
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "El\u0151k\u00e9sz\u00edt\u00e9s: "

    const-string v2, "Vorbereitung: "

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 339
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Nem siker\u00fclt"

    const-string v2, "Fehlgeschlagen"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 340
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "A k\u00e9p elk\u00e9sz\u00fclt. M\u00e1r csak a parancs hi\u00e1nyzik."

    const-string v2, "Das Abbild ist fertig. Es fehlt nur noch der Befehl."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 341
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "A k\u00e9p elk\u00e9sz\u00fclt. Nyisd meg az appot a parancshoz."

    const-string v2, "Das Abbild ist fertig. \u00d6ffne die App f\u00fcr den Befehl."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 342
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "1. Kapcsold be a Fejleszt\u0151i be\u00e1ll\u00edt\u00e1sokban az USB- vagy vezet\u00e9k n\u00e9lk\u00fcli hibakeres\u00e9st.\n\n"

    const-string v2, "1. Aktiviere in den Entwickleroptionen das USB- oder WLAN-Debugging.\n\n"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 343
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "2. Futtasd a parancsokat sz\u00e1m\u00edt\u00f3g\u00e9pr\u0151l (ADB), vagy telefonon egy ADB-alkalmaz\u00e1sb\u00f3l (pl. LADB).\n\n"

    const-string v2, "2. F\u00fchre die Befehle von einem Computer aus (ADB) oder auf dem Telefon \u00fcber eine ADB-App (z. B. LADB) aus.\n\n"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 344
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "3. Er\u0151s\u00edtsd meg a telep\u00edt\u00e9st, majd a v\u00e9g\u00e9n az \u00e9rtes\u00edt\u00e9sben nyomj az \u00fajraind\u00edt\u00e1sra.\n\n"

    const-string v2, "3. Best\u00e4tige die Installation und tippe am Ende in der Benachrichtigung auf Neustart.\n\n"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 345
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Telep\u00edt\u00e9s root n\u00e9lk\u00fcl"

    const-string v2, "Installation ohne Root"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 346
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "M\u00e1sol\u00e1s (PC)"

    const-string v2, "Kopieren (PC)"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 347
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "M\u00e1sol\u00e1s (telefon)"

    const-string v2, "Kopieren (Telefon)"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 348
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Bez\u00e1r"

    const-string v2, "Schlie\u00dfen"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 349
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Parancs a v\u00e1g\u00f3lapon"

    const-string v2, "Befehl in der Zwischenablage"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 350
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "K\u00f3dn\u00e9v"

    const-string v2, "Codename"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 351
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Rendszerverzi\u00f3"

    const-string v2, "Systemversion"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 352
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Biztons\u00e1gi jav\u00edt\u00e1s"

    const-string v2, "Sicherheitspatch"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 353
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Mem\u00f3ria"

    const-string v2, "Arbeitsspeicher"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 354
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "T\u00e1rhely"

    const-string v2, "Speicher"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 355
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "%.0f GB, ebb\u0151l szabad %.0f GB"

    const-string v2, "%.0f GB, davon %.0f GB frei"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 356
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Akt\u00edv slot"

    const-string v2, "Aktiver Slot"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 357
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Ind\u00edt\u00e1s ellen\u0151rz\u00e9se"

    const-string v2, "Start\u00fcberpr\u00fcfung"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 358
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "\u00dcdv a DSU V\u00e1lt\u00f3ban"

    const-string v2, "Willkommen beim DSU Wechsler"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 359
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "El\u0151sz\u00f6r megn\u00e9zem, mire k\u00e9pes a telefonod: van-e root, nyitott-e a bootloader, \u00e9s hogy n\u00e9z ki a k\u00e9sz\u00fcl\u00e9k."

    const-string v2, "Zuerst pr\u00fcfe ich, was dein Telefon kann: ob es Root hat, ob der Bootloader entsperrt ist, und wie das Ger\u00e4t aussieht."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 360
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Ellen\u0151rz\u00e9s"

    const-string v2, "Pr\u00fcfung"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 361
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "K\u00e9sz\u00fcl\u00e9k"

    const-string v2, "Ger\u00e4t"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 362
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Ellen\u0151rz\u00e9s..."

    const-string v2, "Wird gepr\u00fcft..."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 363
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Bootloader: root n\u00e9lk\u00fcl nem l\u00e1tom biztosan"

    const-string v2, "Bootloader: ohne Root nicht sicher erkennbar"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 364
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Z\u00e1rt bootloader"

    const-string v2, "Gesperrter Bootloader"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 365
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Nyitott bootloader"

    const-string v2, "Entsperrter Bootloader"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 366
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Minden rendben: a telefonod alkalmas rendszerek bet\u00f6lt\u00e9s\u00e9re."

    const-string v2, "Alles in Ordnung: dein Telefon kann Systeme laden."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 367
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Z\u00e1rt a bootloader: csak a gy\u00e1rt\u00f3 \u00e1ltal al\u00e1\u00edrt rendszer indulhat el. K\u00f6z\u00f6ss\u00e9gi GSI nem fog."

    const-string v2, "Der Bootloader ist gesperrt: nur ein vom Hersteller signiertes System kann starten. Ein Community-GSI wird nicht starten."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 368
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Root n\u00e9lk\u00fcl is haszn\u00e1lhat\u00f3, de a telep\u00edt\u00e9shez egy ADB-parancs is kell. Root aj\u00e1nlott."

    const-string v2, "Auch ohne Root nutzbar, aber die Installation ben\u00f6tigt zus\u00e4tzlich einen ADB-Befehl. Root wird empfohlen."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 369
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Valami hi\u00e1nyzik, ez\u00e9rt nem biztos, hogy minden m\u0171k\u00f6dik. Az \u00c1llapot f\u00fcl\u00f6n k\u00e9s\u0151bb is megn\u00e9zheted."

    const-string v2, "Etwas fehlt, daher funktioniert eventuell nicht alles. Du kannst es sp\u00e4ter im Tab \u201eStatus\u201c erneut pr\u00fcfen."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 370
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Tov\u00e1bb az apphoz"

    const-string v2, "Weiter zur App"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 371
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "\n\n\u26a0 Az akku "

    const-string v2, "\n\n\u26a0 Der Akku ist bei "

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 372
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "%. Tedd t\u00f6lt\u0151re, miel\u0151tt elkezded."

    const-string v2, "%. Schlie\u00dfe das Ladeger\u00e4t an, bevor du beginnst."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 373
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "\n\n\u26a0 Kev\u00e9s lehet a szabad hely: kb. %.0f GB kell, %.0f GB van."

    const-string v2, "\n\n\u26a0 Der freie Speicher k\u00f6nnte knapp sein: etwa %.0f GB n\u00f6tig, %.0f GB vorhanden."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 374
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "\n\n\u26a0 Ez x86-os k\u00e9p, ARM-os telefonon nem indul el."

    const-string v2, "\n\n\u26a0 Dies ist ein x86-Abbild, es startet nicht auf einem ARM-Telefon."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 375
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "\n\n\u26a0 Ez A-only k\u00e9p, a te telefonod A/B-s. Val\u00f3sz\u00edn\u0171leg nem j\u00f3."

    const-string v2, "\n\n\u26a0 Dies ist ein A-only-Abbild, dein Telefon ist A/B. Wahrscheinlich nicht passend."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 376
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "\n\n\u26a0 Ez A/B k\u00e9p, a te telefonod nem A/B-s. Val\u00f3sz\u00edn\u0171leg nem j\u00f3."

    const-string v2, "\n\n\u26a0 Dies ist ein A/B-Abbild, dein Telefon ist nicht A/B. Wahrscheinlich nicht passend."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 377
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Most az \u00faj rendszer fut"

    const-string v2, "Das neue System l\u00e4uft gerade"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 378
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Az \u00fajraind\u00edt\u00e1s visszahozza a mostanit."

    const-string v2, "Ein Neustart bringt dein aktuelles System zur\u00fcck."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 379
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Bet\u00f6lt\u00f6tt rendszer: ind\u00edt\u00e1sra k\u00e9sz"

    const-string v2, "Geladenes System: startbereit"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 380
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Az \u201eInd\u00edt\u00e1s az \u00faj rendszerbe\u201d gombbal ind\u00edthat\u00f3."

    const-string v2, "Mit der Schaltfl\u00e4che \u201eIn das neue System starten\u201c startbar."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 381
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Nincs bet\u00f6lt\u00f6tt rendszer"

    const-string v2, "Kein geladenes System"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 382
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "V\u00e1lassz egy k\u00e9pet a Telep\u00edt\u00e9s f\u00fcl\u00f6n."

    const-string v2, "W\u00e4hle ein Abbild im Tab \u201eInstallation\u201c."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 383
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, " Foglalt hely: "

    const-string v2, " Belegter Speicher: "

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 384
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "R\u00e9gi el\u0151k\u00e9sz\u00edtett k\u00e9p t\u00f6r\u00f6lve"

    const-string v2, "Altes vorbereitetes Abbild gel\u00f6scht"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 385
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "K\u00f6zvetlen let\u00f6lt\u00e9si link"

    const-string v2, "Direkter Download-Link"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 386
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Let\u00f6lt\u00e9s"

    const-string v2, "Herunterladen"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 387
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Nem j\u00f3 link"

    const-string v2, "Ung\u00fcltiger Link"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 388
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "A linknek http:// vagy https:// kezdet\u0171nek kell lennie."

    const-string v2, "Der Link muss mit http:// oder https:// beginnen."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 389
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Let\u00f6lt\u00e9s indul..."

    const-string v2, "Download startet..."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 390
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "A szerver hib\u00e1t adott: "

    const-string v2, "Der Server meldete einen Fehler: "

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 391
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Ez egy weboldal, nem f\u00e1jl. M\u00e1sold ki a k\u00f6zvetlen let\u00f6lt\u00e9si linket."

    const-string v2, "Das ist eine Webseite, keine Datei. Kopiere den direkten Download-Link."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 392
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Let\u00f6lt\u00e9s: %d%% \u00b7 %d/%d MB \u00b7 %.1f MB/s"

    const-string v2, "Download: %d%% \u00b7 %d/%d MB \u00b7 %.1f MB/s"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 393
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Let\u00f6lt\u00e9s: %d MB \u00b7 %.1f MB/s"

    const-string v2, "Download: %d MB \u00b7 %.1f MB/s"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 394
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Let\u00f6ltve: "

    const-string v2, "Heruntergeladen: "

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 395
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Let\u00f6ltve, de nem ismerem fel"

    const-string v2, "Heruntergeladen, aber ich erkenne es nicht"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 396
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "\n\nEz nem .img, .img.gz, .img.xz, .zip vagy .7z f\u00e1jl, ez\u00e9rt nem tudom bet\u00f6lteni."

    const-string v2, "\n\nDas ist keine .img-, .img.gz-, .img.xz-, .zip- oder .7z-Datei, daher kann ich sie nicht laden."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 397
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Let\u00f6lt\u00e9s megszak\u00edtva."

    const-string v2, "Download abgebrochen."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 398
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Let\u00f6lt\u00e9s sikertelen"

    const-string v2, "Download fehlgeschlagen"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 399
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Nem siker\u00fclt el\u0151k\u00e9sz\u00edteni."

    const-string v2, "Konnte nicht vorbereitet werden."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 400
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Hiba"

    const-string v2, "Fehler"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 401
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "F\u00e1jl ellen\u0151rz\u00e9se..."

    const-string v2, "Datei wird gepr\u00fcft..."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 402
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "A f\u00e1jl nem t\u00f6lthet\u0151 be"

    const-string v2, "Die Datei kann nicht geladen werden"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 403
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Nincs root enged\u00e9ly?"

    const-string v2, "Keine Root-Berechtigung?"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 404
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Telep\u00edt\u00e9s indul..."

    const-string v2, "Installation startet..."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 405
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Telep\u00edt\u00e9s: "

    const-string v2, "Installiere: "

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 406
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "A rendszer bet\u00f6ltve. Nyomd meg az \u201eInd\u00edt\u00e1s az \u00faj rendszerbe\u201d gombot. Egy \u00fajabb \u00fajraind\u00edt\u00e1s visszahozza a mostanit."

    const-string v2, "Das System ist geladen. Dr\u00fccke \u201eIn das neue System starten\u201c. Ein weiterer Neustart bringt dein aktuelles System zur\u00fcck."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 407
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "A telep\u00edt\u00e9s nem siker\u00fclt"

    const-string v2, "Installation fehlgeschlagen"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 408
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Hibak\u00f3d: "

    const-string v2, "Fehlercode: "

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 409
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Nem kaptam root hozz\u00e1f\u00e9r\u00e9st."

    const-string v2, "Ich habe keinen Root-Zugriff erhalten."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 410
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Igen"

    const-string v2, "Ja"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 411
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Rendben"

    const-string v2, "OK"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 412
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Processzor: "

    const-string v2, "Prozessor: "

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 413
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Processzor"

    const-string v2, "Prozessor"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 414
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Modell"

    const-string v2, "Modell"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 415
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Dolgozom..."

    const-string v2, "Ich arbeite..."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 416
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Folyamatban"

    const-string v2, "In Bearbeitung"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 417
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Elk\u00e9sz\u00fclt"

    const-string v2, "Fertig"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 418
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Ez teljes OTA ROM (payload.bin). Ilyet a DSU nem tud bet\u00f6lteni, GSI kell."

    const-string v2, "Das ist eine vollst\u00e4ndige OTA-ROM (payload.bin). So etwas kann DSU nicht laden, es wird ein GSI ben\u00f6tigt."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 419
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Ebben a zipben nincs bet\u00f6lthet\u0151 rendszerk\u00e9p (system.img vagy GSI)."

    const-string v2, "In diesem Zip ist kein ladbares Systemabbild (system.img oder GSI)."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 420
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Csak .img, .img.gz, .img.xz, .zip vagy .7z j\u00f3."

    const-string v2, "Nur .img, .img.gz, .img.xz, .zip oder .7z funktionieren."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 421
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Ez nem rendszerk\u00e9p (se ext4, se erofs)."

    const-string v2, "Das ist kein Systemabbild (weder ext4 noch erofs)."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 422
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Nem tal\u00e1lom a csomagban, melyik k\u00e9sz\u00fcl\u00e9kre val\u00f3 (metadata). Biztons\u00e1gi okb\u00f3l nem t\u00f6lt\u00f6m be."

    const-string v2, "Ich finde im Paket nicht, f\u00fcr welches Ger\u00e4t es ist (Metadaten). Aus Sicherheitsgr\u00fcnden lade ich es nicht."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 423
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Ez a ROM m\u00e1sik k\u00e9sz\u00fcl\u00e9kre k\u00e9sz\u00fclt ("

    const-string v2, "Diese ROM ist f\u00fcr ein anderes Ger\u00e4t gemacht ("

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 424
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "), a te telefonod: "

    const-string v2, "), dein Telefon ist: "

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 425
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, ". Nem t\u00f6lt\u00f6m be, mert csak a saj\u00e1t k\u00e9sz\u00fcl\u00e9kedhez val\u00f3 ROM indulna el."

    const-string v2, ". Ich lade es nicht, denn nur eine ROM f\u00fcr dein eigenes Ger\u00e4t w\u00fcrde starten."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 426
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "A payload.bin t\u00f6m\u00f6r\u00edtett a zipben, ilyet nem tudok olvasni."

    const-string v2, "Die payload.bin ist im Zip komprimiert, das kann ich nicht lesen."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 427
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Ebben az OTA-ban nincs system part\u00edci\u00f3."

    const-string v2, "In dieser OTA gibt es keine System-Partition."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 428
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "A system part\u00edci\u00f3 nem ext4 \u00e9s nem erofs, nem tudom bet\u00f6lteni."

    const-string v2, "Die System-Partition ist weder ext4 noch erofs, ich kann sie nicht laden."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 429
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Ebben a 7z-ben nincs bet\u00f6lthet\u0151 rendszerk\u00e9p (system.img vagy GSI)."

    const-string v2, "In diesem 7z ist kein ladbares Systemabbild (system.img oder GSI)."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 430
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Megszak\u00edtva."

    const-string v2, "Abgebrochen."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 431
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "S\u00e9r\u00fclt payload."

    const-string v2, "Besch\u00e4digte Payload."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 432
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Ez nem payload.bin."

    const-string v2, "Das ist keine payload.bin."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 433
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Ez a payload verzi\u00f3 nem t\u00e1mogatott."

    const-string v2, "Diese Payload-Version wird nicht unterst\u00fctzt."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 434
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Ez az OTA ZSTD t\u00f6m\u00f6r\u00edt\u00e9st haszn\u00e1l, amit m\u00e9g nem ismerek."

    const-string v2, "Diese OTA verwendet ZSTD-Komprimierung, die ich noch nicht unterst\u00fctze."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 435
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Ez nem teljes OTA (k\u00fcl\u00f6nbs\u00e9gi friss\u00edt\u00e9s). Teljes csomag kell."

    const-string v2, "Das ist keine vollst\u00e4ndige OTA (Differenz-Update). Ein vollst\u00e4ndiges Paket wird ben\u00f6tigt."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 436
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "S\u00e9r\u00fclt payload (\u00e1tfed\u0151 blokkok)."

    const-string v2, "Besch\u00e4digte Payload (\u00fcberlappende Bl\u00f6cke)."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 437
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Ez nem 7z f\u00e1jl."

    const-string v2, "Das ist keine 7z-Datei."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 438
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "S\u00e9r\u00fclt 7z fejl\u00e9c."

    const-string v2, "Besch\u00e4digter 7z-Header."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 439
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "A 7z f\u00e1jl csonka."

    const-string v2, "Die 7z-Datei ist unvollst\u00e4ndig."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 440
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Nem t\u00e1mogatott 7z."

    const-string v2, "Nicht unterst\u00fctztes 7z."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 441
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Ez a 7z olyan t\u00f6m\u00f6r\u00edt\u00e9st haszn\u00e1l, amit nem ismerek."

    const-string v2, "Dieses 7z verwendet eine Komprimierung, die ich nicht unterst\u00fctze."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 442
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "S\u00e9r\u00fclt 7z."

    const-string v2, "Besch\u00e4digtes 7z."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 443
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Ez a 7z olyan t\u00f6m\u00f6r\u00edt\u00e9st haszn\u00e1l, amit nem ismerek. Csak LZMA, LZMA2 vagy t\u00e1rolt j\u00f3."

    const-string v2, "Dieses 7z verwendet eine Komprimierung, die ich nicht unterst\u00fctze. Nur LZMA, LZMA2 oder ungepackt funktionieren."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 444
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "S\u00e9r\u00fclt sparse k\u00e9p."

    const-string v2, "Besch\u00e4digtes Sparse-Abbild."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 445
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "A sparse k\u00e9p csonka."

    const-string v2, "Das Sparse-Abbild ist unvollst\u00e4ndig."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 446
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Nem siker\u00fclt megnyitni: "

    const-string v2, "Konnte nicht ge\u00f6ffnet werden: "

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 447
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "(nyers kiolvas\u00e1s: flash.locked="

    const-string v2, "(Rohwert: flash.locked="

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 448
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, ", verifiedbootstate="

    const-string v2, ", verifiedbootstate="

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 449
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, " \u2014 de root hozz\u00e1f\u00e9r\u00e9s csak nyitott bootloaderrel lehets\u00e9ges, teh\u00e1t val\u00f3j\u00e1ban nyitva van)"

    const-string v2, " \u2014 aber Root-Zugriff ist nur mit entsperrtem Bootloader m\u00f6glich, er ist also tats\u00e4chlich entsperrt)"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 450
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Parancsok"

    const-string v2, "Befehle"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 451
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Be\u00e1ll\u00edt\u00e1sok"

    const-string v2, "Einstellungen"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 452
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Az app \u00f6sszes parancsa"

    const-string v2, "Alle Befehle der App"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 453
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Ezeket a parancsokat haszn\u00e1lja az app a h\u00e1tt\u00e9rben. Koppints egy sorra, \u00e9s az app lefuttatja, majd ide \u00edrja az eredm\u00e9nyt."

    const-string v2, "Diese Befehle verwendet die App im Hintergrund. Tippe auf eine Zeile, die App f\u00fchrt sie aus und schreibt das Ergebnis hierher."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 454
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "K\u00e9sz\u00fcl\u00e9k-ellen\u0151rz\u00e9s (root, bootloader, part\u00edci\u00f3k, DSU, processzor)"

    const-string v2, "Ger\u00e4tepr\u00fcfung (Root, Bootloader, Partitionen, DSU, Prozessor)"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 455
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Bootloader-\u00e1llapot (AVB)"

    const-string v2, "Bootloader-Status (AVB)"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 456
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "DSU-\u00e1llapot lek\u00e9rdez\u00e9se"

    const-string v2, "DSU-Status abfragen"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 457
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "DSU napl\u00f3"

    const-string v2, "DSU-Protokoll"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 458
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Bet\u00f6lt\u00f6tt rendszer m\u00e9rete"

    const-string v2, "Gr\u00f6\u00dfe des geladenen Systems"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 459
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "A telefon-\u00fajraind\u00edt\u00e1st, az \u00faj rendszerbe ind\u00edt\u00e1st \u00e9s a t\u00f6rl\u00e9st a Rendszer f\u00fcl\u00f6n tal\u00e1lod, mert azok megv\u00e1ltoztatj\u00e1k a k\u00e9sz\u00fcl\u00e9ket, ez\u00e9rt meger\u0151s\u00edt\u00e9st k\u00e9rnek."

    const-string v2, "Den Neustart, das Starten in das neue System und das L\u00f6schen findest du im Tab \u201eSystem\u201c, weil sie das Ger\u00e4t ver\u00e4ndern und daher eine Best\u00e4tigung verlangen."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 460
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Koppints a futtat\u00e1shoz"

    const-string v2, "Zum Ausf\u00fchren tippen"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 461
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "(\u00fcres kimenet)"

    const-string v2, "(keine Ausgabe)"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 462
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Megjelen\u00e9s"

    const-string v2, "Aussehen"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 463
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "V\u00e1lassz kiemel\u0151sz\u00ednt az appnak."

    const-string v2, "W\u00e4hle eine Akzentfarbe f\u00fcr die App."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 464
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "T\u00e9ma"

    const-string v2, "Design"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 465
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Sz\u00fcrke"

    const-string v2, "Grau"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 466
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Fekete"

    const-string v2, "Schwarz"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 467
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "V\u00e1lassz t\u00e9m\u00e1t az appnak."

    const-string v2, "W\u00e4hle ein Design f\u00fcr die App."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 468
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Tov\u00e1bb"

    const-string v2, "Weiter"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 469
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Root aj\u00e1nlott, de nem k\u00f6telez\u0151. Root n\u00e9lk\u00fcl a telep\u00edt\u00e9shez egy ADB-parancs kell."

    const-string v2, "Root wird empfohlen, ist aber nicht zwingend. Ohne Root ben\u00f6tigt die Installation einen ADB-Befehl."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 470
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Parancsok eredm\u00e9nye"

    const-string v2, "Befehlsergebnisse"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 471
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Root sz\u00fcks\u00e9ges."

    const-string v2, "Root erforderlich."

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 472
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Nyelv"

    const-string v2, "Sprache"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 473
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Bevezet\u0151"

    const-string v2, "Einf\u00fchrung"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 474
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Bevezet\u0151 \u00fajran\u00e9z\u00e9se"

    const-string v2, "Einf\u00fchrung erneut ansehen"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 475
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "N\u00e9vjegy"

    const-string v2, "\u00dcber die App"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 476
    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    const-string v1, "Verzi\u00f3"

    const-string v2, "Version"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 477
    return-void
.end method

.method constructor <init>()V
    .registers 1

    .prologue
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static sys(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .prologue
    const/4 v2, 0x0

    .line 54
    if-eqz p0, :cond_17

    const-string v0, "en"

    sget-object v1, Lhu/sajat/osb/Tr;->lang:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    const-string v0, "de"

    sget-object v1, Lhu/sajat/osb/Tr;->lang:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    .line 64
    :cond_17
    return-object p0

    .line 55
    :cond_18
    const-string v0, "en"

    sget-object v1, Lhu/sajat/osb/Tr;->lang:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_63

    const/4 v0, 0x1

    .line 57
    :goto_23
    sget-object v3, Lhu/sajat/osb/Tr;->SYS:[[Ljava/lang/String;

    array-length v4, v3

    move v1, v2

    :goto_27
    if-ge v1, v4, :cond_50

    aget-object v5, v3, v1

    .line 58
    aget-object v6, v5, v2

    invoke-virtual {p0, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_65

    .line 59
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v3, v5, v0

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-object v3, v5, v2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 63
    :cond_50
    sget-object v3, Lhu/sajat/osb/Tr;->SYS_FRAG:[[Ljava/lang/String;

    array-length v4, v3

    move v1, v2

    :goto_54
    if-ge v1, v4, :cond_17

    aget-object v5, v3, v1

    aget-object v6, v5, v2

    aget-object v5, v5, v0

    invoke-virtual {p0, v6, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    add-int/lit8 v1, v1, 0x1

    goto :goto_54

    .line 55
    :cond_63
    const/4 v0, 0x2

    goto :goto_23

    .line 57
    :cond_65
    add-int/lit8 v1, v1, 0x1

    goto :goto_27
.end method

.method static t(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 12
    const-string v0, "en"

    sget-object v1, Lhu/sajat/osb/Tr;->lang:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    sget-object v0, Lhu/sajat/osb/Tr;->M:Ljava/util/HashMap;

    .line 13
    :goto_c
    if-nez v0, :cond_1e

    .line 15
    :cond_e
    :goto_e
    return-object p0

    .line 12
    :cond_f
    const-string v0, "de"

    sget-object v1, Lhu/sajat/osb/Tr;->lang:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    sget-object v0, Lhu/sajat/osb/Tr;->D:Ljava/util/HashMap;

    goto :goto_c

    :cond_1c
    const/4 v0, 0x0

    goto :goto_c

    .line 14
    :cond_1e
    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 15
    if-eqz v0, :cond_e

    move-object p0, v0

    goto :goto_e
.end method
