.class public final Lorg/tukaani/xz/simple/PowerPC;
.super Ljava/lang/Object;
.source "PowerPC.java"

# interfaces
.implements Lorg/tukaani/xz/simple/SimpleFilter;


# instance fields
.field private final isEncoder:Z

.field private pos:I


# direct methods
.method public constructor <init>(ZI)V
    .registers 3
    .param p1, "isEncoder"    # Z
    .param p2, "startPos"    # I

    .prologue
    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-boolean p1, p0, Lorg/tukaani/xz/simple/PowerPC;->isEncoder:Z

    .line 19
    iput p2, p0, Lorg/tukaani/xz/simple/PowerPC;->pos:I

    .line 20
    return-void
.end method


# virtual methods
.method public code([BII)I
    .registers 10
    .param p1, "buf"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I

    .prologue
    .line 23
    add-int v4, p2, p3

    add-int/lit8 v1, v4, -0x4

    .line 26
    .local v1, "end":I
    move v2, p2

    .local v2, "i":I
    :goto_5
    if-gt v2, v1, :cond_6f

    .line 27
    aget-byte v4, p1, v2

    and-int/lit16 v4, v4, 0xfc

    const/16 v5, 0x48

    if-ne v4, v5, :cond_65

    add-int/lit8 v4, v2, 0x3

    aget-byte v4, p1, v4

    and-int/lit8 v4, v4, 0x3

    const/4 v5, 0x1

    if-ne v4, v5, :cond_65

    .line 28
    aget-byte v4, p1, v2

    and-int/lit8 v4, v4, 0x3

    shl-int/lit8 v4, v4, 0x18

    add-int/lit8 v5, v2, 0x1

    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x10

    or-int/2addr v4, v5

    add-int/lit8 v5, v2, 0x2

    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v4, v5

    add-int/lit8 v5, v2, 0x3

    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xfc

    or-int v3, v4, v5

    .line 34
    .local v3, "src":I
    iget-boolean v4, p0, Lorg/tukaani/xz/simple/PowerPC;->isEncoder:Z

    if-eqz v4, :cond_68

    .line 35
    iget v4, p0, Lorg/tukaani/xz/simple/PowerPC;->pos:I

    add-int/2addr v4, v2

    sub-int/2addr v4, p2

    add-int v0, v3, v4

    .line 39
    .local v0, "dest":I
    :goto_42
    ushr-int/lit8 v4, v0, 0x18

    and-int/lit8 v4, v4, 0x3

    or-int/lit8 v4, v4, 0x48

    int-to-byte v4, v4

    aput-byte v4, p1, v2

    .line 40
    add-int/lit8 v4, v2, 0x1

    ushr-int/lit8 v5, v0, 0x10

    int-to-byte v5, v5

    aput-byte v5, p1, v4

    .line 41
    add-int/lit8 v4, v2, 0x2

    ushr-int/lit8 v5, v0, 0x8

    int-to-byte v5, v5

    aput-byte v5, p1, v4

    .line 42
    add-int/lit8 v4, v2, 0x3

    add-int/lit8 v5, v2, 0x3

    aget-byte v5, p1, v5

    and-int/lit8 v5, v5, 0x3

    or-int/2addr v5, v0

    int-to-byte v5, v5

    aput-byte v5, p1, v4

    .line 26
    .end local v0    # "dest":I
    .end local v3    # "src":I
    :cond_65
    add-int/lit8 v2, v2, 0x4

    goto :goto_5

    .line 37
    .restart local v3    # "src":I
    :cond_68
    iget v4, p0, Lorg/tukaani/xz/simple/PowerPC;->pos:I

    add-int/2addr v4, v2

    sub-int/2addr v4, p2

    sub-int v0, v3, v4

    .restart local v0    # "dest":I
    goto :goto_42

    .line 46
    .end local v0    # "dest":I
    .end local v3    # "src":I
    :cond_6f
    sub-int/2addr v2, p2

    .line 47
    iget v4, p0, Lorg/tukaani/xz/simple/PowerPC;->pos:I

    add-int/2addr v4, v2

    iput v4, p0, Lorg/tukaani/xz/simple/PowerPC;->pos:I

    .line 48
    return v2
.end method
