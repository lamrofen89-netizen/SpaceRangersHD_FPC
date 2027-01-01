.class public final Lio/github/pakompom/spacerangershd/tools/UniverseClick;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.field private final act:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
.field private final op:I
.field private final arg:Ljava/lang/Object;

.method public constructor <init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;ILjava/lang/Object;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClick;->act:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iput p2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClick;->op:I
    iput-object p3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClick;->arg:Ljava/lang/Object;
    return-void
.end method

# op 0: choose ModCFG.txt, 1: check updates, 2: install checked, 3: toggle all
.method public onClick(Landroid/view/View;)V
    .locals 5
    iget v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClick;->op:I
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClick;->act:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseClick;->arg:Ljava/lang/Object;
    if-nez v0, :n1
    invoke-virtual {v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->importModCfgClick()V
    return-void
    :n1
    const/4 v3, 0x1
    if-ne v0, v3, :n2
    const-string v3, "Проверка обновлений..."
    invoke-virtual {v1, v3}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->postStatus(Ljava/lang/String;)V
    new-instance v3, Ljava/lang/Thread;
    new-instance v4, Lio/github/pakompom/spacerangershd/tools/UniverseCatalogTask;
    invoke-direct {v4, v1, v0}, Lio/github/pakompom/spacerangershd/tools/UniverseCatalogTask;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;I)V
    invoke-direct {v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V
    return-void
    :n2
    const/4 v3, 0x2
    if-ne v0, v3, :n3
    check-cast v2, Lio/github/pakompom/spacerangershd/tools/UniversePage;
    invoke-static {v1, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseUi;->install(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Lio/github/pakompom/spacerangershd/tools/UniversePage;)V
    return-void
    :n3
    check-cast v2, Lio/github/pakompom/spacerangershd/tools/UniversePage;
    invoke-static {v2}, Lio/github/pakompom/spacerangershd/tools/UniverseUi;->toggle(Lio/github/pakompom/spacerangershd/tools/UniversePage;)V
    return-void
.end method
