.class public final Lio/github/pakompom/spacerangershd/tools/UniverseModRef;
.super Ljava/lang/Object;
.field public final m:Lio/github/pakompom/spacerangershd/tools/UniverseManifest;
.field public final key:Ljava/lang/String;
.field public final display:Ljava/lang/String;
.field public final note:Ljava/lang/String;
.field public rel:Lio/github/pakompom/spacerangershd/tools/UniverseRelease;
.field public idx:I

.method public constructor <init>(Lio/github/pakompom/spacerangershd/tools/UniverseManifest;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->m:Lio/github/pakompom/spacerangershd/tools/UniverseManifest;
    iput-object p2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->key:Ljava/lang/String;
    iput-object p3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->display:Ljava/lang/String;
    iput-object p4, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->note:Ljava/lang/String;
    return-void
.end method

# a whole release archive (FHD / XenoMods)
.method public constructor <init>(Lio/github/pakompom/spacerangershd/tools/UniverseRelease;ILjava/lang/String;Ljava/lang/String;)V
    .locals 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    const/4 v0, 0x0
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->m:Lio/github/pakompom/spacerangershd/tools/UniverseManifest;
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->key:Ljava/lang/String;
    iput-object p3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->display:Ljava/lang/String;
    iput-object p4, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->note:Ljava/lang/String;
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->rel:Lio/github/pakompom/spacerangershd/tools/UniverseRelease;
    iput p2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->idx:I
    return-void
.end method
