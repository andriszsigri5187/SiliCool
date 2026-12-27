.class Lhu/sajat/osb/MainActivity$35;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/MainActivity;->ready(Ljava/lang/String;)V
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
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 1381
    iput-object p1, p0, Lhu/sajat/osb/MainActivity$35;->this$0:Lhu/sajat/osb/MainActivity;

    iput-object p2, p0, Lhu/sajat/osb/MainActivity$35;->val$command:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    const/16 v4, 0x14

    const/16 v5, 0x8

    .line 1383
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$35;->this$0:Lhu/sajat/osb/MainActivity;

    const/4 v1, 0x0

    # invokes: Lhu/sajat/osb/MainActivity;->keepOn(Z)V
    invoke-static {v0, v1}, Lhu/sajat/osb/MainActivity;->access$4000(Lhu/sajat/osb/MainActivity;Z)V

    .line 1384
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$35;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-virtual {v0}, Lhu/sajat/osb/MainActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 1404
    :goto_12
    return-void

    .line 1386
    :cond_13
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$35;->this$0:Lhu/sajat/osb/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "1. Kapcsold be a Fejleszt\u0151i be\u00e1ll\u00edt\u00e1sokban az USB- vagy vezet\u00e9k n\u00e9lk\u00fcli hibakeres\u00e9st.\n\n"

    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "2. Futtasd a parancsokat sz\u00e1m\u00edt\u00f3g\u00e9pr\u0151l (ADB), vagy telefonon egy ADB-alkalmaz\u00e1sb\u00f3l (pl. LADB).\n\n"

    .line 1387
    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "3. Er\u0151s\u00edtsd meg a telep\u00edt\u00e9st, majd a v\u00e9g\u00e9n az \u00e9rtes\u00edt\u00e9sben nyomj az \u00fajraind\u00edt\u00e1sra.\n\n"

    .line 1388
    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "setprop persist.sys.fflag.override.settings_dynamic_system 1"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lhu/sajat/osb/MainActivity$35;->val$command:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xe

    const v3, -0xa0c01

    .line 1386
    # invokes: Lhu/sajat/osb/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;
    invoke-static {v0, v1, v2, v3}, Lhu/sajat/osb/MainActivity;->access$4100(Lhu/sajat/osb/MainActivity;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 1390
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 1391
    iget-object v1, p0, Lhu/sajat/osb/MainActivity$35;->this$0:Lhu/sajat/osb/MainActivity;

    # invokes: Lhu/sajat/osb/MainActivity;->dp(I)I
    invoke-static {v1, v4}, Lhu/sajat/osb/MainActivity;->access$200(Lhu/sajat/osb/MainActivity;I)I

    move-result v1

    iget-object v2, p0, Lhu/sajat/osb/MainActivity$35;->this$0:Lhu/sajat/osb/MainActivity;

    # invokes: Lhu/sajat/osb/MainActivity;->dp(I)I
    invoke-static {v2, v5}, Lhu/sajat/osb/MainActivity;->access$200(Lhu/sajat/osb/MainActivity;I)I

    move-result v2

    iget-object v3, p0, Lhu/sajat/osb/MainActivity$35;->this$0:Lhu/sajat/osb/MainActivity;

    # invokes: Lhu/sajat/osb/MainActivity;->dp(I)I
    invoke-static {v3, v4}, Lhu/sajat/osb/MainActivity;->access$200(Lhu/sajat/osb/MainActivity;I)I

    move-result v3

    iget-object v4, p0, Lhu/sajat/osb/MainActivity$35;->this$0:Lhu/sajat/osb/MainActivity;

    # invokes: Lhu/sajat/osb/MainActivity;->dp(I)I
    invoke-static {v4, v5}, Lhu/sajat/osb/MainActivity;->access$200(Lhu/sajat/osb/MainActivity;I)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1392
    new-instance v1, Landroid/widget/ScrollView;

    iget-object v2, p0, Lhu/sajat/osb/MainActivity$35;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-direct {v1, v2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1393
    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1394
    iget-object v0, p0, Lhu/sajat/osb/MainActivity$35;->this$0:Lhu/sajat/osb/MainActivity;

    new-instance v2, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Lhu/sajat/osb/MainActivity$35;->this$0:Lhu/sajat/osb/MainActivity;

    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "Telep\u00edt\u00e9s root n\u00e9lk\u00fcl"

    invoke-static {v3}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "M\u00e1sol\u00e1s (PC)"

    .line 1395
    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lhu/sajat/osb/MainActivity$35$2;

    invoke-direct {v3, p0}, Lhu/sajat/osb/MainActivity$35$2;-><init>(Lhu/sajat/osb/MainActivity$35;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "M\u00e1sol\u00e1s (telefon)"

    .line 1400
    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lhu/sajat/osb/MainActivity$35$1;

    invoke-direct {v3, p0}, Lhu/sajat/osb/MainActivity$35$1;-><init>(Lhu/sajat/osb/MainActivity$35;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Bez\u00e1r"

    .line 1403
    invoke-static {v2}, Lhu/sajat/osb/Tr;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1394
    # invokes: Lhu/sajat/osb/MainActivity;->pop(Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;
    invoke-static {v0, v1}, Lhu/sajat/osb/MainActivity;->access$2600(Lhu/sajat/osb/MainActivity;Landroid/app/AlertDialog$Builder;)Landroid/app/AlertDialog;

    goto/16 :goto_12
.end method
