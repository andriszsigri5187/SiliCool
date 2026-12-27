.class Lhu/sajat/osb/MainActivity$34;
.super Ljava/lang/Thread;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity;->prepare(Landroid/net/Uri;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/osb/MainActivity;

.field final synthetic val$file:Ljava/lang/String;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 1273
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$34;->this$0:Lhu/sajat/osb/MainActivity;

    iput-object p2, p0, Lhu/sajat/osb/MainActivity$34;->val$uri:Landroid/net/Uri;

    iput-object p3, p0, Lhu/sajat/osb/MainActivity$34;->val$file:Ljava/lang/String;

    iput-object p4, p0, Lhu/sajat/osb/MainActivity$34;->val$name:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    .prologue
    const/4 v11, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 1275
    .line 1278
    :try_start_3
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$34;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-virtual {v0}, Lhu/sajat/osb/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "content://media/external/downloads"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "_display_name LIKE ?"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "osb-dsu%"

    aput-object v5, v3, v4

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1280
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1281
    const-string v1, "_display_name"

    const-string v2, "osb-dsu.raw.gz"

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1282
    const-string v1, "mime_type"

    const-string v2, "application/gzip"

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1283
    iget-object v1, p0, Lhu/sajat/osb/MainActivity$34;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-virtual {v1}, Lhu/sajat/osb/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "content://media/external/downloads"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    :try_end_3e
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3e} :catch_257

    move-result-object v8

    .line 1286
    const-wide/16 v6, -0x1

    .line 1287
    :try_start_41
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$34;->val$uri:Landroid/net/Uri;

    if-eqz v0, :cond_171

    .line 1288
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$34;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-virtual {v0}, Lhu/sajat/osb/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lhu/sajat/osb/MainActivity$34;->val$uri:Landroid/net/Uri;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "_size"

    aput-object v4, v2, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_5b
    .catch Ljava/lang/Throwable; {:try_start_41 .. :try_end_5b} :catch_147

    move-result-object v2

    .line 1289
    if-eqz v2, :cond_26a

    .line 1290
    :try_start_5e
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_267

    const/4 v0, 0x0

    invoke-interface {v2, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-nez v0, :cond_267

    const/4 v0, 0x0

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getLong(I)J
    :try_end_6f
    .catchall {:try_start_5e .. :try_end_6f} :catchall_142

    move-result-wide v6

    move-wide v0, v6

    :goto_71
    :try_start_71
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    :goto_74
    move-wide v6, v0

    .line 1298
    :cond_75
    :goto_75
    const/4 v0, 0x1

    new-array v4, v0, [J

    const/4 v0, 0x0

    aput-wide v6, v4, v0

    .line 1299
    const/4 v0, 0x1

    new-array v5, v0, [Ljava/nio/channels/SeekableByteChannel;

    .line 1300
    const/4 v0, 0x1

    new-array v1, v0, [Lhu/sajat/osb/MainActivity$CountingInputStream;

    .line 1302
    new-instance v6, Lhu/sajat/osb/MainActivity$34$1;

    invoke-direct {v6, p0, v5, v1, v4}, Lhu/sajat/osb/MainActivity$34$1;-><init>(Lhu/sajat/osb/MainActivity$34;[Ljava/nio/channels/SeekableByteChannel;[Lhu/sajat/osb/MainActivity$CountingInputStream;[J)V

    .line 1318
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$34;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-virtual {v0}, Lhu/sajat/osb/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, v8}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v7

    .line 1320
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$34;->val$name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v2, ".7z"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_ac

    iget-object v0, p0, Lhu/sajat/osb/MainActivity$34;->val$name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v2, ".zip"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a5

    :cond_ac
    move v0, v11

    .line 1321
    :goto_ad
    if-eqz v0, :cond_1cc

    .line 1325
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$34;->val$uri:Landroid/net/Uri;

    if-eqz v0, :cond_1a8

    .line 1326
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$34;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-virtual {v0}, Lhu/sajat/osb/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lhu/sajat/osb/MainActivity$34;->val$uri:Landroid/net/Uri;

    const-string v2, "r"

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object v1

    .line 1327
    new-instance v0, Ljava/io/FileInputStream;

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V

    invoke-virtual {v0}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0

    move-object v2, v0

    move-object v3, v1

    .line 1329
    :goto_d0
    const/4 v0, 0x0

    aput-object v2, v5, v0

    .line 1330
    const/4 v0, 0x0

    aget-wide v0, v4, v0
    :try_end_d6
    .catch Ljava/lang/Throwable; {:try_start_71 .. :try_end_d6} :catch_147

    const-wide/16 v10, 0x0

    cmp-long v0, v0, v10

    if-gtz v0, :cond_e3

    .line 1331
    const/4 v0, 0x0

    :try_start_dd
    invoke-interface {v2}, Ljava/nio/channels/SeekableByteChannel;->size()J

    move-result-wide v10

    aput-wide v10, v4, v0
    :try_end_e3
    .catch Ljava/lang/Exception; {:try_start_dd .. :try_end_e3} :catch_25b
    .catch Ljava/lang/Throwable; {:try_start_dd .. :try_end_e3} :catch_147

    .line 1334
    :cond_e3
    :goto_e3
    :try_start_e3
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$34;->val$name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".7z"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b3

    invoke-static {v2, v7, v6}, Lhu/sajat/osb/Core;->convert7z(Ljava/nio/channels/SeekableByteChannel;Ljava/io/OutputStream;Lhu/sajat/osb/Core$Progress;)J
    :try_end_f4
    .catchall {:try_start_e3 .. :try_end_f4} :catchall_1bf

    move-result-wide v0

    .line 1336
    :goto_f5
    :try_start_f5
    invoke-interface {v2}, Ljava/nio/channels/SeekableByteChannel;->close()V

    .line 1337
    if-eqz v3, :cond_fd

    invoke-virtual {v3}, Landroid/os/ParcelFileDescriptor;->close()V

    .line 1338
    :cond_fd
    invoke-virtual {v7}, Ljava/io/OutputStream;->close()V

    move-wide v10, v0

    .line 1353
    :goto_101
    const-string v6, "osb-dsu.raw.gz"

    .line 1354
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$34;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-virtual {v0}, Lhu/sajat/osb/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v3, "_display_name"

    aput-object v3, v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, v8

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 1355
    if-eqz v1, :cond_264

    .line 1356
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_261

    const/4 v0, 0x0

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 1357
    :goto_126
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 1359
    :goto_129
    iget-object v1, p0, Lhu/sajat/osb/MainActivity$34;->val$uri:Landroid/net/Uri;

    if-eqz v1, :cond_232

    iget-object v1, p0, Lhu/sajat/osb/MainActivity$34;->this$0:Lhu/sajat/osb/MainActivity;

    iget-object v2, p0, Lhu/sajat/osb/MainActivity$34;->this$0:Lhu/sajat/osb/MainActivity;

    # getter for: Lhu/sajat/osb/MainActivity;->userdata:I
    invoke-static {v2}, Lhu/sajat/osb/MainActivity;->access$500(Lhu/sajat/osb/MainActivity;)I

    move-result v2

    int-to-long v2, v2

    const-wide/32 v4, 0x40000000

    mul-long/2addr v2, v4

    invoke-static {v0, v10, v11, v2, v3}, Lhu/sajat/osb/Core;->command(Ljava/lang/String;JJ)Ljava/lang/String;

    move-result-object v0

    # invokes: Lhu/sajat/osb/MainActivity;->ready(Ljava/lang/String;)V
    invoke-static {v1, v0}, Lhu/sajat/osb/MainActivity;->access$3800(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)V

    .line 1373
    :goto_141
    return-void

    .line 1290
    :catchall_142
    move-exception v0

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    throw v0
    :try_end_147
    .catch Ljava/lang/Throwable; {:try_start_f5 .. :try_end_147} :catch_147

    .line 1369
    :catch_147
    move-exception v0

    move-object v1, v8

    .line 1370
    :goto_149
    if-eqz v1, :cond_154

    iget-object v2, p0, Lhu/sajat/osb/MainActivity$34;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-virtual {v2}, Lhu/sajat/osb/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, v1, v9, v9}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1371
    :cond_154
    iget-object v1, p0, Lhu/sajat/osb/MainActivity$34;->this$0:Lhu/sajat/osb/MainActivity;

    const-string v2, "Nem siker\u00fclt"

    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_251

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    :goto_166
    invoke-static {v0}, Lhu/sajat/osb/Tr;->sys(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const v3, -0x48e7b

    # invokes: Lhu/sajat/osb/MainActivity;->finishWork(Ljava/lang/String;Ljava/lang/String;I)V
    invoke-static {v1, v2, v0, v3}, Lhu/sajat/osb/MainActivity;->access$3900(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_141

    .line 1294
    :cond_171
    :try_start_171
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "wc -c < "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lhu/sajat/osb/MainActivity$34;->val$file:Ljava/lang/String;

    invoke-static {v1}, Lhu/sajat/osb/Core;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lhu/sajat/osb/MainActivity;->lines(Ljava/lang/String;)Ljava/util/List;
    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->access$2300(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 1295
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_75

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    :try_end_1a2
    .catch Ljava/lang/Exception; {:try_start_171 .. :try_end_1a2} :catch_25e
    .catch Ljava/lang/Throwable; {:try_start_171 .. :try_end_1a2} :catch_147

    move-result-wide v6

    goto/16 :goto_75

    :cond_1a5
    move v0, v10

    .line 1320
    goto/16 :goto_ad

    .line 1328
    :cond_1a8
    :try_start_1a8
    new-instance v0, Lhu/sajat/osb/RootFile;

    iget-object v1, p0, Lhu/sajat/osb/MainActivity$34;->val$file:Ljava/lang/String;

    invoke-direct {v0, v1}, Lhu/sajat/osb/RootFile;-><init>(Ljava/lang/String;)V
    :try_end_1af
    .catch Ljava/lang/Throwable; {:try_start_1a8 .. :try_end_1af} :catch_147

    move-object v2, v0

    move-object v3, v9

    goto/16 :goto_d0

    .line 1334
    :cond_1b3
    :try_start_1b3
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$34;->this$0:Lhu/sajat/osb/MainActivity;

    # invokes: Lhu/sajat/osb/MainActivity;->deviceNames()Ljava/util/Set;
    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->access$3700(Lhu/sajat/osb/MainActivity;)Ljava/util/Set;

    move-result-object v0

    invoke-static {v2, v0, v7, v6}, Lhu/sajat/osb/Core;->convertZip(Ljava/nio/channels/SeekableByteChannel;Ljava/util/Collection;Ljava/io/OutputStream;Lhu/sajat/osb/Core$Progress;)J
    :try_end_1bc
    .catchall {:try_start_1b3 .. :try_end_1bc} :catchall_1bf

    move-result-wide v0

    goto/16 :goto_f5

    .line 1336
    :catchall_1bf
    move-exception v0

    :try_start_1c0
    invoke-interface {v2}, Ljava/nio/channels/SeekableByteChannel;->close()V

    .line 1337
    if-eqz v3, :cond_1c8

    invoke-virtual {v3}, Landroid/os/ParcelFileDescriptor;->close()V

    .line 1338
    :cond_1c8
    invoke-virtual {v7}, Ljava/io/OutputStream;->close()V

    .line 1339
    throw v0

    .line 1342
    :cond_1cc
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$34;->val$uri:Landroid/net/Uri;

    if-eqz v0, :cond_1f3

    iget-object v0, p0, Lhu/sajat/osb/MainActivity$34;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-virtual {v0}, Lhu/sajat/osb/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v2, p0, Lhu/sajat/osb/MainActivity$34;->val$uri:Landroid/net/Uri;

    invoke-virtual {v0, v2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    .line 1344
    :goto_1dc
    new-instance v2, Lhu/sajat/osb/MainActivity$CountingInputStream;

    invoke-direct {v2, v0}, Lhu/sajat/osb/MainActivity$CountingInputStream;-><init>(Ljava/io/InputStream;)V

    .line 1345
    const/4 v0, 0x0

    aput-object v2, v1, v0
    :try_end_1e4
    .catch Ljava/lang/Throwable; {:try_start_1c0 .. :try_end_1e4} :catch_147

    .line 1347
    :try_start_1e4
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$34;->val$name:Ljava/lang/String;

    invoke-static {v2, v0, v7, v6}, Lhu/sajat/osb/Core;->convert(Ljava/io/InputStream;Ljava/lang/String;Ljava/io/OutputStream;Lhu/sajat/osb/Core$Progress;)J
    :try_end_1e9
    .catchall {:try_start_1e4 .. :try_end_1e9} :catchall_22a

    move-result-wide v0

    .line 1349
    :try_start_1ea
    invoke-virtual {v2}, Lhu/sajat/osb/MainActivity$CountingInputStream;->close()V

    .line 1350
    invoke-virtual {v7}, Ljava/io/OutputStream;->close()V

    move-wide v10, v0

    .line 1351
    goto/16 :goto_101

    .line 1343
    :cond_1f3
    new-instance v0, Ljava/lang/ProcessBuilder;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "su"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "-c"

    aput-object v4, v2, v3

    const/4 v3, 0x2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "cat "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lhu/sajat/osb/MainActivity$34;->val$file:Ljava/lang/String;

    invoke-static {v5}, Lhu/sajat/osb/Core;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-direct {v0, v2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    goto :goto_1dc

    .line 1349
    :catchall_22a
    move-exception v0

    invoke-virtual {v2}, Lhu/sajat/osb/MainActivity$CountingInputStream;->close()V

    .line 1350
    invoke-virtual {v7}, Ljava/io/OutputStream;->close()V

    .line 1351
    throw v0

    .line 1361
    :cond_232
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/storage/emulated/0/Download/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1362
    iget-object v1, p0, Lhu/sajat/osb/MainActivity$34;->this$0:Lhu/sajat/osb/MainActivity;

    new-instance v2, Lhu/sajat/osb/MainActivity$34$2;

    invoke-direct {v2, p0, v0}, Lhu/sajat/osb/MainActivity$34$2;-><init>(Lhu/sajat/osb/MainActivity$34;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lhu/sajat/osb/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_24f
    .catch Ljava/lang/Throwable; {:try_start_1ea .. :try_end_24f} :catch_147

    goto/16 :goto_141

    .line 1371
    :cond_251
    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_166

    .line 1369
    :catch_257
    move-exception v0

    move-object v1, v9

    goto/16 :goto_149

    .line 1331
    :catch_25b
    move-exception v0

    goto/16 :goto_e3

    .line 1296
    :catch_25e
    move-exception v0

    goto/16 :goto_75

    :cond_261
    move-object v0, v6

    goto/16 :goto_126

    :cond_264
    move-object v0, v6

    goto/16 :goto_129

    :cond_267
    move-wide v0, v6

    goto/16 :goto_71

    :cond_26a
    move-wide v0, v6

    goto/16 :goto_74
.end method
