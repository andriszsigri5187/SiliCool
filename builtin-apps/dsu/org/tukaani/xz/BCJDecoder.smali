.class Lorg/tukaani/xz/BCJDecoder;
.super Lorg/tukaani/xz/BCJCoder;
.source "BCJDecoder.java"

# interfaces
.implements Lorg/tukaani/xz/FilterDecoder;


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final filterID:J

.field private final startOffset:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 15
    const-class v0, Lorg/tukaani/xz/BCJDecoder;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x1

    :goto_9
    sput-boolean v0, Lorg/tukaani/xz/BCJDecoder;->$assertionsDisabled:Z

    return-void

    :cond_c
    const/4 v0, 0x0

    goto :goto_9
.end method

.method constructor <init>(J[B)V
    .registers 9
    .param p1, "filterID"    # J
    .param p3, "props"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/tukaani/xz/UnsupportedOptionsException;
        }
    .end annotation

    .prologue
    const/4 v4, 0x4

    .line 20
    invoke-direct {p0}, Lorg/tukaani/xz/BCJCoder;-><init>()V

    .line 21
    sget-boolean v2, Lorg/tukaani/xz/BCJDecoder;->$assertionsDisabled:Z

    if-nez v2, :cond_14

    invoke-static {p1, p2}, Lorg/tukaani/xz/BCJDecoder;->isBCJFilterID(J)Z

    move-result v2

    if-nez v2, :cond_14

    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2

    .line 22
    :cond_14
    iput-wide p1, p0, Lorg/tukaani/xz/BCJDecoder;->filterID:J

    .line 24
    array-length v2, p3

    if-nez v2, :cond_1d

    .line 25
    const/4 v2, 0x0

    iput v2, p0, Lorg/tukaani/xz/BCJDecoder;->startOffset:I

    .line 36
    :goto_1c
    return-void

    .line 26
    :cond_1d
    array-length v2, p3

    if-ne v2, v4, :cond_32

    .line 27
    const/4 v1, 0x0

    .line 28
    .local v1, "n":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_22
    if-ge v0, v4, :cond_2f

    .line 29
    aget-byte v2, p3, v0

    and-int/lit16 v2, v2, 0xff

    mul-int/lit8 v3, v0, 0x8

    shl-int/2addr v2, v3

    or-int/2addr v1, v2

    .line 28
    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 31
    :cond_2f
    iput v1, p0, Lorg/tukaani/xz/BCJDecoder;->startOffset:I

    goto :goto_1c

    .line 33
    .end local v0    # "i":I
    .end local v1    # "n":I
    :cond_32
    new-instance v2, Lorg/tukaani/xz/UnsupportedOptionsException;

    const-string v3, "Unsupported BCJ filter properties"

    invoke-direct {v2, v3}, Lorg/tukaani/xz/UnsupportedOptionsException;-><init>(Ljava/lang/String;)V

    throw v2
.end method


# virtual methods
.method public getInputStream(Ljava/io/InputStream;Lorg/tukaani/xz/ArrayCache;)Ljava/io/InputStream;
    .registers 10
    .param p1, "in"    # Ljava/io/InputStream;
    .param p2, "arrayCache"    # Lorg/tukaani/xz/ArrayCache;

    .prologue
    const/4 v6, 0x0

    .line 43
    const/4 v0, 0x0

    .line 45
    .local v0, "simpleFilter":Lorg/tukaani/xz/simple/SimpleFilter;
    iget-wide v2, p0, Lorg/tukaani/xz/BCJDecoder;->filterID:J

    const-wide/16 v4, 0x4

    cmp-long v1, v2, v4

    if-nez v1, :cond_17

    .line 46
    new-instance v0, Lorg/tukaani/xz/simple/X86;

    .end local v0    # "simpleFilter":Lorg/tukaani/xz/simple/SimpleFilter;
    iget v1, p0, Lorg/tukaani/xz/BCJDecoder;->startOffset:I

    invoke-direct {v0, v6, v1}, Lorg/tukaani/xz/simple/X86;-><init>(ZI)V

    .line 60
    .restart local v0    # "simpleFilter":Lorg/tukaani/xz/simple/SimpleFilter;
    :cond_11
    :goto_11
    new-instance v1, Lorg/tukaani/xz/SimpleInputStream;

    invoke-direct {v1, p1, v0}, Lorg/tukaani/xz/SimpleInputStream;-><init>(Ljava/io/InputStream;Lorg/tukaani/xz/simple/SimpleFilter;)V

    return-object v1

    .line 47
    :cond_17
    iget-wide v2, p0, Lorg/tukaani/xz/BCJDecoder;->filterID:J

    const-wide/16 v4, 0x5

    cmp-long v1, v2, v4

    if-nez v1, :cond_27

    .line 48
    new-instance v0, Lorg/tukaani/xz/simple/PowerPC;

    .end local v0    # "simpleFilter":Lorg/tukaani/xz/simple/SimpleFilter;
    iget v1, p0, Lorg/tukaani/xz/BCJDecoder;->startOffset:I

    invoke-direct {v0, v6, v1}, Lorg/tukaani/xz/simple/PowerPC;-><init>(ZI)V

    .restart local v0    # "simpleFilter":Lorg/tukaani/xz/simple/SimpleFilter;
    goto :goto_11

    .line 49
    :cond_27
    iget-wide v2, p0, Lorg/tukaani/xz/BCJDecoder;->filterID:J

    const-wide/16 v4, 0x6

    cmp-long v1, v2, v4

    if-nez v1, :cond_37

    .line 50
    new-instance v0, Lorg/tukaani/xz/simple/IA64;

    .end local v0    # "simpleFilter":Lorg/tukaani/xz/simple/SimpleFilter;
    iget v1, p0, Lorg/tukaani/xz/BCJDecoder;->startOffset:I

    invoke-direct {v0, v6, v1}, Lorg/tukaani/xz/simple/IA64;-><init>(ZI)V

    .restart local v0    # "simpleFilter":Lorg/tukaani/xz/simple/SimpleFilter;
    goto :goto_11

    .line 51
    :cond_37
    iget-wide v2, p0, Lorg/tukaani/xz/BCJDecoder;->filterID:J

    const-wide/16 v4, 0x7

    cmp-long v1, v2, v4

    if-nez v1, :cond_47

    .line 52
    new-instance v0, Lorg/tukaani/xz/simple/ARM;

    .end local v0    # "simpleFilter":Lorg/tukaani/xz/simple/SimpleFilter;
    iget v1, p0, Lorg/tukaani/xz/BCJDecoder;->startOffset:I

    invoke-direct {v0, v6, v1}, Lorg/tukaani/xz/simple/ARM;-><init>(ZI)V

    .restart local v0    # "simpleFilter":Lorg/tukaani/xz/simple/SimpleFilter;
    goto :goto_11

    .line 53
    :cond_47
    iget-wide v2, p0, Lorg/tukaani/xz/BCJDecoder;->filterID:J

    const-wide/16 v4, 0x8

    cmp-long v1, v2, v4

    if-nez v1, :cond_57

    .line 54
    new-instance v0, Lorg/tukaani/xz/simple/ARMThumb;

    .end local v0    # "simpleFilter":Lorg/tukaani/xz/simple/SimpleFilter;
    iget v1, p0, Lorg/tukaani/xz/BCJDecoder;->startOffset:I

    invoke-direct {v0, v6, v1}, Lorg/tukaani/xz/simple/ARMThumb;-><init>(ZI)V

    .restart local v0    # "simpleFilter":Lorg/tukaani/xz/simple/SimpleFilter;
    goto :goto_11

    .line 55
    :cond_57
    iget-wide v2, p0, Lorg/tukaani/xz/BCJDecoder;->filterID:J

    const-wide/16 v4, 0x9

    cmp-long v1, v2, v4

    if-nez v1, :cond_67

    .line 56
    new-instance v0, Lorg/tukaani/xz/simple/SPARC;

    .end local v0    # "simpleFilter":Lorg/tukaani/xz/simple/SimpleFilter;
    iget v1, p0, Lorg/tukaani/xz/BCJDecoder;->startOffset:I

    invoke-direct {v0, v6, v1}, Lorg/tukaani/xz/simple/SPARC;-><init>(ZI)V

    .restart local v0    # "simpleFilter":Lorg/tukaani/xz/simple/SimpleFilter;
    goto :goto_11

    .line 58
    :cond_67
    sget-boolean v1, Lorg/tukaani/xz/BCJDecoder;->$assertionsDisabled:Z

    if-nez v1, :cond_11

    new-instance v1, Ljava/lang/AssertionError;

    invoke-direct {v1}, Ljava/lang/AssertionError;-><init>()V

    throw v1
.end method

.method public getMemoryUsage()I
    .registers 2

    .prologue
    .line 39
    invoke-static {}, Lorg/tukaani/xz/SimpleInputStream;->getMemoryUsage()I

    move-result v0

    return v0
.end method
