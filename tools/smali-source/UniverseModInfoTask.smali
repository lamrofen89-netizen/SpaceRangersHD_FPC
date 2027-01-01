.class public final Lio/github/pakompom/spacerangershd/tools/UniverseModInfoTask;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private final text:Landroid/widget/TextView;
.field private final url:Ljava/lang/String;
.field private final repo:Ljava/lang/String;

.method public constructor <init>(Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoTask;->text:Landroid/widget/TextView;
    iput-object p2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoTask;->url:Ljava/lang/String;
    iput-object p3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoTask;->repo:Ljava/lang/String;
    return-void
.end method

.method public run()V
    .locals 3
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoTask;->url:Ljava/lang/String;
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoTask;->repo:Ljava/lang/String;
    invoke-static {v0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseDescription;->load(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    :content_ready
    if-eqz v1, :failed
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/String;->length()I
    move-result v2
    if-nez v2, :post
    :failed
    const-string v1, "Описание временно недоступно. Проверьте подключение к интернету."
    :post
    new-instance v2, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoResult;
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoTask;->text:Landroid/widget/TextView;
    invoke-direct {v2, v0, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoResult;-><init>(Landroid/widget/TextView;Ljava/lang/String;)V
    invoke-virtual {v0, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    return-void
.end method
