.class Lhu/sajat/osb/MainActivity$42;
.super Ljava/lang/Thread;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity;->load(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lhu/sajat/osb/MainActivity;

.field final synthetic val$check:Ljava/lang/String;

.field final synthetic val$install:Ljava/lang/String;

.field final synthetic val$path:Ljava/lang/String;


# direct methods
.method constructor <init>(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 1964
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$42;->this$0:Lhu/sajat/osb/MainActivity;

    iput-object p2, p0, Lhu/sajat/osb/MainActivity$42;->val$check:Ljava/lang/String;

    iput-object p3, p0, Lhu/sajat/osb/MainActivity$42;->val$path:Ljava/lang/String;

    iput-object p4, p0, Lhu/sajat/osb/MainActivity$42;->val$install:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    .prologue
    const/4 v2, 0x1

    const v9, -0x48e7b

    const/4 v8, 0x0

    .line 1966
    new-array v0, v2, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object v1, v0, v8

    new-array v1, v2, [Ljava/lang/String;

    const-string v2, ""

    aput-object v2, v1, v8

    .line 1967
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "sh "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lhu/sajat/osb/MainActivity$42;->val$check:Ljava/lang/String;

    invoke-static {v3}, Lhu/sajat/osb/Core;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lhu/sajat/osb/MainActivity$42;->val$path:Ljava/lang/String;

    invoke-static {v3}, Lhu/sajat/osb/Core;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lhu/sajat/osb/MainActivity$42$1;

    invoke-direct {v3, p0, v0, v1}, Lhu/sajat/osb/MainActivity$42$1;-><init>(Lhu/sajat/osb/MainActivity$42;[Ljava/lang/String;[Ljava/lang/String;)V

    # invokes: Lhu/sajat/osb/MainActivity;->su(Ljava/lang/String;Lhu/sajat/osb/MainActivity$Line;)I
    invoke-static {v2, v3}, Lhu/sajat/osb/MainActivity;->access$1900(Ljava/lang/String;Lhu/sajat/osb/MainActivity$Line;)I

    move-result v2

    .line 1974
    if-nez v2, :cond_48

    aget-object v2, v0, v8

    if-nez v2, :cond_65

    .line 1975
    :cond_48
    iget-object v2, p0, Lhu/sajat/osb/MainActivity$42;->this$0:Lhu/sajat/osb/MainActivity;

    const-string v0, "A f\u00e1jl nem t\u00f6lthet\u0151 be"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aget-object v0, v1, v8

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_5e

    aget-object v0, v1, v8

    :goto_5a
    # invokes: Lhu/sajat/osb/MainActivity;->finishWork(Ljava/lang/String;Ljava/lang/String;I)V
    invoke-static {v2, v3, v0, v9}, Lhu/sajat/osb/MainActivity;->access$3900(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V

    .line 1993
    :goto_5d
    return-void

    .line 1975
    :cond_5e
    const-string v0, "Nincs root enged\u00e9ly?"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_5a

    .line 1978
    :cond_65
    aget-object v1, v0, v8

    aget-object v0, v0, v8

    const/16 v2, 0x20

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    invoke-virtual {v1, v8, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 1979
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1980
    iget-object v1, p0, Lhu/sajat/osb/MainActivity$42;->this$0:Lhu/sajat/osb/MainActivity;

    const-string v3, "Telep\u00edt\u00e9s indul..."

    invoke-static {v3}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const v4, -0xa0c01

    # invokes: Lhu/sajat/osb/MainActivity;->say(Ljava/lang/String;I)V
    invoke-static {v1, v3, v4}, Lhu/sajat/osb/MainActivity;->access$3600(Lhu/sajat/osb/MainActivity;Ljava/lang/String;I)V

    .line 1981
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "sh "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lhu/sajat/osb/MainActivity$42;->val$install:Ljava/lang/String;

    invoke-static {v3}, Lhu/sajat/osb/Core;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lhu/sajat/osb/MainActivity$42;->val$path:Ljava/lang/String;

    invoke-static {v3}, Lhu/sajat/osb/Core;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lhu/sajat/osb/MainActivity$42;->this$0:Lhu/sajat/osb/MainActivity;

    # getter for: Lhu/sajat/osb/MainActivity;->userdata:I
    invoke-static {v1}, Lhu/sajat/osb/MainActivity;->access$500(Lhu/sajat/osb/MainActivity;)I

    move-result v1

    int-to-long v4, v1

    const-wide/32 v6, 0x40000000

    mul-long/2addr v4, v6

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lhu/sajat/osb/MainActivity$42$2;

    invoke-direct {v1, p0, v2}, Lhu/sajat/osb/MainActivity$42$2;-><init>(Lhu/sajat/osb/MainActivity$42;Ljava/util/List;)V

    # invokes: Lhu/sajat/osb/MainActivity;->su(Ljava/lang/String;Lhu/sajat/osb/MainActivity$Line;)I
    invoke-static {v0, v1}, Lhu/sajat/osb/MainActivity;->access$1900(Ljava/lang/String;Lhu/sajat/osb/MainActivity$Line;)I

    move-result v3

    .line 1988
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 1989
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x19

    invoke-static {v8, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    move v1, v0

    :goto_e7
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_100

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v5, 0xa

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_e7

    .line 1990
    :cond_100
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$42;->val$path:Ljava/lang/String;

    const-string v1, "/osb-dsu.raw.gz"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_118

    iget-object v0, p0, Lhu/sajat/osb/MainActivity$42;->val$path:Ljava/lang/String;

    # invokes: Lhu/sajat/osb/MainActivity;->removeCommand(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0}, Lhu/sajat/osb/MainActivity;->access$1800(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lhu/sajat/osb/MainActivity$42$3;

    invoke-direct {v1, p0}, Lhu/sajat/osb/MainActivity$42$3;-><init>(Lhu/sajat/osb/MainActivity$42;)V

    # invokes: Lhu/sajat/osb/MainActivity;->su(Ljava/lang/String;Lhu/sajat/osb/MainActivity$Line;)I
    invoke-static {v0, v1}, Lhu/sajat/osb/MainActivity;->access$1900(Ljava/lang/String;Lhu/sajat/osb/MainActivity$Line;)I

    .line 1991
    :cond_118
    if-nez v3, :cond_130

    iget-object v0, p0, Lhu/sajat/osb/MainActivity$42;->this$0:Lhu/sajat/osb/MainActivity;

    const-string v1, "K\u00e9sz"

    invoke-static {v1}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "A rendszer bet\u00f6ltve. Nyomd meg az \u201eInd\u00edt\u00e1s az \u00faj rendszerbe\u201d gombot. Egy \u00fajabb \u00fajraind\u00edt\u00e1s visszahozza a mostanit."

    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const v3, -0xcb2c67

    # invokes: Lhu/sajat/osb/MainActivity;->finishWork(Ljava/lang/String;Ljava/lang/String;I)V
    invoke-static {v0, v1, v2, v3}, Lhu/sajat/osb/MainActivity;->access$3900(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V

    goto/16 :goto_5d

    .line 1992
    :cond_130
    iget-object v1, p0, Lhu/sajat/osb/MainActivity$42;->this$0:Lhu/sajat/osb/MainActivity;

    const-string v0, "A telep\u00edt\u00e9s nem siker\u00fclt"

    invoke-static {v0}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_147

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_142
    # invokes: Lhu/sajat/osb/MainActivity;->finishWork(Ljava/lang/String;Ljava/lang/String;I)V
    invoke-static {v1, v2, v0, v9}, Lhu/sajat/osb/MainActivity;->access$3900(Lhu/sajat/osb/MainActivity;Ljava/lang/String;Ljava/lang/String;I)V

    goto/16 :goto_5d

    :cond_147
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Hibak\u00f3d: "

    invoke-static {v4}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_142
.end method
