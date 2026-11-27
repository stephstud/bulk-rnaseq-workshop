GO_genes <- function(go_res, de_res, species, FDR=0.05, symbol="Symbol", gene_id="GeneID"){
    
    library(AnnotationDbi)
    library(plyr)
    
    if("FDR" %in% colnames(de_res)){
        de_res <- de_res[de_res$FDR<FDR,]
    } else{
        de_res <- de_res[de_res$adj.P.Val<FDR,]
    }
    
    GOgenes <- switch(species,
                      Mm=toTable(org.Mm.eg.db::org.Mm.egGO2ALLEGS),
                      Hs=toTable(org.Hs.eg.db::org.Hs.egGO2ALLEGS),
                      Dr=toTable(org.Dr.eg.db::org.Dr.egGO2ALLEGS))
    GOgenes <- unique(GOgenes[,c("gene_id","go_id","Ontology")])
    GOgenes_up <- GOgenes[GOgenes$gene_id %in% de_res[de_res$logFC>0, gene_id],]
    GOgenes_up$Symbol <- de_res[match(GOgenes_up$gene_id, de_res[,gene_id]), symbol]
    GOgenes_up <- ddply(GOgenes_up, .(go_id), summarise, GeneID=paste0(gene_id, collapse = ","), Symbol=paste0(Symbol, collapse = ","))
    GOgenes_down <- GOgenes[GOgenes$gene_id %in% de_res[de_res$logFC<0, gene_id],]
    GOgenes_down$Symbol <- de_res[match(GOgenes_down$gene_id, de_res[,gene_id]), symbol]
    GOgenes_down <- ddply(GOgenes_down, .(go_id), summarise, GeneID=paste0(gene_id, collapse = ","), Symbol=paste0(Symbol, collapse = ","))
    
    go_res$UpGenes <- GOgenes_up$Symbol[match(rownames(go_res), GOgenes_up$go_id)]
    go_res$DownGenes <- GOgenes_down$Symbol[match(rownames(go_res), GOgenes_down$go_id)]
    return(go_res)
}

GO_genes_nodirection <- function(go_res, de_res, species){
    
    library(AnnotationDbi)
    library(plyr)
    
    GOgenes <- switch(species,
                      Mm=toTable(org.Mm.eg.db::org.Mm.egGO2ALLEGS),
                      Hs=toTable(org.Hs.eg.db::org.Hs.egGO2ALLEGS),
                      Dr=toTable(org.Dr.eg.db::org.Dr.egGO2ALLEGS))
    GOgenes <- unique(GOgenes[,c("gene_id","go_id","Ontology")])
    GOgenes <- GOgenes[GOgenes$gene_id %in% de_res$GeneID,]
    GOgenes$Symbol <- de_res$Symbol[match(GOgenes$gene_id, de_res$GeneID)]
    GOgenes <- ddply(GOgenes, .(go_id), summarise, GeneID=paste0(gene_id, collapse = ","), Symbol=paste0(Symbol, collapse = ","))
    
    go_res$Genes <- GOgenes$Symbol[match(rownames(go_res), GOgenes$go_id)]
    return(go_res)
}