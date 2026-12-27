.class Lhu/sajat/hoto/MainActivity$12;
.super Ljava/lang/Thread;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/hoto/MainActivity;->installModule()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/hoto/MainActivity;


# direct methods
.method constructor <init>(Lhu/sajat/hoto/MainActivity;)V
    .registers 2

    .prologue
    .line 255
    iput-object p1, p0, Lhu/sajat/hoto/MainActivity$12;->this$0:Lhu/sajat/hoto/MainActivity;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .prologue
    const/4 v6, 0x0

    .line 259
    :try_start_1
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lhu/sajat/hoto/MainActivity$12;->this$0:Lhu/sajat/hoto/MainActivity;

    invoke-virtual {v1}, Lhu/sajat/hoto/MainActivity;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "module.zip"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 260
    iget-object v1, p0, Lhu/sajat/hoto/MainActivity$12;->this$0:Lhu/sajat/hoto/MainActivity;

    invoke-virtual {v1}, Lhu/sajat/hoto/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "module.zip"

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 261
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 262
    const/16 v3, 0x4000

    new-array v3, v3, [B

    .line 263
    :goto_23
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_54

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/OutputStream;->write([BII)V
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_2d} :catch_2e

    goto :goto_23

    .line 273
    :catch_2e
    move-exception v0

    .line 274
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Hiba: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 276
    :goto_42
    iget-object v1, p0, Lhu/sajat/hoto/MainActivity$12;->this$0:Lhu/sajat/hoto/MainActivity;

    # setter for: Lhu/sajat/hoto/MainActivity;->busy:Z
    invoke-static {v1, v6}, Lhu/sajat/hoto/MainActivity;->access$1602(Lhu/sajat/hoto/MainActivity;Z)Z

    .line 277
    iget-object v1, p0, Lhu/sajat/hoto/MainActivity$12;->this$0:Lhu/sajat/hoto/MainActivity;

    const-string v2, "Telep\u00edt\u00e9s"

    # invokes: Lhu/sajat/hoto/MainActivity;->tell(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v1, v2, v0}, Lhu/sajat/hoto/MainActivity;->access$800(Lhu/sajat/hoto/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 278
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity$12;->this$0:Lhu/sajat/hoto/MainActivity;

    # invokes: Lhu/sajat/hoto/MainActivity;->check()V
    invoke-static {v0}, Lhu/sajat/hoto/MainActivity;->access$700(Lhu/sajat/hoto/MainActivity;)V

    .line 279
    return-void

    .line 264
    :cond_54
    :try_start_54
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .line 265
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 266
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 267
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 268
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cp "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " /data/local/tmp/tc-module.zip && chmod 644 /data/local/tmp/tc-module.zip && ( magisk --install-module /data/local/tmp/tc-module.zip || ksud module install /data/local/tmp/tc-module.zip || ap module install /data/local/tmp/tc-module.zip ); R=$?; rm -f /data/local/tmp/tc-module.zip; exit $R"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lhu/sajat/hoto/MainActivity$12$1;

    invoke-direct {v2, p0, v1}, Lhu/sajat/hoto/MainActivity$12$1;-><init>(Lhu/sajat/hoto/MainActivity$12;Ljava/lang/StringBuilder;)V

    # invokes: Lhu/sajat/hoto/MainActivity;->su(Ljava/lang/String;Lhu/sajat/hoto/MainActivity$Line;)I
    invoke-static {v0, v2}, Lhu/sajat/hoto/MainActivity;->access$1100(Ljava/lang/String;Lhu/sajat/hoto/MainActivity$Line;)I

    move-result v0

    .line 271
    if-nez v0, :cond_8a

    const-string v0, "A modul telep\u00edtve. Ind\u00edtsd \u00fajra a telefont, hogy m\u0171k\u00f6dj\u00f6n."

    goto :goto_42

    .line 272
    :cond_8a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Nem siker\u00fclt telep\u00edteni (root vagy Magisk/KernelSU hi\u00e1nyzik?).\n\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_9c
    .catch Ljava/lang/Exception; {:try_start_54 .. :try_end_9c} :catch_2e

    move-result-object v0

    goto :goto_42
.end method
