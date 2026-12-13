Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.142.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179578;
	b=lp89Idq+CXHjdnJg+4Kz7MuCNJOGImF9/hQqd4JjLV45YgxXKRut5NasYGS9muurJfJo
	 aeq0sZHWnZAsHY8zzGNvh1NkMyRzh2Sz2TkR9HFJtx0Tydp6GkwFsZ2ztmXgriOjKzC5G
	 Re4hPSoR55JEFrPJ6TYpvrHJzhCGtkCRcPP9QR7ijmb8m5MwMJEbZT84jPEebJdVlfXHO
	 b4X7ZShtul0HcOtGeeKygCLld3nM1MO3gcdGjyCw0vEfnPA3lX/Iocx1U58TXmRsuESww
	 A8dlkUjb+1rdrZVcYIFLrKqfT7d72Hg5GHnPvR/fBDqlCmbXAR5e0jm2GGRgWNXjgpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179578;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Outbound-Client-TLS:
	 X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=xsad6pz1LOP2db7vKf5QoHYswVgTVLmAuSlYYNnFRD8=;
	b=2hGf1dgmT2s8Xc1RP60d9PlGK2rhI++jZJ3D0NcXFhV0Oem4JGGr1CHKiIgJYQUsh6Rq
	 GvHimxov/wpzO5aWpDlwMoQTRf85A5i0TJYBrwfGycLa16cf9zBH13g/X3xthGZ1kDAhI
	 exmDmIX+/TTz3klyXEGqx0OdmXbBkx7ggfvcj3Fqlj1maAxE8cuacpYiaLgkLm3TBmRwr
	 ZW2F6YwA3NXU8Os2TJgj/LZ2k36nhb4ymsLhcD6Zik/U4IKXj0WPmZwvTHpwvpHyZG0TH
	 DCAOCF1oeYkcv+rK4s1ABbQfuRgsWtpP739r0L7+7HVDBA9K9gWre2gPeqVrK1DTkpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=JQ0TTurO;
	arc=none smtp.remote-ip=173.37.142.95
Received: from alln-iport-8.cisco.com (alln-iport-8.cisco.com [173.37.142.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3631606A6AC;
	Sun, 13 Dec 2026 16:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3631606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=JQ0TTurO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=40495; q=dns/txt;
  s=iport01; t=1797179576; x=1798389176;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=xsad6pz1LOP2db7vKf5QoHYswVgTVLmAuSlYYNnFRD8=;
  b=JQ0TTurO/abZCjzrWDrQYs4z1hYMFIANslR3iFlKlP0fFr7poMm4zYqg
   nKpSAtx258RnplA6VyKPzS3Kz4127TxdfuAquYS/OEyYRJPxd1LWhgR7g
   pSbndlb5PnHn0nUjumrmlUWgbnTM1aD4q57LN5bz/okXZd+SvRDxyFRet
   OmvB4PBUHTigREdX3a5qWwyM2xOCEMoBEvyHAA9mp43ex5mwLihHavbRG
   6sw0Qw52eEhtblWwe9kXiLcfzxyA4+V8k6Xd464IpDIKLGtl7uWe5oXPa
   VHyIU4gWBg7snoubTky7JuTNa2nbfSlUb5u0kut9Zhuudic9fY2AZUCtm
   A==;
X-CSE-ConnectionGUID: 21LJzxv7Qm2Ub1uT3M4a1Q==
X-CSE-MsgGUID: CyqCyt5RRXmdPCLrdzJGog==
X-IPAS-Result: =?us-ascii?q?A0ADAABHyB5r/5UQJK1aGgEBAQEBAQEBAQEDAQEBARIBA?=
 =?us-ascii?q?QEBAgIBAQEBgXwFAQEBAQsBglZ1YENJhFmIG4c4giGBFpA9jFkUgWoPAQEBD?=
 =?us-ascii?q?0QNBAEBghKCcwKOJAImNAkOAQIEAwIDAQEBAQEBAQEBAQEBCgEBBQEBAQIBB?=
 =?us-ascii?q?wWBDhOGTw2QEwIBAxoBCAQLAUYQJQImAgJGEAYBEoMCAYJ0AxEGuFx6fzOBA?=
 =?us-ascii?q?YR+2UuBaAEFBhQBgQouAYVzgm4BgXKECjuERCcbgUlEgRWCdHaBGYMGC4N1g?=
 =?us-ascii?q?moEgxwSgQeHA4giihwJP4ECHANZLAFVEw0KCwcFY1IzAyAKCxISGBUCFB0SD?=
 =?us-ascii?q?wQWMh1wDCcSKRcvWBsGBYEccxQEE4ESgQNbgSsmXQEhgQZOgSgCBoJKggACA?=
 =?us-ascii?q?UZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VDGcIAxoFQAIfCAINDHI5E?=
 =?us-ascii?q?DAcJC8FFyY8GweBDCcdGxcOAigGFSELgQsaBQdtBxcnAhgNSBEsNwYPGQQ9A?=
 =?us-ascii?q?W4HlUiCLgEuIw4LBgEBDQgXAg4cASEJCyUGIi4EDCEBAQENCCoKBxQEARAFA?=
 =?us-ascii?q?QEPHgEBFS+FWoxnIgkBOYJzSY5IgTWfXIQtgWmILYIQlVUzhASTZjSSVZkII?=
 =?us-ascii?q?4I2izKVZwYPCQECTYRrgWg8gVkzGggbFYMiE0AZD44uFohziioBvx0nMgIBA?=
 =?us-ascii?q?TsHAgcPApFzBA0XBIFUAQE?=
IronPort-Data: A9a23:JJdY2apQODAfTpulX9Ad4dXXzgReBmKzZBIvgKrLsJaIsI4StFCzt
 garIBmGOveJZ2f1foojYdm08h8EuJTUzdVgHgM5qXhgQy0X9OPIVI+TRqvS04x+DSFioGZPt
 Zh2hgzodZhsJpPkjk7zdOWn9T8sj/zgqoPUUIbsIjp2SRJvVBAvgBdin/9RqoNziLBVOSvV0
 T/Ji5OZYg7NNwJcaDpOtfvZ8Ug35pwehRtB1rAATaET1LPhvyF94KI3fcmZM3b+S49IKe+2L
 86r5K255G7Q4yA2AdqjlLvhGmVSKlIFFVHT4pb+c/HKbilq/kTe4I5iXBYvQRs/ZwGyojxE4
 I4lWapc5useFvakdOw1C3G0GszlVEFM0OevzXOX6aR/w6BaGpfh660GMa04AWEX0rwuJUNc5
 eJHETVXUxramt7t5e6yE9A506zPLOGzVG8eknhkyTecCbMtRorOBvyQo9RZxzw3wMtJGJ4yZ
 eJANmEpN0qGOkMJYwtGYH49tL/Aan3XaDREqUmVpqof6GnIxws327/oWDbQUo3QFZwJzhfE/
 Aoq+UzSEwgxJcDC8wC1936UrcvVkTHZd4UdQejQGvlCxQf7KnYoIBEfS1a+ifWwlEO7X9VRN
 woS9zZGhbM++mSlSdz8VB21vjiBs3Y0RNtUF+A/4imCza3b5wvfDW8BJhZMZMEjvd07WRQp2
 0WPktevAiZg2JWVTmiY7Z+XoCm0NCxTKnUNDQcHUAEMy9ruuoc+ilTIVNkLOLW1k9T1MTL92
 TaHqG45nbp7pccN27+24hPBji6gq4bhShMz4EPcXgqN9gpzaYikT5al5VjS8bBLK4PxZl2Au
 mUU3suT9uYDCbmTmyGXBuYABrek47CCKjK0qVpuGYQxsje29nqtYY1L/BlgK0pzdMUJYznkZ
 AnUoww5zJleIHenc4dpbI+rTccn167tEZLiTP+8UzZVSpF1cAnC+GRlYlSdmjm31kMtiqo4f
 5ycdK5AEEonNEiu9xLuL8917FPh7nlWKb/7LXwj8yma7A==
IronPort-HdrOrdr: A9a23:00MbFahmMmDyF3mrIkv7wMQAZHBQXiwji2hC6mlwRA09TyVXrb
 HLoB19737JYVcqNk3I9ursBEDtexnhHNtOkOss1NSZMzUOxlHJEGgK1+KLqAEIWReOldK1vp
 0NT0ERMqyUMXFKyev3/wW8Fc8t252k/LDAv5am815dCSxndK1k6R50EUKgEkNwTBRbHpZRLu
 v72iM+nUvGRV0nKuKmG3ICQ+/P4/fPlJ7gfFo6IiRP0nj3sdttg4SKaSRxGXwlIkhy/Ys=
X-Talos-CUID: 9a23:SFgOtG9PDhNkGa5Ezl6VvxRNPuI3YmOC9XKKHkXhFFoybeGcEGbFrQ==
X-Talos-MUID: =?us-ascii?q?9a23=3AUBTdSg8Gc1L3KOsoT7kxkMqQf+x5+o+/FB03q6U?=
 =?us-ascii?q?Dt/GvETZ8KRWyizviFw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,98,1794873600"; 
   d="scan'208";a="928148942"
Received: from alln-l-core-12.cisco.com ([173.36.16.149])
  by alln-iport-8.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 13 Dec 2026 16:32:56 +0000
Received: from [127.0.0.1] (unknown [10.188.114.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by alln-l-core-12.cisco.com (Postfix) with ESMTPS id 40FA618000156;
	Sun, 13 Dec 2026 16:32:54 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Sun, 13 Dec 2026 08:32:30 -0800
Subject: [PATCH net-next v7 08/10] enic: manage V2 VF station and
 administrative MAC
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-8-242d103cf9dc@cisco.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797179559; l=41628;
 i=satishkh@cisco.com; h=from:subject:message-id;
 bh=SdVhZC8TDMdKPmS1eWVLeXTloHWh/sh/NPip7oTjWxE=;
 b=acmCfjNKP0AI5ZLPL1MkzENeQdEK10A3tuu7ZcR58x/m0LuXf8fm8MXUX4AXA3ApcW/NE5PH+
 Hjo5V05FuzgBSX8tNMVeitg8TnlvrBd9tjDj5Cl06dgmrxNMsDDMxnT
X-Developer-Key: i=satishkh@cisco.com; a=ed25519;
 pk=4BxbLoCGvHeIMH/PbpiNVx8/2IcTjFvqcr0AD8K6WLY=
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.188.114.96];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.188.114.96, [10.188.114.96]
X-Outbound-Node: alln-l-core-12.cisco.com

Use the V2 mailbox MAC operation for the VF station address and keep that
address separate from netdev secondary-unicast synchronization. Replace a
station address with one mailbox request containing a delete followed by
an add. If the PF reports that only part of the replacement was applied,
require the VF to register again before accepting traffic.

Treat the PF administrative MAC as authoritative. Process notifications
outside receive dispatch, preserve a delegated VF-selected address,
refresh the policy after every registration, and protect VF worker
shutdown and restart against teardown and recovery. Schedule receive-mode
convergence after either administrative or user-driven station-address
changes.

Reject a VF MAC change which conflicts with a cached nonzero
administrative MAC even while the datapath is down. During registration,
repair an actual device-address mismatch even when the administrative
policy itself did not change since the previous registration.

Serialize PF-driven address publication with sysfs and ioctl readers.
Use dev_addr_set_sync() in the notification worker and for registered
policy refreshes during open and recovery. Keep the semaphore scoped to
the address update and notify after it has been released.

Preserve NET_ADDR_PERM for an initial firmware-provisioned MAC so net
core records it in perm_addr at registration. If firmware reports an
all-zero MAC at probe, generate a MAC, mark it NET_ADDR_RANDOM, and
leave perm_addr all zeros. An unchanged policy refresh preserves the
assignment type.

Align the temporary MAC buffers used by the Ethernet helpers. Apply
pending administrative policy before open registers the station address,
because the policy worker can be waiting for RTNL while open holds it.
PF policy can still change after the refresh. If the PF skips every
station DELETE and rejects the ADD as not permitted, refresh policy
and retry once if it selects a different address. Keep the existing
recovery path when a reply indicates partial application or the final
state is uncertain. Use the same bounded retry on internal reopen.

Install the station address during open and remove it during an ordinary
stop while the device is present. PCI removal detaches the device before
mailbox teardown, which excludes an ordinary station delete.

A detached VF cannot apply an administrative MAC change. If the worker
retries after detach, it can request reconnect and close the send gate
before removal sends VF_UNREGISTER. Exit on detach, hold RTNL through
the retry decision and quiesce the worker under RTNL during detach.
Quiescing disables requeueing before waiting. The worker uses
rtnl_trylock(), so it can exit while removal holds RTNL. Purge pending
administrative MAC updates after mailbox teardown.

A rejected station DELETE or a partial station change can also close the
send gate while the VF remains registered. Permit VF_UNREGISTER while
reconnect is pending and the admin channel is live with unpoisoned TX.
Teardown keeps the admin receive queue active until unregister returns.

After REGISTER succeeds during recovery, MAC policy refresh or datapath
reopen can fail, or a new fault can invalidate the handshake. Attempt
VF_UNREGISTER on these exits while the VF remains registered and the
admin channel is live with unpoisoned TX. This lets the PF discard the
VF registration and filters. Log an unregister failure and continue
closing the channel.

Snapshot the pending and cached address flags under vf_admin_mac_lock.
Give the stored MAC buffers the alignment required by Ethernet helpers.
For a live, nonzero policy notification, the PF installs the new station
filter before notifying the VF. Initial policy can be announced before
open installs the filter.

At reset and removal boundaries, use VF_UNREGISTER or fresh registration
as the protocol cleanup boundary. The PF is required to
discard VF-requested state before replying. The deployed async PF attempts
this cleanup but does not propagate every hardware-delete failure, so its
ACK is not independent hardware cleanup proof. The later PF activation
series must implement the cleanup and error-handling contract.

Sashiko reported the teardown and MAC policy issues. Codex found the
failed-reopen cleanup gap and assisted with code, review and changelog
updates.

Link: https://lore.kernel.org/r/179648809859.3146.675102780551372540@kernel.org
Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
 drivers/net/ethernet/cisco/enic/enic.h       |  19 +-
 drivers/net/ethernet/cisco/enic/enic_admin.c |   2 +
 drivers/net/ethernet/cisco/enic/enic_dev.c   |  11 +
 drivers/net/ethernet/cisco/enic/enic_dev.h   |   1 +
 drivers/net/ethernet/cisco/enic/enic_main.c  | 692 ++++++++++++++++++++++++++-
 drivers/net/ethernet/cisco/enic/enic_mbox.c  |  54 ++-
 drivers/net/ethernet/cisco/enic/enic_mbox.h  |   5 +
 7 files changed, 769 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/cisco/enic/enic.h b/drivers/net/ethernet/cisco/enic/enic.h
index 2fc9d721b670..61c9251c403b 100644
--- a/drivers/net/ethernet/cisco/enic/enic.h
+++ b/drivers/net/ethernet/cisco/enic/enic.h
@@ -262,7 +262,7 @@ struct enic {
 	struct enic_msix_entry *msix;
 	u32 msg_enable;
 	spinlock_t devcmd_lock;
-	u8 mac_addr[ETH_ALEN];
+	u8 mac_addr[ETH_ALEN] __aligned(2);
 	unsigned int flags;
 	unsigned int priv_flags;
 	unsigned int mc_count;
@@ -360,6 +360,9 @@ struct enic {
 	spinlock_t vf_link_state_lock;
 	enum enic_vf_link_state vf_link_state;
 	bool vf_link_running;
+	/* Last station address which may still be installed at the PF. */
+	u8 vf_station_addr[ETH_ALEN] __aligned(2);
+	bool vf_station_addr_valid;
 
 	/* MBOX protocol state — mbox_lock serializes admin WQ sends */
 	struct mutex mbox_lock;
@@ -375,6 +378,16 @@ struct enic {
 	struct list_head vf_ack_list;
 	struct work_struct vf_ack_work;
 	unsigned int vf_ack_count;
+	struct delayed_work vf_admin_mac_work;
+	spinlock_t vf_admin_mac_lock;	/* protects pending admin MAC */
+	u8 vf_admin_mac[ETH_ALEN] __aligned(2);
+	u8 vf_admin_mac_random_addr[ETH_ALEN] __aligned(2);
+	bool vf_admin_mac_pending;
+	bool vf_admin_mac_random_valid;
+	bool vf_admin_mac_work_enabled;
+	bool vf_admin_mac_recovery_attempted;
+	u32 vf_admin_mac_generation;
+	u8 vf_admin_mac_retries;
 	u64 mbox_expected_msg_num;
 	u8 mbox_expected_reply;
 	int mbox_reply_status;
@@ -508,6 +521,10 @@ static inline int enic_dma_map_check(struct enic *enic, dma_addr_t dma_addr)
 }
 
 void enic_reset_addr_lists(struct enic *enic);
+void enic_vf_admin_mac_notify(struct enic *enic, const u8 *addr);
+void enic_vf_admin_mac_quiesce(struct enic *enic);
+void enic_vf_admin_mac_rearm(struct enic *enic);
+void enic_vf_admin_mac_purge(struct enic *enic);
 int enic_sriov_enabled(struct enic *enic);
 int enic_is_valid_vf(struct enic *enic, int vf);
 int enic_is_dynamic(struct enic *enic);
diff --git a/drivers/net/ethernet/cisco/enic/enic_admin.c b/drivers/net/ethernet/cisco/enic/enic_admin.c
index 8b36dadb6463..1a027da5979a 100644
--- a/drivers/net/ethernet/cisco/enic/enic_admin.c
+++ b/drivers/net/ethernet/cisco/enic/enic_admin.c
@@ -728,6 +728,8 @@ int enic_admin_channel_close(struct enic *enic)
 	int rq_err;
 	int wq_err;
 
+	if (enic_is_sriov_vf_v2(enic))
+		enic_vf_admin_mac_quiesce(enic);
 	if (!enic->has_admin_channel)
 		return 0;
 	if (READ_ONCE(enic->admin_chan_state) == ENIC_ADMIN_CHAN_DOWN)
diff --git a/drivers/net/ethernet/cisco/enic/enic_dev.c b/drivers/net/ethernet/cisco/enic/enic_dev.c
index 7d5298e6df02..b8ebf8debdd6 100644
--- a/drivers/net/ethernet/cisco/enic/enic_dev.c
+++ b/drivers/net/ethernet/cisco/enic/enic_dev.c
@@ -32,6 +32,17 @@ int enic_dev_stats_dump(struct enic *enic, struct vnic_stats **vstats)
 	return err;
 }
 
+int enic_dev_get_mac_addr(struct enic *enic, u8 *mac_addr)
+{
+	int err;
+
+	spin_lock_bh(&enic->devcmd_lock);
+	err = vnic_dev_get_mac_addr(enic->vdev, mac_addr);
+	spin_unlock_bh(&enic->devcmd_lock);
+
+	return err;
+}
+
 int enic_dev_add_station_addr(struct enic *enic)
 {
 	int err;
diff --git a/drivers/net/ethernet/cisco/enic/enic_dev.h b/drivers/net/ethernet/cisco/enic/enic_dev.h
index eed1674ff30f..d29d57d57da8 100644
--- a/drivers/net/ethernet/cisco/enic/enic_dev.h
+++ b/drivers/net/ethernet/cisco/enic/enic_dev.h
@@ -26,6 +26,7 @@
 
 int enic_dev_fw_info(struct enic *enic, struct vnic_devcmd_fw_info **fw_info);
 int enic_dev_stats_dump(struct enic *enic, struct vnic_stats **vstats);
+int enic_dev_get_mac_addr(struct enic *enic, u8 *mac_addr);
 int enic_dev_add_station_addr(struct enic *enic);
 int enic_dev_del_station_addr(struct enic *enic);
 int enic_dev_packet_filter(struct enic *enic, int directed, int multicast,
diff --git a/drivers/net/ethernet/cisco/enic/enic_main.c b/drivers/net/ethernet/cisco/enic/enic_main.c
index 99ec17ac44da..3ec26f9b1231 100644
--- a/drivers/net/ethernet/cisco/enic/enic_main.c
+++ b/drivers/net/ethernet/cisco/enic/enic_main.c
@@ -87,6 +87,9 @@ MODULE_DEVICE_TABLE(pci, enic_id_table);
 
 #define ENIC_LARGE_PKT_THRESHOLD		1000
 #define ENIC_MAX_COALESCE_TIMERS		10
+#define ENIC_VF_ADMIN_MAC_MAX_RETRIES		4
+#define ENIC_VF_ADMIN_MAC_RETRY_MS		100
+#define ENIC_VF_ADMIN_MAC_REFRESH_RETRIES	3
 /*  Interrupt moderation table, which will be used to decide the
  *  coalescing timer values
  *  {rx_rate in Mbps, mapping percentage of the range}
@@ -1064,6 +1067,517 @@ static int enic_set_mac_addr(struct net_device *netdev, char *addr)
 	return 0;
 }
 
+static void enic_vf_station_recovery_required(struct enic *enic)
+{
+	enic_mbox_vf_require_reconnect(enic);
+}
+
+static void enic_vf_station_addr_set(struct enic *enic, const u8 *addr)
+{
+	ether_addr_copy(enic->vf_station_addr, addr);
+	enic->vf_station_addr_valid = true;
+}
+
+static int enic_vf_keep_nonstation_sync(struct net_device *netdev,
+					const u8 *addr)
+{
+	struct enic *enic = netdev_priv(netdev);
+
+	if (!ether_addr_equal(addr, enic->vf_station_addr))
+		return -ENOENT;
+	if (WARN_ON_ONCE(!enic->uc_count))
+		return 0;
+	enic->uc_count--;
+
+	return 0;
+}
+
+static void enic_vf_station_sync_reset(struct enic *enic)
+{
+	if (!enic->vf_station_addr_valid)
+		return;
+
+	/* The PF keys its MAC ledger by address. A station entry is also the
+	 * receive filter for that address and must not retain a second core
+	 * synchronization reference which could later delete the station.
+	 */
+	netif_addr_lock_bh(enic->netdev);
+	__dev_uc_unsync(enic->netdev, enic_vf_keep_nonstation_sync);
+	netif_addr_unlock_bh(enic->netdev);
+}
+
+static int enic_vf_station_addr_del(struct enic *enic)
+{
+	int err;
+
+	if (!enic->vf_station_addr_valid)
+		return 0;
+
+	err = enic_mbox_vf_add_del_mac(enic, enic->vf_station_addr,
+				       false, true);
+	if (!err) {
+		enic->vf_station_addr_valid = false;
+	} else if (READ_ONCE(enic->mbox_tx_poisoned)) {
+		enic_mbox_vf_link_state_set_running(enic, false);
+	} else if (err == -EACCES) {
+		/* A definitive rejected DELETE leaves an unrequested station
+		 * filter installed. Fresh registration is the cleanup boundary.
+		 */
+		enic_vf_station_recovery_required(enic);
+	}
+
+	return err;
+}
+
+/* End every replacement with an equal-address DEL+ADD pair. A bare ADD could
+ * report DUPLICATE for a secondary exact filter without applying the current
+ * station-address policy. If another station is tracked, delete it first in
+ * the same compound request.
+ */
+static int enic_vf_station_addr_replace(struct enic *enic, const u8 *addr,
+					bool *policy_rejected)
+{
+	struct enic_mac_addr macs[3] = {};
+	bool all_deletes_skipped = true;
+	bool deletes_converged = true;
+	u16 num_macs = 0;
+	unsigned int i;
+	u16 result;
+	int err;
+
+	if (policy_rejected)
+		*policy_rejected = false;
+
+	if (enic->vf_station_addr_valid &&
+	    !ether_addr_equal(enic->vf_station_addr, addr)) {
+		ether_addr_copy(macs[num_macs].addr, enic->vf_station_addr);
+		macs[num_macs++].flags =
+			cpu_to_le16(ENIC_MAC_ADDR_FLAG_STATION);
+	}
+	ether_addr_copy(macs[num_macs].addr, addr);
+	macs[num_macs++].flags = cpu_to_le16(ENIC_MAC_ADDR_FLAG_STATION);
+	ether_addr_copy(macs[num_macs].addr, addr);
+	macs[num_macs++].flags = cpu_to_le16(ENIC_MAC_ADDR_FLAG_ADD |
+					    ENIC_MAC_ADDR_FLAG_STATION);
+
+	err = enic_mbox_vf_add_del_macs(enic, macs, num_macs);
+	if (err) {
+		if (READ_ONCE(enic->mbox_tx_poisoned))
+			enic_mbox_vf_link_state_set_running(enic, false);
+		return err;
+	}
+
+	for (i = 0; i < num_macs - 1; i++) {
+		result = le16_to_cpu(macs[i].flags) &
+			 ENIC_MAC_ADDR_FLAG_REPLY_MASK;
+		if (result != ENIC_MAC_ADDR_FLAG_SKIPPED)
+			all_deletes_skipped = false;
+		if (result && result != ENIC_MAC_ADDR_FLAG_NOT_FOUND)
+			deletes_converged = false;
+	}
+	result = le16_to_cpu(macs[num_macs - 1].flags) &
+		 ENIC_MAC_ADDR_FLAG_REPLY_MASK;
+	if (deletes_converged && !result)
+		return 0;
+
+	/* A policy-rejected ADD can be reported with all preceding DELETEs
+	 * skipped. No operation changed state in that coherent result tuple.
+	 */
+	if (all_deletes_skipped && result) {
+		if (policy_rejected)
+			*policy_rejected =
+				result == ENIC_MAC_ADDR_FLAG_NOT_PERMITTED;
+		if (result & (ENIC_MAC_ADDR_FLAG_DUPLICATE |
+			      ENIC_MAC_ADDR_FLAG_PERMANENT_MASK))
+			return -EACCES;
+		return -EIO;
+	}
+
+	/* After any other partial or contradictory result, the VF does not know
+	 * which station address the PF kept. Re-register before accepting traffic.
+	 */
+	enic_vf_station_recovery_required(enic);
+	for (i = 0; i < num_macs; i++)
+		if (le16_to_cpu(macs[i].flags) &
+		    ENIC_MAC_ADDR_FLAG_PERMANENT_MASK)
+			return -EACCES;
+
+	return -EIO;
+}
+
+static void enic_vf_admin_mac_cache_selected(struct enic *enic,
+					     const u8 *addr)
+{
+	/* A zero administrative policy delegates the operational address to
+	 * the VF. Preserve a successful user selection across reconnects.
+	 */
+	spin_lock_bh(&enic->vf_admin_mac_lock);
+	if (is_zero_ether_addr(enic->vf_admin_mac)) {
+		ether_addr_copy(enic->vf_admin_mac_random_addr, addr);
+		enic->vf_admin_mac_random_valid = true;
+	}
+	spin_unlock_bh(&enic->vf_admin_mac_lock);
+}
+
+static void enic_vf_admin_mac_work(struct work_struct *work)
+{
+	struct enic *enic = container_of(to_delayed_work(work), struct enic,
+					 vf_admin_mac_work);
+	u8 policy[ETH_ALEN] __aligned(2);
+	u8 selected[ETH_ALEN] __aligned(2);
+	unsigned long delay = 0;
+	u32 generation = 0;
+	bool changed;
+	bool mutated = false;
+	bool reschedule = false;
+	bool station_installed = false;
+	bool stale = false;
+	bool zero_policy;
+	bool random_valid;
+	bool pending;
+	int err = 0;
+
+	spin_lock_bh(&enic->vf_admin_mac_lock);
+	pending = enic->vf_admin_mac_pending &&
+		enic->vf_admin_mac_work_enabled;
+	spin_unlock_bh(&enic->vf_admin_mac_lock);
+	if (!pending)
+		return;
+
+	/* Teardown owns RTNL while synchronously cancelling this work. Do not
+	 * block that owner.
+	 */
+	if (!rtnl_trylock()) {
+		spin_lock_bh(&enic->vf_admin_mac_lock);
+		if (enic->vf_admin_mac_pending &&
+		    enic->vf_admin_mac_work_enabled)
+			mod_delayed_work(system_percpu_wq,
+					 &enic->vf_admin_mac_work,
+					 msecs_to_jiffies(10));
+		spin_unlock_bh(&enic->vf_admin_mac_lock);
+		return;
+	}
+
+	if (!netif_device_present(enic->netdev)) {
+		rtnl_unlock();
+		return;
+	}
+
+	spin_lock_bh(&enic->vf_admin_mac_lock);
+	pending = enic->vf_admin_mac_pending &&
+		enic->vf_admin_mac_work_enabled;
+	if (pending) {
+		ether_addr_copy(policy, enic->vf_admin_mac);
+		generation = enic->vf_admin_mac_generation;
+		zero_policy = is_zero_ether_addr(policy);
+		if (zero_policy && enic->vf_admin_mac_random_valid)
+			ether_addr_copy(selected,
+					enic->vf_admin_mac_random_addr);
+	}
+	random_valid = enic->vf_admin_mac_random_valid;
+	spin_unlock_bh(&enic->vf_admin_mac_lock);
+	if (!pending)
+		goto unlock;
+
+	if (zero_policy && !random_valid) {
+		eth_random_addr(selected);
+		spin_lock_bh(&enic->vf_admin_mac_lock);
+		if (!enic->vf_admin_mac_pending ||
+		    !enic->vf_admin_mac_work_enabled ||
+		    enic->vf_admin_mac_generation != generation ||
+		    !is_zero_ether_addr(enic->vf_admin_mac)) {
+			stale = true;
+		} else if (enic->vf_admin_mac_random_valid) {
+			ether_addr_copy(selected,
+					enic->vf_admin_mac_random_addr);
+		} else {
+			ether_addr_copy(enic->vf_admin_mac_random_addr, selected);
+			enic->vf_admin_mac_random_valid = true;
+		}
+		spin_unlock_bh(&enic->vf_admin_mac_lock);
+		if (stale)
+			goto unlock;
+	} else if (!zero_policy) {
+		ether_addr_copy(selected, policy);
+	}
+
+	if (!READ_ONCE(enic->vf_registered)) {
+		err = -EAGAIN;
+		goto unlock;
+	}
+
+	/* A nonzero notification describes a station address the PF has already
+	 * installed. Zero delegates selection to the VF, which registers the
+	 * selected random address through the policy-safe replacement request.
+	 */
+	if (!READ_ONCE(enic->datapath_open)) {
+		station_installed = !zero_policy &&
+			(!enic->vf_station_addr_valid ||
+			 ether_addr_equal(enic->vf_station_addr, selected));
+	} else if (zero_policy) {
+		mutated = true;
+		err = enic_vf_station_addr_replace(enic, selected, NULL);
+		station_installed = !err;
+	} else if (enic->vf_station_addr_valid &&
+		   !ether_addr_equal(enic->vf_station_addr, selected)) {
+		mutated = true;
+		err = enic_vf_station_addr_del(enic);
+		station_installed = !err;
+	} else {
+		station_installed = true;
+	}
+	if (err)
+		goto unlock;
+
+	spin_lock_bh(&enic->vf_admin_mac_lock);
+	if (!enic->vf_admin_mac_pending ||
+	    !enic->vf_admin_mac_work_enabled ||
+	    enic->vf_admin_mac_generation != generation) {
+		stale = true;
+		/* If policy changed while the request was running, the completed
+		 * station change may no longer match it. Record recovery while holding
+		 * vf_admin_mac_lock, which also protects VF worker shutdown. Teardown
+		 * therefore either suppresses the update or sees it first, and already
+		 * uses unregister/register to clear old state.
+		 */
+		if (mutated && enic->vf_admin_mac_work_enabled)
+			enic_vf_station_recovery_required(enic);
+	} else {
+		enic->vf_admin_mac_pending = false;
+		enic->vf_admin_mac_retries = 0;
+		enic->vf_admin_mac_recovery_attempted = false;
+		if (!zero_policy)
+			enic->vf_admin_mac_random_valid = false;
+	}
+	spin_unlock_bh(&enic->vf_admin_mac_lock);
+	if (stale)
+		goto unlock;
+
+	changed = !ether_addr_equal(enic->netdev->dev_addr, selected);
+	enic_vf_station_sync_reset(enic);
+	if (changed)
+		dev_addr_set_sync(enic->netdev, selected);
+	if (changed || (!zero_policy &&
+			enic->netdev->addr_assign_type == NET_ADDR_RANDOM))
+		enic->netdev->addr_assign_type = zero_policy ?
+			NET_ADDR_RANDOM : NET_ADDR_SET;
+	ether_addr_copy(enic->mac_addr, selected);
+	if (station_installed)
+		enic_vf_station_addr_set(enic, selected);
+	enic_vf_station_sync_reset(enic);
+	if (enic->netdev->reg_state == NETREG_REGISTERED) {
+		if (changed)
+			call_netdevice_notifiers(NETDEV_CHANGEADDR,
+						 enic->netdev);
+		netif_rx_mode_schedule_update(enic->netdev);
+	}
+	netdev_info(enic->netdev, "MBOX: admin MAC set to %pM\n", selected);
+
+unlock:
+	spin_lock_bh(&enic->vf_admin_mac_lock);
+	if (err && enic->vf_admin_mac_pending &&
+	    enic->vf_admin_mac_work_enabled &&
+	    generation == enic->vf_admin_mac_generation &&
+	    !READ_ONCE(enic->mbox_send_disabled)) {
+		if (enic->vf_admin_mac_retries <
+		    ENIC_VF_ADMIN_MAC_MAX_RETRIES) {
+			enic->vf_admin_mac_retries++;
+			reschedule = true;
+			delay = msecs_to_jiffies(ENIC_VF_ADMIN_MAC_RETRY_MS);
+		} else if (!enic->vf_admin_mac_recovery_attempted) {
+			enic->vf_admin_mac_recovery_attempted = true;
+			/* vf_admin_mac_lock also protects VF worker shutdown. */
+			enic_vf_station_recovery_required(enic);
+		}
+	}
+	if (enic->vf_admin_mac_pending &&
+	    enic->vf_admin_mac_work_enabled &&
+	    generation != enic->vf_admin_mac_generation) {
+		reschedule = true;
+		delay = 0;
+	}
+	if (enic->vf_admin_mac_pending && reschedule)
+		mod_delayed_work(system_percpu_wq,
+				 &enic->vf_admin_mac_work, delay);
+	spin_unlock_bh(&enic->vf_admin_mac_lock);
+	rtnl_unlock();
+}
+
+void enic_vf_admin_mac_notify(struct enic *enic, const u8 *addr)
+{
+	bool new_policy;
+
+	spin_lock_bh(&enic->vf_admin_mac_lock);
+	new_policy = !enic->vf_admin_mac_pending ||
+		!ether_addr_equal(enic->vf_admin_mac, addr);
+	if (new_policy) {
+		ether_addr_copy(enic->vf_admin_mac, addr);
+		if (!is_zero_ether_addr(addr))
+			enic->vf_admin_mac_random_valid = false;
+		enic->vf_admin_mac_pending = true;
+		enic->vf_admin_mac_generation++;
+		enic->vf_admin_mac_retries = 0;
+		enic->vf_admin_mac_recovery_attempted = false;
+	}
+	if (new_policy && enic->vf_admin_mac_work_enabled)
+		mod_delayed_work(system_percpu_wq,
+				 &enic->vf_admin_mac_work, 0);
+	spin_unlock_bh(&enic->vf_admin_mac_lock);
+}
+
+void enic_vf_admin_mac_quiesce(struct enic *enic)
+{
+	spin_lock_bh(&enic->vf_admin_mac_lock);
+	enic->vf_admin_mac_work_enabled = false;
+	enic->vf_admin_mac_generation++;
+	spin_unlock_bh(&enic->vf_admin_mac_lock);
+	cancel_delayed_work_sync(&enic->vf_admin_mac_work);
+}
+
+void enic_vf_admin_mac_rearm(struct enic *enic)
+{
+	spin_lock_bh(&enic->vf_admin_mac_lock);
+	enic->vf_admin_mac_work_enabled = true;
+	if (enic->vf_admin_mac_pending)
+		mod_delayed_work(system_percpu_wq,
+				 &enic->vf_admin_mac_work, 0);
+	spin_unlock_bh(&enic->vf_admin_mac_lock);
+}
+
+void enic_vf_admin_mac_purge(struct enic *enic)
+{
+	enic_vf_admin_mac_quiesce(enic);
+	spin_lock_bh(&enic->vf_admin_mac_lock);
+	enic->vf_admin_mac_pending = false;
+	enic->vf_admin_mac_random_valid = false;
+	enic->vf_admin_mac_recovery_attempted = false;
+	enic->vf_admin_mac_retries = 0;
+	enic->vf_admin_mac_generation++;
+	spin_unlock_bh(&enic->vf_admin_mac_lock);
+}
+
+/* CMD_GET_MAC_ADDR is the PF-owned policy store. Re-read it after REGISTER so
+ * a lost notification cannot leave the VF using stale administrative policy.
+ */
+static int enic_vf_admin_mac_refresh(struct enic *enic)
+{
+	u8 previous_policy[ETH_ALEN] __aligned(2);
+	u8 random_addr[ETH_ALEN] __aligned(2);
+	u8 selected[ETH_ALEN] __aligned(2);
+	u8 policy[ETH_ALEN] __aligned(2);
+	u32 generation;
+	bool apply_policy;
+	bool changed;
+	bool pending;
+	bool policy_changed;
+	bool zero_policy;
+	unsigned int attempt;
+	int err;
+
+	for (attempt = 0; attempt < ENIC_VF_ADMIN_MAC_REFRESH_RETRIES;
+	     attempt++) {
+		spin_lock_bh(&enic->vf_admin_mac_lock);
+		generation = enic->vf_admin_mac_generation;
+		pending = enic->vf_admin_mac_pending;
+		ether_addr_copy(previous_policy, enic->vf_admin_mac);
+		spin_unlock_bh(&enic->vf_admin_mac_lock);
+
+		err = enic_dev_get_mac_addr(enic, policy);
+		if (err)
+			return err;
+		if (is_multicast_ether_addr(policy))
+			return -EADDRNOTAVAIL;
+
+		zero_policy = is_zero_ether_addr(policy);
+		if (zero_policy)
+			eth_random_addr(random_addr);
+
+		spin_lock_bh(&enic->vf_admin_mac_lock);
+		if (enic->vf_admin_mac_generation != generation) {
+			spin_unlock_bh(&enic->vf_admin_mac_lock);
+			continue;
+		}
+
+		policy_changed = !ether_addr_equal(previous_policy, policy);
+		apply_policy = pending || policy_changed ||
+			!is_valid_ether_addr(enic->netdev->dev_addr) ||
+			(!zero_policy &&
+			 !ether_addr_equal(enic->netdev->dev_addr, policy));
+		if (!apply_policy) {
+			ether_addr_copy(selected, enic->netdev->dev_addr);
+			if (zero_policy) {
+				ether_addr_copy(enic->vf_admin_mac_random_addr,
+						selected);
+				enic->vf_admin_mac_random_valid = true;
+			}
+		} else if (zero_policy && enic->vf_admin_mac_random_valid) {
+			ether_addr_copy(selected,
+					enic->vf_admin_mac_random_addr);
+		} else if (zero_policy) {
+			ether_addr_copy(selected, random_addr);
+			ether_addr_copy(enic->vf_admin_mac_random_addr, selected);
+			enic->vf_admin_mac_random_valid = true;
+		} else {
+			ether_addr_copy(selected, policy);
+			enic->vf_admin_mac_random_valid = false;
+		}
+		ether_addr_copy(enic->vf_admin_mac, policy);
+		enic->vf_admin_mac_pending = false;
+		enic->vf_admin_mac_recovery_attempted = false;
+		enic->vf_admin_mac_retries = 0;
+		enic->vf_admin_mac_generation++;
+		spin_unlock_bh(&enic->vf_admin_mac_lock);
+
+		changed = !ether_addr_equal(enic->netdev->dev_addr, selected);
+		if (changed) {
+			if (enic->netdev->reg_state == NETREG_REGISTERED)
+				dev_addr_set_sync(enic->netdev, selected);
+			else
+				eth_hw_addr_set(enic->netdev, selected);
+		}
+		if (zero_policy && changed)
+			enic->netdev->addr_assign_type = NET_ADDR_RANDOM;
+		else if (!zero_policy &&
+			 enic->netdev->reg_state == NETREG_REGISTERED &&
+			 (changed ||
+			  enic->netdev->addr_assign_type == NET_ADDR_RANDOM))
+			enic->netdev->addr_assign_type = NET_ADDR_SET;
+		ether_addr_copy(enic->mac_addr, selected);
+		if (changed && enic->netdev->reg_state == NETREG_REGISTERED)
+			call_netdevice_notifiers(NETDEV_CHANGEADDR,
+						 enic->netdev);
+
+		return 0;
+	}
+
+	return -EAGAIN;
+}
+
+static int enic_vf_station_addr_open(struct enic *enic)
+{
+	struct net_device *netdev = enic->netdev;
+	u8 requested[ETH_ALEN] __aligned(2);
+	bool policy_rejected;
+	int err;
+
+	ether_addr_copy(requested, netdev->dev_addr);
+	err = enic_vf_station_addr_replace(enic, requested, &policy_rejected);
+	if (!policy_rejected || !READ_ONCE(enic->vf_registered) ||
+	    READ_ONCE(enic->mbox_send_disabled))
+		return err;
+
+	/* PF policy can change after the last refresh, with its notification
+	 * still in flight. A clean rejection permits one attempt at the new MAC.
+	 */
+	err = enic_vf_admin_mac_refresh(enic);
+	if (err)
+		return err;
+	if (ether_addr_equal(requested, netdev->dev_addr))
+		return -EACCES;
+
+	return enic_vf_station_addr_replace(enic, netdev->dev_addr, NULL);
+}
+
 static int enic_set_mac_address_dynamic(struct net_device *netdev, void *p)
 {
 	struct enic *enic = netdev_priv(netdev);
@@ -1071,6 +1585,53 @@ static int enic_set_mac_address_dynamic(struct net_device *netdev, void *p)
 	char *addr = saddr->sa_data;
 	int err;
 
+	if (enic_is_sriov_vf_v2(enic)) {
+		if (!is_valid_ether_addr(addr))
+			return -EADDRNOTAVAIL;
+
+		spin_lock_bh(&enic->vf_admin_mac_lock);
+		err = is_valid_ether_addr(enic->vf_admin_mac) &&
+		      !ether_addr_equal(enic->vf_admin_mac, addr);
+		spin_unlock_bh(&enic->vf_admin_mac_lock);
+		if (err)
+			return -EPERM;
+		if (ether_addr_equal(addr, netdev->dev_addr))
+			return 0;
+
+		if (READ_ONCE(enic->datapath_open) &&
+		    !READ_ONCE(enic->vf_registered))
+			return -ENODEV;
+
+		/* An internal reset keeps IFF_UP set while its failed reopen leaves
+		 * the datapath closed. Cache the requested address in that state; the
+		 * next successful open installs it together with the datapath.
+		 */
+		if (!READ_ONCE(enic->datapath_open)) {
+			err = enic_set_mac_addr(netdev, addr);
+			if (!err)
+				enic_vf_admin_mac_cache_selected(enic, addr);
+			return err;
+		}
+
+		/* Keep the old software address visible until the complete station
+		 * replacement proves convergence.
+		 */
+		err = enic_vf_station_addr_replace(enic, addr, NULL);
+		if (err)
+			return err;
+
+		enic_vf_station_sync_reset(enic);
+		err = enic_set_mac_addr(netdev, addr);
+		if (!err) {
+			enic_vf_station_addr_set(enic, addr);
+			enic_vf_station_sync_reset(enic);
+			enic_vf_admin_mac_cache_selected(enic, addr);
+			netif_rx_mode_schedule_update(netdev);
+		}
+
+		return err;
+	}
+
 	if (netif_running(enic->netdev)) {
 		err = enic_dev_del_station_addr(enic);
 		if (err)
@@ -1730,6 +2291,7 @@ static void enic_detach_after_recovery_failure(struct enic *enic)
 static int enic_open(struct net_device *netdev)
 {
 	struct enic *enic = netdev_priv(netdev);
+	bool vf_mac_added = false;
 	bool clear_cqs = false;
 	unsigned int i;
 	int stop_err = 0;
@@ -1830,6 +2392,45 @@ static int enic_open(struct net_device *netdev)
 	if (!enic_is_dynamic(enic) && !enic_is_sriov_vf(enic))
 		enic_dev_add_station_addr(enic);
 
+	if (enic_is_sriov_vf_v2(enic)) {
+		bool admin_mac_pending;
+
+		if (!READ_ONCE(enic->vf_registered)) {
+			netdev_err(netdev, "VF is not registered with its PF\n");
+			err = -ENODEV;
+			goto err_out_disable_wq;
+		}
+
+		/* A pending administrative-MAC change may not have reached
+		 * dev_addr yet because the refresh worker backs off while RTNL is
+		 * held.  Apply the current PF policy now so a stale station
+		 * address is not registered (the PF would reject it with -EACCES).
+		 */
+		spin_lock_bh(&enic->vf_admin_mac_lock);
+		admin_mac_pending = enic->vf_admin_mac_pending;
+		spin_unlock_bh(&enic->vf_admin_mac_lock);
+		if (admin_mac_pending) {
+			err = enic_vf_admin_mac_refresh(enic);
+			if (err) {
+				netdev_err(netdev,
+					   "Failed to apply pending admin MAC before open: %d\n",
+					   err);
+				goto err_out_disable_wq;
+			}
+		}
+
+		err = enic_vf_station_addr_open(enic);
+		if (err) {
+			netdev_err(netdev,
+				   "Failed to register VF station address: %d\n",
+				   err);
+			goto err_out_disable_wq;
+		}
+		enic_vf_station_addr_set(enic, netdev->dev_addr);
+		enic_vf_station_sync_reset(enic);
+		vf_mac_added = true;
+	}
+
 	enic_set_rx_mode(netdev);
 
 	netif_tx_wake_all_queues(netdev);
@@ -1891,6 +2492,15 @@ static int enic_open(struct net_device *netdev)
 		for (i = 0; i < enic->wq_count; i++)
 			napi_disable(&enic->napi[enic_cq_wq(enic, i)]);
 	netif_tx_disable(netdev);
+err_out_disable_wq:
+	if (vf_mac_added) {
+		ret = enic_vf_station_addr_del(enic);
+		if (ret) {
+			netdev_warn(netdev,
+				    "Failed to remove VF station address during open rollback: %d\n",
+				    ret);
+		}
+	}
 	if (!enic_is_dynamic(enic) && !enic_is_sriov_vf(enic))
 		enic_dev_del_station_addr(enic);
 	for (i = 0; i < enic->wq_count; i++) {
@@ -1929,7 +2539,7 @@ static int enic_open(struct net_device *netdev)
 }
 
 /* rtnl lock is held, process context */
-static int __enic_stop(struct net_device *netdev)
+static int __enic_stop(struct net_device *netdev, bool remove_vf_station)
 {
 	struct enic *enic = netdev_priv(netdev);
 	unsigned int i;
@@ -1964,6 +2574,15 @@ static int __enic_stop(struct net_device *netdev)
 		for (i = 0; i < enic->wq_count; i++)
 			napi_disable(&enic->napi[enic_cq_wq(enic, i)]);
 	netif_tx_disable(netdev);
+	if (remove_vf_station && enic_is_sriov_vf_v2(enic) &&
+	    netif_device_present(netdev) && READ_ONCE(enic->vf_registered)) {
+		err = enic_vf_station_addr_del(enic);
+		if (err) {
+			netdev_warn(netdev,
+				    "Failed to remove VF station address: %d\n",
+				    err);
+		}
+	}
 
 	/* Detach IRQ callbacks even if a later queue disable fails. */
 	enic_unset_affinity_hint(enic);
@@ -2011,7 +2630,7 @@ static int __enic_stop(struct net_device *netdev)
 
 static int enic_stop(struct net_device *netdev)
 {
-	return __enic_stop(netdev);
+	return __enic_stop(netdev, true);
 }
 
 static int _enic_change_mtu(struct net_device *netdev, int new_mtu)
@@ -2408,6 +3027,27 @@ static bool enic_control_dma_unresolved(struct enic *enic)
 	       READ_ONCE(enic->sriov_stats_dma_unresolved);
 }
 
+static int enic_vf_unregister_and_close(struct enic *enic)
+{
+	int err;
+
+	ASSERT_RTNL();
+
+	/* Keep the reply queue live until UNREGISTER returns. */
+	if (READ_ONCE(enic->admin_chan_state) == ENIC_ADMIN_CHAN_LIVE &&
+	    !READ_ONCE(enic->mbox_tx_poisoned)) {
+		err = enic_mbox_vf_unregister(enic);
+		if (err)
+			netdev_warn(enic->netdev,
+				    "Failed to unregister VF from PF: %d\n", err);
+	}
+
+	err = enic_admin_channel_close(enic);
+	WRITE_ONCE(enic->vf_registered, false);
+
+	return err;
+}
+
 /* Rebuild the admin channel and VF registration before VF datapath open.
  * The PF calls this after datapath open to replay its current link state.
  * Return an error if the channel or the VF handshake fails.
@@ -2473,8 +3113,19 @@ static int enic_admin_chan_reopen(struct enic *enic)
 			return close_err ?: err;
 		}
 		enic_reset_addr_lists(enic);
-		/* The handshake establishes a new protocol generation.
-		 * Keep RX gated until the final open check.
+		enic->vf_station_addr_valid = false;
+		err = enic_vf_admin_mac_refresh(enic);
+		if (err) {
+			int close_err;
+
+			netdev_err(enic->netdev,
+				   "Failed to refresh VF admin MAC after reset: %d\n",
+				   err);
+			close_err = enic_vf_unregister_and_close(enic);
+			return close_err ?: err;
+		}
+		/* Establish a new protocol generation after refreshing the MAC
+		 * policy. RX stays gated until the final open check.
 		 */
 		spin_lock_bh(&enic->mbox_state_lock);
 		if (enic->vf_mbox_fault_generation != recovery_generation ||
@@ -2489,10 +3140,10 @@ static int enic_admin_chan_reopen(struct enic *enic)
 
 			netdev_warn(enic->netdev,
 				    "MBOX state changed during VF re-registration\n");
-			close_err = enic_admin_channel_close(enic);
-			WRITE_ONCE(enic->vf_registered, false);
+			close_err = enic_vf_unregister_and_close(enic);
 			return close_err ?: err;
 		}
+		enic_vf_admin_mac_rearm(enic);
 	} else {
 		/* The link came back up during enic_open() above while MBOX
 		 * sends were still disabled (channel not yet reopened), so that
@@ -2592,7 +3243,7 @@ static void enic_reset(struct work_struct *work)
 			WRITE_ONCE(enic->vf_registered, false);
 	}
 	if (READ_ONCE(enic->datapath_open))
-		stop_err = __enic_stop(enic->netdev);
+		stop_err = __enic_stop(enic->netdev, false);
 
 	if (enic_is_sriov_vf_v2(enic))
 		enic_mbox_vf_link_state_reset(enic);
@@ -2639,9 +3290,8 @@ static void enic_reset(struct work_struct *work)
 	err = enic_open(enic->netdev);
 	if (err) {
 		if (enic_is_sriov_vf_v2(enic) && enic_has_admin_chan(enic)) {
-			int close_err = enic_admin_channel_close(enic);
+			int close_err = enic_vf_unregister_and_close(enic);
 
-			WRITE_ONCE(enic->vf_registered, false);
 			if (close_err)
 				netdev_warn(enic->netdev,
 					    "Admin close after datapath reopen failure returned: %d\n",
@@ -2728,7 +3378,7 @@ static void enic_hang_reset(struct enic *enic, bool mailbox_recovery)
 			WRITE_ONCE(enic->vf_registered, false);
 	}
 	if (READ_ONCE(enic->datapath_open))
-		stop_err = __enic_stop(enic->netdev);
+		stop_err = __enic_stop(enic->netdev, false);
 	if (enic_is_sriov_vf_v2(enic))
 		enic_mbox_vf_link_state_reset(enic);
 	if (stop_err || enic_control_dma_unresolved(enic)) {
@@ -2773,9 +3423,8 @@ static void enic_hang_reset(struct enic *enic, bool mailbox_recovery)
 	err = enic_open(enic->netdev);
 	if (err) {
 		if (enic_is_sriov_vf_v2(enic) && enic_has_admin_chan(enic)) {
-			int close_err = enic_admin_channel_close(enic);
+			int close_err = enic_vf_unregister_and_close(enic);
 
-			WRITE_ONCE(enic->vf_registered, false);
 			if (close_err)
 				netdev_warn(enic->netdev,
 					    "Admin close after datapath reopen failure returned: %d\n",
@@ -3674,6 +4323,9 @@ static int enic_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	 * cancel_work_sync()) would otherwise act on an uninitialised work.
 	 */
 	INIT_WORK(&enic->link_notify_work, enic_link_notify_work_handler);
+	spin_lock_init(&enic->vf_admin_mac_lock);
+	INIT_DELAYED_WORK(&enic->vf_admin_mac_work,
+			  enic_vf_admin_mac_work);
 
 	/* V2 VF: open admin channel and register with PF.
 	 * Must happen before register_netdev so the VF is fully
@@ -3705,6 +4357,12 @@ static int enic_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 		}
 		dev_info(dev, "V2 VF registered, VF index %u\n",
 			 READ_ONCE(enic->vf_id));
+		err = enic_vf_admin_mac_refresh(enic);
+		if (err) {
+			dev_err(dev,
+				"MBOX VF admin MAC refresh failed: %d\n", err);
+			goto err_out_admin_close;
+		}
 	}
 
 	netif_set_real_num_tx_queues(netdev, enic->wq_count);
@@ -3831,6 +4489,8 @@ static int enic_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 		dev_err(dev, "Cannot register net device, aborting\n");
 		goto err_out_admin_close;
 	}
+	if (enic_is_sriov_vf_v2(enic))
+		enic_vf_admin_mac_rearm(enic);
 
 	return 0;
 
@@ -3899,11 +4559,15 @@ static void enic_remove(struct pci_dev *pdev)
 		disable_work_sync(&enic->change_mtu_work);
 		rtnl_lock();
 		netif_device_detach(netdev);
+		if (enic_is_sriov_vf_v2(enic))
+			enic_vf_admin_mac_quiesce(enic);
 		rtnl_unlock();
 
 		/* Close the admin channel and unregister from the PF before
 		 * unregister_netdev() to prevent a late PF notification from
-		 * touching a netdev that is being torn down.
+		 * touching a netdev that is being torn down. VF_UNREGISTER is the
+		 * protocol teardown operation: the PF removes all VF-requested
+		 * configuration, including the station address, before replying.
 		 */
 		if (enic_is_sriov_vf_v2(enic)) {
 			if (READ_ONCE(enic->vf_registered)) {
@@ -3924,6 +4588,8 @@ static void enic_remove(struct pci_dev *pdev)
 		 * enic_link_check() scheduled it just as SR-IOV was disabled.
 		 */
 		cancel_work_sync(&enic->link_notify_work);
+		if (enic_is_sriov_vf_v2(enic))
+			enic_vf_admin_mac_purge(enic);
 #ifdef CONFIG_PCI_IOV
 		if (enic_sriov_enabled(enic)) {
 			if (enic->vf_type == ENIC_VF_TYPE_V2)
diff --git a/drivers/net/ethernet/cisco/enic/enic_mbox.c b/drivers/net/ethernet/cisco/enic/enic_mbox.c
index 117f8798f988..7408c56d1e28 100644
--- a/drivers/net/ethernet/cisco/enic/enic_mbox.c
+++ b/drivers/net/ethernet/cisco/enic/enic_mbox.c
@@ -38,6 +38,28 @@ static void enic_mbox_fill_hdr(struct enic *enic, struct enic_mbox_hdr *hdr,
 	hdr->msg_num = cpu_to_le64(msg_num);
 }
 
+static bool enic_mbox_send_allowed(struct enic *enic, u8 msg_type)
+{
+	bool allowed;
+
+	if (!enic->has_admin_channel)
+		return false;
+	if (!READ_ONCE(enic->mbox_send_disabled))
+		return true;
+	if (msg_type != ENIC_MBOX_VF_UNREGISTER_REQUEST)
+		return false;
+
+	/* The teardown caller keeps admin RX live until UNREGISTER returns. */
+	spin_lock_bh(&enic->mbox_state_lock);
+	allowed = READ_ONCE(enic->vf_mbox_reconnect_required) &&
+		  READ_ONCE(enic->vf_registered) &&
+		  READ_ONCE(enic->admin_chan_state) == ENIC_ADMIN_CHAN_LIVE &&
+		  !READ_ONCE(enic->mbox_tx_poisoned);
+	spin_unlock_bh(&enic->mbox_state_lock);
+
+	return allowed;
+}
+
 static int enic_mbox_send_msg_id(struct enic *enic, u8 msg_type,
 				 u16 dst_vnic_id, void *payload,
 				 u16 payload_len, u64 msg_num, bool reuse_msg_num,
@@ -66,7 +88,7 @@ static int enic_mbox_send_msg_id(struct enic *enic, u8 msg_type,
 	 */
 	mutex_lock(&enic->mbox_lock);
 
-	if (!enic->has_admin_channel || READ_ONCE(enic->mbox_send_disabled)) {
+	if (!enic_mbox_send_allowed(enic, msg_type)) {
 		err = -ENODEV;
 		goto unlock;
 	}
@@ -886,6 +908,25 @@ static void enic_mbox_vf_handle_link_state(struct enic *enic, void *payload,
 			       ret_major);
 }
 
+static void enic_mbox_vf_handle_admin_mac(struct enic *enic, void *payload,
+					  u64 msg_num)
+{
+	struct enic_mbox_pf_set_admin_mac_notif_msg *notif = payload;
+	u16 ret_major = 0;
+
+	if (is_multicast_ether_addr(notif->mac_addr)) {
+		netdev_warn(enic->netdev,
+			    "MBOX: rejecting multicast admin MAC %pM\n",
+			    notif->mac_addr);
+		ret_major = ENIC_MBOX_ERR_GENERIC;
+	} else {
+		enic_vf_admin_mac_notify(enic, notif->mac_addr);
+	}
+
+	enic_mbox_vf_queue_ack(enic, ENIC_MBOX_PF_SET_ADMIN_MAC_ACK,
+			       msg_num, ret_major);
+}
+
 void enic_mbox_vf_link_state_reset(struct enic *enic)
 {
 	spin_lock_bh(&enic->vf_link_state_lock);
@@ -1010,6 +1051,17 @@ static void enic_mbox_vf_process_msg(struct enic *enic,
 		enic_mbox_vf_handle_link_state(enic, payload, msg_num);
 		break;
 	}
+	case ENIC_MBOX_PF_SET_ADMIN_MAC_NOTIF: {
+		size_t exp = sizeof(struct enic_mbox_pf_set_admin_mac_notif_msg);
+
+		if (!enic_mbox_vf_payload_ok(enic, hdr->msg_type,
+					     payload_len, exp)) {
+			enic_mbox_vf_malformed_msg(enic, hdr->msg_type, msg_num);
+			return;
+		}
+		enic_mbox_vf_handle_admin_mac(enic, payload, msg_num);
+		break;
+	}
 	case ENIC_MBOX_VF_ADD_DEL_MAC_REPLY:
 		enic_mbox_vf_handle_add_del_mac_reply(enic, payload,
 						      payload_len, msg_num);
diff --git a/drivers/net/ethernet/cisco/enic/enic_mbox.h b/drivers/net/ethernet/cisco/enic/enic_mbox.h
index 5eca3a25671e..6c57df746b71 100644
--- a/drivers/net/ethernet/cisco/enic/enic_mbox.h
+++ b/drivers/net/ethernet/cisco/enic/enic_mbox.h
@@ -91,6 +91,11 @@ struct enic_mbox_pf_link_state_ack_msg {
 };
 
 /* ENIC_MBOX_PF_SET_ADMIN_MAC_NOTIF / _ACK */
+/* For an administrative MAC change on a running registered VF, the PF
+ * installs the nonzero station filter before sending this notification.
+ * A zero address delegates station selection. The VF installs the
+ * station filter on open when consuming initial registration policy.
+ */
 struct enic_mbox_pf_set_admin_mac_notif_msg {
 	u8 mac_addr[ETH_ALEN];
 	__le16 pad;

-- 
2.43.0

