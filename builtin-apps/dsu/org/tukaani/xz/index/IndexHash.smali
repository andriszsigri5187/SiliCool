.class public Lorg/tukaani/xz/index/IndexHash;
.super Lorg/tukaani/xz/index/IndexBase;
.source "IndexHash.java"


# instance fields
.field private hash:Lorg/tukaani/xz/check/Check;


# direct methods
.method public constructor <init>()V
    .registers 3

    .prologue
    .line 26
    new-instance v1, Lorg/tukaani/xz/CorruptedInputException;

    invoke-direct {v1}, Lorg/tukaani/xz/CorruptedInputException;-><init>()V

    invoke-direct {p0, v1}, Lorg/tukaani/xz/index/IndexBase;-><init>(Lorg/tukaani/xz/XZIOException;)V

    .line 29
    :try_start_8
    new-instance v1, Lorg/tukaani/xz/check/SHA256;

    invoke-direct {v1}, Lorg/tukaani/xz/check/SHA256;-><init>()V

    iput-object v1, p0, Lorg/tukaani/xz/index/IndexHash;->hash:Lorg/tukaani/xz/check/Check;
    :try_end_f
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_8 .. :try_end_f} :catch_10

    .line 33
    :goto_f
    return-void

    .line 30
    :catch_10
    move-exception v0

    .line 31
    .local v0, "e":Ljava/security/NoSuchAlgorithmException;
    new-instance v1, Lorg/tukaani/xz/check/CRC32;

    invoke-direct {v1}, Lorg/tukaani/xz/check/CRC32;-><init>()V

    iput-object v1, p0, Lorg/tukaani/xz/index/IndexHash;->hash:Lorg/tukaani/xz/check/Check;

    goto :goto_f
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
    .line 37
    invoke-super {p0, p1, p2, p3, p4}, Lorg/tukaani/xz/index/IndexBase;->add(JJ)V

    .line 39
    const/16 v1, 0x10

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 40
    .local v0, "buf":Ljava/nio/ByteBuffer;
    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 41
    invoke-virtual {v0, p3, p4}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 42
    iget-object v1, p0, Lorg/tukaani/xz/index/IndexHash;->hash:Lorg/tukaani/xz/check/Check;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/tukaani/xz/check/Check;->update([B)V

    .line 43
    return-void
.end method

.method public bridge synthetic getIndexSize()J
    .registers 3

    .prologue
    .line 22
    invoke-super {p0}, Lorg/tukaani/xz/index/IndexBase;->getIndexSize()J

    move-result-wide v0

    return-wide v0
.end method

.method public bridge synthetic getStreamSize()J
    .registers 3

    .prologue
    .line 22
    invoke-super {p0}, Lorg/tukaani/xz/index/IndexBase;->getStreamSize()J

    move-result-wide v0

    return-wide v0
.end method

.method public validate(Ljava/io/InputStream;)V
    .registers 24
    .param p1, "in"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 48
    new-instance v2, Ljava/util/zip/CRC32;

    invoke-direct {v2}, Ljava/util/zip/CRC32;-><init>()V

    .line 49
    .local v2, "crc32":Ljava/util/zip/CRC32;
    const/4 v9, 0x0

    invoke-virtual {v2, v9}, Ljava/util/zip/CRC32;->update(I)V

    .line 50
    new-instance v6, Ljava/util/zip/CheckedInputStream;

    move-object/from16 v0, p1

    invoke-direct {v6, v0, v2}, Ljava/util/zip/CheckedInputStream;-><init>(Ljava/io/InputStream;Ljava/util/zip/Checksum;)V

    .line 56
    .local v6, "inChecked":Ljava/util/zip/CheckedInputStream;
    invoke-static {v6}, Lorg/tukaani/xz/common/DecoderUtil;->decodeVLI(Ljava/io/InputStream;)J

    move-result-wide v10

    .line 57
    .local v10, "storedRecordCount":J
    move-object/from16 v0, p0

    iget-wide v0, v0, Lorg/tukaani/xz/index/IndexHash;->recordCount:J

    move-wide/from16 v18, v0

    cmp-long v9, v10, v18

    if-eqz v9, :cond_28

    .line 58
    new-instance v9, Lorg/tukaani/xz/CorruptedInputException;

    const-string v18, "XZ Block Header or the start of XZ Index is corrupt"

    move-object/from16 v0, v18

    invoke-direct {v9, v0}, Lorg/tukaani/xz/CorruptedInputException;-><init>(Ljava/lang/String;)V

    throw v9

    .line 63
    :cond_28
    new-instance v8, Lorg/tukaani/xz/index/IndexHash;

    invoke-direct {v8}, Lorg/tukaani/xz/index/IndexHash;-><init>()V

    .line 64
    .local v8, "stored":Lorg/tukaani/xz/index/IndexHash;
    const-wide/16 v4, 0x0

    .local v4, "i":J
    :goto_2f
    move-object/from16 v0, p0

    iget-wide v0, v0, Lorg/tukaani/xz/index/IndexHash;->recordCount:J

    move-wide/from16 v18, v0

    cmp-long v9, v4, v18

    if-gez v9, :cond_88

    .line 65
    invoke-static {v6}, Lorg/tukaani/xz/common/DecoderUtil;->decodeVLI(Ljava/io/InputStream;)J

    move-result-wide v14

    .line 66
    .local v14, "unpaddedSize":J
    invoke-static {v6}, Lorg/tukaani/xz/common/DecoderUtil;->decodeVLI(Ljava/io/InputStream;)J

    move-result-wide v12

    .line 69
    .local v12, "uncompressedSize":J
    :try_start_41
    invoke-virtual {v8, v14, v15, v12, v13}, Lorg/tukaani/xz/index/IndexHash;->add(JJ)V
    :try_end_44
    .catch Lorg/tukaani/xz/XZIOException; {:try_start_41 .. :try_end_44} :catch_78

    .line 74
    iget-wide v0, v8, Lorg/tukaani/xz/index/IndexHash;->blocksSum:J

    move-wide/from16 v18, v0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lorg/tukaani/xz/index/IndexHash;->blocksSum:J

    move-wide/from16 v20, v0

    cmp-long v9, v18, v20

    if-gtz v9, :cond_6e

    iget-wide v0, v8, Lorg/tukaani/xz/index/IndexHash;->uncompressedSum:J

    move-wide/from16 v18, v0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lorg/tukaani/xz/index/IndexHash;->uncompressedSum:J

    move-wide/from16 v20, v0

    cmp-long v9, v18, v20

    if-gtz v9, :cond_6e

    iget-wide v0, v8, Lorg/tukaani/xz/index/IndexHash;->indexListSize:J

    move-wide/from16 v18, v0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lorg/tukaani/xz/index/IndexHash;->indexListSize:J

    move-wide/from16 v20, v0

    cmp-long v9, v18, v20

    if-lez v9, :cond_83

    .line 77
    :cond_6e
    new-instance v9, Lorg/tukaani/xz/CorruptedInputException;

    const-string v18, "XZ Index is corrupt"

    move-object/from16 v0, v18

    invoke-direct {v9, v0}, Lorg/tukaani/xz/CorruptedInputException;-><init>(Ljava/lang/String;)V

    throw v9

    .line 70
    :catch_78
    move-exception v3

    .line 71
    .local v3, "e":Lorg/tukaani/xz/XZIOException;
    new-instance v9, Lorg/tukaani/xz/CorruptedInputException;

    const-string v18, "XZ Index is corrupt"

    move-object/from16 v0, v18

    invoke-direct {v9, v0}, Lorg/tukaani/xz/CorruptedInputException;-><init>(Ljava/lang/String;)V

    throw v9

    .line 64
    .end local v3    # "e":Lorg/tukaani/xz/XZIOException;
    :cond_83
    const-wide/16 v18, 0x1

    add-long v4, v4, v18

    goto :goto_2f

    .line 80
    .end local v12    # "uncompressedSize":J
    .end local v14    # "unpaddedSize":J
    :cond_88
    iget-wide v0, v8, Lorg/tukaani/xz/index/IndexHash;->blocksSum:J

    move-wide/from16 v18, v0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lorg/tukaani/xz/index/IndexHash;->blocksSum:J

    move-wide/from16 v20, v0

    cmp-long v9, v18, v20

    if-nez v9, :cond_ca

    iget-wide v0, v8, Lorg/tukaani/xz/index/IndexHash;->uncompressedSum:J

    move-wide/from16 v18, v0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lorg/tukaani/xz/index/IndexHash;->uncompressedSum:J

    move-wide/from16 v20, v0

    cmp-long v9, v18, v20

    if-nez v9, :cond_ca

    iget-wide v0, v8, Lorg/tukaani/xz/index/IndexHash;->indexListSize:J

    move-wide/from16 v18, v0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lorg/tukaani/xz/index/IndexHash;->indexListSize:J

    move-wide/from16 v20, v0

    cmp-long v9, v18, v20

    if-nez v9, :cond_ca

    iget-object v9, v8, Lorg/tukaani/xz/index/IndexHash;->hash:Lorg/tukaani/xz/check/Check;

    .line 83
    invoke-virtual {v9}, Lorg/tukaani/xz/check/Check;->finish()[B

    move-result-object v9

    move-object/from16 v0, p0

    iget-object v0, v0, Lorg/tukaani/xz/index/IndexHash;->hash:Lorg/tukaani/xz/check/Check;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Lorg/tukaani/xz/check/Check;->finish()[B

    move-result-object v18

    move-object/from16 v0, v18

    invoke-static {v9, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v9

    if-nez v9, :cond_d4

    .line 84
    :cond_ca
    new-instance v9, Lorg/tukaani/xz/CorruptedInputException;

    const-string v18, "XZ Index is corrupt"

    move-object/from16 v0, v18

    invoke-direct {v9, v0}, Lorg/tukaani/xz/CorruptedInputException;-><init>(Ljava/lang/String;)V

    throw v9

    .line 87
    :cond_d4
    new-instance v7, Ljava/io/DataInputStream;

    invoke-direct {v7, v6}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 88
    .local v7, "inData":Ljava/io/DataInputStream;
    invoke-virtual/range {p0 .. p0}, Lorg/tukaani/xz/index/IndexHash;->getIndexPaddingSize()I

    move-result v4

    .local v4, "i":I
    :goto_dd
    if-lez v4, :cond_f2

    .line 89
    invoke-virtual {v7}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v9

    if-eqz v9, :cond_ef

    .line 90
    new-instance v9, Lorg/tukaani/xz/CorruptedInputException;

    const-string v18, "XZ Index is corrupt"

    move-object/from16 v0, v18

    invoke-direct {v9, v0}, Lorg/tukaani/xz/CorruptedInputException;-><init>(Ljava/lang/String;)V

    throw v9

    .line 88
    :cond_ef
    add-int/lit8 v4, v4, -0x1

    goto :goto_dd

    .line 93
    :cond_f2
    invoke-virtual {v2}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v16

    .line 94
    .local v16, "value":J
    const/4 v4, 0x0

    :goto_f7
    const/4 v9, 0x4

    if-ge v4, v9, :cond_11a

    .line 95
    mul-int/lit8 v9, v4, 0x8

    ushr-long v18, v16, v9

    const-wide/16 v20, 0xff

    and-long v18, v18, v20

    invoke-virtual {v7}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v9

    int-to-long v0, v9

    move-wide/from16 v20, v0

    cmp-long v9, v18, v20

    if-eqz v9, :cond_117

    .line 96
    new-instance v9, Lorg/tukaani/xz/CorruptedInputException;

    const-string v18, "XZ Index is corrupt"

    move-object/from16 v0, v18

    invoke-direct {v9, v0}, Lorg/tukaani/xz/CorruptedInputException;-><init>(Ljava/lang/String;)V

    throw v9

    .line 94
    :cond_117
    add-int/lit8 v4, v4, 0x1

    goto :goto_f7

    .line 97
    :cond_11a
    return-void
.end method
