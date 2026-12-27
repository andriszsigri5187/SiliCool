.class public Lorg/tukaani/xz/BasicArrayCache;
.super Lorg/tukaani/xz/ArrayCache;
.source "BasicArrayCache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/tukaani/xz/BasicArrayCache$LazyHolder;,
        Lorg/tukaani/xz/BasicArrayCache$CacheMap;,
        Lorg/tukaani/xz/BasicArrayCache$CyclicStack;
    }
.end annotation


# static fields
.field private static final CACHEABLE_SIZE_MIN:I = 0x8000

.field private static final ELEMENTS_PER_STACK:I = 0x200

.field private static final STACKS_MAX:I = 0x20


# instance fields
.field private final byteArrayCache:Lorg/tukaani/xz/BasicArrayCache$CacheMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/tukaani/xz/BasicArrayCache$CacheMap",
            "<[B>;"
        }
    .end annotation
.end field

.field private final intArrayCache:Lorg/tukaani/xz/BasicArrayCache$CacheMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/tukaani/xz/BasicArrayCache$CacheMap",
            "<[I>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 40
    invoke-direct {p0}, Lorg/tukaani/xz/ArrayCache;-><init>()V

    .line 161
    new-instance v0, Lorg/tukaani/xz/BasicArrayCache$CacheMap;

    invoke-direct {v0}, Lorg/tukaani/xz/BasicArrayCache$CacheMap;-><init>()V

    iput-object v0, p0, Lorg/tukaani/xz/BasicArrayCache;->byteArrayCache:Lorg/tukaani/xz/BasicArrayCache$CacheMap;

    .line 166
    new-instance v0, Lorg/tukaani/xz/BasicArrayCache$CacheMap;

    invoke-direct {v0}, Lorg/tukaani/xz/BasicArrayCache$CacheMap;-><init>()V

    iput-object v0, p0, Lorg/tukaani/xz/BasicArrayCache;->intArrayCache:Lorg/tukaani/xz/BasicArrayCache$CacheMap;

    return-void
.end method

.method private static getArray(Lorg/tukaani/xz/BasicArrayCache$CacheMap;I)Ljava/lang/Object;
    .registers 7
    .param p1, "size"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/tukaani/xz/BasicArrayCache$CacheMap",
            "<TT;>;I)TT;"
        }
    .end annotation

    .prologue
    .local p0, "cache":Lorg/tukaani/xz/BasicArrayCache$CacheMap;, "Lorg/tukaani/xz/BasicArrayCache$CacheMap<TT;>;"
    const/4 v3, 0x0

    .line 175
    const v4, 0x8000

    if-ge p1, v4, :cond_8

    move-object v0, v3

    .line 197
    :goto_7
    return-object v0

    .line 180
    :cond_8
    monitor-enter p0

    .line 181
    :try_start_9
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p0, v4}, Lorg/tukaani/xz/BasicArrayCache$CacheMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/tukaani/xz/BasicArrayCache$CyclicStack;

    .line 182
    .local v2, "stack":Lorg/tukaani/xz/BasicArrayCache$CyclicStack;, "Lorg/tukaani/xz/BasicArrayCache$CyclicStack<Ljava/lang/ref/Reference<TT;>;>;"
    monitor-exit p0

    .line 184
    if-nez v2, :cond_1b

    move-object v0, v3

    .line 185
    goto :goto_7

    .line 182
    .end local v2    # "stack":Lorg/tukaani/xz/BasicArrayCache$CyclicStack;, "Lorg/tukaani/xz/BasicArrayCache$CyclicStack<Ljava/lang/ref/Reference<TT;>;>;"
    :catchall_18
    move-exception v3

    monitor-exit p0
    :try_end_1a
    .catchall {:try_start_9 .. :try_end_1a} :catchall_18

    throw v3

    .line 190
    .restart local v2    # "stack":Lorg/tukaani/xz/BasicArrayCache$CyclicStack;, "Lorg/tukaani/xz/BasicArrayCache$CyclicStack<Ljava/lang/ref/Reference<TT;>;>;"
    :cond_1b
    invoke-virtual {v2}, Lorg/tukaani/xz/BasicArrayCache$CyclicStack;->pop()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/Reference;

    .line 191
    .local v1, "r":Ljava/lang/ref/Reference;, "Ljava/lang/ref/Reference<TT;>;"
    if-nez v1, :cond_25

    move-object v0, v3

    .line 192
    goto :goto_7

    .line 194
    :cond_25
    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 195
    .local v0, "array":Ljava/lang/Object;, "TT;"
    if-eqz v0, :cond_1b

    goto :goto_7
.end method

.method public static getInstance()Lorg/tukaani/xz/BasicArrayCache;
    .registers 1

    .prologue
    .line 155
    sget-object v0, Lorg/tukaani/xz/BasicArrayCache$LazyHolder;->INSTANCE:Lorg/tukaani/xz/BasicArrayCache;

    return-object v0
.end method

.method private static putArray(Lorg/tukaani/xz/BasicArrayCache$CacheMap;Ljava/lang/Object;I)V
    .registers 5
    .param p2, "size"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/tukaani/xz/BasicArrayCache$CacheMap",
            "<TT;>;TT;I)V"
        }
    .end annotation

    .prologue
    .line 206
    .local p0, "cache":Lorg/tukaani/xz/BasicArrayCache$CacheMap;, "Lorg/tukaani/xz/BasicArrayCache$CacheMap<TT;>;"
    .local p1, "array":Ljava/lang/Object;, "TT;"
    const v1, 0x8000

    if-ge p2, v1, :cond_6

    .line 224
    :goto_5
    return-void

    .line 211
    :cond_6
    monitor-enter p0

    .line 216
    :try_start_7
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/tukaani/xz/BasicArrayCache$CacheMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/tukaani/xz/BasicArrayCache$CyclicStack;

    .line 217
    .local v0, "stack":Lorg/tukaani/xz/BasicArrayCache$CyclicStack;, "Lorg/tukaani/xz/BasicArrayCache$CyclicStack<Ljava/lang/ref/Reference<TT;>;>;"
    if-nez v0, :cond_20

    .line 218
    new-instance v0, Lorg/tukaani/xz/BasicArrayCache$CyclicStack;

    .end local v0    # "stack":Lorg/tukaani/xz/BasicArrayCache$CyclicStack;, "Lorg/tukaani/xz/BasicArrayCache$CyclicStack<Ljava/lang/ref/Reference<TT;>;>;"
    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/tukaani/xz/BasicArrayCache$CyclicStack;-><init>(Lorg/tukaani/xz/BasicArrayCache$1;)V

    .line 219
    .restart local v0    # "stack":Lorg/tukaani/xz/BasicArrayCache$CyclicStack;, "Lorg/tukaani/xz/BasicArrayCache$CyclicStack<Ljava/lang/ref/Reference<TT;>;>;"
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Lorg/tukaani/xz/BasicArrayCache$CacheMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    :cond_20
    monitor-exit p0
    :try_end_21
    .catchall {:try_start_7 .. :try_end_21} :catchall_2a

    .line 223
    new-instance v1, Ljava/lang/ref/SoftReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Lorg/tukaani/xz/BasicArrayCache$CyclicStack;->push(Ljava/lang/Object;)V

    goto :goto_5

    .line 221
    .end local v0    # "stack":Lorg/tukaani/xz/BasicArrayCache$CyclicStack;, "Lorg/tukaani/xz/BasicArrayCache$CyclicStack<Ljava/lang/ref/Reference<TT;>;>;"
    :catchall_2a
    move-exception v1

    :try_start_2b
    monitor-exit p0
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2a

    throw v1
.end method


# virtual methods
.method public getByteArray(IZ)[B
    .registers 5
    .param p1, "size"    # I
    .param p2, "fillWithZeros"    # Z

    .prologue
    .line 238
    iget-object v1, p0, Lorg/tukaani/xz/BasicArrayCache;->byteArrayCache:Lorg/tukaani/xz/BasicArrayCache$CacheMap;

    invoke-static {v1, p1}, Lorg/tukaani/xz/BasicArrayCache;->getArray(Lorg/tukaani/xz/BasicArrayCache$CacheMap;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 240
    .local v0, "array":[B
    if-nez v0, :cond_d

    .line 241
    new-array v0, p1, [B

    .line 245
    :cond_c
    :goto_c
    return-object v0

    .line 242
    :cond_d
    if-eqz p2, :cond_c

    .line 243
    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([BB)V

    goto :goto_c
.end method

.method public getIntArray(IZ)[I
    .registers 5
    .param p1, "size"    # I
    .param p2, "fillWithZeros"    # Z

    .prologue
    .line 262
    iget-object v1, p0, Lorg/tukaani/xz/BasicArrayCache;->intArrayCache:Lorg/tukaani/xz/BasicArrayCache$CacheMap;

    invoke-static {v1, p1}, Lorg/tukaani/xz/BasicArrayCache;->getArray(Lorg/tukaani/xz/BasicArrayCache$CacheMap;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 264
    .local v0, "array":[I
    if-nez v0, :cond_d

    .line 265
    new-array v0, p1, [I

    .line 269
    :cond_c
    :goto_c
    return-object v0

    .line 266
    :cond_d
    if-eqz p2, :cond_c

    .line 267
    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    goto :goto_c
.end method

.method public putArray([B)V
    .registers 4
    .param p1, "array"    # [B

    .prologue
    .line 255
    iget-object v0, p0, Lorg/tukaani/xz/BasicArrayCache;->byteArrayCache:Lorg/tukaani/xz/BasicArrayCache$CacheMap;

    array-length v1, p1

    invoke-static {v0, p1, v1}, Lorg/tukaani/xz/BasicArrayCache;->putArray(Lorg/tukaani/xz/BasicArrayCache$CacheMap;Ljava/lang/Object;I)V

    .line 256
    return-void
.end method

.method public putArray([I)V
    .registers 4
    .param p1, "array"    # [I

    .prologue
    .line 279
    iget-object v0, p0, Lorg/tukaani/xz/BasicArrayCache;->intArrayCache:Lorg/tukaani/xz/BasicArrayCache$CacheMap;

    array-length v1, p1

    invoke-static {v0, p1, v1}, Lorg/tukaani/xz/BasicArrayCache;->putArray(Lorg/tukaani/xz/BasicArrayCache$CacheMap;Ljava/lang/Object;I)V

    .line 280
    return-void
.end method
