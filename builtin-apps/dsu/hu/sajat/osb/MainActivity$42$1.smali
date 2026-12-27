.class Lhu/sajat/osb/MainActivity$42$1;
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

.field final synthetic val$done:[Ljava/lang/String;

.field final synthetic val$error:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity$42;[Ljava/lang/String;[Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1967
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$42$1;->this$1:Lhu/sajat/osb/MainActivity$42;

    iput-object p2, p0, Lhu/sajat/osb/MainActivity$42$1;->val$done:[Ljava/lang/String;

    iput-object p3, p0, Lhu/sajat/osb/MainActivity$42$1;->val$error:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public got(Ljava/lang/String;)V
    .registers 6

    .prologue
    const/4 v3, 0x5

    const/4 v2, 0x0

    .line 1969
    const-string v0, "LEPES "

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lhu/sajat/osb/MainActivity$42$1;->this$1:Lhu/sajat/osb/MainActivity$42;

    iget-object v0, v0, Lhu/sajat/osb/MainActivity$42;->this$0:Lhu/sajat/osb/MainActivity;

    const/4 v1, 0x6

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lhu/sajat/osb/Tr;->sys(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v2, -0xa0c01

    # invokes: Lhu/sajat/osb/MainActivity;->say(Ljava/lang/String;I)V
    invoke-static {v0, v1, v2}, Lhu/sajat/osb/MainActivity;->access$3600(Lhu/sajat/osb/MainActivity;Ljava/lang/String;I)V

    .line 1972
    :goto_1d
    return-void

    .line 1970
    :cond_1e
    const-string v0, "KESZ "

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lhu/sajat/osb/MainActivity$42$1;->val$done:[Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    goto :goto_1d

    .line 1971
    :cond_2f
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$42$1;->val$error:[Ljava/lang/String;

    const-string v1, "HIBA "

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3d

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_3d
    invoke-static {p1}, Lhu/sajat/osb/Tr;->sys(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    goto :goto_1d
.end method
