.class Lhu/sajat/osb/MainActivity$23$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity$23;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lhu/sajat/osb/MainActivity$23;

.field final synthetic val$warn:Ljava/lang/String;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity$23;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 851
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$23$1;->this$1:Lhu/sajat/osb/MainActivity$23;

    iput-object p2, p0, Lhu/sajat/osb/MainActivity$23$1;->val$warn:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 853
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$23$1;->this$1:Lhu/sajat/osb/MainActivity$23;

    iget-object v0, v0, Lhu/sajat/osb/MainActivity$23;->this$0:Lhu/sajat/osb/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lhu/sajat/osb/MainActivity$23$1;->this$1:Lhu/sajat/osb/MainActivity$23;

    iget-object v2, v2, Lhu/sajat/osb/MainActivity$23;->val$name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\nAdat: "

    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lhu/sajat/osb/MainActivity$23$1;->this$1:Lhu/sajat/osb/MainActivity$23;

    iget-object v2, v2, Lhu/sajat/osb/MainActivity$23;->this$0:Lhu/sajat/osb/MainActivity;

    # getter for: Lhu/sajat/osb/MainActivity;->userdata:I
    invoke-static {v2}, Lhu/sajat/osb/MainActivity;->access$500(Lhu/sajat/osb/MainActivity;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " GB. Csak a processzorodhoz val\u00f3, megb\u00edzhat\u00f3 GSI-t t\u00f6lts be, \u00e9s el\u0151tte mentsd el az adataidat. A kor\u00e1bban bet\u00f6lt\u00f6tt rendszer t\u00f6rl\u0151dik."

    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lhu/sajat/osb/MainActivity$23$1;->val$warn:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Telep\u00edt\u00e9s"

    .line 854
    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lhu/sajat/osb/MainActivity$23$1$1;

    invoke-direct {v3, p0}, Lhu/sajat/osb/MainActivity$23$1$1;-><init>(Lhu/sajat/osb/MainActivity$23$1;)V

    .line 853
    # invokes: Lhu/sajat/osb/MainActivity;->ask(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    invoke-static {v0, v1, v2, v3}, Lhu/sajat/osb/MainActivity;->access$2200(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 857
    return-void
.end method
