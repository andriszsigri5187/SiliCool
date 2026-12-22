.class public Lorg/tukaani/xz/check/CRC64;
.super Lorg/tukaani/xz/check/Check;
.source "CRC64.java"


# static fields
.field private static final TABLE:[[J


# instance fields
.field private crc:J


# direct methods
.method static constructor <clinit>()V
    .registers 12

    .prologue
    .line 14
    const/4 v7, 0x4

    const/16 v8, 0x100

    filled-new-array {v7, v8}, [I

    move-result-object v7

    sget-object v8, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-static {v8, v7}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [[J

    sput-object v7, Lorg/tukaani/xz/check/CRC64;->TABLE:[[J

    .line 17
    const-wide v2, -0x3693a86a2878f0beL    # -5.0564049839430436E45

    .line 19
    .local v2, "poly64":J
    const/4 v6, 0x0

    .local v6, "s":I
    :goto_17
    const/4 v7, 0x4

    if-ge v6, v7, :cond_55

    .line 20
    const/4 v0, 0x0

    .local v0, "b":I
    :goto_1b
    const/16 v7, 0x100

    if-ge v0, v7, :cond_52

    .line 21
    if-nez v6, :cond_3d

    int-to-long v4, v0

    .line 22
    .local v4, "r":J
    :goto_22
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_23
    const/16 v7, 0x8

    if-ge v1, v7, :cond_49

    .line 23
    const-wide/16 v8, 0x1

    and-long/2addr v8, v4

    const-wide/16 v10, 0x1

    cmp-long v7, v8, v10

    if-nez v7, :cond_46

    .line 24
    const/4 v7, 0x1

    ushr-long v8, v4, v7

    const-wide v10, -0x3693a86a2878f0beL    # -5.0564049839430436E45

    xor-long v4, v8, v10

    .line 22
    :goto_3a
    add-int/lit8 v1, v1, 0x1

    goto :goto_23

    .line 21
    .end local v1    # "i":I
    .end local v4    # "r":J
    :cond_3d
    sget-object v7, Lorg/tukaani/xz/check/CRC64;->TABLE:[[J

    add-int/lit8 v8, v6, -0x1

    aget-object v7, v7, v8

    aget-wide v4, v7, v0

    goto :goto_22

    .line 26
    .restart local v1    # "i":I
    .restart local v4    # "r":J
    :cond_46
    const/4 v7, 0x1

    ushr-long/2addr v4, v7

    goto :goto_3a

    .line 29
    :cond_49
    sget-object v7, Lorg/tukaani/xz/check/CRC64;->TABLE:[[J

    aget-object v7, v7, v6

    aput-wide v4, v7, v0

    .line 20
    add-int/lit8 v0, v0, 0x1

    goto :goto_1b

    .line 19
    .end local v1    # "i":I
    .end local v4    # "r":J
    :cond_52
    add-int/lit8 v6, v6, 0x1

    goto :goto_17

    .line 32
    .end local v0    # "b":I
    :cond_55
    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .prologue
    .line 36
    invoke-direct {p0}, Lorg/tukaani/xz/check/Check;-><init>()V

    .line 34
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lorg/tukaani/xz/check/CRC64;->crc:J

    .line 37
    const/16 v0, 0x8

    iput v0, p0, Lorg/tukaani/xz/check/CRC64;->size:I

    .line 38
    const-string v0, "CRC64"

    iput-object v0, p0, Lorg/tukaani/xz/check/CRC64;->name:Ljava/lang/String;

    .line 39
    return-void
.end method


# virtual methods
.method public finish()[B
    .registers 9

    .prologue
    const-wide/16 v6, -0x1

    .line 62
    iget-wide v4, p0, Lorg/tukaani/xz/check/CRC64;->crc:J

    xor-long v2, v4, v6

    .line 63
    .local v2, "value":J
    iput-wide v6, p0, Lorg/tukaani/xz/check/CRC64;->crc:J

    .line 65
    const/16 v4, 0x8

    new-array v0, v4, [B

    .line 66
    .local v0, "buf":[B
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_d
    array-length v4, v0

    if-ge v1, v4, :cond_1b

    .line 67
    mul-int/lit8 v4, v1, 0x8

    shr-long v4, v2, v4

    long-to-int v4, v4

    int-to-byte v4, v4

    aput-byte v4, v0, v1

    .line 66
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 69
    :cond_1b
    return-object v0
.end method

.method public update([BII)V
    .registers 15
    .param p1, "buf"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I

    .prologue
    const/4 v10, 0x0

    .line 43
    add-int v0, p2, p3

    .line 44
    .local v0, "end":I
    move v2, p2

    .line 46
    .local v2, "i":I
    add-int/lit8 v1, v0, -0x3

    .local v1, "end4":I
    :goto_6
    if-ge v2, v1, :cond_7b

    .line 47
    iget-wide v6, p0, Lorg/tukaani/xz/check/CRC64;->crc:J

    long-to-int v4, v6

    .line 48
    .local v4, "tmp":I
    sget-object v5, Lorg/tukaani/xz/check/CRC64;->TABLE:[[J

    const/4 v6, 0x3

    aget-object v5, v5, v6

    and-int/lit16 v6, v4, 0xff

    aget-byte v7, p1, v2

    and-int/lit16 v7, v7, 0xff

    xor-int/2addr v6, v7

    aget-wide v6, v5, v6

    sget-object v5, Lorg/tukaani/xz/check/CRC64;->TABLE:[[J

    const/4 v8, 0x2

    aget-object v5, v5, v8

    ushr-int/lit8 v8, v4, 0x8

    and-int/lit16 v8, v8, 0xff

    add-int/lit8 v9, v2, 0x1

    aget-byte v9, p1, v9

    and-int/lit16 v9, v9, 0xff

    xor-int/2addr v8, v9

    aget-wide v8, v5, v8

    xor-long/2addr v6, v8

    iget-wide v8, p0, Lorg/tukaani/xz/check/CRC64;->crc:J

    const/16 v5, 0x20

    ushr-long/2addr v8, v5

    xor-long/2addr v6, v8

    sget-object v5, Lorg/tukaani/xz/check/CRC64;->TABLE:[[J

    const/4 v8, 0x1

    aget-object v5, v5, v8

    ushr-int/lit8 v8, v4, 0x10

    and-int/lit16 v8, v8, 0xff

    add-int/lit8 v9, v2, 0x2

    aget-byte v9, p1, v9

    and-int/lit16 v9, v9, 0xff

    xor-int/2addr v8, v9

    aget-wide v8, v5, v8

    xor-long/2addr v6, v8

    sget-object v5, Lorg/tukaani/xz/check/CRC64;->TABLE:[[J

    aget-object v5, v5, v10

    ushr-int/lit8 v8, v4, 0x18

    and-int/lit16 v8, v8, 0xff

    add-int/lit8 v9, v2, 0x3

    aget-byte v9, p1, v9

    and-int/lit16 v9, v9, 0xff

    xor-int/2addr v8, v9

    aget-wide v8, v5, v8

    xor-long/2addr v6, v8

    iput-wide v6, p0, Lorg/tukaani/xz/check/CRC64;->crc:J

    .line 46
    add-int/lit8 v2, v2, 0x4

    goto :goto_6

    .line 55
    .end local v2    # "i":I
    .end local v4    # "tmp":I
    .local v3, "i":I
    :goto_5c
    if-ge v3, v0, :cond_7a

    .line 56
    sget-object v5, Lorg/tukaani/xz/check/CRC64;->TABLE:[[J

    aget-object v5, v5, v10

    add-int/lit8 v2, v3, 0x1

    .end local v3    # "i":I
    .restart local v2    # "i":I
    aget-byte v6, p1, v3

    and-int/lit16 v6, v6, 0xff

    iget-wide v8, p0, Lorg/tukaani/xz/check/CRC64;->crc:J

    long-to-int v7, v8

    and-int/lit16 v7, v7, 0xff

    xor-int/2addr v6, v7

    aget-wide v6, v5, v6

    iget-wide v8, p0, Lorg/tukaani/xz/check/CRC64;->crc:J

    const/16 v5, 0x8

    ushr-long/2addr v8, v5

    xor-long/2addr v6, v8

    iput-wide v6, p0, Lorg/tukaani/xz/check/CRC64;->crc:J

    move v3, v2

    .end local v2    # "i":I
    .restart local v3    # "i":I
    goto :goto_5c

    .line 58
    :cond_7a
    return-void

    .end local v3    # "i":I
    .restart local v2    # "i":I
    :cond_7b
    move v3, v2

    .end local v2    # "i":I
    .restart local v3    # "i":I
    goto :goto_5c
.end method
