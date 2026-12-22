.class Lhu/sajat/osb/MainActivity$38;
.super Ljava/lang/Thread;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity;->cleanOld()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/osb/MainActivity;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity;)V
    .registers 2

    .prologue
    .line 1650
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$38;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    .prologue
    const/4 v6, 0x0

    .line 1653
    :try_start_1
    const-string v0, "content://media/external/downloads"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 1654
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$38;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-virtual {v0}, Lhu/sajat/osb/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "_id"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "date_modified"

    aput-object v4, v2, v3

    const-string v3, "_display_name LIKE ?"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    const-string v7, "osb-dsu%"

    aput-object v7, v4, v5

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 1656
    if-eqz v2, :cond_6e

    .line 1657
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v8, 0x3e8

    div-long/2addr v4, v8

    const-wide/16 v8, 0x5460

    sub-long/2addr v4, v8

    move v0, v6

    .line 1658
    :cond_36
    :goto_36
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_5c

    .line 1659
    const/4 v3, 0x1

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    cmp-long v3, v6, v4

    if-gez v3, :cond_36

    iget-object v3, p0, Lhu/sajat/osb/MainActivity$38;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-virtual {v3}, Lhu/sajat/osb/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const/4 v6, 0x0

    invoke-interface {v2, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    invoke-static {v1, v6, v7}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual {v3, v6, v7, v8}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3

    add-int/2addr v0, v3

    goto :goto_36

    .line 1661
    :cond_5c
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 1663
    :goto_5f
    if-lez v0, :cond_6b

    iget-object v0, p0, Lhu/sajat/osb/MainActivity$38;->this$0:Lhu/sajat/osb/MainActivity;

    new-instance v1, Lhu/sajat/osb/MainActivity$38$1;

    invoke-direct {v1, p0}, Lhu/sajat/osb/MainActivity$38$1;-><init>(Lhu/sajat/osb/MainActivity$38;)V

    invoke-virtual {v0, v1}, Lhu/sajat/osb/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_6b
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_6b} :catch_6c

    .line 1667
    :cond_6b
    :goto_6b
    return-void

    .line 1666
    :catch_6c
    move-exception v0

    goto :goto_6b

    :cond_6e
    move v0, v6

    goto :goto_5f
.end method
