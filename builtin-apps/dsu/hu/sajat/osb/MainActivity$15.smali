.class Lhu/sajat/osb/MainActivity$15;
.super Ljava/lang/Thread;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity;->runIntroCommands(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/osb/MainActivity;

.field final synthetic val$cmds:[Ljava/lang/String;

.field final synthetic val$needsRoot:[Z

.field final synthetic val$outs:[Landroid/widget/TextView;

.field final synthetic val$root:Z


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity;[Ljava/lang/String;[ZZ[Landroid/widget/TextView;)V
    .registers 6

    .prologue
    .line 550
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$15;->this$0:Lhu/sajat/osb/MainActivity;

    iput-object p2, p0, Lhu/sajat/osb/MainActivity$15;->val$cmds:[Ljava/lang/String;

    iput-object p3, p0, Lhu/sajat/osb/MainActivity$15;->val$needsRoot:[Z

    iput-boolean p4, p0, Lhu/sajat/osb/MainActivity$15;->val$root:Z

    iput-object p5, p0, Lhu/sajat/osb/MainActivity$15;->val$outs:[Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    const/4 v2, 0x0

    .line 552
    move v1, v2

    :goto_2
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$15;->val$cmds:[Ljava/lang/String;

    array-length v0, v0

    if-ge v1, v0, :cond_67

    .line 555
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$15;->val$needsRoot:[Z

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_25

    iget-boolean v0, p0, Lhu/sajat/osb/MainActivity$15;->val$root:Z

    if-nez v0, :cond_25

    .line 556
    const-string v0, "Root sz\u00fcks\u00e9ges."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 566
    :goto_17
    iget-object v3, p0, Lhu/sajat/osb/MainActivity$15;->this$0:Lhu/sajat/osb/MainActivity;

    new-instance v4, Lhu/sajat/osb/MainActivity$15$1;

    invoke-direct {v4, p0, v1, v0}, Lhu/sajat/osb/MainActivity$15$1;-><init>(Lhu/sajat/osb/MainActivity$15;ILjava/lang/String;)V

    invoke-virtual {v3, v4}, Lhu/sajat/osb/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 552
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2

    .line 558
    :cond_25
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$15;->this$0:Lhu/sajat/osb/MainActivity;

    iget-object v3, p0, Lhu/sajat/osb/MainActivity$15;->val$cmds:[Ljava/lang/String;

    aget-object v3, v3, v1

    iget-boolean v4, p0, Lhu/sajat/osb/MainActivity$15;->val$root:Z

    # invokes: Lhu/sajat/osb/MainActivity;->runCmd(Ljava/lang/String;Z)Ljava/util/List;
    invoke-static {v0, v3, v4}, Lhu/sajat/osb/MainActivity;->access$1400(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Z)Ljava/util/List;

    move-result-object v4

    .line 559
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move v3, v2

    .line 560
    :goto_37
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    if-ge v3, v0, :cond_55

    const/16 v0, 0x8

    if-ge v3, v0, :cond_55

    .line 561
    if-lez v3, :cond_48

    const/16 v0, 0xa

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 562
    :cond_48
    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 560
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_37

    .line 564
    :cond_55
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_60

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_17

    :cond_60
    const-string v0, "(\u00fcres kimenet)"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_17

    .line 570
    :cond_67
    return-void
.end method
