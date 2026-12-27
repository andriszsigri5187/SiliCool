.class Lhu/sajat/osb/MainActivity$44;
.super Ljava/lang/Thread;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity;->work(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/osb/MainActivity;

.field final synthetic val$command:Ljava/lang/String;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 2023
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$44;->this$0:Lhu/sajat/osb/MainActivity;

    iput-object p2, p0, Lhu/sajat/osb/MainActivity$44;->val$command:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    .line 2025
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2026
    iget-object v1, p0, Lhu/sajat/osb/MainActivity$44;->val$command:Ljava/lang/String;

    new-instance v2, Lhu/sajat/osb/MainActivity$44$1;

    invoke-direct {v2, p0, v0}, Lhu/sajat/osb/MainActivity$44$1;-><init>(Lhu/sajat/osb/MainActivity$44;Ljava/lang/StringBuilder;)V

    # invokes: Lhu/sajat/osb/MainActivity;->su(Ljava/lang/String;Lhu/sajat/osb/MainActivity$Line;)I
    invoke-static {v1, v2}, Lhu/sajat/osb/MainActivity;->access$1900(Ljava/lang/String;Lhu/sajat/osb/MainActivity$Line;)I

    move-result v3

    .line 2029
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 2030
    const/4 v1, -0x1

    if-ne v3, v1, :cond_21

    const-string v0, "Nem kaptam root hozz\u00e1f\u00e9r\u00e9st."

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2031
    :cond_21
    iget-object v4, p0, Lhu/sajat/osb/MainActivity$44;->this$0:Lhu/sajat/osb/MainActivity;

    if-nez v3, :cond_3b

    const-string v1, "K\u00e9sz"

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_2b
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_42

    move-object v2, v0

    :goto_32
    if-nez v3, :cond_5b

    const v0, -0xcb2c67

    :goto_37
    # invokes: Lhu/sajat/osb/MainActivity;->finishWork(Ljava/lang/String;Ljava/lang/String;I)V
    invoke-static {v4, v1, v2, v0}, Lhu/sajat/osb/MainActivity;->access$3900(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V

    .line 2032
    return-void

    .line 2031
    :cond_3b
    const-string v1, "Nem siker\u00fclt"

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_2b

    :cond_42
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Hibak\u00f3d: "

    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    goto :goto_32

    :cond_5b
    const v0, -0x48e7b

    goto :goto_37
.end method
