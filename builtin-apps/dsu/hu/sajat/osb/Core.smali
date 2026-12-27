.class public Lhu/sajat/osb/Core;
.super Ljava/lang/Object;
.source "Core.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhu/sajat/osb/Core$Progress;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static varargs at([BI[I)Z
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 275
    move v0, v1

    :goto_2
    array-length v2, p2

    if-ge v0, v2, :cond_13

    add-int v2, p1, v0

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    aget v3, p2, v0

    if-eq v2, v3, :cond_10

    .line 276
    :goto_f
    return v1

    .line 275
    :cond_10
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 276
    :cond_13
    const/4 v1, 0x1

    goto :goto_f
.end method

.method private static candidate(Ljava/lang/String;)Z
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 259
    const/16 v1, 0x2f

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 260
    const-string v2, ".img"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2a

    const-string v2, ".img.gz"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2a

    const-string v2, ".img.xz"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2a

    .line 261
    :cond_29
    :goto_29
    return v0

    :cond_2a
    const-string v2, "(vendor|product|system_ext|odm|userdata|vbmeta|boot|init_boot|vendor_boot|recovery|cache|metadata|dtbo|persist|super)([_.].*)?"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_29

    const/4 v0, 0x1

    goto :goto_29
.end method

.method public static command(Ljava/lang/String;JJ)Ljava/lang/String;
    .registers 8

    .prologue
    .line 283
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "am start-activity -n com.android.dynsystem/com.android.dynsystem.VerificationActivity -a android.os.image.action.START_INSTALL -d "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "file:///storage/emulated/0/Download/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 285
    invoke-static {v1}, Lhu/sajat/osb/Core;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " --el KEY_SYSTEM_SIZE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " --el KEY_USERDATA_SIZE "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 283
    return-object v0
.end method

.method public static convert(Ljava/io/InputStream;Ljava/lang/String;Ljava/io/OutputStream;Lhu/sajat/osb/Core$Progress;)J
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 35
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    .line 36
    const/4 v1, 0x0

    .line 37
    const/16 v3, 0x1000

    new-array v4, v3, [B

    .line 39
    const-string v3, ".zip"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6e

    .line 41
    new-instance v5, Ljava/util/zip/ZipInputStream;

    invoke-direct {v5, p0}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    move v2, v0

    move v3, v0

    .line 44
    :cond_19
    :goto_19
    if-nez v1, :cond_51

    invoke-virtual {v5}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v6

    if-eqz v6, :cond_51

    .line 45
    invoke-virtual {v6}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v7, "payload.bin"

    invoke-virtual {v0, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2f

    const/4 v0, 0x1

    move v2, v0

    .line 46
    :cond_2f
    invoke-virtual {v6}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lhu/sajat/osb/Core;->candidate(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 47
    invoke-virtual {v6}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lhu/sajat/osb/Core;->unpack(Ljava/io/InputStream;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 48
    invoke-static {v0, v4}, Lhu/sajat/osb/Core;->fill(Ljava/io/InputStream;[B)I

    move-result v3

    .line 49
    invoke-static {v4, v3}, Lhu/sajat/osb/Core;->system([BI)Z

    move-result v6

    if-eqz v6, :cond_ac

    :goto_4f
    move-object v1, v0

    .line 50
    goto :goto_19

    .line 51
    :cond_51
    if-nez v1, :cond_68

    new-instance v1, Ljava/io/IOException;

    if-eqz v2, :cond_61

    .line 52
    const-string v0, "Ez teljes OTA ROM (payload.bin). Ilyet a DSU nem tud bet\u00f6lteni, GSI kell."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 53
    :goto_5d
    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_61
    const-string v0, "Ebben a zipben nincs bet\u00f6lthet\u0151 rendszerk\u00e9p (system.img vagy GSI)."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5d

    :cond_68
    move v0, v3

    .line 62
    :cond_69
    invoke-static {v1, v4, v0, p2, p3}, Lhu/sajat/osb/Core;->pump(Ljava/io/InputStream;[BILjava/io/OutputStream;Lhu/sajat/osb/Core$Progress;)J

    move-result-wide v0

    return-wide v0

    .line 55
    :cond_6e
    const-string v0, ".img"

    invoke-virtual {v2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_92

    const-string v0, ".gz"

    invoke-virtual {v2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_92

    const-string v0, ".xz"

    invoke-virtual {v2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_92

    .line 56
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Csak .img, .img.gz, .img.xz, .zip vagy .7z j\u00f3."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 57
    :cond_92
    invoke-static {p0, v2}, Lhu/sajat/osb/Core;->unpack(Ljava/io/InputStream;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 58
    invoke-static {v1, v4}, Lhu/sajat/osb/Core;->fill(Ljava/io/InputStream;[B)I

    move-result v0

    .line 59
    invoke-static {v4, v0}, Lhu/sajat/osb/Core;->system([BI)Z

    move-result v2

    if-nez v2, :cond_69

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Ez nem rendszerk\u00e9p (se ext4, se erofs)."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_ac
    move-object v0, v1

    goto :goto_4f
.end method

.method public static convert7z(Ljava/nio/channels/SeekableByteChannel;Ljava/io/OutputStream;Lhu/sajat/osb/Core$Progress;)J
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 167
    new-instance v2, Lhu/sajat/osb/SevenZ;

    invoke-direct {v2, p0}, Lhu/sajat/osb/SevenZ;-><init>(Ljava/nio/channels/SeekableByteChannel;)V

    .line 168
    const/4 v0, 0x0

    .line 169
    const/16 v1, 0x1000

    new-array v3, v1, [B

    .line 170
    iget-object v1, v2, Lhu/sajat/osb/SevenZ;->entries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v1, v0

    :cond_11
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lhu/sajat/osb/SevenZ$Entry;

    .line 171
    iget-object v5, v0, Lhu/sajat/osb/SevenZ$Entry;->name:Ljava/lang/String;

    const-string v6, "payload.bin"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_28

    const/4 v1, 0x1

    .line 172
    :cond_28
    iget-object v5, v0, Lhu/sajat/osb/SevenZ$Entry;->name:Ljava/lang/String;

    invoke-static {v5}, Lhu/sajat/osb/Core;->candidate(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_11

    .line 173
    invoke-virtual {v2, v0}, Lhu/sajat/osb/SevenZ;->open(Lhu/sajat/osb/SevenZ$Entry;)Ljava/io/InputStream;

    move-result-object v5

    iget-object v0, v0, Lhu/sajat/osb/SevenZ$Entry;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lhu/sajat/osb/Core;->unpack(Ljava/io/InputStream;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 174
    invoke-static {v0, v3}, Lhu/sajat/osb/Core;->fill(Ljava/io/InputStream;[B)I

    move-result v5

    .line 175
    invoke-static {v3, v5}, Lhu/sajat/osb/Core;->system([BI)Z

    move-result v6

    if-eqz v6, :cond_11

    invoke-static {v0, v3, v5, p1, p2}, Lhu/sajat/osb/Core;->pump(Ljava/io/InputStream;[BILjava/io/OutputStream;Lhu/sajat/osb/Core$Progress;)J

    move-result-wide v0

    return-wide v0

    .line 177
    :cond_4d
    new-instance v2, Ljava/io/IOException;

    if-eqz v1, :cond_5b

    .line 178
    const-string v0, "Ez teljes OTA ROM (payload.bin). Ilyet a DSU nem tud bet\u00f6lteni, GSI kell."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 179
    :goto_57
    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_5b
    const-string v0, "Ebben a 7z-ben nincs bet\u00f6lthet\u0151 rendszerk\u00e9p (system.img vagy GSI)."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_57
.end method

.method public static convertZip(Ljava/nio/channels/SeekableByteChannel;Ljava/util/Collection;Ljava/io/OutputStream;Lhu/sajat/osb/Core$Progress;)J
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/channels/SeekableByteChannel;",
            "Ljava/util/Collection",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/io/OutputStream;",
            "Lhu/sajat/osb/Core$Progress;",
            ")J"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 131
    new-instance v2, Lhu/sajat/osb/ZipIdx;

    invoke-direct {v2, p0}, Lhu/sajat/osb/ZipIdx;-><init>(Ljava/nio/channels/SeekableByteChannel;)V

    .line 132
    const-string v0, "payload.bin"

    invoke-virtual {v2, v0}, Lhu/sajat/osb/ZipIdx;->find(Ljava/lang/String;)Lhu/sajat/osb/ZipIdx$E;

    move-result-object v3

    .line 133
    const/16 v0, 0x1000

    new-array v4, v0, [B

    .line 134
    if-eqz v3, :cond_111

    .line 135
    invoke-static {v2}, Lhu/sajat/osb/Core;->zipDevices(Lhu/sajat/osb/ZipIdx;)Ljava/util/List;

    move-result-object v5

    .line 136
    if-nez v5, :cond_23

    .line 137
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Nem tal\u00e1lom a csomagban, melyik k\u00e9sz\u00fcl\u00e9kre val\u00f3 (metadata). Biztons\u00e1gi okb\u00f3l nem t\u00f6lt\u00f6m be."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 138
    :cond_23
    const/4 v0, 0x0

    .line 139
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move v1, v0

    :goto_29
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3e

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15e

    const/4 v0, 0x1

    :goto_3c
    move v1, v0

    goto :goto_29

    .line 140
    :cond_3e
    if-nez v1, :cond_c5

    .line 141
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 142
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_4e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6d

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_6a

    const-string v1, ", "

    :goto_62
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4e

    :cond_6a
    const-string v1, ""

    goto :goto_62

    .line 143
    :cond_6d
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_71
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_90

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_8d

    const-string v1, ", "

    :goto_85
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_71

    :cond_8d
    const-string v1, ""

    goto :goto_85

    .line 144
    :cond_90
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Ez a ROM m\u00e1sik k\u00e9sz\u00fcl\u00e9kre k\u00e9sz\u00fclt ("

    invoke-static {v4}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "), a te telefonod: "

    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ". Nem t\u00f6lt\u00f6m be, mert csak a saj\u00e1t k\u00e9sz\u00fcl\u00e9kedhez val\u00f3 ROM indulna el."

    .line 145
    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 147
    :cond_c5
    iget v0, v3, Lhu/sajat/osb/ZipIdx$E;->method:I

    if-eqz v0, :cond_d5

    new-instance v0, Ljava/io/IOException;

    const-string v1, "A payload.bin t\u00f6m\u00f6r\u00edtett a zipben, ilyet nem tudok olvasni."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 148
    :cond_d5
    new-instance v0, Lhu/sajat/osb/Payload;

    invoke-virtual {v2, v3}, Lhu/sajat/osb/ZipIdx;->dataStart(Lhu/sajat/osb/ZipIdx$E;)J

    move-result-wide v2

    invoke-direct {v0, p0, v2, v3}, Lhu/sajat/osb/Payload;-><init>(Ljava/nio/channels/SeekableByteChannel;J)V

    .line 149
    const-string v1, "system"

    invoke-virtual {v0, v1}, Lhu/sajat/osb/Payload;->find(Ljava/lang/String;)Lhu/sajat/osb/Payload$Part;

    move-result-object v1

    .line 150
    if-nez v1, :cond_f2

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Ebben az OTA-ban nincs system part\u00edci\u00f3."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 151
    :cond_f2
    invoke-virtual {v0, v1}, Lhu/sajat/osb/Payload;->open(Lhu/sajat/osb/Payload$Part;)Ljava/io/InputStream;

    move-result-object v0

    .line 152
    invoke-static {v0, v4}, Lhu/sajat/osb/Core;->fill(Ljava/io/InputStream;[B)I

    move-result v1

    .line 153
    invoke-static {v4, v1}, Lhu/sajat/osb/Core;->system([BI)Z

    move-result v2

    if-nez v2, :cond_10c

    new-instance v0, Ljava/io/IOException;

    const-string v1, "A system part\u00edci\u00f3 nem ext4 \u00e9s nem erofs, nem tudom bet\u00f6lteni."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 154
    :cond_10c
    invoke-static {v0, v4, v1, p2, p3}, Lhu/sajat/osb/Core;->pump(Ljava/io/InputStream;[BILjava/io/OutputStream;Lhu/sajat/osb/Core$Progress;)J

    move-result-wide v0

    .line 160
    :goto_110
    return-wide v0

    .line 156
    :cond_111
    iget-object v0, v2, Lhu/sajat/osb/ZipIdx;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_117
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_152

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lhu/sajat/osb/ZipIdx$E;

    .line 157
    iget-object v3, v0, Lhu/sajat/osb/ZipIdx$E;->name:Ljava/lang/String;

    const-string v5, "/"

    invoke-virtual {v3, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_117

    iget-object v3, v0, Lhu/sajat/osb/ZipIdx$E;->name:Ljava/lang/String;

    invoke-static {v3}, Lhu/sajat/osb/Core;->candidate(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_117

    .line 158
    invoke-virtual {v2, v0}, Lhu/sajat/osb/ZipIdx;->stream(Lhu/sajat/osb/ZipIdx$E;)Ljava/io/InputStream;

    move-result-object v3

    iget-object v0, v0, Lhu/sajat/osb/ZipIdx$E;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lhu/sajat/osb/Core;->unpack(Ljava/io/InputStream;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 159
    invoke-static {v0, v4}, Lhu/sajat/osb/Core;->fill(Ljava/io/InputStream;[B)I

    move-result v3

    .line 160
    invoke-static {v4, v3}, Lhu/sajat/osb/Core;->system([BI)Z

    move-result v5

    if-eqz v5, :cond_117

    invoke-static {v0, v4, v3, p2, p3}, Lhu/sajat/osb/Core;->pump(Ljava/io/InputStream;[BILjava/io/OutputStream;Lhu/sajat/osb/Core$Progress;)J

    move-result-wide v0

    goto :goto_110

    .line 162
    :cond_152
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Ebben a zipben nincs bet\u00f6lthet\u0151 rendszerk\u00e9p (system.img vagy GSI)."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_15e
    move v0, v1

    goto/16 :goto_3c
.end method

.method private static fill(Ljava/io/InputStream;[B)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 269
    const/4 v0, 0x0

    .line 270
    :goto_1
    array-length v1, p1

    if-ge v0, v1, :cond_e

    array-length v1, p1

    sub-int/2addr v1, v0

    invoke-virtual {p0, p1, v0, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    if-lez v1, :cond_e

    add-int/2addr v0, v1

    goto :goto_1

    .line 271
    :cond_e
    return v0
.end method

.method public static path(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 22
    const-string v1, "raw:/"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_f

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 27
    :cond_e
    :goto_e
    return-object v0

    .line 23
    :cond_f
    const-string v1, "com.android.externalstorage.documents"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 24
    const/16 v1, 0x3a

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 25
    if-ltz v1, :cond_e

    const-string v2, ".."

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_e

    .line 26
    const/4 v0, 0x0

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 27
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "primary"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4e

    const-string v0, "/storage/emulated/0/"

    :goto_3b
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_e

    :cond_4e
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/storage/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3b
.end method

.method public static progress(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 16
    const-string v0, "^(.*?)\\s*(\\d{1,3})%"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 17
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_40

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_3f
    return-object v0

    :cond_40
    const/4 v0, 0x0

    goto :goto_3f
.end method

.method private static pump(Ljava/io/InputStream;[BILjava/io/OutputStream;Lhu/sajat/osb/Core$Progress;)J
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 183
    new-instance v14, Lhu/sajat/osb/Core$1;

    new-instance v2, Ljava/io/BufferedOutputStream;

    const/high16 v3, 0x100000

    move-object/from16 v0, p3

    invoke-direct {v2, v0, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    const/high16 v3, 0x100000

    invoke-direct {v14, v2, v3}, Lhu/sajat/osb/Core$1;-><init>(Ljava/io/OutputStream;I)V

    .line 186
    const/4 v2, 0x0

    move-object/from16 v0, p1

    move/from16 v1, p2

    invoke-virtual {v14, v0, v2, v1}, Ljava/util/zip/GZIPOutputStream;->write([BII)V

    .line 187
    move/from16 v0, p2

    int-to-long v10, v0

    const-wide/16 v12, 0x0

    .line 191
    new-instance v3, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v2, 0x6

    invoke-direct {v3, v2}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    .line 192
    new-instance v5, Ljava/util/concurrent/ArrayBlockingQueue;

    const/16 v2, 0x8

    invoke-direct {v5, v2}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    .line 193
    const/4 v2, 0x0

    :goto_2b
    const/4 v4, 0x6

    if-ge v2, v4, :cond_38

    const/high16 v4, 0x100000

    new-array v4, v4, [B

    invoke-virtual {v3, v4}, Ljava/util/concurrent/ArrayBlockingQueue;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_2b

    .line 195
    :cond_38
    const/4 v2, 0x1

    new-array v7, v2, [Ljava/lang/Throwable;

    const/4 v2, 0x0

    const/4 v4, 0x0

    aput-object v4, v7, v2

    .line 196
    const/4 v2, 0x1

    new-array v6, v2, [Z

    const/4 v2, 0x0

    const/4 v4, 0x0

    aput-boolean v4, v6, v2

    .line 197
    new-instance v2, Lhu/sajat/osb/Core$2;

    move-object/from16 v4, p0

    invoke-direct/range {v2 .. v7}, Lhu/sajat/osb/Core$2;-><init>(Ljava/util/concurrent/ArrayBlockingQueue;Ljava/io/InputStream;Ljava/util/concurrent/ArrayBlockingQueue;[Z[Ljava/lang/Throwable;)V

    .line 215
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 216
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 219
    :goto_54
    :try_start_54
    invoke-virtual {v5}, Ljava/util/concurrent/ArrayBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/Object;

    .line 220
    const/4 v8, 0x0

    aget-object v8, v4, v8

    check-cast v8, [B

    .line 221
    const/4 v9, 0x1

    aget-object v4, v4, v9

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I
    :try_end_67
    .catch Ljava/lang/InterruptedException; {:try_start_54 .. :try_end_67} :catch_9b
    .catch Ljava/io/IOException; {:try_start_54 .. :try_end_67} :catch_a8

    move-result v4

    .line 222
    if-nez v8, :cond_7c

    .line 238
    const/4 v2, 0x0

    aget-object v2, v7, v2

    if-eqz v2, :cond_be

    .line 239
    const/4 v2, 0x0

    aget-object v2, v7, v2

    instance-of v2, v2, Ljava/io/IOException;

    if-eqz v2, :cond_b1

    const/4 v2, 0x0

    aget-object v2, v7, v2

    check-cast v2, Ljava/io/IOException;

    throw v2

    .line 223
    :cond_7c
    const/4 v9, 0x0

    :try_start_7d
    invoke-virtual {v14, v8, v9, v4}, Ljava/util/zip/GZIPOutputStream;->write([BII)V

    .line 224
    int-to-long v0, v4

    move-wide/from16 v16, v0

    add-long v10, v10, v16

    .line 225
    invoke-virtual {v3, v8}, Ljava/util/concurrent/ArrayBlockingQueue;->put(Ljava/lang/Object;)V

    .line 226
    if-eqz p4, :cond_c5

    sub-long v8, v10, v12

    const-wide/32 v16, 0x4000000

    cmp-long v4, v8, v16

    if-ltz v4, :cond_c5

    .line 228
    move-object/from16 v0, p4

    invoke-interface {v0, v10, v11}, Lhu/sajat/osb/Core$Progress;->done(J)V
    :try_end_98
    .catch Ljava/lang/InterruptedException; {:try_start_7d .. :try_end_98} :catch_9b
    .catch Ljava/io/IOException; {:try_start_7d .. :try_end_98} :catch_a8

    move-wide v8, v10

    :goto_99
    move-wide v12, v8

    .line 230
    goto :goto_54

    .line 231
    :catch_9b
    move-exception v2

    .line 232
    new-instance v2, Ljava/io/IOException;

    const-string v3, "Megszak\u00edtva."

    invoke-static {v3}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 233
    :catch_a8
    move-exception v3

    .line 234
    const/4 v4, 0x0

    const/4 v5, 0x1

    aput-boolean v5, v6, v4

    .line 235
    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    .line 236
    throw v3

    .line 240
    :cond_b1
    new-instance v2, Ljava/io/IOException;

    const/4 v3, 0x0

    aget-object v3, v7, v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 242
    :cond_be
    invoke-virtual {v14}, Ljava/util/zip/GZIPOutputStream;->finish()V

    .line 243
    invoke-virtual {v14}, Ljava/util/zip/GZIPOutputStream;->flush()V

    .line 244
    return-wide v10

    :cond_c5
    move-wide v8, v12

    goto :goto_99
.end method

.method public static quote(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'"

    const-string v2, "\'\\\'\'"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static system([BI)Z
    .registers 4

    .prologue
    .line 265
    const/16 v0, 0x43a

    if-le p1, v0, :cond_12

    const/16 v0, 0x438

    const/4 v1, 0x2

    new-array v1, v1, [I

    fill-array-data v1, :array_28

    invoke-static {p0, v0, v1}, Lhu/sajat/osb/Core;->at([BI[I)Z

    move-result v0

    if-nez v0, :cond_24

    :cond_12
    const/16 v0, 0x404

    if-le p1, v0, :cond_26

    const/16 v0, 0x400

    const/4 v1, 0x4

    new-array v1, v1, [I

    fill-array-data v1, :array_30

    invoke-static {p0, v0, v1}, Lhu/sajat/osb/Core;->at([BI[I)Z

    move-result v0

    if-eqz v0, :cond_26

    :cond_24
    const/4 v0, 0x1

    :goto_25
    return v0

    :cond_26
    const/4 v0, 0x0

    goto :goto_25

    :array_28
    .array-data 4
        0x53
        0xef
    .end array-data

    :array_30
    .array-data 4
        0xe2
        0xe1
        0xf5
        0xe0
    .end array-data
.end method

.method private static unpack(Ljava/io/InputStream;Ljava/lang/String;)Ljava/io/InputStream;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x4

    .line 249
    const-string v0, ".gz"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_33

    new-instance v0, Ljava/util/zip/GZIPInputStream;

    const/high16 v1, 0x10000

    invoke-direct {v0, p0, v1}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;I)V

    move-object p0, v0

    .line 251
    :cond_12
    :goto_12
    new-instance v1, Ljava/io/PushbackInputStream;

    invoke-direct {v1, p0, v3}, Ljava/io/PushbackInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 252
    new-array v0, v3, [B

    .line 253
    invoke-static {v1, v0}, Lhu/sajat/osb/Core;->fill(Ljava/io/InputStream;[B)I

    move-result v2

    .line 254
    invoke-virtual {v1, v0, v4, v2}, Ljava/io/PushbackInputStream;->unread([BII)V

    .line 255
    if-ne v2, v3, :cond_42

    new-array v2, v3, [I

    fill-array-data v2, :array_44

    invoke-static {v0, v4, v2}, Lhu/sajat/osb/Core;->at([BI[I)Z

    move-result v0

    if-eqz v0, :cond_42

    new-instance v0, Lhu/sajat/osb/Sparse;

    invoke-direct {v0, v1}, Lhu/sajat/osb/Sparse;-><init>(Ljava/io/InputStream;)V

    :goto_32
    return-object v0

    .line 250
    :cond_33
    const-string v0, ".xz"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    new-instance v0, Lorg/tukaani/xz/XZInputStream;

    invoke-direct {v0, p0}, Lorg/tukaani/xz/XZInputStream;-><init>(Ljava/io/InputStream;)V

    move-object p0, v0

    goto :goto_12

    :cond_42
    move-object v0, v1

    .line 255
    goto :goto_32

    :array_44
    .array-data 4
        0x3a
        0xff
        0x26
        0xed
    .end array-data
.end method

.method public static usable(Ljava/lang/String;)Z
    .registers 3

    .prologue
    .line 10
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 11
    const-string v1, ".img"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_34

    const-string v1, ".img.gz"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_34

    const-string v1, ".img.xz"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_34

    const-string v1, ".raw.gz"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_34

    const-string v1, ".zip"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_34

    const-string v1, ".7z"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_36

    :cond_34
    const/4 v0, 0x1

    :goto_35
    return v0

    :cond_36
    const/4 v0, 0x0

    goto :goto_35
.end method

.method private static varint([B[I)J
    .registers 10

    .prologue
    const/4 v1, 0x0

    .line 116
    const-wide/16 v2, 0x0

    move v0, v1

    .line 119
    :goto_4
    aget v4, p1, v1

    add-int/lit8 v5, v4, 0x1

    aput v5, p1, v1

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    .line 120
    and-int/lit8 v5, v4, 0x7f

    int-to-long v6, v5

    shl-long/2addr v6, v0

    or-long/2addr v2, v6

    .line 121
    and-int/lit16 v4, v4, 0x80

    if-nez v4, :cond_18

    return-wide v2

    .line 122
    :cond_18
    add-int/lit8 v0, v0, 0x7

    .line 123
    goto :goto_4
.end method

.method static zipDevices(Lhu/sajat/osb/ZipIdx;)Ljava/util/List;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lhu/sajat/osb/ZipIdx;",
            ")",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 67
    const-string v0, "META-INF/com/android/metadata"

    invoke-virtual {p0, v0}, Lhu/sajat/osb/ZipIdx;->find(Ljava/lang/String;)Lhu/sajat/osb/ZipIdx$E;

    move-result-object v0

    .line 68
    if-eqz v0, :cond_66

    .line 69
    new-instance v1, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lhu/sajat/osb/ZipIdx;->bytes(Lhu/sajat/osb/ZipIdx$E;)[B

    move-result-object v0

    const-string v2, "UTF-8"

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    const-string v0, "\n"

    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    const/4 v0, 0x0

    move v2, v0

    :goto_1c
    if-ge v2, v4, :cond_66

    aget-object v0, v3, v2

    .line 70
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 71
    const-string v0, "pre-device="

    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_62

    .line 72
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 73
    const/16 v5, 0xb

    invoke-virtual {v1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v5, ","

    invoke-virtual {v1, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    array-length v6, v5

    const/4 v1, 0x0

    :goto_3f
    if-ge v1, v6, :cond_5b

    aget-object v7, v5, v1

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_58

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_58
    add-int/lit8 v1, v1, 0x1

    goto :goto_3f

    .line 74
    :cond_5b
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_62

    .line 112
    :goto_61
    return-object v0

    .line 69
    :cond_62
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_1c

    .line 78
    :cond_66
    const-string v0, "META-INF/com/android/metadata.pb"

    invoke-virtual {p0, v0}, Lhu/sajat/osb/ZipIdx;->find(Ljava/lang/String;)Lhu/sajat/osb/ZipIdx$E;

    move-result-object v0

    .line 79
    if-eqz v0, :cond_102

    .line 80
    invoke-virtual {p0, v0}, Lhu/sajat/osb/ZipIdx;->bytes(Lhu/sajat/osb/ZipIdx$E;)[B

    move-result-object v2

    .line 81
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 82
    const/4 v0, 0x1

    new-array v3, v0, [I

    const/4 v0, 0x0

    const/4 v4, 0x0

    aput v4, v3, v0

    .line 83
    :goto_7e
    const/4 v0, 0x0

    aget v0, v3, v0

    array-length v4, v2

    if-ge v0, v4, :cond_f9

    .line 84
    invoke-static {v2, v3}, Lhu/sajat/osb/Core;->varint([B[I)J

    move-result-wide v4

    .line 85
    const-wide/16 v6, 0x7

    and-long/2addr v6, v4

    long-to-int v0, v6

    const/4 v6, 0x3

    ushr-long/2addr v4, v6

    long-to-int v4, v4

    .line 86
    const/4 v5, 0x2

    if-ne v0, v5, :cond_f3

    .line 87
    invoke-static {v2, v3}, Lhu/sajat/osb/Core;->varint([B[I)J

    move-result-wide v6

    long-to-int v5, v6

    .line 88
    const/4 v0, 0x7

    if-ne v4, v0, :cond_ec

    .line 89
    const/4 v0, 0x0

    aget v0, v3, v0

    const/4 v4, 0x0

    aget v4, v3, v4

    add-int/2addr v4, v5

    .line 90
    :goto_a1
    if-ge v0, v4, :cond_ec

    .line 91
    const/4 v6, 0x1

    new-array v6, v6, [I

    const/4 v7, 0x0

    aput v0, v6, v7

    .line 92
    invoke-static {v2, v6}, Lhu/sajat/osb/Core;->varint([B[I)J

    move-result-wide v8

    .line 93
    const/4 v0, 0x0

    aget v0, v6, v0

    .line 94
    const-wide/16 v10, 0x7

    and-long/2addr v10, v8

    const-wide/16 v12, 0x2

    cmp-long v7, v10, v12

    if-nez v7, :cond_d9

    .line 95
    invoke-static {v2, v6}, Lhu/sajat/osb/Core;->varint([B[I)J

    move-result-wide v10

    long-to-int v0, v10

    .line 96
    const/4 v7, 0x0

    aget v6, v6, v7

    .line 97
    const/4 v7, 0x3

    ushr-long/2addr v8, v7

    const-wide/16 v10, 0x1

    cmp-long v7, v8, v10

    if-nez v7, :cond_d7

    new-instance v7, Ljava/lang/String;

    const-string v8, "UTF-8"

    invoke-direct {v7, v2, v6, v0, v8}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 98
    :cond_d7
    add-int/2addr v0, v6

    .line 99
    goto :goto_a1

    :cond_d9
    const-wide/16 v10, 0x7

    and-long/2addr v8, v10

    const-wide/16 v10, 0x0

    cmp-long v7, v8, v10

    if-nez v7, :cond_ec

    .line 100
    const/4 v7, 0x0

    aput v0, v6, v7

    .line 101
    invoke-static {v2, v6}, Lhu/sajat/osb/Core;->varint([B[I)J

    .line 102
    const/4 v0, 0x0

    aget v0, v6, v0

    goto :goto_a1

    .line 106
    :cond_ec
    const/4 v0, 0x0

    aget v4, v3, v0

    add-int/2addr v4, v5

    aput v4, v3, v0

    goto :goto_7e

    .line 107
    :cond_f3
    if-nez v0, :cond_f9

    invoke-static {v2, v3}, Lhu/sajat/osb/Core;->varint([B[I)J

    goto :goto_7e

    .line 110
    :cond_f9
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_102

    move-object v0, v1

    goto/16 :goto_61

    .line 112
    :cond_102
    const/4 v0, 0x0

    goto/16 :goto_61
.end method
