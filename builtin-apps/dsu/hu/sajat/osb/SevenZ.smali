.class Lhu/sajat/osb/SevenZ;
.super Ljava/lang/Object;
.source "SevenZ.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhu/sajat/osb/SevenZ$Folder;,
        Lhu/sajat/osb/SevenZ$Entry;,
        Lhu/sajat/osb/SevenZ$Seg;
    }
.end annotation


# instance fields
.field private b:[B

.field private final ch:Ljava/nio/channels/SeekableByteChannel;

.field final entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lhu/sajat/osb/SevenZ$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private folderCrc:[Z

.field private folders:[Lhu/sajat/osb/SevenZ$Folder;

.field private p:I

.field private packPos:J

.field private packSizes:[J

.field private subCount:[J

.field private subSizes:[J


# direct methods
.method constructor <init>(Ljava/nio/channels/SeekableByteChannel;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const-wide/16 v4, 0x0

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-array v0, v6, [J

    iput-object v0, p0, Lhu/sajat/osb/SevenZ;->packSizes:[J

    .line 31
    new-array v0, v6, [Lhu/sajat/osb/SevenZ$Folder;

    iput-object v0, p0, Lhu/sajat/osb/SevenZ;->folders:[Lhu/sajat/osb/SevenZ$Folder;

    .line 32
    new-array v0, v6, [J

    iput-object v0, p0, Lhu/sajat/osb/SevenZ;->subCount:[J

    .line 33
    new-array v0, v6, [J

    iput-object v0, p0, Lhu/sajat/osb/SevenZ;->subSizes:[J

    .line 34
    new-array v0, v6, [Z

    iput-object v0, p0, Lhu/sajat/osb/SevenZ;->folderCrc:[Z

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lhu/sajat/osb/SevenZ;->entries:Ljava/util/List;

    .line 42
    iput-object p1, p0, Lhu/sajat/osb/SevenZ;->ch:Ljava/nio/channels/SeekableByteChannel;

    .line 43
    const/16 v0, 0x20

    invoke-direct {p0, v4, v5, v0}, Lhu/sajat/osb/SevenZ;->read(JI)[B

    move-result-object v0

    .line 44
    aget-byte v1, v0, v6

    const/16 v2, 0x37

    if-ne v1, v2, :cond_5a

    aget-byte v1, v0, v7

    const/16 v2, 0x7a

    if-ne v1, v2, :cond_5a

    const/4 v1, 0x2

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    const/16 v2, 0xbc

    if-ne v1, v2, :cond_5a

    const/4 v1, 0x3

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    const/16 v2, 0xaf

    if-ne v1, v2, :cond_5a

    const/4 v1, 0x4

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    const/16 v2, 0x27

    if-ne v1, v2, :cond_5a

    const/4 v1, 0x5

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    const/16 v2, 0x1c

    if-eq v1, v2, :cond_66

    .line 45
    :cond_5a
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Ez nem 7z f\u00e1jl."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 46
    :cond_66
    iput-object v0, p0, Lhu/sajat/osb/SevenZ;->b:[B

    .line 47
    const/16 v0, 0xc

    iput v0, p0, Lhu/sajat/osb/SevenZ;->p:I

    .line 48
    invoke-direct {p0}, Lhu/sajat/osb/SevenZ;->u64()J

    move-result-wide v0

    invoke-direct {p0}, Lhu/sajat/osb/SevenZ;->u64()J

    move-result-wide v2

    .line 49
    cmp-long v4, v2, v4

    if-nez v4, :cond_79

    .line 68
    :goto_78
    return-void

    .line 50
    :cond_79
    const-wide/32 v4, 0x10000000

    cmp-long v4, v2, v4

    if-lez v4, :cond_8c

    new-instance v0, Ljava/io/IOException;

    const-string v1, "S\u00e9r\u00fclt 7z fejl\u00e9c."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 51
    :cond_8c
    const-wide/16 v4, 0x20

    add-long/2addr v0, v4

    long-to-int v2, v2

    invoke-direct {p0, v0, v1, v2}, Lhu/sajat/osb/SevenZ;->read(JI)[B

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/osb/SevenZ;->b:[B

    .line 52
    iput v6, p0, Lhu/sajat/osb/SevenZ;->p:I

    .line 54
    :goto_98
    iget-object v0, p0, Lhu/sajat/osb/SevenZ;->b:[B

    iget v1, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lhu/sajat/osb/SevenZ;->p:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    .line 55
    const/16 v1, 0x17

    if-ne v0, v1, :cond_e1

    .line 56
    invoke-direct {p0}, Lhu/sajat/osb/SevenZ;->readStreams()V

    .line 57
    iget-object v0, p0, Lhu/sajat/osb/SevenZ;->folders:[Lhu/sajat/osb/SevenZ$Folder;

    array-length v0, v0

    if-ge v0, v7, :cond_bc

    new-instance v0, Ljava/io/IOException;

    const-string v1, "S\u00e9r\u00fclt 7z fejl\u00e9c."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 58
    :cond_bc
    invoke-direct {p0, v6}, Lhu/sajat/osb/SevenZ;->open(I)Ljava/io/InputStream;

    move-result-object v0

    .line 59
    iget-object v1, p0, Lhu/sajat/osb/SevenZ;->folders:[Lhu/sajat/osb/SevenZ$Folder;

    aget-object v1, v1, v6

    iget-wide v2, v1, Lhu/sajat/osb/SevenZ$Folder;->unpack:J

    long-to-int v1, v2

    new-array v1, v1, [B

    .line 60
    new-instance v2, Ljava/io/DataInputStream;

    invoke-direct {v2, v0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v2, v1}, Ljava/io/DataInputStream;->readFully([B)V

    .line 61
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 62
    iput-object v1, p0, Lhu/sajat/osb/SevenZ;->b:[B

    .line 63
    iput v6, p0, Lhu/sajat/osb/SevenZ;->p:I

    .line 64
    new-array v0, v6, [J

    iput-object v0, p0, Lhu/sajat/osb/SevenZ;->packSizes:[J

    .line 65
    new-array v0, v6, [Lhu/sajat/osb/SevenZ$Folder;

    iput-object v0, p0, Lhu/sajat/osb/SevenZ;->folders:[Lhu/sajat/osb/SevenZ$Folder;

    goto :goto_98

    .line 66
    :cond_e1
    if-ne v0, v7, :cond_e7

    .line 67
    invoke-direct {p0}, Lhu/sajat/osb/SevenZ;->header()V

    goto :goto_78

    .line 69
    :cond_e7
    new-instance v0, Ljava/io/IOException;

    const-string v1, "S\u00e9r\u00fclt 7z fejl\u00e9c."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static synthetic access$100(Lhu/sajat/osb/SevenZ;)Ljava/nio/channels/SeekableByteChannel;
    .registers 2

    .prologue
    .line 12
    iget-object v0, p0, Lhu/sajat/osb/SevenZ;->ch:Ljava/nio/channels/SeekableByteChannel;

    return-object v0
.end method

.method private bits(I)[Z
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 99
    new-array v5, p1, [Z

    move v4, v1

    move v0, v1

    move v3, v1

    .line 101
    :goto_6
    if-ge v4, p1, :cond_28

    .line 102
    if-nez v0, :cond_29

    .line 103
    iget-object v0, p0, Lhu/sajat/osb/SevenZ;->b:[B

    iget v2, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lhu/sajat/osb/SevenZ;->p:I

    aget-byte v0, v0, v2

    and-int/lit16 v3, v0, 0xff

    .line 104
    const/16 v0, 0x80

    move v2, v0

    .line 106
    :goto_19
    and-int v0, v3, v2

    if-eqz v0, :cond_26

    const/4 v0, 0x1

    :goto_1e
    aput-boolean v0, v5, v4

    .line 107
    shr-int/lit8 v0, v2, 0x1

    .line 101
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto :goto_6

    :cond_26
    move v0, v1

    .line 106
    goto :goto_1e

    .line 109
    :cond_28
    return-object v5

    :cond_29
    move v2, v0

    goto :goto_19
.end method

.method private coder(Lhu/sajat/osb/SevenZ$Folder;ILjava/io/InputStream;)Ljava/io/InputStream;
    .registers 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 312
    .line 313
    const/4 v4, 0x0

    move-object/from16 v5, p3

    :goto_3
    move-object/from16 v0, p1

    iget-object v6, v0, Lhu/sajat/osb/SevenZ$Folder;->bindIn:[I

    array-length v6, v6

    if-ge v4, v6, :cond_27

    move-object/from16 v0, p1

    iget-object v6, v0, Lhu/sajat/osb/SevenZ$Folder;->bindIn:[I

    aget v6, v6, v4

    move/from16 v0, p2

    if-ne v6, v0, :cond_24

    move-object/from16 v0, p1

    iget-object v5, v0, Lhu/sajat/osb/SevenZ$Folder;->bindOut:[I

    aget v5, v5, v4

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    invoke-direct {v0, v1, v5, v2}, Lhu/sajat/osb/SevenZ;->coder(Lhu/sajat/osb/SevenZ$Folder;ILjava/io/InputStream;)Ljava/io/InputStream;

    move-result-object v5

    :cond_24
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 314
    :cond_27
    move-object/from16 v0, p1

    iget-object v4, v0, Lhu/sajat/osb/SevenZ$Folder;->id:[J

    aget-wide v8, v4, p2

    .line 315
    move-object/from16 v0, p1

    iget-object v4, v0, Lhu/sajat/osb/SevenZ$Folder;->props:[[B

    aget-object v10, v4, p2

    .line 316
    move-object/from16 v0, p1

    iget-object v4, v0, Lhu/sajat/osb/SevenZ$Folder;->outSize:[J

    aget-wide v6, v4, p2

    .line 317
    const-wide/16 v12, 0x1000

    const-wide/32 v14, 0x40000000

    const-wide/16 v16, 0xfff

    add-long v16, v16, v6

    const-wide/16 v18, -0x1000

    and-long v16, v16, v18

    invoke-static/range {v14 .. v17}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v14

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12

    long-to-int v11, v12

    .line 318
    const-wide/16 v12, 0x0

    cmp-long v4, v8, v12

    if-nez v4, :cond_56

    .line 336
    :goto_55
    return-object v5

    .line 319
    :cond_56
    const-wide/16 v12, 0x21

    cmp-long v4, v8, v12

    if-nez v4, :cond_89

    .line 320
    array-length v4, v10

    if-lez v4, :cond_7a

    const/4 v4, 0x0

    aget-byte v4, v10, v4

    and-int/lit16 v4, v4, 0xff

    .line 321
    :goto_64
    const/16 v6, 0x28

    if-lt v4, v6, :cond_7d

    const-wide v6, 0xffffffffL

    .line 322
    :goto_6d
    new-instance v4, Lorg/tukaani/xz/LZMA2InputStream;

    int-to-long v8, v11

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-int v6, v6

    invoke-direct {v4, v5, v6}, Lorg/tukaani/xz/LZMA2InputStream;-><init>(Ljava/io/InputStream;I)V

    move-object v5, v4

    goto :goto_55

    .line 320
    :cond_7a
    const/16 v4, 0x18

    goto :goto_64

    .line 321
    :cond_7d
    const-wide/16 v6, 0x2

    and-int/lit8 v8, v4, 0x1

    int-to-long v8, v8

    or-long/2addr v6, v8

    div-int/lit8 v4, v4, 0x2

    add-int/lit8 v4, v4, 0xb

    shl-long/2addr v6, v4

    goto :goto_6d

    .line 324
    :cond_89
    const-wide/32 v12, 0x30101

    cmp-long v4, v8, v12

    if-nez v4, :cond_d9

    .line 325
    array-length v4, v10

    const/4 v8, 0x5

    if-ge v4, v8, :cond_a0

    new-instance v4, Ljava/io/IOException;

    const-string v5, "S\u00e9r\u00fclt 7z."

    invoke-static {v5}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 326
    :cond_a0
    const/4 v4, 0x1

    aget-byte v4, v10, v4

    int-to-long v8, v4

    const-wide/16 v12, 0xff

    and-long/2addr v8, v12

    const/4 v4, 0x2

    aget-byte v4, v10, v4

    int-to-long v12, v4

    const-wide/16 v14, 0xff

    and-long/2addr v12, v14

    const/16 v4, 0x8

    shl-long/2addr v12, v4

    or-long/2addr v8, v12

    const/4 v4, 0x3

    aget-byte v4, v10, v4

    int-to-long v12, v4

    const-wide/16 v14, 0xff

    and-long/2addr v12, v14

    const/16 v4, 0x10

    shl-long/2addr v12, v4

    or-long/2addr v8, v12

    const/4 v4, 0x4

    aget-byte v4, v10, v4

    int-to-long v12, v4

    const-wide/16 v14, 0xff

    and-long/2addr v12, v14

    const/16 v4, 0x18

    shl-long/2addr v12, v4

    or-long/2addr v12, v8

    .line 327
    new-instance v4, Lorg/tukaani/xz/LZMAInputStream;

    const/4 v8, 0x0

    aget-byte v8, v10, v8

    int-to-long v10, v11

    invoke-static {v12, v13, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    long-to-int v9, v10

    invoke-direct/range {v4 .. v9}, Lorg/tukaani/xz/LZMAInputStream;-><init>(Ljava/io/InputStream;JBI)V

    move-object v5, v4

    goto/16 :goto_55

    .line 329
    :cond_d9
    const/4 v4, 0x0

    .line 330
    const-wide/32 v6, 0x3030103

    cmp-long v6, v8, v6

    if-eqz v6, :cond_e7

    const-wide/16 v6, 0x4

    cmp-long v6, v8, v6

    if-nez v6, :cond_f4

    :cond_e7
    new-instance v4, Lorg/tukaani/xz/X86Options;

    invoke-direct {v4}, Lorg/tukaani/xz/X86Options;-><init>()V

    .line 336
    :cond_ec
    :goto_ec
    if-eqz v4, :cond_153

    invoke-virtual {v4, v5}, Lorg/tukaani/xz/FilterOptions;->getInputStream(Ljava/io/InputStream;)Ljava/io/InputStream;

    move-result-object v5

    goto/16 :goto_55

    .line 331
    :cond_f4
    const-wide/32 v6, 0x3030205

    cmp-long v6, v8, v6

    if-eqz v6, :cond_101

    const-wide/16 v6, 0x5

    cmp-long v6, v8, v6

    if-nez v6, :cond_107

    :cond_101
    new-instance v4, Lorg/tukaani/xz/PowerPCOptions;

    invoke-direct {v4}, Lorg/tukaani/xz/PowerPCOptions;-><init>()V

    goto :goto_ec

    .line 332
    :cond_107
    const-wide/32 v6, 0x3030401

    cmp-long v6, v8, v6

    if-eqz v6, :cond_114

    const-wide/16 v6, 0x6

    cmp-long v6, v8, v6

    if-nez v6, :cond_11a

    :cond_114
    new-instance v4, Lorg/tukaani/xz/IA64Options;

    invoke-direct {v4}, Lorg/tukaani/xz/IA64Options;-><init>()V

    goto :goto_ec

    .line 333
    :cond_11a
    const-wide/32 v6, 0x3030501

    cmp-long v6, v8, v6

    if-eqz v6, :cond_127

    const-wide/16 v6, 0x7

    cmp-long v6, v8, v6

    if-nez v6, :cond_12d

    :cond_127
    new-instance v4, Lorg/tukaani/xz/ARMOptions;

    invoke-direct {v4}, Lorg/tukaani/xz/ARMOptions;-><init>()V

    goto :goto_ec

    .line 334
    :cond_12d
    const-wide/32 v6, 0x3030701

    cmp-long v6, v8, v6

    if-eqz v6, :cond_13a

    const-wide/16 v6, 0x8

    cmp-long v6, v8, v6

    if-nez v6, :cond_140

    :cond_13a
    new-instance v4, Lorg/tukaani/xz/ARMThumbOptions;

    invoke-direct {v4}, Lorg/tukaani/xz/ARMThumbOptions;-><init>()V

    goto :goto_ec

    .line 335
    :cond_140
    const-wide/32 v6, 0x3030805

    cmp-long v6, v8, v6

    if-eqz v6, :cond_14d

    const-wide/16 v6, 0x9

    cmp-long v6, v8, v6

    if-nez v6, :cond_ec

    :cond_14d
    new-instance v4, Lorg/tukaani/xz/SPARCOptions;

    invoke-direct {v4}, Lorg/tukaani/xz/SPARCOptions;-><init>()V

    goto :goto_ec

    .line 337
    :cond_153
    new-instance v4, Ljava/io/IOException;

    const-string v5, "Ez a 7z olyan t\u00f6m\u00f6r\u00edt\u00e9st haszn\u00e1l, amit nem ismerek. Csak LZMA, LZMA2 vagy t\u00e1rolt j\u00f3."

    invoke-static {v5}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4
.end method

.method private definedBits(I)[Z
    .registers 5

    .prologue
    .line 113
    iget-object v0, p0, Lhu/sajat/osb/SevenZ;->b:[B

    iget v1, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lhu/sajat/osb/SevenZ;->p:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    .line 114
    if-eqz v0, :cond_15

    .line 115
    new-array v0, p1, [Z

    .line 116
    const/4 v1, 0x1

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([ZZ)V

    .line 119
    :goto_14
    return-object v0

    :cond_15
    invoke-direct {p0, p1}, Lhu/sajat/osb/SevenZ;->bits(I)[Z

    move-result-object v0

    goto :goto_14
.end method

.method private files()V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 259
    invoke-direct {p0}, Lhu/sajat/osb/SevenZ;->num()J

    move-result-wide v0

    long-to-int v10, v0

    .line 260
    new-array v0, v10, [Z

    .line 261
    new-array v11, v10, [Ljava/lang/String;

    .line 263
    :goto_9
    iget-object v1, p0, Lhu/sajat/osb/SevenZ;->b:[B

    iget v2, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lhu/sajat/osb/SevenZ;->p:I

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    .line 264
    if-nez v1, :cond_2c

    .line 280
    const/4 v4, 0x0

    const/4 v1, 0x0

    const/4 v8, 0x0

    .line 281
    const-wide/16 v2, 0x0

    .line 282
    const/4 v5, 0x0

    move v9, v5

    :goto_1e
    if-ge v9, v10, :cond_9e

    .line 283
    aget-boolean v5, v0, v9

    if-eqz v5, :cond_89

    move v5, v8

    move v6, v1

    .line 282
    :goto_26
    add-int/lit8 v7, v9, 0x1

    move v9, v7

    move v8, v5

    move v1, v6

    goto :goto_1e

    .line 265
    :cond_2c
    invoke-direct {p0}, Lhu/sajat/osb/SevenZ;->num()J

    move-result-wide v2

    long-to-int v2, v2

    .line 266
    iget v3, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/2addr v2, v3

    .line 267
    const/16 v3, 0xe

    if-ne v1, v3, :cond_3f

    invoke-direct {p0, v10}, Lhu/sajat/osb/SevenZ;->bits(I)[Z

    move-result-object v0

    .line 277
    :cond_3c
    iput v2, p0, Lhu/sajat/osb/SevenZ;->p:I

    goto :goto_9

    .line 268
    :cond_3f
    const/16 v3, 0x11

    if-ne v1, v3, :cond_3c

    .line 269
    iget v1, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lhu/sajat/osb/SevenZ;->p:I

    .line 270
    const/4 v1, 0x0

    :goto_4a
    if-ge v1, v10, :cond_3c

    .line 271
    iget v3, p0, Lhu/sajat/osb/SevenZ;->p:I

    .line 272
    :goto_4e
    iget-object v4, p0, Lhu/sajat/osb/SevenZ;->b:[B

    iget v5, p0, Lhu/sajat/osb/SevenZ;->p:I

    aget-byte v4, v4, v5

    if-nez v4, :cond_60

    iget-object v4, p0, Lhu/sajat/osb/SevenZ;->b:[B

    iget v5, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/lit8 v5, v5, 0x1

    aget-byte v4, v4, v5

    if-eqz v4, :cond_67

    :cond_60
    iget v4, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/lit8 v4, v4, 0x2

    iput v4, p0, Lhu/sajat/osb/SevenZ;->p:I

    goto :goto_4e

    .line 273
    :cond_67
    new-instance v4, Ljava/lang/String;

    iget-object v5, p0, Lhu/sajat/osb/SevenZ;->b:[B

    iget v6, p0, Lhu/sajat/osb/SevenZ;->p:I

    sub-int/2addr v6, v3

    const-string v7, "UTF-16LE"

    invoke-direct {v4, v5, v3, v6, v7}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    aput-object v4, v11, v1

    .line 274
    iget v3, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/lit8 v3, v3, 0x2

    iput v3, p0, Lhu/sajat/osb/SevenZ;->p:I

    .line 270
    add-int/lit8 v1, v1, 0x1

    goto :goto_4a

    .line 284
    :cond_7e
    const-wide/16 v6, 0x1

    :goto_80
    cmp-long v5, v12, v6

    if-ltz v5, :cond_99

    .line 285
    add-int/lit8 v4, v4, 0x1

    .line 286
    const/4 v1, 0x0

    .line 287
    const-wide/16 v2, 0x0

    .line 284
    :cond_89
    iget-object v5, p0, Lhu/sajat/osb/SevenZ;->folders:[Lhu/sajat/osb/SevenZ$Folder;

    array-length v5, v5

    if-ge v4, v5, :cond_99

    int-to-long v12, v1

    iget-object v5, p0, Lhu/sajat/osb/SevenZ;->subCount:[J

    array-length v5, v5

    if-le v5, v4, :cond_7e

    iget-object v5, p0, Lhu/sajat/osb/SevenZ;->subCount:[J

    aget-wide v6, v5, v4

    goto :goto_80

    .line 289
    :cond_99
    iget-object v5, p0, Lhu/sajat/osb/SevenZ;->folders:[Lhu/sajat/osb/SevenZ$Folder;

    array-length v5, v5

    if-lt v4, v5, :cond_9f

    .line 300
    :cond_9e
    return-void

    .line 290
    :cond_9f
    new-instance v12, Lhu/sajat/osb/SevenZ$Entry;

    invoke-direct {v12}, Lhu/sajat/osb/SevenZ$Entry;-><init>()V

    .line 291
    aget-object v5, v11, v9

    if-nez v5, :cond_ca

    const-string v5, ""

    :goto_aa
    iput-object v5, v12, Lhu/sajat/osb/SevenZ$Entry;->name:Ljava/lang/String;

    .line 292
    iput v4, v12, Lhu/sajat/osb/SevenZ$Entry;->folder:I

    .line 293
    iput-wide v2, v12, Lhu/sajat/osb/SevenZ$Entry;->offset:J

    .line 294
    iget-object v5, p0, Lhu/sajat/osb/SevenZ;->subSizes:[J

    array-length v5, v5

    if-le v5, v8, :cond_cd

    iget-object v5, p0, Lhu/sajat/osb/SevenZ;->subSizes:[J

    aget-wide v6, v5, v8

    :goto_b9
    iput-wide v6, v12, Lhu/sajat/osb/SevenZ$Entry;->size:J

    .line 295
    iget-wide v6, v12, Lhu/sajat/osb/SevenZ$Entry;->size:J

    add-long/2addr v2, v6

    .line 296
    add-int/lit8 v6, v1, 0x1

    .line 297
    add-int/lit8 v1, v8, 0x1

    .line 298
    iget-object v5, p0, Lhu/sajat/osb/SevenZ;->entries:Ljava/util/List;

    invoke-interface {v5, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v5, v1

    goto/16 :goto_26

    .line 291
    :cond_ca
    aget-object v5, v11, v9

    goto :goto_aa

    .line 294
    :cond_cd
    iget-object v5, p0, Lhu/sajat/osb/SevenZ;->folders:[Lhu/sajat/osb/SevenZ$Folder;

    aget-object v5, v5, v4

    iget-wide v6, v5, Lhu/sajat/osb/SevenZ$Folder;->unpack:J

    goto :goto_b9
.end method

.method private folder()Lhu/sajat/osb/SevenZ$Folder;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const-wide/16 v12, 0x1

    const/4 v10, 0x1

    const/4 v1, 0x0

    .line 189
    new-instance v3, Lhu/sajat/osb/SevenZ$Folder;

    const/4 v0, 0x0

    invoke-direct {v3, v0}, Lhu/sajat/osb/SevenZ$Folder;-><init>(Lhu/sajat/osb/SevenZ$1;)V

    .line 190
    invoke-direct {p0}, Lhu/sajat/osb/SevenZ;->num()J

    move-result-wide v4

    long-to-int v0, v4

    iput v0, v3, Lhu/sajat/osb/SevenZ$Folder;->coders:I

    .line 191
    iget v0, v3, Lhu/sajat/osb/SevenZ$Folder;->coders:I

    if-lt v0, v10, :cond_1a

    iget v0, v3, Lhu/sajat/osb/SevenZ$Folder;->coders:I

    const/4 v2, 0x4

    if-le v0, v2, :cond_26

    :cond_1a
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Nem t\u00e1mogatott 7z."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 192
    :cond_26
    iget v0, v3, Lhu/sajat/osb/SevenZ$Folder;->coders:I

    new-array v0, v0, [J

    iput-object v0, v3, Lhu/sajat/osb/SevenZ$Folder;->id:[J

    .line 193
    iget v0, v3, Lhu/sajat/osb/SevenZ$Folder;->coders:I

    new-array v0, v0, [[B

    iput-object v0, v3, Lhu/sajat/osb/SevenZ$Folder;->props:[[B

    move v0, v1

    .line 194
    :goto_33
    iget v2, v3, Lhu/sajat/osb/SevenZ$Folder;->coders:I

    if-ge v0, v2, :cond_aa

    .line 195
    iget-object v2, p0, Lhu/sajat/osb/SevenZ;->b:[B

    iget v4, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lhu/sajat/osb/SevenZ;->p:I

    aget-byte v2, v2, v4

    and-int/lit16 v6, v2, 0xff

    .line 196
    const-wide/16 v4, 0x0

    move v2, v1

    .line 197
    :goto_46
    and-int/lit8 v7, v6, 0xf

    if-ge v2, v7, :cond_5e

    const/16 v7, 0x8

    shl-long/2addr v4, v7

    iget-object v7, p0, Lhu/sajat/osb/SevenZ;->b:[B

    iget v8, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/lit8 v9, v8, 0x1

    iput v9, p0, Lhu/sajat/osb/SevenZ;->p:I

    aget-byte v7, v7, v8

    and-int/lit16 v7, v7, 0xff

    int-to-long v8, v7

    or-long/2addr v4, v8

    add-int/lit8 v2, v2, 0x1

    goto :goto_46

    .line 198
    :cond_5e
    iget-object v2, v3, Lhu/sajat/osb/SevenZ$Folder;->id:[J

    aput-wide v4, v2, v0

    .line 199
    and-int/lit8 v2, v6, 0x10

    if-eqz v2, :cond_82

    .line 200
    invoke-direct {p0}, Lhu/sajat/osb/SevenZ;->num()J

    move-result-wide v4

    invoke-direct {p0}, Lhu/sajat/osb/SevenZ;->num()J

    move-result-wide v8

    .line 201
    cmp-long v2, v4, v12

    if-nez v2, :cond_76

    cmp-long v2, v8, v12

    if-eqz v2, :cond_82

    :cond_76
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Ez a 7z olyan t\u00f6m\u00f6r\u00edt\u00e9st haszn\u00e1l, amit nem ismerek."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 203
    :cond_82
    iget-object v2, v3, Lhu/sajat/osb/SevenZ$Folder;->props:[[B

    new-array v4, v1, [B

    aput-object v4, v2, v0

    .line 204
    and-int/lit8 v2, v6, 0x20

    if-eqz v2, :cond_a7

    .line 205
    invoke-direct {p0}, Lhu/sajat/osb/SevenZ;->num()J

    move-result-wide v4

    long-to-int v2, v4

    .line 206
    iget-object v4, v3, Lhu/sajat/osb/SevenZ$Folder;->props:[[B

    new-array v5, v2, [B

    aput-object v5, v4, v0

    .line 207
    iget-object v4, p0, Lhu/sajat/osb/SevenZ;->b:[B

    iget v5, p0, Lhu/sajat/osb/SevenZ;->p:I

    iget-object v6, v3, Lhu/sajat/osb/SevenZ$Folder;->props:[[B

    aget-object v6, v6, v0

    invoke-static {v4, v5, v6, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 208
    iget v4, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/2addr v2, v4

    iput v2, p0, Lhu/sajat/osb/SevenZ;->p:I

    .line 194
    :cond_a7
    add-int/lit8 v0, v0, 0x1

    goto :goto_33

    .line 211
    :cond_aa
    iget v0, v3, Lhu/sajat/osb/SevenZ$Folder;->coders:I

    add-int/lit8 v2, v0, -0x1

    .line 212
    new-array v0, v2, [I

    iput-object v0, v3, Lhu/sajat/osb/SevenZ$Folder;->bindIn:[I

    .line 213
    new-array v0, v2, [I

    iput-object v0, v3, Lhu/sajat/osb/SevenZ$Folder;->bindOut:[I

    .line 214
    iget v0, v3, Lhu/sajat/osb/SevenZ$Folder;->coders:I

    new-array v4, v0, [Z

    move v0, v1

    .line 215
    :goto_bb
    if-ge v0, v2, :cond_d8

    .line 216
    iget-object v5, v3, Lhu/sajat/osb/SevenZ$Folder;->bindIn:[I

    invoke-direct {p0}, Lhu/sajat/osb/SevenZ;->num()J

    move-result-wide v6

    long-to-int v6, v6

    aput v6, v5, v0

    .line 217
    iget-object v5, v3, Lhu/sajat/osb/SevenZ$Folder;->bindOut:[I

    invoke-direct {p0}, Lhu/sajat/osb/SevenZ;->num()J

    move-result-wide v6

    long-to-int v6, v6

    aput v6, v5, v0

    .line 218
    iget-object v5, v3, Lhu/sajat/osb/SevenZ$Folder;->bindOut:[I

    aget v5, v5, v0

    aput-boolean v10, v4, v5

    .line 215
    add-int/lit8 v0, v0, 0x1

    goto :goto_bb

    .line 220
    :cond_d8
    iget v0, v3, Lhu/sajat/osb/SevenZ$Folder;->coders:I

    sub-int/2addr v0, v2

    if-eq v0, v10, :cond_e9

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Ez a 7z olyan t\u00f6m\u00f6r\u00edt\u00e9st haszn\u00e1l, amit nem ismerek."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 221
    :cond_e9
    :goto_e9
    iget v0, v3, Lhu/sajat/osb/SevenZ$Folder;->coders:I

    if-ge v1, v0, :cond_f6

    aget-boolean v0, v4, v1

    if-nez v0, :cond_f3

    iput v1, v3, Lhu/sajat/osb/SevenZ$Folder;->last:I

    :cond_f3
    add-int/lit8 v1, v1, 0x1

    goto :goto_e9

    .line 222
    :cond_f6
    return-object v3
.end method

.method private header()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 129
    :cond_0
    :goto_0
    iget-object v0, p0, Lhu/sajat/osb/SevenZ;->b:[B

    iget v1, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lhu/sajat/osb/SevenZ;->p:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    .line 130
    if-nez v0, :cond_f

    .line 141
    :goto_e
    return-void

    .line 131
    :cond_f
    const/4 v1, 0x2

    if-ne v0, v1, :cond_2b

    .line 133
    :goto_12
    iget-object v0, p0, Lhu/sajat/osb/SevenZ;->b:[B

    iget v1, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lhu/sajat/osb/SevenZ;->p:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    .line 134
    if-eqz v0, :cond_0

    .line 135
    iget v0, p0, Lhu/sajat/osb/SevenZ;->p:I

    invoke-direct {p0}, Lhu/sajat/osb/SevenZ;->num()J

    move-result-wide v2

    long-to-int v1, v2

    add-int/2addr v0, v1

    iput v0, p0, Lhu/sajat/osb/SevenZ;->p:I

    goto :goto_12

    .line 137
    :cond_2b
    const/4 v1, 0x3

    if-ne v0, v1, :cond_32

    invoke-direct {p0}, Lhu/sajat/osb/SevenZ;->readStreams()V

    goto :goto_0

    .line 138
    :cond_32
    const/4 v1, 0x4

    if-ne v0, v1, :cond_39

    invoke-direct {p0}, Lhu/sajat/osb/SevenZ;->readStreams()V

    goto :goto_0

    .line 139
    :cond_39
    const/4 v1, 0x5

    if-ne v0, v1, :cond_40

    .line 140
    invoke-direct {p0}, Lhu/sajat/osb/SevenZ;->files()V

    goto :goto_e

    .line 142
    :cond_40
    new-instance v0, Ljava/io/IOException;

    const-string v1, "S\u00e9r\u00fclt 7z fejl\u00e9c."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private num()J
    .registers 9

    .prologue
    .line 88
    iget-object v0, p0, Lhu/sajat/osb/SevenZ;->b:[B

    iget v1, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lhu/sajat/osb/SevenZ;->p:I

    aget-byte v0, v0, v1

    and-int/lit16 v4, v0, 0xff

    const/16 v3, 0x80

    .line 89
    const-wide/16 v0, 0x0

    .line 90
    const/4 v2, 0x0

    :goto_11
    const/16 v5, 0x8

    if-ge v2, v5, :cond_22

    .line 91
    and-int v5, v4, v3

    if-nez v5, :cond_23

    add-int/lit8 v3, v3, -0x1

    and-int/2addr v3, v4

    int-to-long v4, v3

    mul-int/lit8 v2, v2, 0x8

    shl-long v2, v4, v2

    or-long/2addr v0, v2

    .line 95
    :cond_22
    return-wide v0

    .line 92
    :cond_23
    iget-object v5, p0, Lhu/sajat/osb/SevenZ;->b:[B

    iget v6, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/lit8 v7, v6, 0x1

    iput v7, p0, Lhu/sajat/osb/SevenZ;->p:I

    aget-byte v5, v5, v6

    and-int/lit16 v5, v5, 0xff

    int-to-long v6, v5

    mul-int/lit8 v5, v2, 0x8

    shl-long/2addr v6, v5

    or-long/2addr v0, v6

    .line 93
    shr-int/lit8 v3, v3, 0x1

    .line 90
    add-int/lit8 v2, v2, 0x1

    goto :goto_11
.end method

.method private open(I)Ljava/io/InputStream;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 304
    iget-object v0, p0, Lhu/sajat/osb/SevenZ;->folders:[Lhu/sajat/osb/SevenZ$Folder;

    aget-object v6, v0, p1

    .line 305
    const-wide/16 v0, 0x20

    iget-wide v2, p0, Lhu/sajat/osb/SevenZ;->packPos:J

    add-long/2addr v2, v0

    .line 306
    const/4 v0, 0x0

    :goto_a
    if-ge v0, p1, :cond_14

    iget-object v1, p0, Lhu/sajat/osb/SevenZ;->packSizes:[J

    aget-wide v4, v1, v0

    add-long/2addr v2, v4

    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    .line 307
    :cond_14
    new-instance v7, Ljava/io/BufferedInputStream;

    new-instance v0, Lhu/sajat/osb/SevenZ$Seg;

    iget-object v1, p0, Lhu/sajat/osb/SevenZ;->packSizes:[J

    aget-wide v4, v1, p1

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lhu/sajat/osb/SevenZ$Seg;-><init>(Lhu/sajat/osb/SevenZ;JJ)V

    const/high16 v1, 0x100000

    invoke-direct {v7, v0, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 308
    iget v0, v6, Lhu/sajat/osb/SevenZ$Folder;->last:I

    invoke-direct {p0, v6, v0, v7}, Lhu/sajat/osb/SevenZ;->coder(Lhu/sajat/osb/SevenZ$Folder;ILjava/io/InputStream;)Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

.method private read(JI)[B
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 74
    new-array v0, p3, [B

    .line 75
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 76
    iget-object v2, p0, Lhu/sajat/osb/SevenZ;->ch:Ljava/nio/channels/SeekableByteChannel;

    invoke-interface {v2, p1, p2}, Ljava/nio/channels/SeekableByteChannel;->position(J)Ljava/nio/channels/SeekableByteChannel;

    .line 77
    :cond_b
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v2

    if-eqz v2, :cond_25

    iget-object v2, p0, Lhu/sajat/osb/SevenZ;->ch:Ljava/nio/channels/SeekableByteChannel;

    invoke-interface {v2, v1}, Ljava/nio/channels/SeekableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v2

    if-gez v2, :cond_b

    new-instance v0, Ljava/io/IOException;

    const-string v1, "A 7z f\u00e1jl csonka."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 78
    :cond_25
    return-object v0
.end method

.method private readStreams()V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/16 v8, 0xa

    const/4 v1, 0x0

    .line 148
    :cond_3
    :goto_3
    iget-object v0, p0, Lhu/sajat/osb/SevenZ;->b:[B

    iget v2, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lhu/sajat/osb/SevenZ;->p:I

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    .line 149
    if-nez v0, :cond_12

    return-void

    .line 150
    :cond_12
    const/4 v2, 0x6

    if-ne v0, v2, :cond_56

    .line 151
    invoke-direct {p0}, Lhu/sajat/osb/SevenZ;->num()J

    move-result-wide v2

    iput-wide v2, p0, Lhu/sajat/osb/SevenZ;->packPos:J

    .line 152
    invoke-direct {p0}, Lhu/sajat/osb/SevenZ;->num()J

    move-result-wide v2

    long-to-int v2, v2

    .line 153
    new-array v0, v2, [J

    iput-object v0, p0, Lhu/sajat/osb/SevenZ;->packSizes:[J

    .line 155
    :cond_24
    :goto_24
    iget-object v0, p0, Lhu/sajat/osb/SevenZ;->b:[B

    iget v3, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lhu/sajat/osb/SevenZ;->p:I

    aget-byte v0, v0, v3

    and-int/lit16 v0, v0, 0xff

    .line 156
    if-eqz v0, :cond_3

    .line 157
    const/16 v3, 0x9

    if-ne v0, v3, :cond_44

    move v0, v1

    :goto_37
    if-ge v0, v2, :cond_24

    iget-object v3, p0, Lhu/sajat/osb/SevenZ;->packSizes:[J

    invoke-direct {p0}, Lhu/sajat/osb/SevenZ;->num()J

    move-result-wide v4

    aput-wide v4, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_37

    .line 158
    :cond_44
    if-ne v0, v8, :cond_4a

    invoke-direct {p0, v2}, Lhu/sajat/osb/SevenZ;->skipDigests(I)V

    goto :goto_24

    .line 159
    :cond_4a
    new-instance v0, Ljava/io/IOException;

    const-string v1, "S\u00e9r\u00fclt 7z fejl\u00e9c."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 161
    :cond_56
    const/4 v2, 0x7

    if-ne v0, v2, :cond_106

    .line 162
    iget-object v0, p0, Lhu/sajat/osb/SevenZ;->b:[B

    iget v2, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lhu/sajat/osb/SevenZ;->p:I

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    const/16 v2, 0xb

    if-eq v0, v2, :cond_75

    new-instance v0, Ljava/io/IOException;

    const-string v1, "S\u00e9r\u00fclt 7z fejl\u00e9c."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 163
    :cond_75
    invoke-direct {p0}, Lhu/sajat/osb/SevenZ;->num()J

    move-result-wide v2

    long-to-int v3, v2

    .line 164
    iget-object v0, p0, Lhu/sajat/osb/SevenZ;->b:[B

    iget v2, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/lit8 v4, v2, 0x1

    iput v4, p0, Lhu/sajat/osb/SevenZ;->p:I

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    if-eqz v0, :cond_94

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Nem t\u00e1mogatott 7z."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 165
    :cond_94
    new-array v0, v3, [Lhu/sajat/osb/SevenZ$Folder;

    iput-object v0, p0, Lhu/sajat/osb/SevenZ;->folders:[Lhu/sajat/osb/SevenZ$Folder;

    move v0, v1

    .line 166
    :goto_99
    if-ge v0, v3, :cond_a8

    iget-object v2, p0, Lhu/sajat/osb/SevenZ;->folders:[Lhu/sajat/osb/SevenZ$Folder;

    invoke-direct {p0}, Lhu/sajat/osb/SevenZ;->folder()Lhu/sajat/osb/SevenZ$Folder;

    move-result-object v4

    aput-object v4, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_99

    .line 180
    :cond_a6
    iput-object v2, p0, Lhu/sajat/osb/SevenZ;->folderCrc:[Z

    .line 168
    :cond_a8
    iget-object v0, p0, Lhu/sajat/osb/SevenZ;->b:[B

    iget v2, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/lit8 v4, v2, 0x1

    iput v4, p0, Lhu/sajat/osb/SevenZ;->p:I

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    .line 169
    if-eqz v0, :cond_3

    .line 170
    const/16 v2, 0xc

    if-ne v0, v2, :cond_e3

    move v2, v1

    .line 171
    :goto_bb
    if-ge v2, v3, :cond_a8

    .line 172
    iget-object v0, p0, Lhu/sajat/osb/SevenZ;->folders:[Lhu/sajat/osb/SevenZ$Folder;

    aget-object v4, v0, v2

    .line 173
    iget v0, v4, Lhu/sajat/osb/SevenZ$Folder;->coders:I

    new-array v0, v0, [J

    iput-object v0, v4, Lhu/sajat/osb/SevenZ$Folder;->outSize:[J

    move v0, v1

    .line 174
    :goto_c8
    iget v5, v4, Lhu/sajat/osb/SevenZ$Folder;->coders:I

    if-ge v0, v5, :cond_d7

    iget-object v5, v4, Lhu/sajat/osb/SevenZ$Folder;->outSize:[J

    invoke-direct {p0}, Lhu/sajat/osb/SevenZ;->num()J

    move-result-wide v6

    aput-wide v6, v5, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_c8

    .line 175
    :cond_d7
    iget-object v0, v4, Lhu/sajat/osb/SevenZ$Folder;->outSize:[J

    iget v5, v4, Lhu/sajat/osb/SevenZ$Folder;->last:I

    aget-wide v6, v0, v5

    iput-wide v6, v4, Lhu/sajat/osb/SevenZ$Folder;->unpack:J

    .line 171
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_bb

    .line 177
    :cond_e3
    if-ne v0, v8, :cond_fa

    .line 178
    invoke-direct {p0, v3}, Lhu/sajat/osb/SevenZ;->definedBits(I)[Z

    move-result-object v2

    .line 179
    array-length v4, v2

    move v0, v1

    :goto_eb
    if-ge v0, v4, :cond_a6

    aget-boolean v5, v2, v0

    if-eqz v5, :cond_f7

    iget v5, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/lit8 v5, v5, 0x4

    iput v5, p0, Lhu/sajat/osb/SevenZ;->p:I

    :cond_f7
    add-int/lit8 v0, v0, 0x1

    goto :goto_eb

    .line 181
    :cond_fa
    new-instance v0, Ljava/io/IOException;

    const-string v1, "S\u00e9r\u00fclt 7z fejl\u00e9c."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 183
    :cond_106
    const/16 v2, 0x8

    if-ne v0, v2, :cond_10f

    invoke-direct {p0}, Lhu/sajat/osb/SevenZ;->substreams()V

    goto/16 :goto_3

    .line 184
    :cond_10f
    new-instance v0, Ljava/io/IOException;

    const-string v1, "S\u00e9r\u00fclt 7z fejl\u00e9c."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private skipDigests(I)V
    .registers 6

    .prologue
    .line 123
    invoke-direct {p0, p1}, Lhu/sajat/osb/SevenZ;->definedBits(I)[Z

    move-result-object v1

    .line 124
    array-length v2, v1

    const/4 v0, 0x0

    :goto_6
    if-ge v0, v2, :cond_15

    aget-boolean v3, v1, v0

    if-eqz v3, :cond_12

    iget v3, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/lit8 v3, v3, 0x4

    iput v3, p0, Lhu/sajat/osb/SevenZ;->p:I

    :cond_12
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 125
    :cond_15
    return-void
.end method

.method private substreams()V
    .registers 12

    .prologue
    .line 226
    iget-object v0, p0, Lhu/sajat/osb/SevenZ;->folders:[Lhu/sajat/osb/SevenZ$Folder;

    array-length v0, v0

    new-array v0, v0, [J

    iput-object v0, p0, Lhu/sajat/osb/SevenZ;->subCount:[J

    .line 227
    iget-object v0, p0, Lhu/sajat/osb/SevenZ;->subCount:[J

    const-wide/16 v2, 0x1

    invoke-static {v0, v2, v3}, Ljava/util/Arrays;->fill([JJ)V

    .line 228
    iget-object v0, p0, Lhu/sajat/osb/SevenZ;->b:[B

    iget v1, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lhu/sajat/osb/SevenZ;->p:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    .line 229
    const/16 v1, 0xd

    if-ne v0, v1, :cond_3b

    .line 230
    const/4 v0, 0x0

    :goto_1f
    iget-object v1, p0, Lhu/sajat/osb/SevenZ;->folders:[Lhu/sajat/osb/SevenZ$Folder;

    array-length v1, v1

    if-ge v0, v1, :cond_2f

    iget-object v1, p0, Lhu/sajat/osb/SevenZ;->subCount:[J

    invoke-direct {p0}, Lhu/sajat/osb/SevenZ;->num()J

    move-result-wide v2

    aput-wide v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1f

    .line 231
    :cond_2f
    iget-object v0, p0, Lhu/sajat/osb/SevenZ;->b:[B

    iget v1, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lhu/sajat/osb/SevenZ;->p:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    .line 233
    :cond_3b
    const-wide/16 v2, 0x0

    .line 234
    iget-object v4, p0, Lhu/sajat/osb/SevenZ;->subCount:[J

    array-length v5, v4

    const/4 v1, 0x0

    :goto_41
    if-ge v1, v5, :cond_49

    aget-wide v6, v4, v1

    add-long/2addr v2, v6

    add-int/lit8 v1, v1, 0x1

    goto :goto_41

    .line 235
    :cond_49
    long-to-int v1, v2

    new-array v1, v1, [J

    iput-object v1, p0, Lhu/sajat/osb/SevenZ;->subSizes:[J

    .line 236
    const/4 v1, 0x0

    .line 237
    const/4 v2, 0x0

    move v10, v2

    :goto_51
    iget-object v2, p0, Lhu/sajat/osb/SevenZ;->folders:[Lhu/sajat/osb/SevenZ$Folder;

    array-length v2, v2

    if-ge v10, v2, :cond_9c

    .line 238
    iget-object v2, p0, Lhu/sajat/osb/SevenZ;->subCount:[J

    aget-wide v2, v2, v10

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_64

    .line 237
    :goto_60
    add-int/lit8 v2, v10, 0x1

    move v10, v2

    goto :goto_51

    .line 239
    :cond_64
    const-wide/16 v4, 0x0

    .line 240
    const-wide/16 v2, 0x0

    :goto_68
    iget-object v6, p0, Lhu/sajat/osb/SevenZ;->subCount:[J

    aget-wide v6, v6, v10

    const-wide/16 v8, 0x1

    sub-long/2addr v6, v8

    cmp-long v6, v2, v6

    if-gez v6, :cond_8c

    .line 241
    const/16 v6, 0x9

    if-ne v0, v6, :cond_88

    invoke-direct {p0}, Lhu/sajat/osb/SevenZ;->num()J

    move-result-wide v6

    move-wide v8, v6

    .line 242
    :goto_7c
    iget-object v7, p0, Lhu/sajat/osb/SevenZ;->subSizes:[J

    add-int/lit8 v6, v1, 0x1

    aput-wide v8, v7, v1

    .line 243
    add-long/2addr v4, v8

    .line 240
    const-wide/16 v8, 0x1

    add-long/2addr v2, v8

    move v1, v6

    goto :goto_68

    .line 241
    :cond_88
    const-wide/16 v6, 0x0

    move-wide v8, v6

    goto :goto_7c

    .line 245
    :cond_8c
    iget-object v3, p0, Lhu/sajat/osb/SevenZ;->subSizes:[J

    add-int/lit8 v2, v1, 0x1

    iget-object v6, p0, Lhu/sajat/osb/SevenZ;->folders:[Lhu/sajat/osb/SevenZ$Folder;

    aget-object v6, v6, v10

    iget-wide v6, v6, Lhu/sajat/osb/SevenZ$Folder;->unpack:J

    sub-long v4, v6, v4

    aput-wide v4, v3, v1

    move v1, v2

    goto :goto_60

    .line 247
    :cond_9c
    const/16 v1, 0x9

    if-ne v0, v1, :cond_ac

    iget-object v0, p0, Lhu/sajat/osb/SevenZ;->b:[B

    iget v1, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lhu/sajat/osb/SevenZ;->p:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    .line 248
    :cond_ac
    :goto_ac
    if-eqz v0, :cond_f5

    .line 249
    const/16 v1, 0xa

    if-ne v0, v1, :cond_e9

    .line 250
    const/4 v1, 0x0

    .line 251
    const/4 v0, 0x0

    :goto_b4
    iget-object v2, p0, Lhu/sajat/osb/SevenZ;->folders:[Lhu/sajat/osb/SevenZ$Folder;

    array-length v2, v2

    if-ge v0, v2, :cond_d9

    iget-object v2, p0, Lhu/sajat/osb/SevenZ;->subCount:[J

    aget-wide v2, v2, v0

    const-wide/16 v4, 0x1

    cmp-long v2, v2, v4

    if-nez v2, :cond_d3

    iget-object v2, p0, Lhu/sajat/osb/SevenZ;->folderCrc:[Z

    array-length v2, v2

    if-ge v0, v2, :cond_d3

    iget-object v2, p0, Lhu/sajat/osb/SevenZ;->folderCrc:[Z

    aget-boolean v2, v2, v0

    if-eqz v2, :cond_d3

    const/4 v2, 0x0

    :goto_cf
    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_b4

    :cond_d3
    iget-object v2, p0, Lhu/sajat/osb/SevenZ;->subCount:[J

    aget-wide v2, v2, v0

    long-to-int v2, v2

    goto :goto_cf

    .line 252
    :cond_d9
    invoke-direct {p0, v1}, Lhu/sajat/osb/SevenZ;->skipDigests(I)V

    .line 254
    iget-object v0, p0, Lhu/sajat/osb/SevenZ;->b:[B

    iget v1, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lhu/sajat/osb/SevenZ;->p:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    goto :goto_ac

    .line 253
    :cond_e9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "S\u00e9r\u00fclt 7z fejl\u00e9c."

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 256
    :cond_f5
    return-void
.end method

.method private u64()J
    .registers 7

    .prologue
    .line 82
    const-wide/16 v2, 0x0

    .line 83
    const/4 v0, 0x0

    :goto_3
    const/16 v1, 0x8

    if-ge v0, v1, :cond_1b

    iget-object v1, p0, Lhu/sajat/osb/SevenZ;->b:[B

    iget v4, p0, Lhu/sajat/osb/SevenZ;->p:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lhu/sajat/osb/SevenZ;->p:I

    aget-byte v1, v1, v4

    and-int/lit16 v1, v1, 0xff

    int-to-long v4, v1

    mul-int/lit8 v1, v0, 0x8

    shl-long/2addr v4, v1

    or-long/2addr v2, v4

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 84
    :cond_1b
    return-wide v2
.end method


# virtual methods
.method open(Lhu/sajat/osb/SevenZ$Entry;)Ljava/io/InputStream;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const-wide/16 v6, 0x0

    .line 342
    iget v0, p1, Lhu/sajat/osb/SevenZ$Entry;->folder:I

    invoke-direct {p0, v0}, Lhu/sajat/osb/SevenZ;->open(I)Ljava/io/InputStream;

    move-result-object v4

    .line 343
    iget-wide v0, p1, Lhu/sajat/osb/SevenZ$Entry;->offset:J

    move-wide v2, v0

    :goto_b
    cmp-long v0, v2, v6

    if-lez v0, :cond_2b

    .line 344
    invoke-virtual {v4, v2, v3}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v0

    .line 345
    cmp-long v5, v0, v6

    if-gtz v5, :cond_27

    .line 346
    invoke-virtual {v4}, Ljava/io/InputStream;->read()I

    move-result v0

    if-gez v0, :cond_25

    new-instance v0, Ljava/io/IOException;

    const-string v1, "A 7z csonka."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 347
    :cond_25
    const-wide/16 v0, 0x1

    .line 349
    :cond_27
    sub-long v0, v2, v0

    move-wide v2, v0

    .line 350
    goto :goto_b

    .line 351
    :cond_2b
    const/4 v0, 0x1

    new-array v0, v0, [J

    const/4 v1, 0x0

    iget-wide v2, p1, Lhu/sajat/osb/SevenZ$Entry;->size:J

    aput-wide v2, v0, v1

    .line 352
    new-instance v1, Lhu/sajat/osb/SevenZ$1;

    invoke-direct {v1, p0, v0, v4}, Lhu/sajat/osb/SevenZ$1;-><init>(Lhu/sajat/osb/SevenZ;[JLjava/io/InputStream;)V

    return-object v1
.end method
