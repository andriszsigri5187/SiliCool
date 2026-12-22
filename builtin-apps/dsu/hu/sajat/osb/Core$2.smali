.class Lhu/sajat/osb/Core$2;
.super Ljava/lang/Thread;
.source "Core.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/Core;->pump(Ljava/io/InputStream;[BILjava/io/OutputStream;Lhu/sajat/osb/Core$Progress;)J
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$failed:[Ljava/lang/Throwable;

.field final synthetic val$free:Ljava/util/concurrent/ArrayBlockingQueue;

.field final synthetic val$full:Ljava/util/concurrent/ArrayBlockingQueue;

.field final synthetic val$src:Ljava/io/InputStream;

.field final synthetic val$stop:[Z


# direct methods
.method constructor <init>(Ljava/util/concurrent/ArrayBlockingQueue;Ljava/io/InputStream;Ljava/util/concurrent/ArrayBlockingQueue;[Z[Ljava/lang/Throwable;)V
    .registers 6

    .prologue
    .line 197
    iput-object p1, p0, Lhu/sajat/osb/Core$2;->val$free:Ljava/util/concurrent/ArrayBlockingQueue;

    iput-object p2, p0, Lhu/sajat/osb/Core$2;->val$src:Ljava/io/InputStream;

    iput-object p3, p0, Lhu/sajat/osb/Core$2;->val$full:Ljava/util/concurrent/ArrayBlockingQueue;

    iput-object p4, p0, Lhu/sajat/osb/Core$2;->val$stop:[Z

    iput-object p5, p0, Lhu/sajat/osb/Core$2;->val$failed:[Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .prologue
    const/4 v7, -0x1

    const/high16 v6, 0x100000

    const/4 v2, 0x0

    .line 201
    :cond_4
    :try_start_4
    iget-object v0, p0, Lhu/sajat/osb/Core$2;->val$free:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    move v1, v2

    .line 203
    :goto_d
    if-ge v1, v6, :cond_1b

    iget-object v3, p0, Lhu/sajat/osb/Core$2;->val$src:Ljava/io/InputStream;

    sub-int v4, v6, v1

    invoke-virtual {v3, v0, v1, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    if-eq v3, v7, :cond_1b

    add-int/2addr v1, v3

    goto :goto_d

    .line 204
    :cond_1b
    iget-object v3, p0, Lhu/sajat/osb/Core$2;->val$full:Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    const/4 v0, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v0

    invoke-virtual {v3, v4}, Ljava/util/concurrent/ArrayBlockingQueue;->put(Ljava/lang/Object;)V

    .line 205
    if-lt v1, v6, :cond_36

    iget-object v0, p0, Lhu/sajat/osb/Core$2;->val$stop:[Z

    const/4 v1, 0x0

    aget-boolean v0, v0, v1
    :try_end_34
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_34} :catch_4b

    if-eqz v0, :cond_4

    .line 211
    :cond_36
    :goto_36
    :try_start_36
    iget-object v0, p0, Lhu/sajat/osb/Core$2;->val$full:Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const/4 v3, 0x0

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const/4 v3, -0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ArrayBlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_4a
    .catch Ljava/lang/InterruptedException; {:try_start_36 .. :try_end_4a} :catch_51

    .line 213
    :goto_4a
    return-void

    .line 207
    :catch_4b
    move-exception v0

    .line 208
    iget-object v1, p0, Lhu/sajat/osb/Core$2;->val$failed:[Ljava/lang/Throwable;

    aput-object v0, v1, v2

    goto :goto_36

    .line 212
    :catch_51
    move-exception v0

    goto :goto_4a
.end method
