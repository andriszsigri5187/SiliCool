.class public final Lhu/sajat/osb/Auto;
.super Ljava/lang/Object;
.source "Auto.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhu/sajat/osb/Auto$Plan;
    }
.end annotation


# static fields
.field private static final GIB:J = 0x40000000L

.field private static final MAX_GB:J = 0x20L

.field private static final MIN_GB:J = 0x8L

.field private static final RESERVE:J = 0x80000000L


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static freeBytes()J
    .registers 2

    .prologue
    .line 54
    :try_start_0
    new-instance v0, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBytes()J
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_10} :catch_12

    move-result-wide v0

    .line 56
    :goto_11
    return-wide v0

    .line 55
    :catch_12
    move-exception v0

    .line 56
    const-wide/16 v0, -0x1

    goto :goto_11
.end method

.method public static gb(Ljava/lang/String;JIZ)I
    .registers 12

    .prologue
    .line 28
    :try_start_0
    invoke-static {}, Lhu/sajat/osb/Auto;->freeBytes()J

    move-result-wide v4

    .line 29
    const-wide/16 v0, 0x0

    cmp-long v0, v4, v0

    if-gez v0, :cond_b

    .line 33
    :cond_a
    :goto_a
    return p3

    :cond_b
    move-object v0, p0

    move-wide v1, p1

    move v3, p4

    .line 30
    invoke-static/range {v0 .. v5}, Lhu/sajat/osb/Auto;->plan(Ljava/lang/String;JZJ)Lhu/sajat/osb/Auto$Plan;

    move-result-object v0

    .line 31
    iget-boolean v1, v0, Lhu/sajat/osb/Auto$Plan;->ok:Z

    if-eqz v1, :cond_a

    iget p3, v0, Lhu/sajat/osb/Auto$Plan;->gb:I
    :try_end_18
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_18} :catch_19

    goto :goto_a

    .line 32
    :catch_19
    move-exception v0

    goto :goto_a
.end method

.method private static gbs(J)Ljava/lang/String;
    .registers 10

    .prologue
    .line 92
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "%.1f"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    long-to-double v4, p0

    const-wide/high16 v6, 0x41d0000000000000L    # 1.073741824E9

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static note(Ljava/lang/String;JZ)Ljava/lang/String;
    .registers 11

    .prologue
    .line 40
    :try_start_0
    invoke-static {}, Lhu/sajat/osb/Auto;->freeBytes()J

    move-result-wide v4

    .line 41
    const-wide/16 v0, 0x0

    cmp-long v0, v4, v0

    if-gez v0, :cond_28

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "Nem tudtam lem\u00e9rni a szabad helyet, ez\u00e9rt az adatter\u00fclet automatikus m\u00e9rete nem sz\u00e1molhat\u00f3."

    const-string v2, "I could not measure the free space, so the automatic data size cannot be worked out."

    const-string v3, "No pude medir el espacio libre, as\u00ed que el tama\u00f1o autom\u00e1tico de datos no se puede calcular."

    invoke-static {v1, v2, v3}, Lhu/sajat/osb/Auto;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 47
    :goto_27
    return-object v0

    .line 45
    :cond_28
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    move-object v0, p0

    move-wide v1, p1

    move v3, p3

    invoke-static/range {v0 .. v5}, Lhu/sajat/osb/Auto;->plan(Ljava/lang/String;JZJ)Lhu/sajat/osb/Auto$Plan;

    move-result-object v0

    iget-object v0, v0, Lhu/sajat/osb/Auto$Plan;->text:Ljava/lang/String;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_43
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_43} :catch_45

    move-result-object v0

    goto :goto_27

    .line 46
    :catch_45
    move-exception v0

    .line 47
    const-string v0, ""

    goto :goto_27
.end method

.method private static pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .prologue
    .line 97
    sget-object v0, Lhu/sajat/osb/Tr;->lang:Ljava/lang/String;

    .line 98
    const-string v1, "en"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 100
    :goto_a
    return-object p1

    .line 99
    :cond_b
    const-string v1, "de"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    move-object p1, p2

    goto :goto_a

    :cond_15
    move-object p1, p0

    .line 100
    goto :goto_a
.end method

.method static plan(Ljava/lang/String;JZJ)Lhu/sajat/osb/Auto$Plan;
    .registers 18

    .prologue
    .line 62
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 63
    const-string v0, ".img"

    invoke-virtual {v1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3b

    const/4 v0, 0x1

    move v2, v0

    .line 64
    :goto_10
    if-nez p3, :cond_22

    const-string v0, ".zip"

    invoke-virtual {v1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_22

    const-string v0, ".7z"

    invoke-virtual {v1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3e

    :cond_22
    const/4 v0, 0x1

    .line 65
    :goto_23
    const-wide/16 v4, 0x0

    cmp-long v1, p1, v4

    if-gtz v1, :cond_40

    new-instance v0, Lhu/sajat/osb/Auto$Plan;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-string v3, "Nem tudtam megm\u00e9rni a GSI f\u00e1jlt (a m\u00e9rete ismeretlen), ez\u00e9rt az adatter\u00fcletet nem tudom automatikusan megadni. \u00c1ll\u00edtsd be k\u00e9zzel."

    const-string v4, "I could not measure the GSI file (its size is unknown), so I cannot set the data size automatically. Set it by hand."

    const-string v5, "No pude medir el archivo GSI (su tama\u00f1o es desconocido), as\u00ed que no puedo fijar el tama\u00f1o de datos autom\u00e1ticamente. Aj\u00fastalo a mano."

    invoke-static {v3, v4, v5}, Lhu/sajat/osb/Auto;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lhu/sajat/osb/Auto$Plan;-><init>(ZILjava/lang/String;)V

    .line 85
    :goto_3a
    return-object v0

    .line 63
    :cond_3b
    const/4 v0, 0x0

    move v2, v0

    goto :goto_10

    .line 64
    :cond_3e
    const/4 v0, 0x0

    goto :goto_23

    .line 70
    :cond_40
    if-eqz v2, :cond_45

    const-wide/16 v4, 0x3

    mul-long/2addr p1, v4

    .line 71
    :cond_45
    if-eqz v0, :cond_15c

    const-wide/16 v0, 0x2

    div-long v0, p1, v0

    :goto_4b
    add-long v4, p1, v0

    .line 72
    const-wide v0, 0x80000000L

    add-long v6, v4, v0

    .line 73
    sub-long v0, p4, v6

    const-wide/32 v8, 0x40000000

    div-long v8, v0, v8

    .line 74
    if-eqz v2, :cond_160

    const-string v0, " A k\u00e9p t\u00f6m\u00f6r\u00edtett, ez\u00e9rt a m\u00e9ret\u00e9t becs\u00fclt\u00fck."

    const-string v1, " The image is compressed, so its size is an estimate."

    const-string v2, " La imagen est\u00e1 comprimida, as\u00ed que su tama\u00f1o es una estimaci\u00f3n."

    invoke-static {v0, v1, v2}, Lhu/sajat/osb/Auto;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    .line 77
    :goto_68
    const-wide/16 v2, 0x8

    cmp-long v0, v8, v2

    if-gez v0, :cond_165

    .line 78
    const-wide v2, 0x200000000L

    add-long/2addr v2, v6

    .line 79
    new-instance v0, Lhu/sajat/osb/Auto$Plan;

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Nincs el\u00e9g szabad hely: legal\u00e1bb "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 80
    invoke-static {v2, v3}, Lhu/sajat/osb/Auto;->gbs(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " GB kell (a rendszer kb. "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static {v4, v5}, Lhu/sajat/osb/Auto;->gbs(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " GB, plusz "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-wide/16 v10, 0x8

    invoke-virtual {v8, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " GB adat \u00e9s 2 GB tartal\u00e9k), szabad: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static/range {p4 .. p5}, Lhu/sajat/osb/Auto;->gbs(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " GB."

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Not enough free space: at least "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 81
    invoke-static {v2, v3}, Lhu/sajat/osb/Auto;->gbs(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " GB is needed (the system about "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-static {v4, v5}, Lhu/sajat/osb/Auto;->gbs(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " GB, plus "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-wide/16 v10, 0x8

    invoke-virtual {v9, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " GB data and a 2 GB reserve), free: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-static/range {p4 .. p5}, Lhu/sajat/osb/Auto;->gbs(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " GB."

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "No hay suficiente espacio libre: se necesitan al menos "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 82
    invoke-static {v2, v3}, Lhu/sajat/osb/Auto;->gbs(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " GB (el sistema unos "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v4, v5}, Lhu/sajat/osb/Auto;->gbs(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " GB, m\u00e1s "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-wide/16 v4, 0x8

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " GB de datos y 2 GB de reserva), libres: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static/range {p4 .. p5}, Lhu/sajat/osb/Auto;->gbs(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " GB."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 79
    invoke-static {v8, v9, v1}, Lhu/sajat/osb/Auto;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v6, v7, v1}, Lhu/sajat/osb/Auto$Plan;-><init>(ZILjava/lang/String;)V

    goto/16 :goto_3a

    .line 71
    :cond_15c
    const-wide/16 v0, 0x0

    goto/16 :goto_4b

    .line 76
    :cond_160
    const-string v0, ""

    move-object v1, v0

    goto/16 :goto_68

    .line 84
    :cond_165
    const-wide/16 v2, 0x8

    const-wide/16 v6, 0x20

    const-wide/16 v10, 0x2

    div-long/2addr v8, v10

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    .line 85
    new-instance v0, Lhu/sajat/osb/Auto$Plan;

    const/4 v3, 0x1

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Automatikus adatter\u00fclet: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " GB. A rendszer kb. "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 86
    invoke-static {v4, v5}, Lhu/sajat/osb/Auto;->gbs(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " GB, a szabad hely "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static/range {p4 .. p5}, Lhu/sajat/osb/Auto;->gbs(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " GB; a t\u00f6bbi a telefon tartal\u00e9ka marad."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Automatic data size: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " GB. The system takes about "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 87
    invoke-static {v4, v5}, Lhu/sajat/osb/Auto;->gbs(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " GB, free space is "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static/range {p4 .. p5}, Lhu/sajat/osb/Auto;->gbs(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " GB; the rest stays as the phone\'s reserve."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Tama\u00f1o de datos autom\u00e1tico: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " GB. El sistema ocupa unos "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 88
    invoke-static {v4, v5}, Lhu/sajat/osb/Auto;->gbs(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " GB, el espacio libre es "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static/range {p4 .. p5}, Lhu/sajat/osb/Auto;->gbs(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " GB; lo dem\u00e1s queda como reserva del tel\u00e9fono."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 85
    invoke-static {v6, v7, v1}, Lhu/sajat/osb/Auto;->pick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v3, v2, v1}, Lhu/sajat/osb/Auto$Plan;-><init>(ZILjava/lang/String;)V

    goto/16 :goto_3a
.end method
