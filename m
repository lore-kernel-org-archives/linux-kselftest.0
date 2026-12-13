Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.142.88
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179585;
	b=ioJq+TxsVpCSWYT7Yd2alVWxIc6heKux6CbYugMj9C5xa7xRgMwuFYVgKf/Yp9yb1Ttq
	 DSPIkSRw2kCk/mEeo+381nrC0GGZxEugMIse/24VGhD3ZBK4gT4TEuJRkj+P7791mQjhl
	 TAv/W/q3lgLTSyYEodCEc1KwVx3pT/inE84NQoD6J9YW+cqCQOeSKt0nNnQRvYSe7iV8k
	 JYCIPrTwQsnZglO5UH/YHv1jsgOZdXgCzNQQsFQn2b3Uf+0ntx1U2yJybaObOQm+B4psA
	 J3Io+zl4YzwAcShYLl575qKLNkIDRp704P5sF22x1gYtNEV41pN3b7KRcZIS/V7NPlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179585;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Outbound-Client-TLS:
	 X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=r0CGdmlCNq1Rq2Lw9w7bV+9UGbQf5fWXi24wzQcH1lQ=;
	b=SlsBpz1mRQ/WuPesGeBidSDq7OKRIeq5IzEMFqGN8Ur2kxj8DOVWa60ruaddocR43mWF
	 UDQRncISQkgpR/0jhndbL2PAvWwhwBGTFaRgt40Hij/J+VQ2WgXUZUogpa+WiBPp32CnR
	 ExKUOnuskROg/VgIbAiiKEnHeK5+VEstbn+jzy+bgwzYHnpN423e+pENUmDZd1yTCx2jn
	 iwv2tu+ZPKui2bZ04P0pd1JVs20uh5AEmBaPYsTftdAEEYtv6u4fUBfflzxFqLcM7yRT/
	 3AvCDpHHuv8lOGaqNqRva3gwGNYTkJ9I4y5ZfuEhKIDWUN/tH1hBqsh2gsrf8gkeQig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=aEJpctFz;
	arc=none smtp.remote-ip=173.37.142.88
Received: from alln-iport-1.cisco.com (alln-iport-1.cisco.com [173.37.142.88])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D0A606A329;
	Sun, 13 Dec 2026 16:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2D0A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=aEJpctFz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=16502; q=dns/txt;
  s=iport01; t=1797179584; x=1798389184;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=r0CGdmlCNq1Rq2Lw9w7bV+9UGbQf5fWXi24wzQcH1lQ=;
  b=aEJpctFzvov5hXv9JoC3ZhAcfTgIWDvqsHis0BN9+dgHd/Qyz8Z8p3Ec
   qkV4LdhRcYk2TPr41pAysgppIVfoh4wF5ZU1KUEcEH0vjI2ax8zMTapGD
   wuW7grO0SmBRa8yuMKYlXTz8bfgbCBhDi8ZVnZmYB6XPJFVGfFBk46Y5p
   iVFOBD4bwT1mMmZUr6OjGGvhx2hPHNuLvzVWbIrIh453esEweFdz3H+Ix
   HoP42LiOl2k6Ior8mWylLGo97jmlGay5F0WE2I1TW80QKNlsM4qwgpWsw
   Fz19GZZ+9fy6D+ZlHThX8heQoVIrU/xXxDb8+oOH12TbzfEr/EGiCWkxm
   w==;
X-CSE-ConnectionGUID: 1rWpOabkS3Kd1QaIDVRjlg==
X-CSE-MsgGUID: Ahhk624MRYqN2/jF8CUeLw==
X-IPAS-Result: =?us-ascii?q?A0BIAgCpxx5r/5UQJK1aHgEBCxIMggULghg/dWBDSYRZj?=
 =?us-ascii?q?1OCIYEWkD2MWRSBag8BAQEPMSAEAQGFBQKOJAImNAkOAQIEAwIDAQEBAQEBA?=
 =?us-ascii?q?QEBAQEBCgEBBQEBAQIBBwWBDhOGTw2QEwIBAyMEUhAlAiYCAkYQBgESgipYA?=
 =?us-ascii?q?YJ0A7h1en8zgQGEftlLgWgBCxQBgQouhXSCbgGBcoQKO4REJxuBSUSBFYJ0d?=
 =?us-ascii?q?oQpg3aCagSCInoSglaXcgk/gQIcA1ksAVUTDQoLBwVjUjMDIAoLEhIYFQIUH?=
 =?us-ascii?q?RIPBBYyHXAMJxIpFy9YGwYFgRxzFAQTgRKBA1uBKyZdASGBBk6BKAIGgkqCA?=
 =?us-ascii?q?AIBRkEOB0VTCSVDEkckIggSCQETGiwKgRo1PAkmPxUMZwgDGgVAAh8IAg0Mc?=
 =?us-ascii?q?jkQMBwkLwUXJjwbB4EMJx0bFw4CKAYVIQuBCxoFB20HFycCGA1IESw3Bg8ZB?=
 =?us-ascii?q?D0BbgeVSIIucgEwGTEURTYELgMMCAEGSAQRDjILAh6WKEmMJ4E2a4wAlRGEL?=
 =?us-ascii?q?YFpij2VVTOFW5IPkwmZCCOjQAcIBgsNUIRrgWg8gVkzGggbFTuCZwlKGQ+OK?=
 =?us-ascii?q?wMWgRQBAogtiVkBvxYnMj0CBwIHDgMLk2gBAQ?=
IronPort-Data: A9a23:bnCLsqCuGxwk+hVW/4Liw5YqxClBgxIJ4kV8jS/XYbTApDJ20TVRy
 mYWWWqGP/iCZzSkLoslaN/noBgP6MDTxtA2OVdlrnsFo1CmBibm6XV1Cm+qYkt+++WaFBoPA
 /02M4eGcYZsCC+G+39BC5C5xVFkz6aEW7HgP+DNPyF1VGdMRTwo4f5Zs7ZRbrVA357jUmthh
 fuo+5eBYQX8gGYuWo4pw/vrRC1H7ayaVAww5jTSVdgT1HfCmn8cCo4oJK3ZBxPQXolOE+emc
 P3Ixbe/83mx109F5gSNy+uTnuUiG9Y+DCDW4pZkc/HKbitq+kTe5p0G2M80Mi+7vdkmc+dZk
 72hvbToIesg0zaldO41C3G0GAkmVUFKFSOuzXWX6aSuI0P6n3TEmu9RFGY/N44jocV7WFhH1
 NAmEjIJYUXW7w626OrTpuhEj8AnKozveYgYoHwllGufBvc9SpeFSKLPjTNa9G5v3YYVQ7CHO
 YxANWsHgBfoO3WjPn8MAY4/h+erhlH0ciZTrxSeoq9fD237nVcrjOazYYeEEjCMbexVnkXG/
 D7jxVXgJEtdNvLP4geI1m3504cjmgu+Aur+DoaQ+vd0jVi7ymUNBRgSUlWn5/+0liaWQN5RA
 0IT/yslraUsskmmJvHiXhm8rXuOlhEbXNVUHqsx7wTl4qfY/gOQFGUYZj1MctorsIkxXzNC/
 l+OhdbyLT9iqruYTTSa7Lj8hTCvMyE9LmIYYyIACwwf7LHLu4EuhxLnTdt5FqOxyNrvFlnYy
 jaGtiUhxLMekcIGyY2/4FbBxTmszrDRRwQ44AT/RG+p7gplIoWiYuSA7Vnd8OYFL4uDSFSFl
 GYLltLY7+0UC5yJ0iuXT40lGLCv+ubAMybRhVBzEoI93yqi9mTlfo1K5jx6YkBzPa4sfzL1b
 ELNkR1e6YUVP3awa6JzJYWrBKwXIbPIHNDhULXQK9FJeJU0LVXB9yB1bknW1Gfo+KQxrZwC1
 V6gWZ7EJR4n5W5PlVJam891PWcX+x0D
IronPort-HdrOrdr: A9a23:yA9Mrqm7vpIkgAHOtMIxFYd+aGfpDfLa3DAbv31ZSRFFG/FwWf
 re+MjzsiWUtN9xYh8dcL+7VZVoLUm3yXcx2/hyAV7AZmbbURWTTL2KhLGKq1bd8m/Fh41gPM
 xbH5SWZueAaGRSvILW7Ba1FtA4zMLC0qy57N2utktFfEVGZ75t6gFhBh3eKE15QwFaGYE0fa
 DsgPav3wDQHkg/X4CcGmQPWfTFqpngkZLrZgNDOjscgTP+9Q9BLNXBYmKlNtB0aUI1/Ysf
X-Talos-CUID: 9a23:jdVSrWPZf+a+ae5DATNY7GkdEMMeKV7RlU7ZAmOGM2RtR+jA
X-Talos-MUID: 9a23:TLiAiAsNe6Vw6IbAgs2nrTFiN5kyv4GUOVkry9IElZmvCCFUJGLI
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,98,1794873600"; 
   d="scan'208";a="932466959"
Received: from alln-l-core-12.cisco.com ([173.36.16.149])
  by alln-iport-1.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 13 Dec 2026 16:32:57 +0000
Received: from [127.0.0.1] (unknown [10.188.114.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by alln-l-core-12.cisco.com (Postfix) with ESMTPS id 1946818000156;
	Sun, 13 Dec 2026 16:32:56 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Sun, 13 Dec 2026 08:32:31 -0800
Subject: [PATCH net-next v7 09/10] net: track default self FDB address
 ownership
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
Message-Id: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-9-242d103cf9dc@cisco.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797179559; l=17625;
 i=satishkh@cisco.com; h=from:subject:message-id;
 bh=7hc9psa5CIAB/EvVfzquynUuKwUJFrYSV1Qiovro6CQ=;
 b=lyWz3k9/kevmk4NTNs+tFg2noCy++4klX1o0Vb0sqCCV3DR0vRSF9r6crjXZu2A3IOpkGDvHa
 3Q9AiMmQW1DASB2jFSrYcSs+qLGiW4o/yrfa9TCfOw+wFJ12houYYLF
X-Developer-Key: i=satishkh@cisco.com; a=ed25519;
 pk=4BxbLoCGvHeIMH/PbpiNVx8/2IcTjFvqcr0AD8K6WLY=
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.188.114.96];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.188.114.96, [10.188.114.96]
X-Outbound-Node: alln-l-core-12.cisco.com

The default self FDB treats an address list entry as proof that the FDB
owns it. The same entry can be held by receive filter synchronization,
an upper device, or multicast membership.

On an ENIC VF using asynchronous receive mode, deleting an installed
unicast entry and immediately re-adding it can succeed without restoring
the FDB reference. The receive-mode worker then deletes the filter.
Deleting the FDB entry twice can instead consume the synchronization
reference and remove the record before the worker can delete the filter.

Track one reference for the default self FDB under the address-list
lock. Restore that reference on re-add if another user is keeping the
address alive, and return -ENOENT from delete when the FDB has no
reference. Keep the legacy global multicast ioctl reference independent.
Preserve IFA_F_GLOBAL in RTM_GETMULTICAST and the global column in
/proc/net/dev_mcast for FDB-owned multicast addresses. Keep the default
FDB dump as a view of the address lists, which can include addresses
with no self FDB reference.

Add KUnit coverage for receive filter synchronization and multicast
reference ownership. Exercise the default netlink add, delete, dump and
notifications on a dummy device with protocol and ioctl-owned addresses.

An LLM assisted with investigation, implementation, test automation
and the changelog.

Fixes: 090096bf3db1 ("net: generic fdb support for drivers without ndo_fdb_<op>")
Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
 include/linux/netdevice.h                |  1 +
 net/core/dev.h                           |  7 +++
 net/core/dev_addr_lists.c                | 56 +++++++++++++++++++-
 net/core/dev_addr_lists_test.c           | 79 ++++++++++++++++++++++++++++
 net/core/net-procfs.c                    |  2 +-
 net/core/rtnetlink.c                     | 17 ++----
 tools/testing/selftests/net/rtnetlink.py | 90 +++++++++++++++++++++++++++++++-
 7 files changed, 235 insertions(+), 17 deletions(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index be9a908ad5df..538068869313 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -244,6 +244,7 @@ struct netdev_hw_addr {
 #define NETDEV_HW_ADDR_T_UNICAST	3
 #define NETDEV_HW_ADDR_T_MULTICAST	4
 	bool			global_use;
+	bool			fdb_use;
 	int			sync_cnt;
 	int			refcount;
 	int			synced;
diff --git a/net/core/dev.h b/net/core/dev.h
index 4e9e8cd15697..c83da867fcd2 100644
--- a/net/core/dev.h
+++ b/net/core/dev.h
@@ -78,8 +78,15 @@ void linkwatch_run_queue(void);
 void dev_addr_flush(struct net_device *dev);
 int dev_addr_init(struct net_device *dev);
 void dev_addr_check(struct net_device *dev);
+int dev_addr_fdb_update(struct net_device *dev, const unsigned char *addr,
+			bool add);
 void __hw_addr_flush(struct netdev_hw_addr_list *list);
 
+static inline bool dev_mc_addr_is_global(const struct netdev_hw_addr *ha)
+{
+	return ha->global_use || ha->fdb_use;
+}
+
 #if IS_ENABLED(CONFIG_NET_SHAPER)
 void net_shaper_flush_netdev(struct net_device *dev);
 void net_shaper_set_real_num_tx_queues(struct net_device *dev,
diff --git a/net/core/dev_addr_lists.c b/net/core/dev_addr_lists.c
index 69978f4cab90..9fedfc53046d 100644
--- a/net/core/dev_addr_lists.c
+++ b/net/core/dev_addr_lists.c
@@ -7,6 +7,7 @@
  * addresses lists.
  */
 
+#include <linux/etherdevice.h>
 #include <linux/netdevice.h>
 #include <linux/rtnetlink.h>
 #include <linux/export.h>
@@ -583,6 +584,7 @@ int __hw_addr_list_snapshot(struct netdev_hw_addr_list *snap,
 			memcpy(entry->addr, ha->addr, addr_len);
 			entry->type = ha->type;
 			entry->global_use = false;
+			entry->fdb_use = false;
 			entry->synced = 0;
 		} else {
 			entry = __hw_addr_create(ha->addr, addr_len, ha->type,
@@ -1115,6 +1117,57 @@ int dev_mc_del_global(struct net_device *dev, const unsigned char *addr)
 }
 EXPORT_SYMBOL(dev_mc_del_global);
 
+/* The default self FDB owns one reference independent of receive-mode
+ * synchronization, protocol memberships and the global multicast ioctl.
+ */
+int dev_addr_fdb_update(struct net_device *dev, const unsigned char *addr,
+			bool add)
+{
+	struct netdev_hw_addr_list *list = &dev->uc;
+	struct netdev_hw_addr *ha;
+	u8 type = NETDEV_HW_ADDR_T_UNICAST;
+	int err;
+
+	if (dev->addr_len != ETH_ALEN)
+		return -EINVAL;
+
+	if (is_multicast_ether_addr(addr) && !is_link_local_ether_addr(addr)) {
+		list = &dev->mc;
+		type = NETDEV_HW_ADDR_T_MULTICAST;
+	}
+
+	netif_addr_lock_bh(dev);
+	ha = __hw_addr_lookup(list, addr, dev->addr_len, type);
+	if (add) {
+		err = -EEXIST;
+		if (ha && ha->fdb_use)
+			goto out;
+
+		if (ha) {
+			ha->refcount++;
+		} else {
+			err = __hw_addr_add(list, addr, dev->addr_len, type);
+			if (err)
+				goto out;
+			ha = __hw_addr_lookup(list, addr, dev->addr_len, type);
+		}
+		ha->fdb_use = true;
+		err = 0;
+	} else {
+		err = -ENOENT;
+		if (!ha || !ha->fdb_use)
+			goto out;
+
+		ha->fdb_use = false;
+		err = __hw_addr_del_entry(list, ha, false, false);
+	}
+
+	__dev_set_rx_mode(dev);
+out:
+	netif_addr_unlock_bh(dev);
+	return err;
+}
+
 /**
  *	dev_mc_sync - Synchronize device's multicast list to another device
  *	@to: destination device
@@ -1247,7 +1300,8 @@ static int dev_mc_fill_addr(struct sk_buff *skb, const struct net_device *dev,
 	     nla_put_s32(skb, IFA_TARGET_NETNSID, netnsid)) ||
 	    nla_put(skb, IFA_MULTICAST, dev->addr_len, ha->addr) ||
 	    nla_put_u32(skb, IFA_MC_USERS, ha->refcount) ||
-	    nla_put_u32(skb, IFA_FLAGS, ha->global_use ? IFA_F_GLOBAL : 0)) {
+	    nla_put_u32(skb, IFA_FLAGS,
+			dev_mc_addr_is_global(ha) ? IFA_F_GLOBAL : 0)) {
 		nlmsg_cancel(skb, nlh);
 		return -EMSGSIZE;
 	}
diff --git a/net/core/dev_addr_lists_test.c b/net/core/dev_addr_lists_test.c
index 07c35a0af2b4..28318a7d1172 100644
--- a/net/core/dev_addr_lists_test.c
+++ b/net/core/dev_addr_lists_test.c
@@ -3,6 +3,7 @@
 #include <kunit/test.h>
 #include <linux/etherdevice.h>
 #include <linux/math64.h>
+#include <linux/neighbour.h>
 #include <linux/netdevice.h>
 #include <linux/rtnetlink.h>
 
@@ -602,6 +603,82 @@ static void dev_addr_test_snapshot_benchmark(struct kunit *test)
 	rtnl_unlock();
 }
 
+static void dev_addr_test_fdb_sync_owner(struct kunit *test)
+{
+	struct net_device *netdev = test->priv;
+	struct dev_addr_test_priv *datp = netdev_priv(netdev);
+	struct ndmsg ndm = { .ndm_state = NUD_PERMANENT };
+	struct nlattr *tb[NDA_MAX + 1] = {};
+	const u8 addr[ETH_ALEN] = { 2, 2, 2, 2, 2, 2 };
+	struct ndo_fdb_parms parms = {
+		.dev = netdev,
+		.addr = addr,
+		.flags = NLM_F_EXCL,
+	};
+
+	rtnl_lock();
+	KUNIT_EXPECT_EQ(test, 0,
+			ndo_dflt_fdb_add(&ndm, tb, &parms));
+	__hw_addr_sync_dev(&netdev->uc, netdev, dev_addr_test_sync,
+			   dev_addr_test_unsync);
+	KUNIT_EXPECT_EQ(test, BIT(2), datp->addr_seen);
+
+	/* Both requests run before the next receive-mode pass. */
+	KUNIT_EXPECT_EQ(test, 0, ndo_dflt_fdb_del(&ndm, tb, &parms));
+	KUNIT_EXPECT_EQ(test, -ENOENT,
+			ndo_dflt_fdb_del(&ndm, tb, &parms));
+	KUNIT_EXPECT_EQ(test, 1, netdev_uc_count(netdev));
+
+	parms.flags = 0;
+	KUNIT_EXPECT_EQ(test, 0, ndo_dflt_fdb_add(&ndm, tb, &parms));
+	parms.flags = NLM_F_EXCL;
+	KUNIT_EXPECT_EQ(test, -EEXIST,
+			ndo_dflt_fdb_add(&ndm, tb, &parms));
+	__hw_addr_sync_dev(&netdev->uc, netdev, dev_addr_test_sync,
+			   dev_addr_test_unsync);
+	KUNIT_EXPECT_EQ(test, 0, datp->addr_unsynced);
+	KUNIT_EXPECT_EQ(test, BIT(2), datp->addr_seen);
+
+	KUNIT_EXPECT_EQ(test, 0, ndo_dflt_fdb_del(&ndm, tb, &parms));
+	__hw_addr_sync_dev(&netdev->uc, netdev, dev_addr_test_sync,
+			   dev_addr_test_unsync);
+	KUNIT_EXPECT_EQ(test, BIT(2), datp->addr_unsynced);
+	KUNIT_EXPECT_EQ(test, 0, netdev_uc_count(netdev));
+	rtnl_unlock();
+}
+
+static void dev_addr_test_fdb_multicast_owner(struct kunit *test)
+{
+	struct net_device *netdev = test->priv;
+	struct ndmsg ndm = { .ndm_state = NUD_PERMANENT };
+	struct nlattr *tb[NDA_MAX + 1] = {};
+	const u8 addr[ETH_ALEN] = { 1, 0, 0x5e, 0, 0, 0x42 };
+	struct ndo_fdb_parms parms = {
+		.dev = netdev,
+		.addr = addr,
+		.flags = NLM_F_EXCL,
+	};
+	int count;
+
+	rtnl_lock();
+	count = netdev_mc_count(netdev);
+	KUNIT_EXPECT_EQ(test, 0, dev_mc_add_global(netdev, addr));
+	KUNIT_EXPECT_EQ(test, 0,
+			ndo_dflt_fdb_add(&ndm, tb, &parms));
+	KUNIT_EXPECT_EQ(test, 0, dev_mc_del_global(netdev, addr));
+	KUNIT_EXPECT_EQ(test, -ENOENT, dev_mc_del_global(netdev, addr));
+	KUNIT_EXPECT_EQ(test, count + 1, netdev_mc_count(netdev));
+
+	KUNIT_EXPECT_EQ(test, 0, dev_mc_add_global(netdev, addr));
+	KUNIT_EXPECT_EQ(test, 0, ndo_dflt_fdb_del(&ndm, tb, &parms));
+	KUNIT_EXPECT_EQ(test, -ENOENT,
+			ndo_dflt_fdb_del(&ndm, tb, &parms));
+	KUNIT_EXPECT_EQ(test, count + 1, netdev_mc_count(netdev));
+	KUNIT_EXPECT_EQ(test, 0, dev_mc_del_global(netdev, addr));
+	KUNIT_EXPECT_EQ(test, count, netdev_mc_count(netdev));
+	rtnl_unlock();
+}
+
 static struct kunit_case dev_addr_test_cases[] = {
 	KUNIT_CASE(dev_addr_test_basic),
 	KUNIT_CASE(dev_addr_test_sync_one),
@@ -609,6 +686,8 @@ static struct kunit_case dev_addr_test_cases[] = {
 	KUNIT_CASE(dev_addr_test_del_main),
 	KUNIT_CASE(dev_addr_test_add_set),
 	KUNIT_CASE(dev_addr_test_add_excl),
+	KUNIT_CASE(dev_addr_test_fdb_sync_owner),
+	KUNIT_CASE(dev_addr_test_fdb_multicast_owner),
 	KUNIT_CASE(dev_addr_test_snapshot_sync),
 	KUNIT_CASE(dev_addr_test_snapshot_remove_during_sync),
 	KUNIT_CASE(dev_addr_test_snapshot_readd_during_unsync),
diff --git a/net/core/net-procfs.c b/net/core/net-procfs.c
index 7dbfa6109f0b..d118250e62bc 100644
--- a/net/core/net-procfs.c
+++ b/net/core/net-procfs.c
@@ -376,7 +376,7 @@ static int dev_mc_seq_show(struct seq_file *seq, void *v)
 	netdev_for_each_mc_addr(ha, dev) {
 		seq_printf(seq, "%-4d %-15s %-5d %-5d %*phN\n",
 			   dev->ifindex, dev->name,
-			   ha->refcount, ha->global_use,
+			   ha->refcount, dev_mc_addr_is_global(ha),
 			   (int)dev->addr_len, ha->addr);
 	}
 	netif_addr_unlock_bh(dev);
diff --git a/net/core/rtnetlink.c b/net/core/rtnetlink.c
index c32612840ad3..b5fcd021f191 100644
--- a/net/core/rtnetlink.c
+++ b/net/core/rtnetlink.c
@@ -4788,11 +4788,7 @@ int ndo_dflt_fdb_add(struct ndmsg *ndm,
 		return err;
 	}
 
-	if (is_unicast_ether_addr(parms->addr) ||
-	    is_link_local_ether_addr(parms->addr))
-		err = dev_uc_add_excl(parms->dev, parms->addr);
-	else if (is_multicast_ether_addr(parms->addr))
-		err = dev_mc_add_excl(parms->dev, parms->addr);
+	err = dev_addr_fdb_update(parms->dev, parms->addr, true);
 
 	/* Only return duplicate errors if NLM_F_EXCL is set */
 	if (err == -EEXIST && !(parms->flags & NLM_F_EXCL))
@@ -4930,13 +4926,7 @@ int ndo_dflt_fdb_del(struct ndmsg *ndm,
 		return err;
 	}
 
-	if (is_unicast_ether_addr(parms->addr) ||
-	    is_link_local_ether_addr(parms->addr))
-		err = dev_uc_del(parms->dev, parms->addr);
-	else if (is_multicast_ether_addr(parms->addr))
-		err = dev_mc_del(parms->dev, parms->addr);
-
-	return err;
+	return dev_addr_fdb_update(parms->dev, parms->addr, false);
 }
 EXPORT_SYMBOL(ndo_dflt_fdb_del);
 
@@ -5096,7 +5086,8 @@ static int nlmsg_populate_fdb(struct sk_buff *skb,
  * @filter_dev: ignored
  * @idx: the number of FDB table entries dumped is added to *@idx
  *
- * Default netdevice operation to dump the existing unicast address list.
+ * Default operation to dump the unicast and multicast address lists.
+ * These lists include addresses with users outside the self FDB.
  * Returns number of addresses from list put in skb.
  */
 int ndo_dflt_fdb_dump(struct sk_buff *skb,
diff --git a/tools/testing/selftests/net/rtnetlink.py b/tools/testing/selftests/net/rtnetlink.py
index 5534ade056a5..97e4718a8dde 100755
--- a/tools/testing/selftests/net/rtnetlink.py
+++ b/tools/testing/selftests/net/rtnetlink.py
@@ -1,13 +1,14 @@
 #!/usr/bin/env python3
 # SPDX-License-Identifier: GPL-2.0
 
+import errno
 import socket
 import struct
 import time
 from lib.py import bkg, ip, ksft_exit, ksft_run, ksft_eq, ksft_ge, ksft_true, KsftSkipEx
 from lib.py import ksft_in, ksft_not_in, ksft_not_none
 from lib.py import CmdExitFailure, NetNS, NetNSEnter, RtnlAddrFamily, RtnlRouteFamily
-from lib.py import defer
+from lib.py import Netlink, NlError, RtnlNeighFamily, defer, ksft_raises
 
 IPV4_ALL_HOSTS_MULTICAST = b'\xe0\x00\x00\x01'
 IPV4_TEST_MULTICAST = b'\xef\x01\x01\x01'
@@ -17,6 +18,8 @@ ETH_TEST_MULTICAST_STR = '01:00:5e:01:01:01'
 ETH_TEST_MULTICAST = bytes.fromhex(ETH_TEST_MULTICAST_STR.replace(':', ''))
 ETH_PEER_MULTICAST_STR = '01:00:5e:02:02:02'
 ETH_PEER_MULTICAST = bytes.fromhex(ETH_PEER_MULTICAST_STR.replace(':', ''))
+NUD_PERMANENT = 0x80
+NTF_SELF = 0x02
 
 
 def _users_for(rtnl: RtnlAddrFamily, family: int, grp: bytes, ifindex: int):
@@ -173,6 +176,89 @@ def dump_mcaddr_l2_check() -> None:
                     "target-netnsid did not dump the peer device")
 
 
+def default_fdb_multicast_ownership() -> None:
+    """Check that the default self FDB owns its multicast reference."""
+
+    with NetNS() as ns, NetNSEnter(str(ns)):
+        ifname = "dummy1"
+        ip(f"link add name {ifname} type dummy")
+        ip(f"link set {ifname} up")
+        ifindex = socket.if_nametoindex(ifname)
+        mac = ETH_TEST_MULTICAST_STR
+
+        addr = RtnlAddrFamily()
+        fdb = RtnlNeighFamily()
+        events = RtnlNeighFamily()
+        defer(addr.close)
+        defer(fdb.close)
+        defer(events.close)
+        events.ntf_subscribe("rtnlgrp-neigh")
+
+        request = {"ndm-family": socket.AF_BRIDGE, "ndm-ifindex": ifindex,
+                   "ndm-state": NUD_PERMANENT, "ndm-flags": NTF_SELF,
+                   "lladdr": mac}
+        add_flags = [Netlink.NLM_F_CREATE, Netlink.NLM_F_EXCL]
+
+        def fdb_entries():
+            rows = fdb.getneigh({"ndm-family": socket.AF_BRIDGE,
+                                 "ifindex": ifindex}, dump=True)
+            return {row["lladdr"] for row in rows
+                    if row["ndm-ifindex"] == ifindex
+                    and "self" in row["ndm-flags"]
+                    and "permanent" in row["ndm-state"]}
+
+        def check_global(users):
+            rows = addr.getmulticast(
+                {"ifa-family": socket.AF_PACKET, "ifa-index": ifindex},
+                dump=True)
+            entries = [(row["mc-users"], "global" in row["flags"])
+                       for row in rows if row["multicast"] == ETH_TEST_MULTICAST]
+            ksft_eq(entries, [(users, True)], "AF_PACKET multicast users and global flag")
+
+            with open("/proc/net/dev_mcast", encoding="ascii") as proc:
+                rows = [line.split() for line in proc]
+            entries = [(int(row[2]), int(row[3])) for row in rows
+                       if row[1] == ifname and row[4] == ETH_TEST_MULTICAST.hex()]
+            ksft_eq(entries, [(users, 1)], "procfs multicast users and global flag")
+
+        # An interface going up joins the IPv4 all-hosts group.
+        all_hosts = "01:00:5e:00:00:01"
+        with ksft_raises(NlError) as cm:
+            fdb.delneigh(request | {"lladdr": all_hosts})
+        ksft_eq(getattr(cm.exception, "error", None), errno.ENOENT,
+                "FDB delete consumed a protocol-owned address")
+        ksft_in(all_hosts, fdb_entries(), "protocol address disappeared")
+
+        ip(f"maddr add {mac} dev {ifname}")
+        ksft_in(mac, fdb_entries(), "ioctl-owned address missing from dump")
+        fdb.newneigh(request.copy(), flags=add_flags)
+        check_global(2)
+        with ksft_raises(NlError) as cm:
+            fdb.newneigh(request.copy(), flags=add_flags)
+        ksft_eq(getattr(cm.exception, "error", None), errno.EEXIST,
+                "exclusive FDB add succeeded twice")
+
+        ip(f"maddr del {mac} dev {ifname}")
+        check_global(1)
+        ip(f"maddr add {mac} dev {ifname}")
+        fdb.delneigh(request.copy())
+        with ksft_raises(NlError) as cm:
+            fdb.delneigh(request.copy())
+        ksft_eq(getattr(cm.exception, "error", None), errno.ENOENT,
+                "FDB delete consumed the ioctl reference")
+        ksft_in(mac, fdb_entries(), "FDB delete removed an address still in use")
+        check_global(1)
+
+        # Each successful FDB operation has notified before returning its ACK.
+        events.check_ntf()
+        names = [event["name"] for event in events.poll_ntf(duration=0)
+                 if event["msg"].get("ndm-ifindex") == ifindex
+                 and event["msg"].get("lladdr") == mac]
+        ksft_eq(names, ["newneigh-ntf", "delneigh-ntf"], "self FDB notifications")
+        ip(f"maddr del {mac} dev {ifname}")
+        ksft_not_in(mac, fdb_entries(), "last owner left an address in the dump")
+
+
 def ipv4_devconf_notify() -> None:
     """
     Configure an interface and set ipv4-devconf values through netlink
@@ -493,7 +579,7 @@ def ipv6_verify_inter_scope_addr_order() -> None:
 
 def main() -> None:
     ksft_run([dump_mcaddr_check, dump_mcaddr6_check, dump_mcaddr_l2_check,
-              ipv4_devconf_notify,
+              default_fdb_multicast_ownership, ipv4_devconf_notify,
               ipv6_route_del_reason_expired,
               ipv6_route_del_reason_ra_withdrawn,
               ipv6_route_del_reason_absent,

-- 
2.43.0

