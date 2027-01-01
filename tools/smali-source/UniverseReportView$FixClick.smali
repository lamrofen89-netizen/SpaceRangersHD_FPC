.class public final Lio/github/pakompom/spacerangershd/tools/UniverseReportView$FixClick;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/content/DialogInterface$OnMultiChoiceClickListener;
.implements Landroid/content/DialogInterface$OnClickListener;

# "Исправить": checkbox list of the matched mods, installed by the existing installer.
.field private final refs:Ljava/util/ArrayList;
.field private checked:[Z
.field private activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;

.method public constructor <init>(Ljava/util/ArrayList;)V
    .locals 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseReportView$FixClick;->refs:Ljava/util/ArrayList;
    return-void
.end method

.method private open(Landroid/view/View;)V
    .locals 7
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    check-cast v0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseReportView$FixClick;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseReportView$FixClick;->refs:Ljava/util/ArrayList;
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I
    move-result v2
    new-array v3, v2, [Ljava/lang/CharSequence;
    new-array v4, v2, [Z
    iput-object v4, p0, Lio/github/pakompom/spacerangershd/tools/UniverseReportView$FixClick;->checked:[Z
    const/4 v5, 0x0
    :fill
    if-ge v5, v2, :show
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;
    iget-object v6, v6, Lio/github/pakompom/spacerangershd/tools/UniverseModRef;->display:Ljava/lang/String;
    aput-object v6, v3, v5
    const/4 v6, 0x1
    aput-boolean v6, v4, v5
    add-int/lit8 v5, v5, 0x1
    goto :fill
    :show
    new-instance v1, Landroid/app/AlertDialog$Builder;
    invoke-direct {v1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v2, "Что установить"
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v1, v3, v4, p0}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;
    const-string v2, "Установить"
    invoke-virtual {v1, v2, p0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    const-string v2, "Отмена"
    const/4 v5, 0x0
    invoke-virtual {v1, v2, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;IZ)V
    .locals 1
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseReportView$FixClick;->checked:[Z
    aput-boolean p3, v0, p2
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 8
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseReportView$FixClick;->refs:Ljava/util/ArrayList;
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseReportView$FixClick;->checked:[Z
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V
    const/4 v3, 0x0
    :pick
    array-length v4, v1
    if-ge v3, v4, :picked
    aget-boolean v4, v1, v3
    if-eqz v4, :next
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :next
    add-int/lit8 v3, v3, 0x1
    goto :pick
    :picked
    iget-object v3, p0, Lio/github/pakompom/spacerangershd/tools/UniverseReportView$FixClick;->activity:Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z
    move-result v4
    if-eqz v4, :start
    const-string v4, "Ничего не выбрано"
    invoke-virtual {v3, v4}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->setStatusText(Ljava/lang/String;)V
    return-void
    :start
    invoke-virtual {v3}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->closeSafDialog()V
    const-string v4, "Проверяю зависимости..."
    invoke-virtual {v3, v4}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;->setStatusText(Ljava/lang/String;)V
    new-instance v4, Ljava/lang/Thread;
    new-instance v5, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;
    invoke-direct {v5, v3, v2}, Lio/github/pakompom/spacerangershd/tools/UniverseClosureTask;-><init>(Lio/github/pakompom/spacerangershd/tools/UniverseModManagerActivity;Ljava/util/ArrayList;)V
    invoke-direct {v4, v5}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual {v4}, Ljava/lang/Thread;->start()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3
    :try_start
    invoke-direct {p0, p1}, Lio/github/pakompom/spacerangershd/tools/UniverseReportView$FixClick;->open(Landroid/view/View;)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :failed
    return-void
    :failed
    move-exception v0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    const/4 v2, 0x1
    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    return-void
.end method
