.class public final Lio/github/pakompom/spacerangershd/tools/UniverseModuleInfoParser;
.super Ljava/lang/Object;

# Parses already-decoded ModuleInfo.txt text.
# Result keys: Name, Section, Dependence, Conflict, Priority.
# Repeated Dependence/Conflict entries are merged; duplicate identity fields are flagged.
.method public static parse(Ljava/lang/String;)Ljava/util/HashMap;
    .locals 12
    new-instance v0, Ljava/util/HashMap;
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V
    if-eqz p0, :return_map
    const-string v1, "\\r?\\n"
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v1
    array-length v2, v1
    const/4 v3, 0x0
    :line_loop
    if-ge v3, v2, :return_map
    aget-object v4, v1, v3
    add-int/lit8 v3, v3, 0x1
    const-string v5, "\ufeff"
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :no_bom
    const/4 v5, 0x1
    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v4
    :no_bom
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/String;->length()I
    move-result v5
    if-lez v5, :line_loop
    const/4 v5, 0x0
    invoke-virtual {v4, v5}, Ljava/lang/String;->charAt(I)C
    move-result v5
    const/16 v6, 0x23
    if-eq v5, v6, :line_loop
    const/16 v6, 0x3b
    if-eq v5, v6, :line_loop
    const/16 v5, 0x3d
    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I
    move-result v5
    if-ltz v5, :line_loop
    if-eqz v5, :line_loop
    const/4 v6, 0x0
    invoke-virtual {v4, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v6
    add-int/lit8 v7, v5, 0x1
    invoke-virtual {v4, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v7
    const-string v8, "Name"
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    if-nez v8, :store_single
    const-string v8, "Section"
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    if-nez v8, :store_single
    const-string v8, "Priority"
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    if-nez v8, :store_single
    const-string v8, "Dependence"
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    if-nez v8, :store_list
    const-string v8, "Conflict"
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    if-eqz v8, :line_loop
    :store_list
    invoke-virtual {v0, v6}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z
    move-result v8
    if-eqz v8, :put_value
    invoke-virtual {v0, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Ljava/lang/String;
    invoke-virtual {v8}, Ljava/lang/String;->length()I
    move-result v9
    invoke-virtual {v7}, Ljava/lang/String;->length()I
    move-result v10
    if-lez v9, :replace_list
    if-lez v10, :line_loop
    new-instance v11, Ljava/lang/StringBuilder;
    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v8, ","
    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    goto :put_value
    :replace_list
    if-lez v10, :line_loop
    goto :put_value
    :store_single
    invoke-virtual {v0, v6}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z
    move-result v8
    if-eqz v8, :put_value
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V
    const-string v9, "__duplicate_"
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v8
    const-string v9, "1"
    invoke-virtual {v0, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :line_loop
    :put_value
    invoke-virtual {v0, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :line_loop
    :return_map
    return-object v0
.end method

.method public static validate(Ljava/util/HashMap;)Ljava/lang/String;
    .locals 5
    if-eqz p0, :null_map
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "Name"
    invoke-virtual {p0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    if-eqz v2, :missing_name
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v2}, Ljava/lang/String;->length()I
    move-result v3
    if-nez v3, :check_duplicate_name
    :missing_name
    const-string v1, "Отсутствует или пустое поле Name"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :check_duplicate_name
    const-string v1, "__duplicate_Name"
    invoke-virtual {p0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :check_duplicate_section
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I
    move-result v2
    if-lez v2, :name_duplicate_text
    const-string v1, "; "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :name_duplicate_text
    const-string v1, "Повторяется поле Name"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :check_duplicate_section
    const-string v1, "__duplicate_Section"
    invoke-virtual {p0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :check_duplicate_priority
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I
    move-result v2
    if-lez v2, :section_duplicate_text
    const-string v1, "; "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :section_duplicate_text
    const-string v1, "Повторяется поле Section"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :check_duplicate_priority
    const-string v1, "__duplicate_Priority"
    invoke-virtual {p0, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :done
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I
    move-result v2
    if-lez v2, :priority_duplicate_text
    const-string v1, "; "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :priority_duplicate_text
    const-string v1, "Повторяется поле Priority"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :done
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    return-object v1
    :null_map
    const-string v0, "ModuleInfo не прочитан"
    return-object v0
.end method
