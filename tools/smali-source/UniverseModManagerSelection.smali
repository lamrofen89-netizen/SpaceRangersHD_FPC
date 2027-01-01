.class public final Lio/github/pakompom/spacerangershd/tools/UniverseModManagerSelection;
.super Ljava/lang/Object;

.field private final surface:I
.field private final visible:Ljava/util/LinkedHashSet;
.field private final selected:Ljava/util/LinkedHashSet;

.method public constructor <init>(I)V
    .locals 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerSelection;->surface:I
    new-instance v0, Ljava/util/LinkedHashSet;
    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerSelection;->visible:Ljava/util/LinkedHashSet;
    new-instance v0, Ljava/util/LinkedHashSet;
    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerSelection;->selected:Ljava/util/LinkedHashSet;
    return-void
.end method

.method public static normalizePath(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    if-nez p0, :nonnull
    const-string v0, ""
    return-object v0
    :nonnull
    const/16 v0, 0x2f
    const/16 v1, 0x5c
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getSurface()I
    .locals 1
    iget v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerSelection;->surface:I
    return v0
.end method

.method public setVisible(Ljava/util/Collection;)V
    .locals 5
    if-nez p1, :has_collection
    new-instance v0, Ljava/lang/IllegalArgumentException;
    const-string v1, "paths required"
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
    :has_collection
    new-instance v0, Ljava/util/LinkedHashSet;
    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object v1
    :loop
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :done_loop
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    invoke-static {v2}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerSelection;->normalizePath(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/String;->length()I
    move-result v4
    if-lez v4, :loop
    invoke-virtual {v0, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
    goto :loop
    :done_loop
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerSelection;->visible:Ljava/util/LinkedHashSet;
    invoke-virtual {v1}, Ljava/util/LinkedHashSet;->clear()V
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerSelection;->visible:Ljava/util/LinkedHashSet;
    invoke-virtual {v1, v0}, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerSelection;->selected:Ljava/util/LinkedHashSet;
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerSelection;->visible:Ljava/util/LinkedHashSet;
    invoke-virtual {v0, v1}, Ljava/util/LinkedHashSet;->retainAll(Ljava/util/Collection;)Z
    return-void
.end method

.method public setChecked(Ljava/lang/String;Z)V
    .locals 3
    invoke-static {p1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerSelection;->normalizePath(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerSelection;->visible:Ljava/util/LinkedHashSet;
    invoke-virtual {v1, v0}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :visible_path
    new-instance v1, Ljava/lang/IllegalArgumentException;
    const-string v2, "path is not visible"
    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v1
    :visible_path
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerSelection;->selected:Ljava/util/LinkedHashSet;
    if-eqz p2, :uncheck
    invoke-virtual {v1, v0}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
    return-void
    :uncheck
    invoke-virtual {v1, v0}, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z
    return-void
.end method

.method public isChecked(Ljava/lang/String;)Z
    .locals 2
    invoke-static {p1}, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerSelection;->normalizePath(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerSelection;->selected:Ljava/util/LinkedHashSet;
    invoke-virtual {v1, v0}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public selectAll()V
    .locals 2
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerSelection;->selected:Ljava/util/LinkedHashSet;
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerSelection;->visible:Ljava/util/LinkedHashSet;
    invoke-virtual {v0, v1}, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z
    return-void
.end method

.method public clear()V
    .locals 1
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerSelection;->selected:Ljava/util/LinkedHashSet;
    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->clear()V
    return-void
.end method

.method public getSelectedCount()I
    .locals 1
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerSelection;->selected:Ljava/util/LinkedHashSet;
    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->size()I
    move-result v0
    return v0
.end method

.method public getVisibleCount()I
    .locals 1
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerSelection;->visible:Ljava/util/LinkedHashSet;
    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->size()I
    move-result v0
    return v0
.end method

.method public getSelectedPaths()Ljava/util/ArrayList;
    .locals 5
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    iget-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerSelection;->visible:Ljava/util/LinkedHashSet;
    invoke-virtual {v1}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;
    move-result-object v1
    iget-object v2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseModManagerSelection;->selected:Ljava/util/LinkedHashSet;
    :selected_loop
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :selected_done
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    invoke-virtual {v2, v3}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :selected_loop
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :selected_loop
    :selected_done
    return-object v0
.end method
