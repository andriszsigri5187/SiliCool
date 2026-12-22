.class Lhu/sajat/osb/MainActivity$34$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lhu/sajat/osb/Core$Progress;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity$34;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lhu/sajat/osb/MainActivity$34;

.field final synthetic val$chHolder:[Ljava/nio/channels/SeekableByteChannel;

.field final synthetic val$cinHolder:[Lhu/sajat/osb/MainActivity$CountingInputStream;

.field final synthetic val$totalHolder:[J


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity$34;[Ljava/nio/channels/SeekableByteChannel;[Lhu/sajat/osb/MainActivity$CountingInputStream;[J)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1302
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$34$1;->this$1:Lhu/sajat/osb/MainActivity$34;

    iput-object p2, p0, Lhu/sajat/osb/MainActivity$34$1;->val$chHolder:[Ljava/nio/channels/SeekableByteChannel;

    iput-object p3, p0, Lhu/sajat/osb/MainActivity$34$1;->val$cinHolder:[Lhu/sajat/osb/MainActivity$CountingInputStream;

    iput-object p4, p0, Lhu/sajat/osb/MainActivity$34$1;->val$totalHolder:[J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public done(J)V
    .registers 16

    .prologue
    const-wide/16 v10, 0x64

    const-wide/16 v6, 0x0

    .line 1304
    const-string v0, ""

    .line 1306
    const-wide/16 v2, -0x1

    .line 1307
    :try_start_8
    iget-object v1, p0, Lhu/sajat/osb/MainActivity$34$1;->val$chHolder:[Ljava/nio/channels/SeekableByteChannel;

    const/4 v4, 0x0

    aget-object v1, v1, v4

    if-eqz v1, :cond_7d

    iget-object v1, p0, Lhu/sajat/osb/MainActivity$34$1;->val$chHolder:[Ljava/nio/channels/SeekableByteChannel;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-interface {v1}, Ljava/nio/channels/SeekableByteChannel;->position()J

    move-result-wide v2

    .line 1309
    :cond_18
    :goto_18
    iget-object v1, p0, Lhu/sajat/osb/MainActivity$34$1;->val$totalHolder:[J

    const/4 v4, 0x0

    aget-wide v4, v1, v4

    .line 1310
    cmp-long v1, v4, v6

    if-lez v1, :cond_4d

    cmp-long v1, v2, v6

    if-ltz v1, :cond_4d

    .line 1311
    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x64

    mul-long/2addr v2, v10

    div-long/2addr v2, v4

    invoke-static {v8, v9, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    long-to-int v1, v2

    .line 1312
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "%)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_4c
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_4c} :catch_8c

    move-result-object v0

    .line 1315
    :cond_4d
    :goto_4d
    iget-object v1, p0, Lhu/sajat/osb/MainActivity$34$1;->this$1:Lhu/sajat/osb/MainActivity$34;

    iget-object v1, v1, Lhu/sajat/osb/MainActivity$34;->this$0:Lhu/sajat/osb/MainActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "El\u0151k\u00e9sz\u00edt\u00e9s: "

    invoke-static {v3}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x14

    shr-long v4, p1, v3

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " MB"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v2, -0xa0c01

    # invokes: Lhu/sajat/osb/MainActivity;->say(Ljava/lang/String;I)V
    invoke-static {v1, v0, v2}, Lhu/sajat/osb/MainActivity;->access$3600(Lhu/sajat/osb/MainActivity;Ljava/lang/String;I)V

    .line 1316
    return-void

    .line 1308
    :cond_7d
    :try_start_7d
    iget-object v1, p0, Lhu/sajat/osb/MainActivity$34$1;->val$cinHolder:[Lhu/sajat/osb/MainActivity$CountingInputStream;

    const/4 v4, 0x0

    aget-object v1, v1, v4

    if-eqz v1, :cond_18

    iget-object v1, p0, Lhu/sajat/osb/MainActivity$34$1;->val$cinHolder:[Lhu/sajat/osb/MainActivity$CountingInputStream;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    iget-wide v2, v1, Lhu/sajat/osb/MainActivity$CountingInputStream;->count:J
    :try_end_8b
    .catch Ljava/lang/Exception; {:try_start_7d .. :try_end_8b} :catch_8c

    goto :goto_18

    .line 1314
    :catch_8c
    move-exception v1

    goto :goto_4d
.end method
