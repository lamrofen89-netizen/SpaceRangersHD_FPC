.class public final Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.field private final act:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
.field private final op:I
.field private final text:Ljava/lang/String;
.field private final refs:Ljava/util/ArrayList;
.field private n1:I
.field private n2:I

.method public constructor <init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;ILjava/lang/String;Ljava/util/ArrayList;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;->act:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iput p2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;->op:I
    iput-object p3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;->text:Ljava/lang/String;
    iput-object p4, p0, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;->refs:Ljava/util/ArrayList;
    return-void
.end method

# progress variant (op 4 = set max/value, 5 = hide)
.method public constructor <init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;III)V
    .locals 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    const/4 v0, 0x0
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;->act:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iput p2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;->op:I
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;->text:Ljava/lang/String;
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;->refs:Ljava/util/ArrayList;
    iput p3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;->n1:I
    iput p4, p0, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;->n2:I
    return-void
.end method

# op 0: status text, 1: ModCFG import page, 2: updates page, 3: status text + reload installed list,
# 4: progress (n1 = max, 0 = indeterminate; n2 = value), 5: hide progress, 6: release (archive) page
.method public run()V
    .locals 4
    iget v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;->op:I
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;->act:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;->text:Ljava/lang/String;
    if-nez v0, :n1
    invoke-virtual {v1, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->setStatusText(Ljava/lang/String;)V
    return-void
    :n1
    const/4 v3, 0x1
    if-ne v0, v3, :n2
    iget-object v3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;->refs:Ljava/util/ArrayList;
    invoke-static {v1, v2, v3}, Lio/github/pakompom/spacerangershd/tools/UniverseUi;->showImport(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;Ljava/util/ArrayList;)V
    return-void
    :n2
    const/4 v3, 0x2
    if-ne v0, v3, :n3
    iget-object v3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;->refs:Ljava/util/ArrayList;
    invoke-static {v1, v2, v3}, Lio/github/pakompom/spacerangershd/tools/UniverseUi;->showUpdates(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;Ljava/util/ArrayList;)V
    return-void
    :n3
    const/4 v3, 0x3
    if-ne v0, v3, :n4
    invoke-virtual {v1, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->setStatusText(Ljava/lang/String;)V
    invoke-virtual {v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->reloadInstalled()V
    return-void
    :n4
    const/4 v3, 0x4
    if-ne v0, v3, :n5
    iget v2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;->n1:I
    iget v3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;->n2:I
    invoke-virtual {v1, v2, v3}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->setProgressUi(II)V
    return-void
    :n5
    const/4 v3, 0x5
    if-ne v0, v3, :n6
    invoke-virtual {v1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->hideProgressUi()V
    return-void
    :n6
    iget-object v3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseUiRun;->refs:Ljava/util/ArrayList;
    invoke-static {v1, v2, v3}, Lio/github/pakompom/spacerangershd/tools/UniverseUi;->showRelease(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/lang/String;Ljava/util/ArrayList;)V
    return-void
.end method
