Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.142.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179572;
	b=duoDW1kOFRuCXN5PjFHehNd0vaN8OLTWsNb0T/Ui/wup1b3O4lLDOBsFJhGzvmcBmKdU
	 u0Bm+w8SmbI01VIJIObY9eD6mn5IVbzq5ZmZOIbPT2/8kaLC0xzVWQQiri6h9QUjRXdMi
	 Ba9cHXdV+fYQQr+9cuDcfT8DeTvcknV01keNbJtpgIecZ3ioB5EpqU6L/P1B69wPlWxpy
	 XTDbvFiQWuKS3qBYpAnJG7JhYJxztI9QHSd61FgoIcaTlJ4g78UcxvJWHpTmP9C0y6ctk
	 liHtkxghnTT4Vf22cH4c2FGMSC666R9leVq2TgNxt3ALgFrZHAjRBqg+HMBWE0jEXfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179572;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Outbound-Client-TLS:
	 X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=GFQ5omIIuAZhzGjaxCD96iTYza4xwgtKGWXHpMrGZiI=;
	b=knABE5MgrZ5+trMSpZDQAvmwkt8WPtZjrMv0ou+Wql3/BaSaYF9cT6WP0R1QM85HTjGg
	 xA9tsMIdauAgni/7fJnzEYIlOKRfF9GR6iyiL2E6Ho3Xhttt26goYGkjFOxShmaNJ1GlT
	 y9Uzyf6ttGRjhOgWVaICbSvR3bYzP0yY4LMoZfk8QeQnzmTEOvwQwN2yoqSaLh2eU5mhY
	 IVPTtTK2LYi4mGfHdKrzWt2kqWHj8B3X9NSmNN7w1vwpQgC+dUJQKs0jZPMG0lpI5qhwE
	 RxdKGfLHBg4mC0NYVfb4DSE5A0yGq2KX5YfBUFCxHz4mRSIvnUUlAZbfdpg1h6ds/MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=ZsJqRnvC;
	arc=none smtp.remote-ip=173.37.142.89
Received: from alln-iport-2.cisco.com (alln-iport-2.cisco.com [173.37.142.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D620606A330;
	Sun, 13 Dec 2026 16:32:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D620606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=ZsJqRnvC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=15379; q=dns/txt;
  s=iport01; t=1797179571; x=1798389171;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=GFQ5omIIuAZhzGjaxCD96iTYza4xwgtKGWXHpMrGZiI=;
  b=ZsJqRnvCeyzbrlfHV0in5s6S67Xb47kbZc6iEekwua564wQkp+jKmMZn
   T0MilqE93HtvGwfCC85atnmnxKB4hyTw9ZVUnkg2X6Sa7uqk11N9kYtgP
   pKAFslYJoJEIEn2gB1jcLjFgS1u/zGQFeSVfGG9sPKMOOKj0cx7MUmacE
   r2hE5pjEWjSWsNbQryuS9v4RS+kLLWrz/RPb9Puzf8nbkvMkRZDK251Ss
   73F1zKPajR5otv89+NR5TxcTZHTkldRXXarmuIhwAMwCM83zBhOfgJuWV
   7Ur9daWCXRoeKIKIBHC42efx2NZz4+y1ilZYrxHVX9vdvZmvG7J5AnoXM
   g==;
X-CSE-ConnectionGUID: ROTk2VDhT1SMT1AVJrCnzA==
X-CSE-MsgGUID: RdWyQZ2KSYerf+RaNQNcfw==
X-IPAS-Result: =?us-ascii?q?A0AaAADzxR5r/5UQJK1aHAEBAQEBAQcBARIBAQQEAQGBf?=
 =?us-ascii?q?AcBAQsBglaBVUNJhFmIG4c4giGBFp0WFIFqDwEBAQ9RBAEBghKCcwKOJAImN?=
 =?us-ascii?q?AkOAQIEAwIDAQEBAQEBAQEBAQEBCgEBBQEBAQIBBwWBDhOGXJATAgEDIwRSE?=
 =?us-ascii?q?CUCJgICRhAGARKDAoJ1A7hren8zgQGEftlLgWgBCxQBgQouAYVzgm4BgXKEC?=
 =?us-ascii?q?juERCcbgUlEgRWCdHaEHwuDdYJqBIINgQ8ShHSDFpI+CT+BAhwDWSwBVRMNC?=
 =?us-ascii?q?gsHBWNSMwMgCgsSEhgVAhQdEg8EFjIdcAwnEikXL1gbBgWBHHMUBBOBEoEDW?=
 =?us-ascii?q?4ErJl0BIYEGToEoAgaCSoIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBGjU8C?=
 =?us-ascii?q?SY/FQxnCAMaBUACHwgCDQxyORAwHCQvBRcmPBsHgQwnHRsXDgIoBhUhC4ELG?=
 =?us-ascii?q?gUHbQcXJwIYDUgRLDcGDxkEPQFuB5VIgigHcVgBKwtNMj0yCjgRAyI8AxySJ?=
 =?us-ascii?q?x2DNkmNXWuBNZ9chC2BaaASM5dqkwmZCCOjKCduhGuBaDyBWTMaCBsVgyJTG?=
 =?us-ascii?q?Q+OLhaTHQG/HScyPQEBBwIHDgMLgWiQEYFvAQE?=
IronPort-Data: A9a23:2wYfgq7wA/5TI5ucE17TPAxRtJPGchMFZxGqfqrLsTDasY5as4F+v
 jQbW22POP3ZNGuhf4wgPti28h4GucXQyNdmSwpk+SxmZn8b8sCt6fZ1gavT04J+CuWZESqLO
 u1HMoGowPgcFyGa+1H1dOi78BGQ7InQLpLkEunIJyttcgFtTSYlmHpLlvUw6mJSqYDR7zil5
 5Wo8qUzBHf/g2QqazhNsPrZwP9SlK2aVA0w7wRWic9j5Dcyp1FNZLoDKKe4KWfPQ4U8NoaSW
 +bZwbilyXjS9hErB8nNuu6TnpoiG+O60aCm0xK6aoD66vRwjnVaPpUTaJLwXXxqZwChxLid/
 jniWauYEm/FNoWU8AgUvoIx/ytWZcWq85efSZSzXFD6I0DuKxPRL/tS4E4eB6ok+bxJLWFyr
 Mc9FGkkUDKZrOSk6efuIgVsrpxLwMjDNYcbvDRkiDreF/tjGMqFSKTR7tge1zA17ixMNa+BP
 IxCN3w2MlKZP0wn1lQ/UPrSmM+zj2X+aD1bqHqepLE85C7YywkZPL3FYYCJIYPWHJgJ9qqej
 ljKwHXAMEs5D+2S0zTGyHuKv8nEkzyuDer+E5X9rJaGmma7ymUNBRg+WVKlrPy9jUCiHdRSN
 yQ84SYghaY18U2gTtTjGRi1yFabvxoYVt9aO+I97w6Jx+zf5APxLmUIUztIetE6nMw7Xzon0
 hmOhdyBLTxoqriOYXGQ7LGZqXW1Iyd9BWwfbyYsTgYf5dTn5oYpgXrnVdZ+Ga6djdDvHzz0h
 TeQo0AWjrMfl8MUlKO24VzKnRqou57PCAU1ji3PV2io6AJRfoOpZ4W0r1Pc6J5oKIefU0nEv
 3UencWaxP4BAIvLlyGXRugJWraz6J6tNDzanE4qHIIs8zqx9mW/VZ5f7Ss4J0pzNMsAPzjzb
 yf7vw5N6JJNFGWlYLUxYI+rDckui6/6GrzYuuv8Z95KZN11MQSA5iwrPBTW1GH2m09qmqY6U
 XuGTfuR4b8hIfwP5FKLqy01iNfHGghWKbvveK3G
IronPort-HdrOrdr: A9a23:VjaC36uw6RoQ/OQUR5DA1Tv+7skDgNV00zEX/kB9WHVpmwKj5q
 STdZMgtCMc6Qx+ZJhOo7290cW7K080sKQFg7X5Xo3MYOCZgguVxehZhOOI/9SjIVycygc378
 tdmsZFebjNJGk/oMrk7Ay/Cto6hPuK4MmT9J7j5kYoYA10Z6Rn9gtjTjyaHEp/WRVcCfMCZf
 yhD7J81l2dUEVSSNinDX8YWOWGjdjKmJX6JSMiPXccmXGzZffC0s+BL/BetS1uKA9y/Q==
X-Talos-CUID: =?us-ascii?q?9a23=3Ad7AAlmg96guX9OOOUwChYZfyZDJuSFrhzy3uD0+?=
 =?us-ascii?q?EUF1MdOS8d32K06V2up87?=
X-Talos-MUID: 9a23:3Mvi3QTH/cAuWAzmRXTWiA5zDfUywJ+fBVoD0q8PnfCiPiJvbmI=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,98,1794873600"; 
   d="scan'208";a="924374154"
Received: from alln-l-core-12.cisco.com ([173.36.16.149])
  by alln-iport-2.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 13 Dec 2026 16:32:45 +0000
Received: from [127.0.0.1] (unknown [10.188.114.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by alln-l-core-12.cisco.com (Postfix) with ESMTPS id 629F518000156;
	Sun, 13 Dec 2026 16:32:43 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Sun, 13 Dec 2026 08:32:24 -0800
Subject: [PATCH net-next v7 02/10] enic: track datapath state through stop
 and reset
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-2-242d103cf9dc@cisco.com>
References: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-0-242d103cf9dc@cisco.com>
In-Reply-To: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-0-242d103cf9dc@cisco.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Sesidhar Baddela <sebaddel@cisco.com>, 
 Aravind Dhanasekaran <aradhana@cisco.com>, 
 Reese Faucette <rfaucett@cisco.com>, Stanislav Fomichev <sdf@fomichev.me>, 
 Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797179559; l=15750;
 i=satishkh@cisco.com; h=from:subject:message-id;
 bh=QjPeAxkNu5PdNL/Y8RKqx4qbQjHkh9bZQ67R77wREfc=;
 b=xlarDNRft34lxdwlphHsIhTwBcPQbZaXtySOOIXEq+cwhdjWyGMIjF7JMhQvhNIu8VYNuOORr
 ykbb2Nwd7tdAHh2B62ief3Dp655Tc7eMkD463NbZZHDldnMyNBOR0aX
X-Developer-Key: i=satishkh@cisco.com; a=ed25519;
 pk=4BxbLoCGvHeIMH/PbpiNVx8/2IcTjFvqcr0AD8K6WLY=
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.188.114.96];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.188.114.96, [10.188.114.96]
X-Outbound-Node: alln-l-core-12.cisco.com

An internal reset may fail to reopen the datapath while IFF_UP stays set.
Track successful open and software stop under RTNL to avoid stopping the
same software state twice. Stop IRQ callbacks and attempt every Tx and Rx
queue disable even if one fails. A failed disable prevents normal
cleanup and reopen. This software flag does not prove DMA has stopped.

Serialize runtime reset commands with other device commands. When native
hang reset is unsupported, poll the soft reset to completion before INIT.
Run INIT for dynamic vNICs too, as the legacy fallback did. Stop recovery
on failed stop, reset, or init, and reject ring changes on a detached
device.

Sashiko identified reset and queue-stop issues while reviewing the V2 VF
mailbox series. Codex extracted the shared changes and revised the queue
stop and fallback handling.

Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
 drivers/net/ethernet/cisco/enic/enic.h         |   2 +
 drivers/net/ethernet/cisco/enic/enic_ethtool.c |   5 +
 drivers/net/ethernet/cisco/enic/enic_main.c    | 194 ++++++++++++++++++++++---
 drivers/net/ethernet/cisco/enic/vnic_dev.c     |  21 ++-
 drivers/net/ethernet/cisco/enic/vnic_dev.h     |   2 +
 5 files changed, 197 insertions(+), 27 deletions(-)

diff --git a/drivers/net/ethernet/cisco/enic/enic.h b/drivers/net/ethernet/cisco/enic/enic.h
index a4f9f58c1adf..77c805686450 100644
--- a/drivers/net/ethernet/cisco/enic/enic.h
+++ b/drivers/net/ethernet/cisco/enic/enic.h
@@ -314,6 +314,8 @@ struct enic {
 	enum enic_admin_chan_state admin_chan_state;
 	/* Blocks sends throughout close, partial open and timeout recovery. */
 	bool mbox_send_disabled;
+	/* RTNL protects software open/stop pairing; this does not prove DMA stop. */
+	bool datapath_open;
 	struct vnic_wq admin_wq;
 	struct vnic_rq admin_rq;
 	struct vnic_cq admin_cq[2];
diff --git a/drivers/net/ethernet/cisco/enic/enic_ethtool.c b/drivers/net/ethernet/cisco/enic/enic_ethtool.c
index 61541fb8db7b..d69963755b6b 100644
--- a/drivers/net/ethernet/cisco/enic/enic_ethtool.c
+++ b/drivers/net/ethernet/cisco/enic/enic_ethtool.c
@@ -381,6 +381,9 @@ static int enic_set_ringparam(struct net_device *netdev,
 	unsigned int tx_pending;
 	int err = 0;
 
+	if (!netif_device_present(netdev))
+		return -ENODEV;
+
 	if (ring->rx_mini_max_pending || ring->rx_mini_pending) {
 		netdev_info(netdev,
 			    "modifying mini ring params is not supported");
@@ -409,6 +412,8 @@ static int enic_set_ringparam(struct net_device *netdev,
 	}
 	if (running)
 		dev_close(netdev);
+	if (!netif_device_present(netdev))
+		return -ENODEV;
 	c->rq_desc_count =
 		ring->rx_pending & 0xffffffe0; /* must be aligned to groups of 32 */
 	c->wq_desc_count =
diff --git a/drivers/net/ethernet/cisco/enic/enic_main.c b/drivers/net/ethernet/cisco/enic/enic_main.c
index a35ec6929f45..e0908adfa7f0 100644
--- a/drivers/net/ethernet/cisco/enic/enic_main.c
+++ b/drivers/net/ethernet/cisco/enic/enic_main.c
@@ -1719,11 +1719,18 @@ static void enic_notify_timer_start(struct enic *enic)
 	}
 }
 
+static void enic_detach_after_recovery_failure(struct enic *enic)
+{
+	netif_device_detach(enic->netdev);
+	netif_carrier_off(enic->netdev);
+}
+
 /* rtnl lock is held, process context */
 static int enic_open(struct net_device *netdev)
 {
 	struct enic *enic = netdev_priv(netdev);
 	unsigned int i;
+	int stop_err = 0;
 	int err, ret;
 	unsigned int max_pkt_len = netdev->mtu + VLAN_ETH_HLEN;
 	struct page_pool_params pp_params = {
@@ -1810,6 +1817,7 @@ static int enic_open(struct net_device *netdev)
 	enic_rfs_timer_start(enic);
 	if (enic_is_sriov_vf_v2(enic))
 		enic_mbox_vf_link_state_set_running(enic, true);
+	WRITE_ONCE(enic->datapath_open, true);
 
 	return 0;
 
@@ -1822,8 +1830,11 @@ static int enic_open(struct net_device *netdev)
 	netif_tx_disable(netdev);
 	if (!enic_is_dynamic(enic) && !enic_is_sriov_vf(enic))
 		enic_dev_del_station_addr(enic);
-	for (i = 0; i < enic->wq_count; i++)
-		vnic_wq_disable(&enic->wq[i].vwq);
+	for (i = 0; i < enic->wq_count; i++) {
+		ret = vnic_wq_disable(&enic->wq[i].vwq);
+		if (ret)
+			stop_err = ret;
+	}
 err_out_free_rq:
 	for (i = 0; i < enic->rq_count; i++) {
 		ret = vnic_rq_disable(&enic->rq[i].vrq);
@@ -1831,8 +1842,12 @@ static int enic_open(struct net_device *netdev)
 			vnic_rq_clean(&enic->rq[i].vrq, enic_free_rq_buf);
 			page_pool_destroy(enic->rq[i].pool);
 			enic->rq[i].pool = NULL;
+		} else {
+			stop_err = ret;
 		}
 	}
+	if (stop_err)
+		enic_detach_after_recovery_failure(enic);
 	enic_dev_notify_unset(enic);
 err_out_free_intr:
 	enic_unset_affinity_hint(enic);
@@ -1846,8 +1861,14 @@ static int enic_stop(struct net_device *netdev)
 {
 	struct enic *enic = netdev_priv(netdev);
 	unsigned int i;
+	int stop_err = 0;
 	int err;
 
+	/* IFF_UP can outlive a failed internal recovery. Stop software once. */
+	if (!READ_ONCE(enic->datapath_open))
+		return 0;
+	WRITE_ONCE(enic->datapath_open, false);
+
 	for (i = 0; i < enic->intr_count; i++) {
 		vnic_intr_mask(&enic->intr[i]);
 		(void)vnic_intr_masked(&enic->intr[i]); /* flush write */
@@ -1872,23 +1893,27 @@ static int enic_stop(struct net_device *netdev)
 			napi_disable(&enic->napi[enic_cq_wq(enic, i)]);
 	netif_tx_disable(netdev);
 
+	/* Detach IRQ callbacks even if a later queue disable fails. */
+	enic_unset_affinity_hint(enic);
+	enic_free_intr(enic);
+
 	if (!enic_is_dynamic(enic) && !enic_is_sriov_vf(enic))
 		enic_dev_del_station_addr(enic);
 
 	for (i = 0; i < enic->wq_count; i++) {
 		err = vnic_wq_disable(&enic->wq[i].vwq);
-		if (err)
-			return err;
+		if (err && !stop_err)
+			stop_err = err;
 	}
 	for (i = 0; i < enic->rq_count; i++) {
 		err = vnic_rq_disable(&enic->rq[i].vrq);
-		if (err)
-			return err;
+		if (err && !stop_err)
+			stop_err = err;
 	}
+	if (stop_err)
+		goto stop_failed;
 
 	enic_dev_notify_unset(enic);
-	enic_unset_affinity_hint(enic);
-	enic_free_intr(enic);
 
 	for (i = 0; i < enic->wq_count; i++)
 		vnic_wq_clean(&enic->wq[i].vwq, enic_free_wq_buf);
@@ -1903,6 +1928,13 @@ static int enic_stop(struct net_device *netdev)
 		vnic_intr_clean(&enic->intr[i]);
 
 	return 0;
+
+stop_failed:
+	/* Prevent another open from treating this partial stop as a clean one.
+	 * Generic queue DMA lifetime after a stop failure is separate work.
+	 */
+	enic_detach_after_recovery_failure(enic);
+	return stop_err;
 }
 
 static int _enic_change_mtu(struct net_device *netdev, int new_mtu)
@@ -2037,12 +2069,65 @@ static int enic_dev_open(struct enic *enic)
 	return err;
 }
 
+static int enic_dev_hang_reset_start(struct vnic_dev *vdev, int arg)
+{
+	struct enic *enic = vnic_dev_priv(vdev);
+	int err;
+
+	spin_lock_bh(&enic->devcmd_lock);
+	err = vnic_dev_hang_reset(vdev, arg);
+	spin_unlock_bh(&enic->devcmd_lock);
+
+	return err;
+}
+
+static int enic_dev_hang_reset_done(struct vnic_dev *vdev, int *done)
+{
+	struct enic *enic = vnic_dev_priv(vdev);
+	int err;
+
+	spin_lock_bh(&enic->devcmd_lock);
+	err = vnic_dev_hang_reset_done(vdev, done);
+	spin_unlock_bh(&enic->devcmd_lock);
+
+	return err;
+}
+
+/* The soft-reset poll shares the device-command registers with statistics and
+ * other netdev operations; serialize each step under devcmd_lock, matching the
+ * hang-reset and runtime-init paths.  Otherwise a concurrent CMD_STATS_DUMP can
+ * collide on the shared registers and make a reset spuriously report failure.
+ */
+static int enic_dev_soft_reset_start(struct vnic_dev *vdev, int arg)
+{
+	struct enic *enic = vnic_dev_priv(vdev);
+	int err;
+
+	spin_lock_bh(&enic->devcmd_lock);
+	err = vnic_dev_soft_reset(vdev, arg);
+	spin_unlock_bh(&enic->devcmd_lock);
+
+	return err;
+}
+
+static int enic_dev_soft_reset_done(struct vnic_dev *vdev, int *done)
+{
+	struct enic *enic = vnic_dev_priv(vdev);
+	int err;
+
+	spin_lock_bh(&enic->devcmd_lock);
+	err = vnic_dev_soft_reset_done(vdev, done);
+	spin_unlock_bh(&enic->devcmd_lock);
+
+	return err;
+}
+
 static int enic_dev_soft_reset(struct enic *enic)
 {
 	int err;
 
-	err = enic_dev_wait(enic->vdev, vnic_dev_soft_reset,
-			    vnic_dev_soft_reset_done, 0);
+	err = enic_dev_wait(enic->vdev, enic_dev_soft_reset_start,
+			    enic_dev_soft_reset_done, 0);
 	if (err)
 		netdev_err(enic->netdev, "vNIC soft reset failed, err %d\n",
 			   err);
@@ -2050,12 +2135,13 @@ static int enic_dev_soft_reset(struct enic *enic)
 	return err;
 }
 
-static int enic_dev_hang_reset(struct enic *enic)
+static int enic_dev_hang_reset(struct enic *enic, bool *needs_init)
 {
 	int err;
 
-	err = enic_dev_wait(enic->vdev, vnic_dev_hang_reset,
-		vnic_dev_hang_reset_done, 0);
+	err = enic_dev_wait(enic->vdev, enic_dev_hang_reset_start,
+			    enic_dev_hang_reset_done, 0);
+	*needs_init = !err && vnic_dev_hang_reset_uses_soft_reset(enic->vdev);
 	if (err)
 		netdev_err(enic->netdev, "vNIC hang reset failed, err %d\n",
 			err);
@@ -2063,6 +2149,21 @@ static int enic_dev_hang_reset(struct enic *enic)
 	return err;
 }
 
+static int enic_vnic_dev_init(struct enic *enic)
+{
+	int err;
+
+	/* Runtime init shares the device-command registers with statistics and
+	 * other netdev operations. Probe-time init has no concurrent callers and
+	 * intentionally remains direct.
+	 */
+	spin_lock_bh(&enic->devcmd_lock);
+	err = vnic_dev_init(enic->vdev, 0);
+	spin_unlock_bh(&enic->devcmd_lock);
+
+	return err;
+}
+
 int __enic_set_rsskey(struct enic *enic)
 {
 	union vnic_rss_key *rss_key_buf_va;
@@ -2277,13 +2378,16 @@ static void enic_admin_chan_reopen(struct enic *enic)
 static void enic_reset(struct work_struct *work)
 {
 	struct enic *enic = container_of(work, struct enic, reset);
+	int stop_err;
+	int err;
 
 	if (!netif_running(enic->netdev))
 		return;
 
 	rtnl_lock();
 
-	if (!netif_running(enic->netdev))
+	if (!netif_running(enic->netdev) ||
+	    !netif_device_present(enic->netdev))
 		goto unlock;
 
 	/* Stop any activity from infiniband */
@@ -2305,19 +2409,34 @@ static void enic_reset(struct work_struct *work)
 		goto reset_out;
 	}
 
-	enic_stop(enic->netdev);
+	stop_err = enic_stop(enic->netdev);
 	if (enic_is_sriov_vf_v2(enic))
 		enic_mbox_vf_link_state_reset(enic);
+	if (stop_err || enic_control_dma_unresolved(enic)) {
+		netdev_err(enic->netdev,
+			   "Recovery blocked after close (datapath stop %d)\n",
+			   stop_err);
+		goto reset_out;
+	}
+
+	err = enic_dev_soft_reset(enic);
+	if (err) {
+		enic_detach_after_recovery_failure(enic);
+		goto reset_out;
+	}
 
-	enic_dev_soft_reset(enic);
 	enic_reset_addr_lists(enic);
 	enic_init_vnic_resources(enic);
 	enic_set_rss_nic_cfg(enic);
 	enic_dev_set_ig_vlan_rewrite_mode(enic);
 	enic_ext_cq(enic);
 
-	if (enic_open(enic->netdev))
+	err = enic_open(enic->netdev);
+	if (err) {
+		netdev_err(enic->netdev,
+			   "Failed to reopen datapath after reset: %d\n", err);
 		goto reset_out;
+	}
 
 	/* Re-establish the admin/MBOX channel after the data path is back up.
 	 * It was fully torn down by enic_admin_channel_close() above;
@@ -2343,10 +2462,14 @@ static void enic_reset(struct work_struct *work)
 static void enic_tx_hang_reset(struct work_struct *work)
 {
 	struct enic *enic = container_of(work, struct enic, tx_hang_reset);
+	bool needs_init;
+	int stop_err;
+	int err;
 
 	rtnl_lock();
 
-	if (!netif_running(enic->netdev))
+	if (!netif_running(enic->netdev) ||
+	    !netif_device_present(enic->netdev))
 		goto unlock;
 
 	/* Stop any activity from infiniband */
@@ -2368,19 +2491,48 @@ static void enic_tx_hang_reset(struct work_struct *work)
 	}
 
 	enic_dev_hang_notify(enic);
-	enic_stop(enic->netdev);
+	stop_err = enic_stop(enic->netdev);
 	if (enic_is_sriov_vf_v2(enic))
 		enic_mbox_vf_link_state_reset(enic);
+	if (stop_err || enic_control_dma_unresolved(enic)) {
+		netdev_err(enic->netdev,
+			   "Recovery blocked after close (datapath stop %d)\n",
+			   stop_err);
+		goto reset_out;
+	}
+
+	err = enic_dev_hang_reset(enic, &needs_init);
+	if (err) {
+		enic_detach_after_recovery_failure(enic);
+		goto reset_out;
+	}
+	/* Native HANG_RESET preserves firmware's desired admin state and the
+	 * firmware reinitializes it.  Only the legacy SOFT_RESET fallback sets
+	 * needs_init and requires the deferred CMD_INIT below.
+	 */
+	if (needs_init) {
+		err = enic_vnic_dev_init(enic);
+		if (err) {
+			netdev_err(enic->netdev,
+				   "vNIC init after hang reset failed: %d\n",
+				   err);
+			enic_detach_after_recovery_failure(enic);
+			goto reset_out;
+		}
+	}
 
-	enic_dev_hang_reset(enic);
 	enic_reset_addr_lists(enic);
 	enic_init_vnic_resources(enic);
 	enic_set_rss_nic_cfg(enic);
 	enic_dev_set_ig_vlan_rewrite_mode(enic);
 	enic_ext_cq(enic);
 
-	if (enic_open(enic->netdev))
+	err = enic_open(enic->netdev);
+	if (err) {
+		netdev_err(enic->netdev,
+			   "Failed to reopen datapath after hang reset: %d\n", err);
 		goto reset_out;
+	}
 
 	/* Re-establish the admin/MBOX channel after the data path is back up.
 	 * It was fully torn down by enic_admin_channel_close() above;
diff --git a/drivers/net/ethernet/cisco/enic/vnic_dev.c b/drivers/net/ethernet/cisco/enic/vnic_dev.c
index 92eec1455ceb..a78bd58f950f 100644
--- a/drivers/net/ethernet/cisco/enic/vnic_dev.c
+++ b/drivers/net/ethernet/cisco/enic/vnic_dev.c
@@ -721,17 +721,23 @@ int vnic_dev_hang_reset(struct vnic_dev *vdev, int arg)
 {
 	u64 a0 = (u32)arg, a1 = 0;
 	int wait = 1000;
-	int err;
 
+	vdev->hang_reset_uses_soft_reset = false;
 	if (vnic_dev_capable(vdev, CMD_HANG_RESET)) {
 		return vnic_dev_cmd(vdev, CMD_HANG_RESET,
 				&a0, &a1, wait);
-	} else {
-		err = vnic_dev_soft_reset(vdev, arg);
-		if (err)
-			return err;
-		return vnic_dev_init(vdev, 0);
 	}
+
+	/* enic_dev_wait() polls SOFT_RESET_STATUS. INIT follows reset completion
+	 * in the driver, after the ordinary close has succeeded.
+	 */
+	vdev->hang_reset_uses_soft_reset = true;
+	return vnic_dev_soft_reset(vdev, arg);
+}
+
+bool vnic_dev_hang_reset_uses_soft_reset(struct vnic_dev *vdev)
+{
+	return vdev->hang_reset_uses_soft_reset;
 }
 
 int vnic_dev_hang_reset_done(struct vnic_dev *vdev, int *done)
@@ -742,6 +748,9 @@ int vnic_dev_hang_reset_done(struct vnic_dev *vdev, int *done)
 
 	*done = 0;
 
+	if (vdev->hang_reset_uses_soft_reset)
+		return vnic_dev_soft_reset_done(vdev, done);
+
 	if (vnic_dev_capable(vdev, CMD_HANG_RESET_STATUS)) {
 		err = vnic_dev_cmd(vdev, CMD_HANG_RESET_STATUS,
 				&a0, &a1, wait);
diff --git a/drivers/net/ethernet/cisco/enic/vnic_dev.h b/drivers/net/ethernet/cisco/enic/vnic_dev.h
index 6a4d7ce3b636..ca5a9d4bd39d 100644
--- a/drivers/net/ethernet/cisco/enic/vnic_dev.h
+++ b/drivers/net/ethernet/cisco/enic/vnic_dev.h
@@ -95,6 +95,7 @@ struct vnic_dev {
 	dma_addr_t stats_pa;
 	struct vnic_sriov_stats *sriov_stats;
 	dma_addr_t sriov_stats_pa;
+	bool hang_reset_uses_soft_reset;
 	struct vnic_devcmd_fw_info *fw_info;
 	dma_addr_t fw_info_pa;
 	enum vnic_proxy_type proxy;
@@ -160,6 +161,7 @@ int vnic_dev_intr_coal_timer_info(struct vnic_dev *vdev);
 int vnic_dev_hang_reset(struct vnic_dev *vdev, int arg);
 int vnic_dev_soft_reset(struct vnic_dev *vdev, int arg);
 int vnic_dev_hang_reset_done(struct vnic_dev *vdev, int *done);
+bool vnic_dev_hang_reset_uses_soft_reset(struct vnic_dev *vdev);
 int vnic_dev_soft_reset_done(struct vnic_dev *vdev, int *done);
 void vnic_dev_set_intr_mode(struct vnic_dev *vdev,
 	enum vnic_dev_intr_mode intr_mode);

-- 
2.43.0

