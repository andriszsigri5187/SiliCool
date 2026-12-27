.class Lhu/sajat/osb/MainActivity$40;
.super Ljava/lang/Thread;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity;->download(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/osb/MainActivity;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 1730
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$40;->this$0:Lhu/sajat/osb/MainActivity;

    iput-object p2, p0, Lhu/sajat/osb/MainActivity$40;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 23

    .prologue
    .line 1732
    const/4 v5, 0x0

    .line 1734
    :try_start_1
    move-object/from16 v0, p0

    iget-object v4, v0, Lhu/sajat/osb/MainActivity$40;->val$url:Ljava/lang/String;

    .line 1735
    const/4 v2, 0x0

    .line 1736
    const/4 v3, 0x0

    .line 1737
    const/4 v6, 0x0

    :goto_8
    const/16 v7, 0x8

    if-ge v6, v7, :cond_5a

    .line 1738
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    .line 1739
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 1740
    const/16 v3, 0x4e20

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1741
    const/16 v3, 0x7530

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1742
    const-string v3, "User-Agent"

    const-string v7, "Wget/1.21"

    invoke-virtual {v2, v3, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1743
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    .line 1744
    const/16 v7, 0x12c

    if-lt v3, v7, :cond_5a

    const/16 v7, 0x190

    if-ge v3, v7, :cond_5a

    const-string v7, "Location"

    invoke-virtual {v2, v7}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_5a

    .line 1745
    new-instance v7, Ljava/net/URL;

    new-instance v8, Ljava/net/URL;

    invoke-direct {v8, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    const-string v4, "Location"

    invoke-virtual {v2, v4}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v7, v8, v4}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1746
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 1737
    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    :cond_5a
    move-object v8, v2

    .line 1751
    const/16 v2, 0xc8

    if-eq v3, v2, :cond_c5

    new-instance v2, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "A szerver hib\u00e1t adott: "

    invoke-static {v6}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_7c
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_7c} :catch_7c

    .line 1849
    :catch_7c
    move-exception v2

    .line 1850
    if-eqz v5, :cond_8c

    move-object/from16 v0, p0

    iget-object v3, v0, Lhu/sajat/osb/MainActivity$40;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-virtual {v3}, Lhu/sajat/osb/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v6, 0x0

    invoke-virtual {v3, v5, v4, v6}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1851
    :cond_8c
    move-object/from16 v0, p0

    iget-object v3, v0, Lhu/sajat/osb/MainActivity$40;->this$0:Lhu/sajat/osb/MainActivity;

    # getter for: Lhu/sajat/osb/MainActivity;->cancel:Z
    invoke-static {v3}, Lhu/sajat/osb/MainActivity;->access$300(Lhu/sajat/osb/MainActivity;)Z

    move-result v3

    if-eqz v3, :cond_387

    .line 1852
    move-object/from16 v0, p0

    iget-object v2, v0, Lhu/sajat/osb/MainActivity$40;->this$0:Lhu/sajat/osb/MainActivity;

    const/4 v3, 0x0

    # setter for: Lhu/sajat/osb/MainActivity;->busy:Z
    invoke-static {v2, v3}, Lhu/sajat/osb/MainActivity;->access$1602(Lhu/sajat/osb/MainActivity;Z)Z

    .line 1853
    move-object/from16 v0, p0

    iget-object v2, v0, Lhu/sajat/osb/MainActivity$40;->this$0:Lhu/sajat/osb/MainActivity;

    const/4 v3, 0x0

    # setter for: Lhu/sajat/osb/MainActivity;->downloading:Z
    invoke-static {v2, v3}, Lhu/sajat/osb/MainActivity;->access$4902(Lhu/sajat/osb/MainActivity;Z)Z

    .line 1854
    move-object/from16 v0, p0

    iget-object v2, v0, Lhu/sajat/osb/MainActivity$40;->this$0:Lhu/sajat/osb/MainActivity;

    const-string v3, "Let\u00f6lt\u00e9s megszak\u00edtva."

    invoke-static {v3}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const v4, -0x656c43

    # invokes: Lhu/sajat/osb/MainActivity;->say(Ljava/lang/String;I)V
    invoke-static {v2, v3, v4}, Lhu/sajat/osb/MainActivity;->access$3600(Lhu/sajat/osb/MainActivity;Ljava/lang/String;I)V

    .line 1855
    move-object/from16 v0, p0

    iget-object v2, v0, Lhu/sajat/osb/MainActivity$40;->this$0:Lhu/sajat/osb/MainActivity;

    new-instance v3, Lhu/sajat/osb/MainActivity$40$2;

    move-object/from16 v0, p0

    invoke-direct {v3, v0}, Lhu/sajat/osb/MainActivity$40$2;-><init>(Lhu/sajat/osb/MainActivity$40;)V

    invoke-virtual {v2, v3}, Lhu/sajat/osb/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1860
    :goto_c4
    return-void

    .line 1752
    :cond_c5
    :try_start_c5
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v2

    .line 1753
    if-eqz v2, :cond_e3

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v3, "text/html"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_e3

    .line 1754
    new-instance v2, Ljava/io/IOException;

    const-string v3, "Ez egy weboldal, nem f\u00e1jl. M\u00e1sold ki a k\u00f6zvetlen let\u00f6lt\u00e9si linket."

    invoke-static {v3}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_e3
    .catch Ljava/lang/Throwable; {:try_start_c5 .. :try_end_e3} :catch_7c

    .line 1755
    :cond_e3
    const-wide/16 v6, -0x1

    .line 1757
    :try_start_e5
    const-string v2, "Content-Length"

    invoke-virtual {v8, v2}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    :try_end_ee
    .catch Ljava/lang/Exception; {:try_start_e5 .. :try_end_ee} :catch_3ac
    .catch Ljava/lang/Throwable; {:try_start_e5 .. :try_end_ee} :catch_7c

    move-result-wide v6

    .line 1760
    :goto_ef
    :try_start_ef
    const-string v2, "Content-Disposition"

    invoke-virtual {v8, v2}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    # invokes: Lhu/sajat/osb/MainActivity;->fileNameOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v4, v2}, Lhu/sajat/osb/MainActivity;->access$4700(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 1761
    invoke-virtual {v14}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    .line 1762
    const-string v3, ".gz"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1ea

    const-string v2, "application/gzip"

    .line 1764
    :goto_107
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 1765
    const-string v9, "_display_name"

    invoke-virtual {v3, v9, v14}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1766
    const-string v9, "mime_type"

    invoke-virtual {v3, v9, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1767
    move-object/from16 v0, p0

    iget-object v2, v0, Lhu/sajat/osb/MainActivity$40;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-virtual {v2}, Lhu/sajat/osb/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v9, "content://media/external/downloads"

    invoke-static {v9}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v9

    invoke-virtual {v2, v9, v3}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    :try_end_127
    .catch Ljava/lang/Throwable; {:try_start_ef .. :try_end_127} :catch_7c

    move-result-object v5

    .line 1769
    const/4 v3, 0x0

    .line 1770
    const-wide/32 v10, 0x600000

    cmp-long v2, v6, v10

    if-ltz v2, :cond_3bf

    .line 1772
    :try_start_130
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    .line 1773
    const/4 v9, 0x1

    invoke-virtual {v2, v9}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 1774
    const/16 v9, 0x4e20

    invoke-virtual {v2, v9}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1775
    const/16 v9, 0x4e20

    invoke-virtual {v2, v9}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1776
    const-string v9, "User-Agent"

    const-string v10, "Wget/1.21"

    invoke-virtual {v2, v9, v10}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1777
    const-string v9, "Range"

    const-string v10, "bytes=0-0"

    invoke-virtual {v2, v9, v10}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1778
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v9

    const/16 v10, 0xce

    if-ne v9, v10, :cond_212

    const/4 v9, 0x1

    .line 1779
    :goto_160
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_163
    .catch Ljava/lang/Exception; {:try_start_130 .. :try_end_163} :catch_215
    .catch Ljava/lang/Throwable; {:try_start_130 .. :try_end_163} :catch_7c

    .line 1783
    :goto_163
    :try_start_163
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 1785
    const-wide/16 v10, 0x0

    .line 1786
    if-eqz v9, :cond_3bb

    .line 1787
    const/4 v2, 0x1

    new-array v8, v2, [J

    const/4 v2, 0x0

    const-wide/16 v12, 0x0

    aput-wide v12, v8, v2

    .line 1788
    move-object/from16 v0, p0

    iget-object v3, v0, Lhu/sajat/osb/MainActivity$40;->this$0:Lhu/sajat/osb/MainActivity;

    # invokes: Lhu/sajat/osb/MainActivity;->downloadRanged(Ljava/lang/String;Landroid/net/Uri;J[J)Z
    invoke-static/range {v3 .. v8}, Lhu/sajat/osb/MainActivity;->access$4800(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Landroid/net/Uri;J[J)Z

    move-result v2

    if-eqz v2, :cond_219

    .line 1789
    const/4 v2, 0x0

    aget-wide v2, v8, v2

    move v8, v9

    .line 1794
    :goto_180
    if-nez v8, :cond_3b8

    .line 1795
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    .line 1796
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 1797
    const/16 v3, 0x4e20

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1798
    const/16 v3, 0x7530

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1799
    const-string v3, "User-Agent"

    const-string v4, "Wget/1.21"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1800
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    .line 1801
    new-instance v15, Ljava/io/BufferedOutputStream;

    move-object/from16 v0, p0

    iget-object v2, v0, Lhu/sajat/osb/MainActivity$40;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-virtual {v2}, Lhu/sajat/osb/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v2

    const/high16 v3, 0x100000

    invoke-direct {v15, v2, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    .line 1802
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    const-wide/16 v2, 0x0

    .line 1803
    const-wide/16 v8, 0x0

    .line 1804
    const/high16 v10, 0x40000

    new-array v0, v10, [B

    move-object/from16 v16, v0
    :try_end_1c7
    .catch Ljava/lang/Throwable; {:try_start_163 .. :try_end_1c7} :catch_7c

    .line 1806
    :goto_1c7
    :try_start_1c7
    move-object/from16 v0, v16

    invoke-virtual {v4, v0}, Ljava/io/InputStream;->read([B)I

    move-result v10

    const/4 v11, -0x1

    if-eq v10, v11, :cond_2c6

    .line 1807
    move-object/from16 v0, p0

    iget-object v11, v0, Lhu/sajat/osb/MainActivity$40;->this$0:Lhu/sajat/osb/MainActivity;

    # getter for: Lhu/sajat/osb/MainActivity;->cancel:Z
    invoke-static {v11}, Lhu/sajat/osb/MainActivity;->access$300(Lhu/sajat/osb/MainActivity;)Z

    move-result v11

    if-eqz v11, :cond_21d

    new-instance v2, Ljava/io/IOException;

    const-string v3, "cancelled"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_1e2
    .catchall {:try_start_1c7 .. :try_end_1e2} :catchall_1e2

    .line 1822
    :catchall_1e2
    move-exception v2

    :try_start_1e3
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 1823
    invoke-virtual {v15}, Ljava/io/OutputStream;->close()V

    .line 1824
    throw v2

    .line 1762
    :cond_1ea
    const-string v3, ".xz"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1f6

    const-string v2, "application/x-xz"

    goto/16 :goto_107

    .line 1763
    :cond_1f6
    const-string v3, ".zip"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_202

    const-string v2, "application/zip"

    goto/16 :goto_107

    :cond_202
    const-string v3, ".7z"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_20e

    const-string v2, "application/x-7z-compressed"

    goto/16 :goto_107

    :cond_20e
    const-string v2, "application/octet-stream"
    :try_end_210
    .catch Ljava/lang/Throwable; {:try_start_1e3 .. :try_end_210} :catch_7c

    goto/16 :goto_107

    .line 1778
    :cond_212
    const/4 v9, 0x0

    goto/16 :goto_160

    .line 1781
    :catch_215
    move-exception v2

    move v9, v3

    goto/16 :goto_163

    .line 1791
    :cond_219
    const/4 v8, 0x0

    move-wide v2, v10

    goto/16 :goto_180

    .line 1808
    :cond_21d
    const/4 v11, 0x0

    :try_start_21e
    move-object/from16 v0, v16

    invoke-virtual {v15, v0, v11, v10}, Ljava/io/OutputStream;->write([BII)V

    .line 1809
    int-to-long v10, v10

    add-long/2addr v8, v10

    .line 1810
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    .line 1811
    sub-long v18, v10, v12

    const-wide/16 v20, 0x2bc

    cmp-long v17, v18, v20

    if-ltz v17, :cond_3b5

    .line 1812
    sub-long v2, v8, v2

    long-to-double v2, v2

    const-wide/high16 v18, 0x4130000000000000L    # 1048576.0

    div-double v2, v2, v18

    sub-long v12, v10, v12

    long-to-double v12, v12

    const-wide v18, 0x408f400000000000L    # 1000.0

    div-double v12, v12, v18

    div-double/2addr v2, v12

    .line 1815
    const-wide/16 v12, 0x0

    cmp-long v12, v6, v12

    if-lez v12, :cond_29b

    .line 1816
    sget-object v12, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v13, "Let\u00f6lt\u00e9s: %d%% \u00b7 %d/%d MB \u00b7 %.1f MB/s"

    invoke-static {v13}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const/16 v17, 0x4

    move/from16 v0, v17

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    const-wide/16 v20, 0x64

    mul-long v20, v20, v8

    div-long v20, v20, v6

    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v19

    aput-object v19, v17, v18

    const/16 v18, 0x1

    const/16 v19, 0x14

    shr-long v20, v8, v19

    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v19

    aput-object v19, v17, v18

    const/16 v18, 0x2

    const/16 v19, 0x14

    shr-long v20, v6, v19

    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v19

    aput-object v19, v17, v18

    const/16 v18, 0x3

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    aput-object v2, v17, v18

    move-object/from16 v0, v17

    invoke-static {v12, v13, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 1818
    :goto_28d
    move-object/from16 v0, p0

    iget-object v3, v0, Lhu/sajat/osb/MainActivity$40;->this$0:Lhu/sajat/osb/MainActivity;

    const v12, -0xa0c01

    # invokes: Lhu/sajat/osb/MainActivity;->say(Ljava/lang/String;I)V
    invoke-static {v3, v2, v12}, Lhu/sajat/osb/MainActivity;->access$3600(Lhu/sajat/osb/MainActivity;Ljava/lang/String;I)V

    move-wide v2, v8

    :goto_298
    move-wide v12, v10

    .line 1820
    goto/16 :goto_1c7

    .line 1817
    :cond_29b
    sget-object v12, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v13, "Let\u00f6lt\u00e9s: %d MB \u00b7 %.1f MB/s"

    invoke-static {v13}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const/16 v17, 0x2

    move/from16 v0, v17

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    const/16 v19, 0x14

    shr-long v20, v8, v19

    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v19

    aput-object v19, v17, v18

    const/16 v18, 0x1

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    aput-object v2, v17, v18

    move-object/from16 v0, v17

    invoke-static {v12, v13, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    :try_end_2c4
    .catchall {:try_start_21e .. :try_end_2c4} :catchall_1e2

    move-result-object v2

    goto :goto_28d

    .line 1822
    :cond_2c6
    :try_start_2c6
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 1823
    invoke-virtual {v15}, Ljava/io/OutputStream;->close()V

    move-wide v10, v8

    .line 1826
    :goto_2cd
    move-object/from16 v0, p0

    iget-object v2, v0, Lhu/sajat/osb/MainActivity$40;->this$0:Lhu/sajat/osb/MainActivity;

    # getter for: Lhu/sajat/osb/MainActivity;->cancel:Z
    invoke-static {v2}, Lhu/sajat/osb/MainActivity;->access$300(Lhu/sajat/osb/MainActivity;)Z

    move-result v2

    if-eqz v2, :cond_2df

    new-instance v2, Ljava/io/IOException;

    const-string v3, "cancelled"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1828
    :cond_2df
    move-object/from16 v0, p0

    iget-object v2, v0, Lhu/sajat/osb/MainActivity$40;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-virtual {v2}, Lhu/sajat/osb/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const/4 v2, 0x1

    new-array v6, v2, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "_display_name"

    aput-object v3, v6, v2

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    .line 1829
    if-eqz v3, :cond_3b2

    .line 1830
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_3af

    const/4 v2, 0x0

    invoke-interface {v3, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 1831
    :goto_303
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 1836
    :goto_306
    move-object/from16 v0, p0

    iget-object v3, v0, Lhu/sajat/osb/MainActivity$40;->this$0:Lhu/sajat/osb/MainActivity;

    const/4 v4, 0x0

    # setter for: Lhu/sajat/osb/MainActivity;->busy:Z
    invoke-static {v3, v4}, Lhu/sajat/osb/MainActivity;->access$1602(Lhu/sajat/osb/MainActivity;Z)Z

    .line 1837
    move-object/from16 v0, p0

    iget-object v3, v0, Lhu/sajat/osb/MainActivity$40;->this$0:Lhu/sajat/osb/MainActivity;

    const/4 v4, 0x0

    # setter for: Lhu/sajat/osb/MainActivity;->downloading:Z
    invoke-static {v3, v4}, Lhu/sajat/osb/MainActivity;->access$4902(Lhu/sajat/osb/MainActivity;Z)Z

    .line 1838
    move-object/from16 v0, p0

    iget-object v3, v0, Lhu/sajat/osb/MainActivity$40;->this$0:Lhu/sajat/osb/MainActivity;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Let\u00f6ltve: "

    invoke-static {v6}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " ("

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v6, 0x14

    shr-long v6, v10, v6

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " MB)"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const v6, -0xcb2c67

    # invokes: Lhu/sajat/osb/MainActivity;->say(Ljava/lang/String;I)V
    invoke-static {v3, v4, v6}, Lhu/sajat/osb/MainActivity;->access$3600(Lhu/sajat/osb/MainActivity;Ljava/lang/String;I)V

    .line 1839
    move-object/from16 v0, p0

    iget-object v3, v0, Lhu/sajat/osb/MainActivity$40;->this$0:Lhu/sajat/osb/MainActivity;

    # getter for: Lhu/sajat/osb/MainActivity;->visible:Z
    invoke-static {v3}, Lhu/sajat/osb/MainActivity;->access$5000(Lhu/sajat/osb/MainActivity;)Z

    move-result v3

    if-nez v3, :cond_377

    move-object/from16 v0, p0

    iget-object v3, v0, Lhu/sajat/osb/MainActivity$40;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-virtual {v3}, Lhu/sajat/osb/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Let\u00f6ltve: "

    invoke-static {v6}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lhu/sajat/osb/Keeper;->finish(Landroid/content/Context;Ljava/lang/String;)V

    .line 1840
    :cond_377
    move-object/from16 v0, p0

    iget-object v3, v0, Lhu/sajat/osb/MainActivity$40;->this$0:Lhu/sajat/osb/MainActivity;

    new-instance v4, Lhu/sajat/osb/MainActivity$40$1;

    move-object/from16 v0, p0

    invoke-direct {v4, v0, v2, v5}, Lhu/sajat/osb/MainActivity$40$1;-><init>(Lhu/sajat/osb/MainActivity$40;Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v3, v4}, Lhu/sajat/osb/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_385
    .catch Ljava/lang/Throwable; {:try_start_2c6 .. :try_end_385} :catch_7c

    goto/16 :goto_c4

    .line 1858
    :cond_387
    move-object/from16 v0, p0

    iget-object v3, v0, Lhu/sajat/osb/MainActivity$40;->this$0:Lhu/sajat/osb/MainActivity;

    const-string v4, "Let\u00f6lt\u00e9s sikertelen"

    invoke-static {v4}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_3a7

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    :goto_39b
    invoke-static {v2}, Lhu/sajat/osb/Tr;->sys(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const v5, -0x48e7b

    # invokes: Lhu/sajat/osb/MainActivity;->finishWork(Ljava/lang/String;Ljava/lang/String;I)V
    invoke-static {v3, v4, v2, v5}, Lhu/sajat/osb/MainActivity;->access$3900(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V

    goto/16 :goto_c4

    :cond_3a7
    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_39b

    .line 1758
    :catch_3ac
    move-exception v2

    goto/16 :goto_ef

    :cond_3af
    move-object v2, v14

    goto/16 :goto_303

    :cond_3b2
    move-object v2, v14

    goto/16 :goto_306

    :cond_3b5
    move-wide v10, v12

    goto/16 :goto_298

    :cond_3b8
    move-wide v10, v2

    goto/16 :goto_2cd

    :cond_3bb
    move-wide v2, v10

    move v8, v9

    goto/16 :goto_180

    :cond_3bf
    move v9, v3

    goto/16 :goto_163
.end method
