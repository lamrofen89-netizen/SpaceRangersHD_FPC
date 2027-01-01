.class public final Lio/github/pakompom/spacerangershd/tools/UniverseModInfoClick;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;

.field private final panel:Landroid/view/View;
.field private final text:Landroid/widget/TextView;
.field private final url:Ljava/lang/String;
.field private final repo:Ljava/lang/String;
.field private started:Z

.method public constructor <init>(Landroid/view/View;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoClick;->panel:Landroid/view/View;
    iput-object p2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoClick;->text:Landroid/widget/TextView;
    iput-object p3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoClick;->url:Ljava/lang/String;
    const/4 v0, 0x0
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoClick;->repo:Ljava/lang/String;
    const/4 v0, 0x0
    iput-boolean v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoClick;->started:Z
    return-void
.end method

.method public constructor <init>(Landroid/view/View;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoClick;->panel:Landroid/view/View;
    iput-object p2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoClick;->text:Landroid/widget/TextView;
    iput-object p3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoClick;->url:Ljava/lang/String;
    iput-object p4, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoClick;->repo:Ljava/lang/String;
    const/4 v0, 0x0
    iput-boolean v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoClick;->started:Z
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoClick;->panel:Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I
    move-result v1
    if-eqz v1, :collapse
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    iget-boolean v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoClick;->started:Z
    if-nez v1, :done
    const/4 v1, 0x1
    iput-boolean v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoClick;->started:Z
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoClick;->text:Landroid/widget/TextView;
    iget-object v3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoClick;->url:Ljava/lang/String;
    if-eqz v3, :check_repo
    goto :load_description
    :check_repo
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoClick;->repo:Ljava/lang/String;
    if-eqz v1, :no_url
    :load_description
    const-string v1, "Загрузка описания мода..."
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoClick;->repo:Ljava/lang/String;
    new-instance v0, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoTask;
    invoke-direct {v0, v2, v3, v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoTask;-><init>(Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V
    new-instance v3, Ljava/lang/Thread;
    invoke-direct {v3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V
    goto :done
    :no_url
    const-string v1, "Описание для этого элемента недоступно."
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :done
    :collapse
    const/16 v1, 0x8
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    :done
    return-void
.end method

# Own registers, so the caller's checkbox register stays intact.
.method public static attach(Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;Ljava/lang/String;Lio/github/pakompom/spacerangershd/tools/UniverseModRef;)V
    .locals 6
    const/4 v0, 0x0
    iget-object v1, p4, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->display:Ljava/lang/String;
    iget-object v2, p4, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->rel:Lio/github/pakompom/spacerangershd/tools/UniverseRelease;
    if-eqz v2, :local
    iget-object v0, v2, Lio/github/pakompom/spacerangershd/tools/UniverseRelease;->repo:Ljava/lang/String;
    const/16 v2, 0x2f
    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(I)I
    move-result v2
    add-int/lit8 v2, v2, 0x1
    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v1
    const-string v2, "name:"
    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p3
    goto :ready
    :local
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v2
    const-string v3, "game/Mods/"
    invoke-virtual {v3, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    const-string v4, "/ModuleInfo.txt"
    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    new-instance v4, Ljava/io/File;
    invoke-direct {v4, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z
    move-result v2
    if-eqz v2, :ready
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v4
    const-string v5, "file:"
    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p3
    :ready
    new-instance v2, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoClick;
    invoke-direct {v2, p1, p2, p3, v0}, Lio/github/pakompom/spacerangershd/tools/UniverseModInfoClick;-><init>(Landroid/view/View;Landroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual {p0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method
