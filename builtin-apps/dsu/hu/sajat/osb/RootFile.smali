.class Lhu/sajat/osb/RootFile;
.super Ljava/lang/Object;
.source "RootFile.java"

# interfaces
.implements Ljava/nio/channels/SeekableByteChannel;


# instance fields
.field private in:Ljava/io/InputStream;

.field private open:Z

.field private final path:Ljava/lang/String;

.field private pos:J

.field private proc:Ljava/lang/Process;

.field private final size:J

.field private streamPos:J


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v5, 0x1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lhu/sajat/osb/RootFile;->streamPos:J

    .line 17
    iput-boolean v5, p0, Lhu/sajat/osb/RootFile;->open:Z

    .line 20
    iput-object p1, p0, Lhu/sajat/osb/RootFile;->path:Ljava/lang/String;

    .line 21
    new-instance v0, Ljava/lang/ProcessBuilder;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "su"

    aput-object v3, v1, v2

    const-string v2, "-c"

    aput-object v2, v1, v5

    const/4 v2, 0x2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "wc -c < "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {p1}, Lhu/sajat/osb/Core;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-direct {v0, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    .line 22
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    .line 23
    :try_start_51
    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I
    :try_end_54
    .catch Ljava/lang/InterruptedException; {:try_start_51 .. :try_end_54} :catch_7d

    .line 25
    :goto_54
    :try_start_54
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lhu/sajat/osb/RootFile;->size:J
    :try_end_5e
    .catch Ljava/lang/Exception; {:try_start_54 .. :try_end_5e} :catch_5f

    .line 29
    return-void

    .line 26
    :catch_5f
    move-exception v0

    .line 27
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Nem siker\u00fclt megnyitni: "

    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 23
    :catch_7d
    move-exception v0

    goto :goto_54
.end method

.method private stream()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 32
    iget-object v0, p0, Lhu/sajat/osb/RootFile;->in:Ljava/io/InputStream;

    if-eqz v0, :cond_d

    iget-wide v0, p0, Lhu/sajat/osb/RootFile;->streamPos:J

    iget-wide v2, p0, Lhu/sajat/osb/RootFile;->pos:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_d

    .line 37
    :goto_c
    return-void

    .line 33
    :cond_d
    iget-object v0, p0, Lhu/sajat/osb/RootFile;->proc:Ljava/lang/Process;

    if-eqz v0, :cond_16

    iget-object v0, p0, Lhu/sajat/osb/RootFile;->proc:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 34
    :cond_16
    new-instance v0, Ljava/lang/ProcessBuilder;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "su"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "-c"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "tail -c +"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, p0, Lhu/sajat/osb/RootFile;->pos:J

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lhu/sajat/osb/RootFile;->path:Ljava/lang/String;

    invoke-static {v4}, Lhu/sajat/osb/Core;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-direct {v0, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/osb/RootFile;->proc:Ljava/lang/Process;

    .line 35
    new-instance v0, Ljava/io/BufferedInputStream;

    iget-object v1, p0, Lhu/sajat/osb/RootFile;->proc:Ljava/lang/Process;

    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    const/high16 v2, 0x100000

    invoke-direct {v0, v1, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    iput-object v0, p0, Lhu/sajat/osb/RootFile;->in:Ljava/io/InputStream;

    .line 36
    iget-wide v0, p0, Lhu/sajat/osb/RootFile;->pos:J

    iput-wide v0, p0, Lhu/sajat/osb/RootFile;->streamPos:J

    goto :goto_c
.end method


# virtual methods
.method public close()V
    .registers 2

    .prologue
    .line 62
    const/4 v0, 0x0

    iput-boolean v0, p0, Lhu/sajat/osb/RootFile;->open:Z

    .line 63
    iget-object v0, p0, Lhu/sajat/osb/RootFile;->proc:Ljava/lang/Process;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lhu/sajat/osb/RootFile;->proc:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 64
    :cond_c
    return-void
.end method

.method public isOpen()Z
    .registers 2

    .prologue
    .line 58
    iget-boolean v0, p0, Lhu/sajat/osb/RootFile;->open:Z

    return v0
.end method

.method public position()J
    .registers 3

    .prologue
    .line 54
    iget-wide v0, p0, Lhu/sajat/osb/RootFile;->pos:J

    return-wide v0
.end method

.method public position(J)Ljava/nio/channels/SeekableByteChannel;
    .registers 4

    .prologue
    .line 55
    iput-wide p1, p0, Lhu/sajat/osb/RootFile;->pos:J

    return-object p0
.end method

.method public read(Ljava/nio/ByteBuffer;)I
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v8, 0x0

    const/4 v0, -0x1

    .line 41
    iget-wide v2, p0, Lhu/sajat/osb/RootFile;->pos:J

    iget-wide v4, p0, Lhu/sajat/osb/RootFile;->size:J

    cmp-long v1, v2, v4

    if-ltz v1, :cond_b

    .line 50
    :cond_a
    :goto_a
    return v0

    .line 42
    :cond_b
    invoke-direct {p0}, Lhu/sajat/osb/RootFile;->stream()V

    .line 43
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    int-to-long v2, v1

    iget-wide v4, p0, Lhu/sajat/osb/RootFile;->size:J

    iget-wide v6, p0, Lhu/sajat/osb/RootFile;->pos:J

    sub-long/2addr v4, v6

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v1, v2

    .line 44
    const/high16 v2, 0x10000

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    new-array v2, v1, [B

    .line 45
    iget-object v1, p0, Lhu/sajat/osb/RootFile;->in:Ljava/io/InputStream;

    array-length v3, v2

    invoke-virtual {v1, v2, v8, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    .line 46
    if-ltz v1, :cond_a

    .line 47
    invoke-virtual {p1, v2, v8, v1}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 48
    iget-wide v2, p0, Lhu/sajat/osb/RootFile;->pos:J

    int-to-long v4, v1

    add-long/2addr v2, v4

    iput-wide v2, p0, Lhu/sajat/osb/RootFile;->pos:J

    .line 49
    iget-wide v2, p0, Lhu/sajat/osb/RootFile;->pos:J

    iput-wide v2, p0, Lhu/sajat/osb/RootFile;->streamPos:J

    move v0, v1

    .line 50
    goto :goto_a
.end method

.method public size()J
    .registers 3

    .prologue
    .line 56
    iget-wide v0, p0, Lhu/sajat/osb/RootFile;->size:J

    return-wide v0
.end method

.method public truncate(J)Ljava/nio/channels/SeekableByteChannel;
    .registers 4

    .prologue
    .line 57
    new-instance v0, Ljava/nio/channels/NonWritableChannelException;

    invoke-direct {v0}, Ljava/nio/channels/NonWritableChannelException;-><init>()V

    throw v0
.end method

.method public write(Ljava/nio/ByteBuffer;)I
    .registers 3

    .prologue
    .line 53
    new-instance v0, Ljava/nio/channels/NonWritableChannelException;

    invoke-direct {v0}, Ljava/nio/channels/NonWritableChannelException;-><init>()V

    throw v0
.end method
