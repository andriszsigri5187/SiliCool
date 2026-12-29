.class public Lhu/sajat/hoto/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhu/sajat/hoto/MainActivity$Line;,
        Lhu/sajat/hoto/MainActivity$Watch;
    }
.end annotation


# static fields
.field private static final ACC:I = -0xcb2c67

.field private static final BAD:I = -0x48e7b

.field private static final BG:I = -0xf4eaef

.field private static final CARD:I = -0xead9e1

.field private static final GREY:I = -0x624755

.field private static final INK:I = -0x11050c

.field private static final MOD:Ljava/lang/String; = "/data/adb/modules/thermal_charge_tweak"

.field private static final WARN:I = -0x440dc


# instance fields
.field private busy:Z

.field private ceilBar:Landroid/widget/SeekBar;

.field private ceilText:Landroid/widget/TextView;

.field private conf:Lhu/sajat/hoto/Conf;

.field private final handler:Landroid/os/Handler;

.field private installed:Z

.field private live:Landroid/widget/TextView;

.field private offsetBar:Landroid/widget/SeekBar;

.field private offsetText:Landroid/widget/TextView;

.field private report:Landroid/widget/TextView;

.field private reportBox:Landroid/widget/LinearLayout;

.field private rootOk:Z

.field private saveBtn:Landroid/widget/TextView;

.field private state:Landroid/widget/TextView;

.field private final tick:Ljava/lang/Runnable;

.field private toggle:Landroid/widget/TextView;

.field private tuning:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 28
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 35
    new-instance v0, Lhu/sajat/hoto/Conf;

    invoke-direct {v0}, Lhu/sajat/hoto/Conf;-><init>()V

    iput-object v0, p0, Lhu/sajat/hoto/MainActivity;->conf:Lhu/sajat/hoto/Conf;

    .line 37
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lhu/sajat/hoto/MainActivity;->handler:Landroid/os/Handler;

    .line 161
    new-instance v0, Lhu/sajat/hoto/MainActivity$9;

    invoke-direct {v0, p0}, Lhu/sajat/hoto/MainActivity$9;-><init>(Lhu/sajat/hoto/MainActivity;)V

    iput-object v0, p0, Lhu/sajat/hoto/MainActivity;->tick:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lhu/sajat/hoto/MainActivity;)V
    .registers 1

    .prologue
    .line 28
    invoke-direct {p0}, Lhu/sajat/hoto/MainActivity;->installModule()V

    return-void
.end method

.method static synthetic access$100(Lhu/sajat/hoto/MainActivity;)Lhu/sajat/hoto/Conf;
    .registers 2

    .prologue
    .line 28
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->conf:Lhu/sajat/hoto/Conf;

    return-object v0
.end method

.method static synthetic access$1000(Lhu/sajat/hoto/MainActivity;)Landroid/os/Handler;
    .registers 2

    .prologue
    .line 28
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$102(Lhu/sajat/hoto/MainActivity;Lhu/sajat/hoto/Conf;)Lhu/sajat/hoto/Conf;
    .registers 2

    .prologue
    .line 28
    iput-object p1, p0, Lhu/sajat/hoto/MainActivity;->conf:Lhu/sajat/hoto/Conf;

    return-object p1
.end method

.method static synthetic access$1100(Ljava/lang/String;Lhu/sajat/hoto/MainActivity$Line;)I
    .registers 3

    .prologue
    .line 28
    invoke-static {p0, p1}, Lhu/sajat/hoto/MainActivity;->su(Ljava/lang/String;Lhu/sajat/hoto/MainActivity$Line;)I

    move-result v0

    return v0
.end method

.method static synthetic access$1200(Lhu/sajat/hoto/MainActivity;)Z
    .registers 2

    .prologue
    .line 28
    iget-boolean v0, p0, Lhu/sajat/hoto/MainActivity;->rootOk:Z

    return v0
.end method

.method static synthetic access$1202(Lhu/sajat/hoto/MainActivity;Z)Z
    .registers 2

    .prologue
    .line 28
    iput-boolean p1, p0, Lhu/sajat/hoto/MainActivity;->rootOk:Z

    return p1
.end method

.method static synthetic access$1300(Lhu/sajat/hoto/MainActivity;)Z
    .registers 2

    .prologue
    .line 28
    iget-boolean v0, p0, Lhu/sajat/hoto/MainActivity;->installed:Z

    return v0
.end method

.method static synthetic access$1302(Lhu/sajat/hoto/MainActivity;Z)Z
    .registers 2

    .prologue
    .line 28
    iput-boolean p1, p0, Lhu/sajat/hoto/MainActivity;->installed:Z

    return p1
.end method

.method static synthetic access$1400(Lhu/sajat/hoto/MainActivity;)Landroid/widget/TextView;
    .registers 2

    .prologue
    .line 28
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->state:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$1500(Lhu/sajat/hoto/MainActivity;)Landroid/widget/LinearLayout;
    .registers 2

    .prologue
    .line 28
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->tuning:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method static synthetic access$1602(Lhu/sajat/hoto/MainActivity;Z)Z
    .registers 2

    .prologue
    .line 28
    iput-boolean p1, p0, Lhu/sajat/hoto/MainActivity;->busy:Z

    return p1
.end method

.method static synthetic access$200(Lhu/sajat/hoto/MainActivity;)V
    .registers 1

    .prologue
    .line 28
    invoke-direct {p0}, Lhu/sajat/hoto/MainActivity;->refreshTexts()V

    return-void
.end method

.method static synthetic access$300(Lhu/sajat/hoto/MainActivity;)V
    .registers 1

    .prologue
    .line 28
    invoke-direct {p0}, Lhu/sajat/hoto/MainActivity;->save()V

    return-void
.end method

.method static synthetic access$400(Lhu/sajat/hoto/MainActivity;)V
    .registers 1

    .prologue
    .line 28
    invoke-direct {p0}, Lhu/sajat/hoto/MainActivity;->showReport()V

    return-void
.end method

.method static synthetic access$500(Lhu/sajat/hoto/MainActivity;Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 28
    invoke-direct {p0, p1}, Lhu/sajat/hoto/MainActivity;->bg(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Lhu/sajat/hoto/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 4

    .prologue
    .line 28
    invoke-direct {p0, p1, p2, p3}, Lhu/sajat/hoto/MainActivity;->ask(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$700(Lhu/sajat/hoto/MainActivity;)V
    .registers 1

    .prologue
    .line 28
    invoke-direct {p0}, Lhu/sajat/hoto/MainActivity;->check()V

    return-void
.end method

.method static synthetic access$800(Lhu/sajat/hoto/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 28
    invoke-direct {p0, p1, p2}, Lhu/sajat/hoto/MainActivity;->tell(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Lhu/sajat/hoto/MainActivity;)Landroid/widget/TextView;
    .registers 2

    .prologue
    .line 28
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->live:Landroid/widget/TextView;

    return-object v0
.end method

.method private add(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    .registers 7

    .prologue
    .line 322
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 323
    invoke-direct {p0, p3}, Lhu/sajat/hoto/MainActivity;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 324
    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 325
    return-void
.end method

.method private ask(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 7

    .prologue
    .line 353
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "M\u00e9gse"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lhu/sajat/hoto/MainActivity$16;

    invoke-direct {v1, p0, p3}, Lhu/sajat/hoto/MainActivity$16;-><init>(Lhu/sajat/hoto/MainActivity;Ljava/lang/Runnable;)V

    .line 354
    invoke-virtual {v0, p2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 356
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 357
    return-void
.end method

.method private bg(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 309
    new-instance v0, Lhu/sajat/hoto/MainActivity$14;

    invoke-direct {v0, p0, p1}, Lhu/sajat/hoto/MainActivity$14;-><init>(Lhu/sajat/hoto/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v0}, Lhu/sajat/hoto/MainActivity$14;->start()V

    .line 310
    return-void
.end method

.method private button(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 8

    .prologue
    const/16 v5, 0xe

    .line 336
    const/16 v0, 0x10

    const v1, -0x11050c

    invoke-direct {p0, p1, v0, v1}, Lhu/sajat/hoto/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 337
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 338
    invoke-direct {p0, v5}, Lhu/sajat/hoto/MainActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v5}, Lhu/sajat/hoto/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v5}, Lhu/sajat/hoto/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v5}, Lhu/sajat/hoto/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 339
    invoke-direct {p0, v0}, Lhu/sajat/hoto/MainActivity;->card(Landroid/view/View;)V

    .line 340
    invoke-direct {p0, v5}, Lhu/sajat/hoto/MainActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v5}, Lhu/sajat/hoto/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v5}, Lhu/sajat/hoto/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v5}, Lhu/sajat/hoto/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 341
    return-object v0
.end method

.method private card(Landroid/view/View;)V
    .registers 6

    .prologue
    const/16 v2, 0x10

    const/16 v3, 0xe

    .line 194
    invoke-direct {p0, v2}, Lhu/sajat/hoto/MainActivity;->dp(I)I

    move-result v0

    invoke-direct {p0, v3}, Lhu/sajat/hoto/MainActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v2}, Lhu/sajat/hoto/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v3}, Lhu/sajat/hoto/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 195
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 196
    const v1, -0xe9edec

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 197
    const/16 v1, 0x12

    invoke-direct {p0, v1}, Lhu/sajat/hoto/MainActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 198
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lhu/sajat/hoto/MainActivity;->dp(I)I

    move-result v1

    const v2, 0x3334d399

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 199
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 200
    return-void
.end method

.method private check()V
    .registers 2

    .prologue
    .line 204
    new-instance v0, Lhu/sajat/hoto/MainActivity$10;

    invoke-direct {v0, p0}, Lhu/sajat/hoto/MainActivity$10;-><init>(Lhu/sajat/hoto/MainActivity;)V

    .line 233
    invoke-virtual {v0}, Lhu/sajat/hoto/MainActivity$10;->start()V

    .line 234
    return-void
.end method

.method private column()Landroid/widget/LinearLayout;
    .registers 3

    .prologue
    .line 316
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 317
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 318
    return-object v0
.end method

.method private dp(I)I
    .registers 4

    .prologue
    .line 313
    int-to-float v0, p1

    invoke-virtual {p0}, Lhu/sajat/hoto/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private installModule()V
    .registers 2

    .prologue
    .line 253
    iget-boolean v0, p0, Lhu/sajat/hoto/MainActivity;->busy:Z

    if-eqz v0, :cond_5

    .line 281
    :goto_4
    return-void

    .line 254
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lhu/sajat/hoto/MainActivity;->busy:Z

    .line 255
    new-instance v0, Lhu/sajat/hoto/MainActivity$12;

    invoke-direct {v0, p0}, Lhu/sajat/hoto/MainActivity$12;-><init>(Lhu/sajat/hoto/MainActivity;)V

    .line 280
    invoke-virtual {v0}, Lhu/sajat/hoto/MainActivity$12;->start()V

    goto :goto_4
.end method

.method private refreshTexts()V
    .registers 11

    .prologue
    const/4 v9, 0x1

    const/4 v8, 0x0

    const-wide v6, 0x408f400000000000L    # 1000.0

    .line 185
    iget-object v1, p0, Lhu/sajat/hoto/MainActivity;->toggle:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->conf:Lhu/sajat/hoto/Conf;

    iget-boolean v0, v0, Lhu/sajat/hoto/Conf;->enabled:Z

    if-eqz v0, :cond_86

    const-string v0, "\u25cf  Bekapcsolva"

    :goto_16
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "  (koppints a v\u00e1lt\u00e1shoz)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 186
    iget-object v1, p0, Lhu/sajat/hoto/MainActivity;->toggle:Landroid/widget/TextView;

    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->conf:Lhu/sajat/hoto/Conf;

    iget-boolean v0, v0, Lhu/sajat/hoto/Conf;->enabled:Z

    if-eqz v0, :cond_89

    const v0, -0xcb2c67

    :goto_32
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 187
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->offsetBar:Landroid/widget/SeekBar;

    iget-object v1, p0, Lhu/sajat/hoto/MainActivity;->conf:Lhu/sajat/hoto/Conf;

    iget v1, v1, Lhu/sajat/hoto/Conf;->offset:I

    div-int/lit16 v1, v1, 0x1f4

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 188
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->ceilBar:Landroid/widget/SeekBar;

    iget-object v1, p0, Lhu/sajat/hoto/MainActivity;->conf:Lhu/sajat/hoto/Conf;

    iget v1, v1, Lhu/sajat/hoto/Conf;->ceiling:I

    const v2, 0x9470

    sub-int/2addr v1, v2

    div-int/lit16 v1, v1, 0x1f4

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 189
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->offsetText:Landroid/widget/TextView;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "K\u00fcsz\u00f6b\u00f6k emel\u00e9se: +%.1f \u00b0C"

    new-array v3, v9, [Ljava/lang/Object;

    iget-object v4, p0, Lhu/sajat/hoto/MainActivity;->conf:Lhu/sajat/hoto/Conf;

    iget v4, v4, Lhu/sajat/hoto/Conf;->offset:I

    int-to-double v4, v4

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v3, v8

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 190
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->ceilText:Landroid/widget/TextView;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "Plafon: %.1f \u00b0C"

    new-array v3, v9, [Ljava/lang/Object;

    iget-object v4, p0, Lhu/sajat/hoto/MainActivity;->conf:Lhu/sajat/hoto/Conf;

    iget v4, v4, Lhu/sajat/hoto/Conf;->ceiling:I

    int-to-double v4, v4

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v3, v8

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 191
    return-void

    .line 185
    :cond_86
    const-string v0, "\u25cb  Kikapcsolva"

    goto :goto_16

    .line 186
    :cond_89
    const v0, -0x4b473e

    goto :goto_32
.end method

.method private save()V
    .registers 3

    .prologue
    .line 237
    iget-boolean v0, p0, Lhu/sajat/hoto/MainActivity;->rootOk:Z

    if-eqz v0, :cond_8

    iget-boolean v0, p0, Lhu/sajat/hoto/MainActivity;->installed:Z

    if-nez v0, :cond_10

    .line 238
    :cond_8
    const-string v0, "Ment\u00e9s"

    const-string v1, "El\u0151bb telep\u00edteni kell a modult, \u00e9s kell a root hozz\u00e1f\u00e9r\u00e9s."

    invoke-direct {p0, v0, v1}, Lhu/sajat/hoto/MainActivity;->tell(Ljava/lang/String;Ljava/lang/String;)V

    .line 250
    :goto_f
    return-void

    .line 241
    :cond_10
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->conf:Lhu/sajat/hoto/Conf;

    invoke-virtual {v0}, Lhu/sajat/hoto/Conf;->write()Ljava/lang/String;

    move-result-object v0

    .line 242
    new-instance v1, Lhu/sajat/hoto/MainActivity$11;

    invoke-direct {v1, p0, v0}, Lhu/sajat/hoto/MainActivity$11;-><init>(Lhu/sajat/hoto/MainActivity;Ljava/lang/String;)V

    .line 249
    invoke-virtual {v1}, Lhu/sajat/hoto/MainActivity$11;->start()V

    goto :goto_f
.end method

.method private showReport()V
    .registers 2

    .prologue
    .line 284
    new-instance v0, Lhu/sajat/hoto/MainActivity$13;

    invoke-direct {v0, p0}, Lhu/sajat/hoto/MainActivity$13;-><init>(Lhu/sajat/hoto/MainActivity;)V

    .line 290
    invoke-virtual {v0}, Lhu/sajat/hoto/MainActivity$13;->start()V

    .line 291
    return-void
.end method

.method private static su(Ljava/lang/String;Lhu/sajat/hoto/MainActivity$Line;)I
    .registers 7

    .prologue
    .line 295
    :try_start_0
    new-instance v0, Ljava/lang/ProcessBuilder;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "su"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "-c"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    aput-object p0, v1, v2

    invoke-direct {v0, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    .line 296
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 298
    :cond_2e
    :goto_2e
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_47

    .line 299
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 300
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_2e

    if-eqz p1, :cond_2e

    invoke-interface {p1, v2}, Lhu/sajat/hoto/MainActivity$Line;->got(Ljava/lang/String;)V

    goto :goto_2e

    .line 303
    :catch_44
    move-exception v0

    .line 304
    const/4 v0, -0x1

    :goto_46
    return v0

    .line 302
    :cond_47
    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4a} :catch_44

    move-result v0

    goto :goto_46
.end method

.method private tell(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 345
    new-instance v0, Lhu/sajat/hoto/MainActivity$15;

    invoke-direct {v0, p0, p1, p2}, Lhu/sajat/hoto/MainActivity$15;-><init>(Lhu/sajat/hoto/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lhu/sajat/hoto/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 350
    return-void
.end method

.method private text(Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 6

    .prologue
    .line 328
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 329
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 330
    int-to-float v1, p2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 331
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 332
    return-object v0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 13

    .prologue
    const/16 v10, 0xa

    const/16 v9, 0x10

    const/16 v8, 0xe

    const/4 v7, 0x0

    const v6, -0x11050c

    .line 44
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 45
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 46
    const v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 47
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFitsSystemWindows(Z)V

    .line 48
    invoke-direct {p0}, Lhu/sajat/hoto/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 49
    invoke-direct {p0, v9}, Lhu/sajat/hoto/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v9}, Lhu/sajat/hoto/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v9}, Lhu/sajat/hoto/MainActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x1e

    invoke-direct {p0, v5}, Lhu/sajat/hoto/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 50
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 51
    invoke-virtual {p0, v0}, Lhu/sajat/hoto/MainActivity;->setContentView(Landroid/view/View;)V

    .line 52
    invoke-virtual {p0}, Lhu/sajat/hoto/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v2, -0x1000000

    invoke-virtual {v0, v2}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 53
    invoke-virtual {p0}, Lhu/sajat/hoto/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v2, -0x1000000

    invoke-virtual {v0, v2}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 55
    const-string v0, "T\u00f6lt\u00e9s H\u0151"

    const/16 v2, 0x20

    invoke-direct {p0, v0, v2, v6}, Lhu/sajat/hoto/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 56
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 57
    const/4 v2, 0x6

    invoke-direct {p0, v1, v0, v2}, Lhu/sajat/hoto/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 58
    const-string v0, "A t\u00f6lt\u00e9shez k\u00f6t\u00f6tt h\u0151m\u00e9rs\u00e9klet-k\u00fcsz\u00f6b\u00f6ket emeli meg kiss\u00e9, hogy a telefon k\u00e9s\u0151bb lass\u00edtsa a t\u00f6lt\u00e9st. 1.0.0.0 BETA"

    const v2, -0x4b473e

    invoke-direct {p0, v0, v8, v2}, Lhu/sajat/hoto/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    const/4 v2, 0x4

    invoke-direct {p0, v1, v0, v2}, Lhu/sajat/hoto/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 60
    const-string v0, ""

    const/16 v2, 0x12

    invoke-direct {p0, v0, v2, v6}, Lhu/sajat/hoto/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/hoto/MainActivity;->live:Landroid/widget/TextView;

    .line 61
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->live:Landroid/widget/TextView;

    invoke-direct {p0, v0}, Lhu/sajat/hoto/MainActivity;->card(Landroid/view/View;)V

    .line 62
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->live:Landroid/widget/TextView;

    invoke-direct {p0, v1, v0, v8}, Lhu/sajat/hoto/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 64
    const-string v0, "Ellen\u0151rz\u00e9s..."

    const/16 v2, 0xf

    const v3, -0x4b473e

    invoke-direct {p0, v0, v2, v3}, Lhu/sajat/hoto/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/hoto/MainActivity;->state:Landroid/widget/TextView;

    .line 65
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->state:Landroid/widget/TextView;

    invoke-direct {p0, v0}, Lhu/sajat/hoto/MainActivity;->card(Landroid/view/View;)V

    .line 66
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->state:Landroid/widget/TextView;

    const/16 v2, 0xc

    invoke-direct {p0, v1, v0, v2}, Lhu/sajat/hoto/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 67
    const-string v0, "Modul telep\u00edt\u00e9se / friss\u00edt\u00e9se"

    invoke-direct {p0, v0}, Lhu/sajat/hoto/MainActivity;->button(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 68
    const v2, -0xcb2c67

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 69
    new-instance v2, Lhu/sajat/hoto/MainActivity$1;

    invoke-direct {v2, p0}, Lhu/sajat/hoto/MainActivity$1;-><init>(Lhu/sajat/hoto/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    const/16 v2, 0x8

    invoke-direct {p0, v1, v0, v2}, Lhu/sajat/hoto/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 74
    invoke-direct {p0}, Lhu/sajat/hoto/MainActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/hoto/MainActivity;->tuning:Landroid/widget/LinearLayout;

    .line 75
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->tuning:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Lhu/sajat/hoto/MainActivity;->card(Landroid/view/View;)V

    .line 76
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->tuning:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1, v0, v8}, Lhu/sajat/hoto/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 77
    const-string v0, ""

    const/16 v2, 0x12

    invoke-direct {p0, v0, v2, v6}, Lhu/sajat/hoto/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/hoto/MainActivity;->toggle:Landroid/widget/TextView;

    .line 78
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->toggle:Landroid/widget/TextView;

    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lhu/sajat/hoto/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v10}, Lhu/sajat/hoto/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v7, v2, v7, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 79
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->toggle:Landroid/widget/TextView;

    new-instance v2, Lhu/sajat/hoto/MainActivity$2;

    invoke-direct {v2, p0}, Lhu/sajat/hoto/MainActivity$2;-><init>(Lhu/sajat/hoto/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 85
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->tuning:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lhu/sajat/hoto/MainActivity;->toggle:Landroid/widget/TextView;

    invoke-direct {p0, v0, v2, v7}, Lhu/sajat/hoto/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 86
    const-string v0, ""

    invoke-direct {p0, v0, v9, v6}, Lhu/sajat/hoto/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/hoto/MainActivity;->offsetText:Landroid/widget/TextView;

    .line 87
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->tuning:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lhu/sajat/hoto/MainActivity;->offsetText:Landroid/widget/TextView;

    const/4 v3, 0x6

    invoke-direct {p0, v0, v2, v3}, Lhu/sajat/hoto/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 88
    new-instance v0, Landroid/widget/SeekBar;

    invoke-direct {v0, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lhu/sajat/hoto/MainActivity;->offsetBar:Landroid/widget/SeekBar;

    .line 89
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->offsetBar:Landroid/widget/SeekBar;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setMax(I)V

    .line 90
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->offsetBar:Landroid/widget/SeekBar;

    new-instance v2, Lhu/sajat/hoto/MainActivity$3;

    invoke-direct {v2, p0}, Lhu/sajat/hoto/MainActivity$3;-><init>(Lhu/sajat/hoto/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 96
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->tuning:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lhu/sajat/hoto/MainActivity;->offsetBar:Landroid/widget/SeekBar;

    invoke-direct {p0, v0, v2, v7}, Lhu/sajat/hoto/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 97
    const-string v0, ""

    invoke-direct {p0, v0, v9, v6}, Lhu/sajat/hoto/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/hoto/MainActivity;->ceilText:Landroid/widget/TextView;

    .line 98
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->tuning:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lhu/sajat/hoto/MainActivity;->ceilText:Landroid/widget/TextView;

    invoke-direct {p0, v0, v2, v8}, Lhu/sajat/hoto/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 99
    new-instance v0, Landroid/widget/SeekBar;

    invoke-direct {v0, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lhu/sajat/hoto/MainActivity;->ceilBar:Landroid/widget/SeekBar;

    .line 100
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->ceilBar:Landroid/widget/SeekBar;

    invoke-virtual {v0, v8}, Landroid/widget/SeekBar;->setMax(I)V

    .line 101
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->ceilBar:Landroid/widget/SeekBar;

    new-instance v2, Lhu/sajat/hoto/MainActivity$4;

    invoke-direct {v2, p0}, Lhu/sajat/hoto/MainActivity$4;-><init>(Lhu/sajat/hoto/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 107
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->tuning:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lhu/sajat/hoto/MainActivity;->ceilBar:Landroid/widget/SeekBar;

    invoke-direct {p0, v0, v2, v7}, Lhu/sajat/hoto/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 108
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->tuning:Landroid/widget/LinearLayout;

    const-string v2, "A plafon f\u00f6l\u00e9 a modul nem emel: legfeljebb 45 \u00b0C \u00e9s legfeljebb +4 \u00b0C. \u00cdgy a telefon v\u00e9delme megmarad."

    const/16 v3, 0xd

    const v4, -0x4b473e

    invoke-direct {p0, v2, v3, v4}, Lhu/sajat/hoto/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0xc

    invoke-direct {p0, v0, v2, v3}, Lhu/sajat/hoto/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 110
    const-string v0, "Ment\u00e9s"

    invoke-direct {p0, v0}, Lhu/sajat/hoto/MainActivity;->button(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lhu/sajat/hoto/MainActivity;->saveBtn:Landroid/widget/TextView;

    .line 111
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->saveBtn:Landroid/widget/TextView;

    const v2, -0xcb2c67

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 112
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->saveBtn:Landroid/widget/TextView;

    new-instance v2, Lhu/sajat/hoto/MainActivity$5;

    invoke-direct {v2, p0}, Lhu/sajat/hoto/MainActivity$5;-><init>(Lhu/sajat/hoto/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 115
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->saveBtn:Landroid/widget/TextView;

    const/16 v2, 0xc

    invoke-direct {p0, v1, v0, v2}, Lhu/sajat/hoto/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 117
    const-string v0, "Utols\u00f3 fut\u00e1s riportja"

    invoke-direct {p0, v0}, Lhu/sajat/hoto/MainActivity;->button(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 118
    new-instance v2, Lhu/sajat/hoto/MainActivity$6;

    invoke-direct {v2, p0}, Lhu/sajat/hoto/MainActivity$6;-><init>(Lhu/sajat/hoto/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 121
    invoke-direct {p0, v1, v0, v10}, Lhu/sajat/hoto/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 122
    const-string v0, "\u00dajraind\u00edt\u00e1s"

    invoke-direct {p0, v0}, Lhu/sajat/hoto/MainActivity;->button(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 123
    new-instance v2, Lhu/sajat/hoto/MainActivity$7;

    invoke-direct {v2, p0}, Lhu/sajat/hoto/MainActivity$7;-><init>(Lhu/sajat/hoto/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 130
    invoke-direct {p0, v1, v0, v10}, Lhu/sajat/hoto/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 131
    const-string v0, "Modul elt\u00e1vol\u00edt\u00e1sa"

    invoke-direct {p0, v0}, Lhu/sajat/hoto/MainActivity;->button(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 132
    const v2, -0x48e7b

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 133
    new-instance v2, Lhu/sajat/hoto/MainActivity$8;

    invoke-direct {v2, p0}, Lhu/sajat/hoto/MainActivity$8;-><init>(Lhu/sajat/hoto/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 144
    invoke-direct {p0, v1, v0, v10}, Lhu/sajat/hoto/MainActivity;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 145
    invoke-direct {p0}, Lhu/sajat/hoto/MainActivity;->refreshTexts()V

    .line 146
    invoke-direct {p0}, Lhu/sajat/hoto/MainActivity;->check()V

    .line 147
    return-void
.end method

.method protected onPause()V
    .registers 3

    .prologue
    .line 157
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 158
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lhu/sajat/hoto/MainActivity;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 159
    return-void
.end method

.method protected onResume()V
    .registers 3

    .prologue
    .line 151
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 152
    iget-object v0, p0, Lhu/sajat/hoto/MainActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lhu/sajat/hoto/MainActivity;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 153
    return-void
.end method
