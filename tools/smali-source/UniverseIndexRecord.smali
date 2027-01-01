.class public final Lio/github/pakompom/spacerangershd/tools/UniverseIndexRecord;
.super Ljava/lang/Object;

.field public final type:Ljava/lang/String;
.field public final id:Ljava/lang/String;
.field public final raw:Ljava/lang/String;
.field public final fields:[Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseIndexRecord;->raw:Ljava/lang/String;
    iput-object p2, p0, Lio/github/pakompom/spacerangershd/tools/UniverseIndexRecord;->fields:[Ljava/lang/String;
    const/4 v0, 0x0
    aget-object v0, p2, v0
    iput-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseIndexRecord;->type:Ljava/lang/String;
    const-string v1, ""
    array-length v2, p2
    const/4 v0, 0x1
    if-le v2, v0, :no_id
    aget-object v1, p2, v0
    :no_id
    iput-object v1, p0, Lio/github/pakompom/spacerangershd/tools/UniverseIndexRecord;->id:Ljava/lang/String;
    return-void
.end method

.method public static parseAll(Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 9
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    if-eqz p0, :done
    const-string v1, "\\r?\\n"
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v1
    array-length v2, v1
    const/4 v3, 0x0
    :loop
    if-ge v3, v2, :done
    aget-object v4, v1, v3
    add-int/lit8 v3, v3, 0x1
    const-string v5, "G|"
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v5
    if-nez v5, :record
    const-string v5, "X|"
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v5
    if-nez v5, :record
    const-string v5, "Y|"
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :loop
    :record
    const-string v5, "\\|"
    const/4 v6, -0x1
    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;
    move-result-object v5
    array-length v6, v5
    const/4 v7, 0x2
    if-lt v6, v7, :loop
    new-instance v6, Lio/github/pakompom/spacerangershd/tools/UniverseIndexRecord;
    invoke-direct {v6, v4, v5}, Lio/github/pakompom/spacerangershd/tools/UniverseIndexRecord;-><init>(Ljava/lang/String;[Ljava/lang/String;)V
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :loop
    :done
    return-object v0
.end method

 .method public static selectType(Ljava/util/ArrayList;Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 5
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    if-eqz p0, :done
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I
    move-result v1
    const/4 v2, 0x0
    :loop
    if-ge v2, v1, :done
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lio/github/pakompom/spacerangershd/tools/UniverseIndexRecord;
    iget-object v4, v3, Lio/github/pakompom/spacerangershd/tools/UniverseIndexRecord;->type:Ljava/lang/String;
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :next
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :next
    add-int/lit8 v2, v2, 0x1
    goto :loop
    :done
    return-object v0
.end method

# null when the record has no such field
.method public getField(I)Ljava/lang/String;
    .locals 2
    iget-object v0, p0, Lio/github/pakompom/spacerangershd/tools/UniverseIndexRecord;->fields:[Ljava/lang/String;
    if-ltz p1, :none
    array-length v1, v0
    if-ge p1, v1, :none
    aget-object v0, v0, p1
    return-object v0
    :none
    const/4 v0, 0x0
    return-object v0
.end method
