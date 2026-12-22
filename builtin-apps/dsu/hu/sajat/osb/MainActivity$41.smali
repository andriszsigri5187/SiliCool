.class Lhu/sajat/osb/MainActivity$41;
.super Ljava/lang/Thread;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity;->downloadRanged(Ljava/lang/String;Landroid/net/Uri;J[J)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/osb/MainActivity;

.field final synthetic val$done:Ljava/util/concurrent/atomic/AtomicLong;

.field final synthetic val$end:J

.field final synthetic val$failed:[Z

.field final synthetic val$fch:Ljava/nio/channels/FileChannel;

.field final synthetic val$start:J

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity;Ljava/lang/String;JJ[ZLjava/nio/channels/FileChannel;Ljava/util/concurrent/atomic/AtomicLong;)V
    .registers 11

    .prologue
    .line 1883
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$41;->this$0:Lhu/sajat/osb/MainActivity;

    iput-object p2, p0, Lhu/sajat/osb/MainActivity$41;->val$url:Ljava/lang/String;

    iput-wide p3, p0, Lhu/sajat/osb/MainActivity$41;->val$start:J

    iput-wide p5, p0, Lhu/sajat/osb/MainActivity$41;->val$end:J

    iput-object p7, p0, Lhu/sajat/osb/MainActivity$41;->val$failed:[Z

    iput-object p8, p0, Lhu/sajat/osb/MainActivity$41;->val$fch:Ljava/nio/channels/FileChannel;

    iput-object p9, p0, Lhu/sajat/osb/MainActivity$41;->val$done:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    .prologue
    const/4 v11, 0x1

    const/4 v10, 0x0

    .line 1886
    :try_start_2
    new-instance v0, Ljava/net/URL;

    iget-object v1, p0, Lhu/sajat/osb/MainActivity$41;->val$url:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 1887
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 1888
    const/16 v1, 0x4e20

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1889
    const/16 v1, 0x7530

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1890
    const-string v1, "User-Agent"

    const-string v2, "Wget/1.21"

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1891
    const-string v1, "Range"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "bytes="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, p0, Lhu/sajat/osb/MainActivity$41;->val$start:J

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, p0, Lhu/sajat/osb/MainActivity$41;->val$end:J

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1892
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xce

    if-eq v1, v2, :cond_60

    new-instance v0, Ljava/io/IOException;

    const-string v1, "no-range"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_5a
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_5a} :catch_5a

    .line 1907
    :catch_5a
    move-exception v0

    .line 1908
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$41;->val$failed:[Z

    aput-boolean v11, v0, v10

    .line 1910
    :goto_5f
    return-void

    .line 1893
    :cond_60
    :try_start_60
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    .line 1894
    const/high16 v1, 0x10000

    new-array v1, v1, [B

    .line 1895
    iget-wide v2, p0, Lhu/sajat/osb/MainActivity$41;->val$start:J
    :try_end_6a
    .catch Ljava/lang/Throwable; {:try_start_60 .. :try_end_6a} :catch_5a

    .line 1897
    :goto_6a
    :try_start_6a
    invoke-virtual {v4, v1}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_a3

    .line 1898
    iget-object v6, p0, Lhu/sajat/osb/MainActivity$41;->this$0:Lhu/sajat/osb/MainActivity;

    # getter for: Lhu/sajat/osb/MainActivity;->cancel:Z
    invoke-static {v6}, Lhu/sajat/osb/MainActivity;->access$300(Lhu/sajat/osb/MainActivity;)Z

    move-result v6

    if-nez v6, :cond_80

    iget-object v6, p0, Lhu/sajat/osb/MainActivity$41;->val$failed:[Z

    const/4 v7, 0x0

    aget-boolean v6, v6, v7

    if-eqz v6, :cond_90

    :cond_80
    new-instance v1, Ljava/io/IOException;

    const-string v2, "cancelled"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_88
    .catchall {:try_start_6a .. :try_end_88} :catchall_88

    .line 1904
    :catchall_88
    move-exception v1

    :try_start_89
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 1905
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 1906
    throw v1
    :try_end_90
    .catch Ljava/lang/Throwable; {:try_start_89 .. :try_end_90} :catch_5a

    .line 1899
    :cond_90
    :try_start_90
    iget-object v6, p0, Lhu/sajat/osb/MainActivity$41;->val$fch:Ljava/nio/channels/FileChannel;

    const/4 v7, 0x0

    invoke-static {v1, v7, v5}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v7

    invoke-virtual {v6, v7, v2, v3}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;J)I

    .line 1900
    int-to-long v6, v5

    add-long/2addr v2, v6

    .line 1901
    iget-object v6, p0, Lhu/sajat/osb/MainActivity$41;->val$done:Ljava/util/concurrent/atomic/AtomicLong;

    int-to-long v8, v5

    invoke-virtual {v6, v8, v9}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J
    :try_end_a2
    .catchall {:try_start_90 .. :try_end_a2} :catchall_88

    goto :goto_6a

    .line 1904
    :cond_a3
    :try_start_a3
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 1905
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_a9
    .catch Ljava/lang/Throwable; {:try_start_a3 .. :try_end_a9} :catch_5a

    goto :goto_5f
.end method
