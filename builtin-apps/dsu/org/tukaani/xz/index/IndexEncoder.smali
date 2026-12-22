.class public Lorg/tukaani/xz/index/IndexEncoder;
.super Lorg/tukaani/xz/index/IndexBase;
.source "IndexEncoder.java"


# instance fields
.field private final records:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lorg/tukaani/xz/index/IndexRecord;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 3

    .prologue
    .line 25
    new-instance v0, Lorg/tukaani/xz/XZIOException;

    const-string v1, "XZ Stream or its Index has grown too big"

    invoke-direct {v0, v1}, Lorg/tukaani/xz/XZIOException;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lorg/tukaani/xz/index/IndexBase;-><init>(Lorg/tukaani/xz/XZIOException;)V

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/tukaani/xz/index/IndexEncoder;->records:Ljava/util/ArrayList;

    .line 26
    return-void
.end method


# virtual methods
.method public add(JJ)V
    .registers 8
    .param p1, "unpaddedSize"    # J
    .param p3, "uncompressedSize"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/tukaani/xz/XZIOException;
        }
    .end annotation

    .prologue
    .line 30
    invoke-super {p0, p1, p2, p3, p4}, Lorg/tukaani/xz/index/IndexBase;->add(JJ)V

    .line 31
    iget-object v0, p0, Lorg/tukaani/xz/index/IndexEncoder;->records:Ljava/util/ArrayList;

    new-instance v1, Lorg/tukaani/xz/index/IndexRecord;

    invoke-direct {v1, p1, p2, p3, p4}, Lorg/tukaani/xz/index/IndexRecord;-><init>(JJ)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 32
    return-void
.end method

.method public encode(Ljava/io/OutputStream;)V
    .registers 13
    .param p1, "out"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v10, 0x0

    .line 35
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    .line 36
    .local v0, "crc32":Ljava/util/zip/CRC32;
    new-instance v2, Ljava/util/zip/CheckedOutputStream;

    invoke-direct {v2, p1, v0}, Ljava/util/zip/CheckedOutputStream;-><init>(Ljava/io/OutputStream;Ljava/util/zip/Checksum;)V

    .line 39
    .local v2, "outChecked":Ljava/util/zip/CheckedOutputStream;
    invoke-virtual {v2, v10}, Ljava/util/zip/CheckedOutputStream;->write(I)V

    .line 42
    iget-wide v6, p0, Lorg/tukaani/xz/index/IndexEncoder;->recordCount:J

    invoke-static {v2, v6, v7}, Lorg/tukaani/xz/common/EncoderUtil;->encodeVLI(Ljava/io/OutputStream;J)V

    .line 45
    iget-object v6, p0, Lorg/tukaani/xz/index/IndexEncoder;->records:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_19
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_30

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/tukaani/xz/index/IndexRecord;

    .line 46
    .local v3, "record":Lorg/tukaani/xz/index/IndexRecord;
    iget-wide v8, v3, Lorg/tukaani/xz/index/IndexRecord;->unpadded:J

    invoke-static {v2, v8, v9}, Lorg/tukaani/xz/common/EncoderUtil;->encodeVLI(Ljava/io/OutputStream;J)V

    .line 47
    iget-wide v8, v3, Lorg/tukaani/xz/index/IndexRecord;->uncompressed:J

    invoke-static {v2, v8, v9}, Lorg/tukaani/xz/common/EncoderUtil;->encodeVLI(Ljava/io/OutputStream;J)V

    goto :goto_19

    .line 51
    .end local v3    # "record":Lorg/tukaani/xz/index/IndexRecord;
    :cond_30
    invoke-virtual {p0}, Lorg/tukaani/xz/index/IndexEncoder;->getIndexPaddingSize()I

    move-result v1

    .local v1, "i":I
    :goto_34
    if-lez v1, :cond_3c

    .line 52
    invoke-virtual {v2, v10}, Ljava/util/zip/CheckedOutputStream;->write(I)V

    .line 51
    add-int/lit8 v1, v1, -0x1

    goto :goto_34

    .line 55
    :cond_3c
    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v4

    .line 56
    .local v4, "value":J
    const/4 v1, 0x0

    :goto_41
    const/4 v6, 0x4

    if-ge v1, v6, :cond_50

    .line 57
    mul-int/lit8 v6, v1, 0x8

    ushr-long v6, v4, v6

    long-to-int v6, v6

    int-to-byte v6, v6

    invoke-virtual {p1, v6}, Ljava/io/OutputStream;->write(I)V

    .line 56
    add-int/lit8 v1, v1, 0x1

    goto :goto_41

    .line 58
    :cond_50
    return-void
.end method

.method public bridge synthetic getIndexSize()J
    .registers 3

    .prologue
    .line 20
    invoke-super {p0}, Lorg/tukaani/xz/index/IndexBase;->getIndexSize()J

    move-result-wide v0

    return-wide v0
.end method

.method public bridge synthetic getStreamSize()J
    .registers 3

    .prologue
    .line 20
    invoke-super {p0}, Lorg/tukaani/xz/index/IndexBase;->getStreamSize()J

    move-result-wide v0

    return-wide v0
.end method
