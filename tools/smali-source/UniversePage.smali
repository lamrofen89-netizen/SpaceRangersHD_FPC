.class public final Lio/github/pakompom/spacerangershd/tools/UniversePage;
.super Ljava/lang/Object;
.field public final refs:Ljava/util/ArrayList;
.field public final boxes:Ljava/util/ArrayList;

.method public constructor <init>()V
    .locals 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniversePage;->refs:Ljava/util/ArrayList;
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniversePage;->boxes:Ljava/util/ArrayList;
    return-void
.end method
