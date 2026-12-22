.class Lhu/sajat/osb/Core$1;
.super Ljava/util/zip/GZIPOutputStream;
.source "Core.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lhu/sajat/osb/Core;->pump(Ljava/io/InputStream;[BILjava/io/OutputStream;Lhu/sajat/osb/Core$Progress;)J
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/io/OutputStream;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 183
    invoke-direct {p0, p1, p2}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;I)V

    .line 184
    iget-object v0, p0, Lhu/sajat/osb/Core$1;->def:Ljava/util/zip/Deflater;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/zip/Deflater;->setLevel(I)V

    return-void
.end method
