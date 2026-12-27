.class Lorg/tukaani/xz/BasicArrayCache$CyclicStack;
.super Ljava/lang/Object;
.source "BasicArrayCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/tukaani/xz/BasicArrayCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CyclicStack"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final elements:[Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TT;"
        }
    .end annotation
.end field

.field private pos:I


# direct methods
.method private constructor <init>()V
    .registers 2

    .prologue
    .line 62
    .local p0, "this":Lorg/tukaani/xz/BasicArrayCache$CyclicStack;, "Lorg/tukaani/xz/BasicArrayCache$CyclicStack<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    const/16 v0, 0x200

    new-array v0, v0, [Ljava/lang/Object;

    iput-object v0, p0, Lorg/tukaani/xz/BasicArrayCache$CyclicStack;->elements:[Ljava/lang/Object;

    .line 80
    const/4 v0, 0x0

    iput v0, p0, Lorg/tukaani/xz/BasicArrayCache$CyclicStack;->pos:I

    return-void
.end method

.method synthetic constructor <init>(Lorg/tukaani/xz/BasicArrayCache$1;)V
    .registers 2
    .param p1, "x0"    # Lorg/tukaani/xz/BasicArrayCache$1;

    .prologue
    .line 62
    .local p0, "this":Lorg/tukaani/xz/BasicArrayCache$CyclicStack;, "Lorg/tukaani/xz/BasicArrayCache$CyclicStack<TT;>;"
    invoke-direct {p0}, Lorg/tukaani/xz/BasicArrayCache$CyclicStack;-><init>()V

    return-void
.end method


# virtual methods
.method public declared-synchronized pop()Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .prologue
    .line 87
    .local p0, "this":Lorg/tukaani/xz/BasicArrayCache$CyclicStack;, "Lorg/tukaani/xz/BasicArrayCache$CyclicStack<TT;>;"
    monitor-enter p0

    :try_start_1
    iget-object v1, p0, Lorg/tukaani/xz/BasicArrayCache$CyclicStack;->elements:[Ljava/lang/Object;

    iget v2, p0, Lorg/tukaani/xz/BasicArrayCache$CyclicStack;->pos:I

    aget-object v0, v1, v2

    .line 88
    .local v0, "e":Ljava/lang/Object;, "TT;"
    iget-object v1, p0, Lorg/tukaani/xz/BasicArrayCache$CyclicStack;->elements:[Ljava/lang/Object;

    iget v2, p0, Lorg/tukaani/xz/BasicArrayCache$CyclicStack;->pos:I

    const/4 v3, 0x0

    aput-object v3, v1, v2

    .line 89
    iget v1, p0, Lorg/tukaani/xz/BasicArrayCache$CyclicStack;->pos:I

    add-int/lit8 v1, v1, -0x1

    and-int/lit16 v1, v1, 0x1ff

    iput v1, p0, Lorg/tukaani/xz/BasicArrayCache$CyclicStack;->pos:I
    :try_end_16
    .catchall {:try_start_1 .. :try_end_16} :catchall_18

    .line 90
    monitor-exit p0

    return-object v0

    .line 87
    .end local v0    # "e":Ljava/lang/Object;, "TT;"
    :catchall_18
    move-exception v1

    monitor-exit p0

    throw v1
.end method

.method public declared-synchronized push(Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .prologue
    .line 98
    .local p0, "this":Lorg/tukaani/xz/BasicArrayCache$CyclicStack;, "Lorg/tukaani/xz/BasicArrayCache$CyclicStack<TT;>;"
    .local p1, "e":Ljava/lang/Object;, "TT;"
    monitor-enter p0

    :try_start_1
    iget v0, p0, Lorg/tukaani/xz/BasicArrayCache$CyclicStack;->pos:I

    add-int/lit8 v0, v0, 0x1

    and-int/lit16 v0, v0, 0x1ff

    iput v0, p0, Lorg/tukaani/xz/BasicArrayCache$CyclicStack;->pos:I

    .line 99
    iget-object v0, p0, Lorg/tukaani/xz/BasicArrayCache$CyclicStack;->elements:[Ljava/lang/Object;

    iget v1, p0, Lorg/tukaani/xz/BasicArrayCache$CyclicStack;->pos:I

    aput-object p1, v0, v1
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_11

    .line 100
    monitor-exit p0

    return-void

    .line 98
    :catchall_11
    move-exception v0

    monitor-exit p0

    throw v0
.end method
