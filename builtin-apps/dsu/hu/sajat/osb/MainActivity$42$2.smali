.class Lhu/sajat/osb/MainActivity$42$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lhu/sajat/osb/MainActivity$Line;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity$42;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lhu/sajat/osb/MainActivity$42;

.field final synthetic val$log:Ljava/util/List;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity$42;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1981
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$42$2;->this$1:Lhu/sajat/osb/MainActivity$42;

    iput-object p2, p0, Lhu/sajat/osb/MainActivity$42$2;->val$log:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public got(Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 1983
    invoke-static {p1}, Lhu/sajat/osb/Core;->progress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1984
    if-eqz v0, :cond_28

    iget-object v1, p0, Lhu/sajat/osb/MainActivity$42$2;->this$1:Lhu/sajat/osb/MainActivity$42;

    iget-object v1, v1, Lhu/sajat/osb/MainActivity$42;->this$0:Lhu/sajat/osb/MainActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Telep\u00edt\u00e9s: "

    invoke-static {v3}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v2, -0xa0c01

    # invokes: Lhu/sajat/osb/MainActivity;->say(Ljava/lang/String;I)V
    invoke-static {v1, v0, v2}, Lhu/sajat/osb/MainActivity;->access$3600(Lhu/sajat/osb/MainActivity;Ljava/lang/String;I)V

    .line 1986
    :cond_27
    :goto_27
    return-void

    .line 1985
    :cond_28
    const-string v0, "libbinder"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_27

    iget-object v0, p0, Lhu/sajat/osb/MainActivity$42$2;->val$log:Ljava/util/List;

    const-string v1, "HIBA "

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3f

    const/4 v1, 0x5

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_3f
    invoke-static {p1}, Lhu/sajat/osb/Tr;->sys(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_27
.end method
