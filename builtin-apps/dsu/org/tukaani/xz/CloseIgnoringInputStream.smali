.class public Lorg/tukaani/xz/CloseIgnoringInputStream;
.super Ljava/io/FilterInputStream;
.source "CloseIgnoringInputStream.java"


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .registers 2
    .param p1, "in"    # Ljava/io/InputStream;

    .prologue
    .line 41
    invoke-direct {p0, p1}, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V

    .line 42
    return-void
.end method


# virtual methods
.method public close()V
    .registers 1

    .prologue
    .line 47
    return-void
.end method
