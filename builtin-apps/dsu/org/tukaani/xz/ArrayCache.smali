.class public Lorg/tukaani/xz/ArrayCache;
.super Ljava/lang/Object;
.source "ArrayCache.java"


# static fields
.field private static volatile defaultCache:Lorg/tukaani/xz/ArrayCache;

.field private static final dummyCache:Lorg/tukaani/xz/ArrayCache;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 71
    new-instance v0, Lorg/tukaani/xz/ArrayCache;

    invoke-direct {v0}, Lorg/tukaani/xz/ArrayCache;-><init>()V

    sput-object v0, Lorg/tukaani/xz/ArrayCache;->dummyCache:Lorg/tukaani/xz/ArrayCache;

    .line 77
    sget-object v0, Lorg/tukaani/xz/ArrayCache;->dummyCache:Lorg/tukaani/xz/ArrayCache;

    sput-object v0, Lorg/tukaani/xz/ArrayCache;->defaultCache:Lorg/tukaani/xz/ArrayCache;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDefaultCache()Lorg/tukaani/xz/ArrayCache;
    .registers 1

    .prologue
    .line 95
    sget-object v0, Lorg/tukaani/xz/ArrayCache;->defaultCache:Lorg/tukaani/xz/ArrayCache;

    return-object v0
.end method

.method public static getDummyCache()Lorg/tukaani/xz/ArrayCache;
    .registers 1

    .prologue
    .line 84
    sget-object v0, Lorg/tukaani/xz/ArrayCache;->dummyCache:Lorg/tukaani/xz/ArrayCache;

    return-object v0
.end method

.method public static setDefaultCache(Lorg/tukaani/xz/ArrayCache;)V
    .registers 2
    .param p0, "arrayCache"    # Lorg/tukaani/xz/ArrayCache;

    .prologue
    .line 105
    if-nez p0, :cond_8

    .line 106
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0

    .line 109
    :cond_8
    sput-object p0, Lorg/tukaani/xz/ArrayCache;->defaultCache:Lorg/tukaani/xz/ArrayCache;

    .line 110
    return-void
.end method


# virtual methods
.method public getByteArray(IZ)[B
    .registers 4
    .param p1, "size"    # I
    .param p2, "fillWithZeros"    # Z

    .prologue
    .line 135
    new-array v0, p1, [B

    return-object v0
.end method

.method public getIntArray(IZ)[I
    .registers 4
    .param p1, "size"    # I
    .param p2, "fillWithZeros"    # Z

    .prologue
    .line 162
    new-array v0, p1, [I

    return-object v0
.end method

.method public putArray([B)V
    .registers 2
    .param p1, "array"    # [B

    .prologue
    .line 144
    return-void
.end method

.method public putArray([I)V
    .registers 2
    .param p1, "array"    # [I

    .prologue
    .line 171
    return-void
.end method
