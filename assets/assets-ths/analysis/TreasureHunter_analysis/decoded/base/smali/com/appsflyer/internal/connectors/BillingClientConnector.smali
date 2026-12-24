.class public interface abstract Lcom/appsflyer/internal/connectors/BillingClientConnector;
.super Ljava/lang/Object;
.source "BillingClientConnector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/appsflyer/internal/connectors/BillingClientConnector$BillingClientFactory;,
        Lcom/appsflyer/internal/connectors/BillingClientConnector$ProductType;,
        Lcom/appsflyer/internal/connectors/BillingClientConnector$BillingUpdatesListener;
    }
.end annotation


# virtual methods
.method public abstract getStopped()Z
.end method

.method public abstract setListener(Lcom/appsflyer/internal/connectors/BillingClientConnector$BillingUpdatesListener;)V
.end method

.method public abstract start()V
.end method

.method public abstract stop()V
.end method
