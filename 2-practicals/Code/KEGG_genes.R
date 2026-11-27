KEGG_gene <- function(kegg_res, de_res, species, FDR=0.05, symbol="Symbol", gene_id="GeneID"){
    
    library(plyr)
    library(limma)
    
    if("FDR" %in% colnames(de_res)){
        de_res <- de_res[de_res$FDR<FDR,]
    } else{
        de_res <- de_res[de_res$adj.P.Val<FDR,]
    }
    
    KEGGgenes <- switch(species,
                        Mm=getGeneKEGGLinks(species.KEGG = "mmu"),
                        Hs=getGeneKEGGLinks(species.KEGG = "hsa"),
                        Dr=getGeneKEGGLinks(species.KEGG = "dre"))
    KEGGgenes_up <- KEGGgenes[KEGGgenes$GeneID %in% de_res[de_res$logFC>0, gene_id],]
    KEGGgenes_up$Symbol <- de_res[match(KEGGgenes_up$GeneID, de_res[, gene_id]), symbol]
    KEGGgenes_up <- ddply(KEGGgenes_up, .(PathwayID), summarise, GeneID=paste0(GeneID, collapse = ","), Symbol=paste0(Symbol, collapse = ","))
    KEGGgenes_down <- KEGGgenes[KEGGgenes$GeneID %in% de_res[de_res$logFC<0, gene_id],]
    KEGGgenes_down$Symbol <- de_res[match(KEGGgenes_down$GeneID, de_res[,gene_id]), symbol]
    KEGGgenes_down <- ddply(KEGGgenes_down, .(PathwayID), summarise, GeneID=paste0(GeneID, collapse = ","), Symbol=paste0(Symbol, collapse = ","))
    
    kegg_res$UpGenes <- KEGGgenes_up$Symbol[match(rownames(kegg_res), KEGGgenes_up$PathwayID)]
    kegg_res$DownGenes <- KEGGgenes_down$Symbol[match(rownames(kegg_res), KEGGgenes_down$PathwayID)]
    return(kegg_res)
}

KEGG_genes_nodirection <- function(kegg_res, de_res, species){
    
    library(plyr)
    library(limma)
    
    KEGGgenes <- switch(species,
                        Mm=getGeneKEGGLinks(species.KEGG = "mmu"),
                        Hs=getGeneKEGGLinks(species.KEGG = "hsa"),
                        Dr=getGeneKEGGLinks(species.KEGG = "dre"))
    KEGGgenes <- KEGGgenes[KEGGgenes$GeneID %in% de_res$GeneID,]
    KEGGgenes$Symbol <- de_res$Symbol[match(KEGGgenes$GeneID, de_res$GeneID)]
    KEGGgenes <- ddply(KEGGgenes, .(PathwayID), summarise, GeneID=paste0(GeneID, collapse = ","), Symbol=paste0(Symbol, collapse = ","))
    
    kegg_res$Genes <- KEGGgenes$Symbol[match(rownames(kegg_res), KEGGgenes$PathwayID)]
    return(kegg_res)
}
