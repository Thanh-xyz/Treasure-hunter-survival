.class public interface abstract Lcom/appsflyer/internal/connectors/BillingClientConnector$BillingClientFactory;
.super Ljava/lang/Object;
.source "BillingClientConnector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/appsflyer/internal/connectors/BillingClientConnector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "BillingClientFactory"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<StoreClient:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract buildBillingClient()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TStoreClient;"
        }
    .end annotation
.end method
