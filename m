Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.142.88
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179587;
	b=YAoWod4LHXFl+Sbwc/RvGPnAd1zEFvHVvT2QRurazU0fmrEIACXeg4OUt1HY/z9E+6OC
	 rdIEmkNFcHbSPYOQYTGD3ko+q25m+R2wcv1O+58ZqhdZ2qW6kk13dCQ/5BuFsPDDG4g0d
	 vcVT9oHV7vacd5folXFEcYPhcs9Tm/NQlXEbeeOsn0ERm+kRNE+UmiugR2XjIpidIZKwa
	 GJSAXz8i+0Gu3qVZayEmnWvfUlaGvNTXE99v7aiO0Zesb5TyoZxe+KwXVBc/uC+DzPsmI
	 29a3OZ4DdJdMzdETv7NYG5mqFYsvRtA78kQyWfh5y9t9+7E+rP5L2fy5TTO079CMoag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179587;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Outbound-Client-TLS:
	 X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=f+Vyxi33DfygN0NE47Q1N0pNSCYedbBN61dZ4SoAiTg=;
	b=xS5YOLVRpzp9QwnzlG3jjlQIb0fIFfI+MQhCgNO0R9VDQB+emo4wnlQMClrF/MPRQO//
	 73DR9dK4qgrTHv9c6t+fxvf8CmTBDEvPkm56Ip3+2/pwFF82FR0IVI534QQ3jQ89c+vCq
	 N2xzNVKK2Z35ctUFMSOhjkP71kow8Ktc3s+yoZBUyVisW10LtqWN5w3E6BF+NKL1wMhVE
	 oNsqlFk/zlw681dl6445XP34xTny9TBTWYRmILa0jvvwE4o2rLc2KF1ApkSXINDUOmO+K
	 l5JUrrxldj2JxIspaTr01XvyKd0Qg0NXxavbz/l1XfyNWxp3pVA4VD4cJBjMXIZrGpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=EJQ9rdii;
	arc=none smtp.remote-ip=173.37.142.88
Received: from alln-iport-1.cisco.com (alln-iport-1.cisco.com [173.37.142.88])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23FE606A680;
	Sun, 13 Dec 2026 16:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C23FE606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=EJQ9rdii
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=25159; q=dns/txt;
  s=iport01; t=1797179585; x=1798389185;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=f+Vyxi33DfygN0NE47Q1N0pNSCYedbBN61dZ4SoAiTg=;
  b=EJQ9rdiiZMx0PNfBjO/jLe39XAo+aDxJzHJRq1LcZ5XCMH4n9jWtvR2O
   E9/qGyzEZNH9ZtrSqMf3XKFMHIWDEl5HKbXB3+sT2o/nLU2xcx4KkWtvL
   fIlqvU96eDA78HsWfclh+5UDWyEdv4yupoffRKsf1j2UykUssyZJCdsLq
   RJpXngWF+kIW27pcQQTmLgNFREdNKU9LiV6KGpeMrj5xjyas4m2e7iupj
   3i+EFj7tEMDMb8JHzB/LAY0XK+fIfYd4YDQmRwo0ez8T+h4d0JfIpSSmD
   vn9qwyzTQZdc0hgh8d6xvxJRWiLeX83C+p2UUe3jMwfZ6ggncS/oI6BCn
   Q==;
X-CSE-ConnectionGUID: 86bv6ygMQyCdUAiPDOUnTQ==
X-CSE-MsgGUID: maM4KLrgTFennQxHSQsnvQ==
X-IPAS-Result: =?us-ascii?q?A0ADAACpxx5r/5UQJK1aGgEBAQEBAQEBAQEDAQEBARIBA?=
 =?us-ascii?q?QEBAgIBAQEBgXwFAQEBAQsBglZ1YENJhFmIG4c4giGRU4xZFIFqDwEBAQ9ED?=
 =?us-ascii?q?QQBAYUFAo4kAiY0CQ4BAgQDAgMBAQEBAQEBAQEBAQEKAQEFAQEBAgEHBYEOE?=
 =?us-ascii?q?4ZPDZATAgEDGgkEUhAlAiYCAkYQBgEJCYMCAYJ0AxEGuF56fzOBAYR+2UuBa?=
 =?us-ascii?q?AEFBhQBgQouAYVzgm4BgXKECjuERCcbgUlEgRWDaoQbBAuDdYJqBIMcEoJWh?=
 =?us-ascii?q?TSSPgk/gQIcA1ksAVUTDQoLBwVjUjMDIAoLEhIYFQIUHRIPBBYyHXAMJxIpF?=
 =?us-ascii?q?y9YGwYFgRxzFAQTgRKBA1uBKyZdASGBBk6BKAIGgkqCAAIBRkEOB0VTCSVDE?=
 =?us-ascii?q?kckIggSCQETGiwKgRo1PAkmPxUMZwgDGgVAAh8IAg0McjkQMBwkLwUXJjwbB?=
 =?us-ascii?q?4EMJx0bFw4CKAYVIQuBCxoFB20HFycCGA1IESw3Bg8ZBD0BbgeVSIIuAVEfA?=
 =?us-ascii?q?QENCBcQFgcVBhoTGBcJLQMjHggVFQoEEwQaAQEBLRwCJ5JXDB0mgnNJjV1rg?=
 =?us-ascii?q?TWfXIQtgWmKPZVVM4QEk2aTCZkII4I2izKVZwYPCQECTYRrgWg8gVkzGggbF?=
 =?us-ascii?q?TuCZxNAGQ+OLhaIc4oqAb8WJzICAQE5AgcCBw4DC5FoAQEDDBcHgVEBAQ?=
IronPort-Data: A9a23:uOrGYKN4h8p4JI3vrR0OlsFynXyQoLVcMsEvi/4bfWQNrUp03zJSn
 GEWXG3SP6nfYmP1KN4nbYuzphgGscfdyt5qGnM5pCpnJ55oRWUpJjg4wmPYZX76whjrFRo/h
 ykmQoCeap1yFjmM/ErF3oHJ9RFUzbuPSqf3FNnKMyVwQR4MYCo6gHqPocZh6mJTqYb/WVLlV
 e/a+ZWFZgb/gmUsaAr41orawP9RlKWq0N8nlgRWicBj5Df2i3QTBZQDEqC9R1OQapVUBOOzW
 9HYx7i/+G7Dlz91Yj9yuu+mGqGiaue60Tmm0hK6aYD76vRxjnBaPpIACRYpQRw/ZwNlMDxG4
 I4lWZSYEW/FN0BX8QgXe0Ew/ypWZcWq9FJbSJSymZT78qHIT5fj66UwBl9oLII9w/dcDVxn9
 MQ0Dw0LUinW0opawJrjIgVtrs0nKM+uOMYUvWttiGiDS/0nWpvEBa7N4Le03h9p2ZsIRqiYP
 pRfMGY+BPjDS0Un1lM/E5sinfyohXnXeDxDo1XTrq0yi4TW5F0qiuSzbouLIbRmQ+1Ql2PEh
 Ubc8FjXDxccDcy/8gOe9GyV07qncSTTHdh6+KeD3vJjnlCW7mAaFhATUVy1vb+/h1LWc8lTJ
 WQa/S8vpqg/6gquQ7HVQBy8pHOBtDYTXN1fF+B84waIooLZ7xucD3oJUhZCZcYguctwQiYlv
 neJmMnsHhRsvaeTRHbb8a2bxRuxJCIcBWwPfykJSU0C+daLiJozkxvPZtVuCqi4ipvyAz6Y6
 zmMoDIzmPYVgNIH2ruT+U3BhXSnpvDhVgc/6wPWdnio4gNweMiuYInAwVza6+tQaYWUVF+Mu
 FAalMWEquMDF5eAkGqKWuplNLWo4euVdT7HjFphA5Q66xyz9HO5O4Nd+jdzIAFuKMlsUTnkf
 EPepytP65JJenind6l6Z8S2EctC8ET7Pd3hUvaRap9FZYJ8MVbduipvfkWXmWvqlSDAjJ0CB
 HtSSu70ZV5yNEit5GPeqzs1uVPz+h0D+A==
IronPort-HdrOrdr: A9a23:z0rJxaploM+k1xWxsuQq04AaV5rdeYIsimQD101hICG9vPbo8/
 xG+8576faUslgssR4b9OxoVJPrfZqYz+8W3WBzB9iftXfd2FdARbsKheDfKn/bak7DH4VmuZ
 uIHZIObeHYPBxWgdn35Q+gH81l4tWWmZrY/Nv2/jNBQR5nbqd44xw8MAaUFUVqWBJLbKBJcq
 Z0nvA3wAaISDAwctmxAGUDUqzoot3Gk4+jXDs9biRXkDVnSViTmcTH+9/y5GZkbw9y
X-Talos-CUID: 9a23:IBYxF27q5FpREPdrJNsspBAeBJ40fVjk3VzcHma5MUpOdbupcArF
X-Talos-MUID: 9a23:6r2WiQvJqPkxSk4kBM2ngThHaORM+auSJk0Ll6wWm/K9LipuAmLI
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,98,1794873600"; 
   d="scan'208";a="932466963"
Received: from alln-l-core-12.cisco.com ([173.36.16.149])
  by alln-iport-1.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 13 Dec 2026 16:32:59 +0000
Received: from [127.0.0.1] (unknown [10.188.114.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by alln-l-core-12.cisco.com (Postfix) with ESMTPS id D92F118000156;
	Sun, 13 Dec 2026 16:32:57 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Sun, 13 Dec 2026 08:32:32 -0800
Subject: [PATCH net-next v7 10/10] enic: configure V2 VF receive mode over
 mailbox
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
Message-Id: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-10-242d103cf9dc@cisco.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797179559; l=26106;
 i=satishkh@cisco.com; h=from:subject:message-id;
 bh=zr9qFjncfUbGmXZbjd8sVAkzfND/ZNOhRV7vFyoQ3AM=;
 b=2Givl+dZ3OQKRWUVdi9ALpkePPMVNUiYCyVx4L2ZABX/8R3qLHv1NOElb/DptalOOyRadImOj
 7V6vJ1d1uoUAN3qBhYa0Qzizy8bFNg/J4S1r9n0IpNilcweswhsBLxc
X-Developer-Key: i=satishkh@cisco.com; a=ed25519;
 pk=4BxbLoCGvHeIMH/PbpiNVx8/2IcTjFvqcr0AD8K6WLY=
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.188.114.96];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.188.114.96, [10.188.114.96]
X-Outbound-Node: alln-l-core-12.cisco.com

V2 VFs cannot program receive filters directly. Add an asynchronous
receive-mode callback that sends unicast and multicast address changes and
packet-filter settings through the VF's one-request-at-a-time mailbox
path.

Complete all phases required for one address-list snapshot before
reporting success from the callback. Retryable errors request the bounded
netdev-core retry path rather than claiming convergence. Process every
stale delete before new adds and reserve capacity for 31 secondary unicast
and 32 multicast entries, because deployed async PFs count the station
address in the same 32-entry unicast table. Install that finite exact-
filter subset even when broad coverage is required or denied, leaving
overflow entries unsynchronized for later convergence.

Use only validated applied packet-filter state when ordering broad-mode
transitions. Enable newly required broad coverage before exact-filter work
and withdraw stale broad coverage before installing its finite
replacement. If a combined transition cannot establish the new broad mode
while an old one must be withdrawn, reconnect so stale acceptance cannot
survive. Log refused broad modes at debug level during open and runtime
updates. Coverage depends on the applied mask reported by the PF.

Track detailed per-address results so idempotent outcomes converge and
stable policy denials alone do not consume the retry budget. The
inspected PFs reject whole requests before applying operations and
report individual operation failures separately. Require fresh
registration after a request-wide -EIO involving DELETE, retiring stale
filters from the previous snapshot. Keep ordinary whole-request ADD-only
rejections on the retry
path. An unrecognized MAC reply status requires fresh registration even
for an ADD-only request. Keep the station address out of both secondary
address lists.

Exclude an all-zero MAC from requested counts and operation collection
before projecting exact-filter occupancy. The PF rejects that address as
INVALID, so reserving capacity for it would crowd out a later valid
address on every update.

The default FDB handler stores link-local group addresses in dev->uc.
Count them against multicast capacity. The PF tracks one filter per MAC,
so count a MAC present in both lists once. Keep the sync reference with
its current list while that list still needs the MAC. If only the other
list still needs it, move the reference. Delete the PF filter after the
last request goes away.

With the existing ADD/DELETE path, a rejected ADD can leave an exact
filter slot free while a later eligible address remains untried. If the
PF also denies broad receive mode, traffic to that address can be
missed. A mocked PF reproduced this limitation. A diagnostic PF also
reproduced it on VIC hardware with the earlier v7 VF. Reproduction with
a supported PF remains pending.

Select the asynchronous netdev operations only for V2 VFs. A failed
internal reopen can leave IFF_UP and VF registration set while the
datapath is closed. Skip that callback without spending its retry
budget. Replay receive mode after a successful internal reopen.

Sashiko reported the link-local FDB and filter capacity findings.
Codex assisted with code, mocked-PF testing and the changelog.

Link: https://lore.kernel.org/r/179648809991.3146.3389639661633696532@kernel.org
Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
 drivers/net/ethernet/cisco/enic/enic.h      |   3 +
 drivers/net/ethernet/cisco/enic/enic_main.c | 556 +++++++++++++++++++++++++++-
 2 files changed, 547 insertions(+), 12 deletions(-)

diff --git a/drivers/net/ethernet/cisco/enic/enic.h b/drivers/net/ethernet/cisco/enic/enic.h
index 61c9251c403b..407653114f72 100644
--- a/drivers/net/ethernet/cisco/enic/enic.h
+++ b/drivers/net/ethernet/cisco/enic/enic.h
@@ -397,6 +397,9 @@ struct enic {
 	 */
 	struct enic_mac_addr *mbox_reply_mac_addrs;
 	u16 mbox_reply_mac_count;
+	u16 vf_pkt_filter_requested;
+	u16 vf_pkt_filter_applied;
+	bool vf_pkt_filter_valid;
 	bool mbox_initialized;
 
 	/* PF: per-VF MBOX state, allocated when SRIOV V2 is enabled */
diff --git a/drivers/net/ethernet/cisco/enic/enic_main.c b/drivers/net/ethernet/cisco/enic/enic_main.c
index 3ec26f9b1231..b031301dc8b9 100644
--- a/drivers/net/ethernet/cisco/enic/enic_main.c
+++ b/drivers/net/ethernet/cisco/enic/enic_main.c
@@ -1048,6 +1048,8 @@ void enic_reset_addr_lists(struct enic *enic)
 	enic->uc_count = 0;
 	enic->flags = 0;
 	netif_addr_unlock_bh(netdev);
+
+	enic->vf_pkt_filter_valid = false;
 }
 
 static int enic_set_mac_addr(struct net_device *netdev, char *addr)
@@ -1669,17 +1671,482 @@ static int enic_set_mac_address(struct net_device *netdev, void *p)
 	return enic_dev_add_station_addr(enic);
 }
 
+static u16 enic_rx_mode_to_pkt_filter(struct net_device *netdev,
+				      unsigned int uc_count,
+				      unsigned int mc_count)
+{
+	u16 flags = CMD_PFILTER_DIRECTED;
+
+	if (netdev->flags & IFF_MULTICAST)
+		flags |= CMD_PFILTER_MULTICAST;
+	if (netdev->flags & IFF_BROADCAST)
+		flags |= CMD_PFILTER_BROADCAST;
+	if ((netdev->flags & IFF_PROMISC) ||
+	    uc_count > ENIC_UNICAST_PERFECT_FILTERS)
+		flags |= CMD_PFILTER_PROMISCUOUS;
+	if ((netdev->flags & IFF_ALLMULTI) ||
+	    mc_count > ENIC_MULTICAST_PERFECT_FILTERS)
+		flags |= CMD_PFILTER_ALL_MULTICAST;
+
+	return flags;
+}
+
+/* Deployed async PFs count the station MAC in the 32-entry UC table. */
+static bool enic_vf_uc_needs_promisc(unsigned int uc_count)
+{
+	return uc_count > ENIC_UNICAST_PERFECT_FILTERS - 1;
+}
+
+static int enic_vf_set_pkt_filter(struct enic *enic, u16 flags,
+				  u16 *applied_flags)
+{
+	u16 applied;
+	int err;
+
+	/* The PF can change trust policy independently and thereby withdraw
+	 * broad modes. Always refresh those requests so the returned applied
+	 * flags remain authoritative. The other modes are not trust-gated and
+	 * can be reused for ordinary address-list churn.
+	 */
+	if (!(flags & (CMD_PFILTER_PROMISCUOUS |
+		       CMD_PFILTER_ALL_MULTICAST)) &&
+	    enic->vf_pkt_filter_valid &&
+	    enic->vf_pkt_filter_requested == flags) {
+		if (applied_flags)
+			*applied_flags = enic->vf_pkt_filter_applied;
+		return 0;
+	}
+
+	err = enic_mbox_vf_set_pkt_filter(enic,
+					  !!(flags & CMD_PFILTER_DIRECTED),
+					  !!(flags & CMD_PFILTER_MULTICAST),
+					  !!(flags & CMD_PFILTER_BROADCAST),
+					  !!(flags & CMD_PFILTER_PROMISCUOUS),
+					  !!(flags & CMD_PFILTER_ALL_MULTICAST),
+					  &applied);
+	if (err)
+		return err;
+
+	enic->vf_pkt_filter_requested = flags;
+	enic->vf_pkt_filter_applied = applied;
+	enic->vf_pkt_filter_valid = true;
+	if (applied_flags)
+		*applied_flags = applied;
+
+	return 0;
+}
+
+static void enic_vf_report_pkt_filter_denial(struct net_device *netdev,
+					     u16 requested, u16 applied)
+{
+	if ((requested & CMD_PFILTER_PROMISCUOUS) &&
+	    !(applied & CMD_PFILTER_PROMISCUOUS))
+		netdev_dbg(netdev, "PF policy denied promiscuous receive mode\n");
+	if ((requested & CMD_PFILTER_ALL_MULTICAST) &&
+	    !(applied & CMD_PFILTER_ALL_MULTICAST))
+		netdev_dbg(netdev,
+			   "PF policy denied all-multicast receive mode\n");
+}
+
+struct enic_vf_mac_op {
+	struct netdev_hw_addr *ha;
+	unsigned int *filter_count;
+};
+
+static bool
+enic_vf_secondary_addr_valid(const struct enic *enic,
+			     const struct netdev_hw_addr *ha)
+{
+	u8 type = is_multicast_ether_addr(ha->addr) ?
+		  NETDEV_HW_ADDR_T_MULTICAST : NETDEV_HW_ADDR_T_UNICAST;
+
+	/* The default FDB handler can put link-local group MACs in dev->uc. */
+	return (ha->type == type ||
+		(ha->type == NETDEV_HW_ADDR_T_UNICAST &&
+		 is_link_local_ether_addr(ha->addr))) &&
+	       !is_zero_ether_addr(ha->addr) &&
+	       !(enic->vf_station_addr_valid &&
+		 ether_addr_equal(ha->addr, enic->vf_station_addr));
+}
+
+static bool enic_vf_addr_wanted(const struct netdev_hw_addr *ha)
+{
+	return ha && ha->refcount > ha->sync_cnt;
+}
+
+static struct netdev_hw_addr *
+enic_vf_link_local_peer(const struct netdev_hw_addr_list *other,
+			const struct netdev_hw_addr *ha)
+{
+	struct netdev_hw_addr *peer;
+
+	/* Only link-local group MACs can come from both lists. */
+	if (is_link_local_ether_addr(ha->addr))
+		netdev_hw_addr_list_for_each(peer, other)
+			if (ether_addr_equal(peer->addr, ha->addr))
+				return peer;
+
+	return NULL;
+}
+
+static void enic_vf_count_addrs(const struct enic *enic,
+				const struct netdev_hw_addr_list *uc,
+				const struct netdev_hw_addr_list *mc,
+				unsigned int *uc_count, unsigned int *mc_count)
+{
+	const struct netdev_hw_addr *ha;
+
+	*uc_count = 0;
+	*mc_count = 0;
+	netdev_hw_addr_list_for_each(ha, mc)
+		if (enic_vf_addr_wanted(ha) &&
+		    enic_vf_secondary_addr_valid(enic, ha))
+			(*mc_count)++;
+
+	netdev_hw_addr_list_for_each(ha, uc) {
+		if (!enic_vf_addr_wanted(ha) ||
+		    !enic_vf_secondary_addr_valid(enic, ha))
+			continue;
+		if (!is_multicast_ether_addr(ha->addr))
+			(*uc_count)++;
+		else if (!enic_vf_addr_wanted(enic_vf_link_local_peer(mc, ha)))
+			(*mc_count)++;
+	}
+}
+
+static int enic_vf_collect_mac_ops(struct enic *enic,
+				   struct netdev_hw_addr_list *list,
+				   const struct netdev_hw_addr_list *other,
+				   bool add, unsigned int *projected_uc,
+				   unsigned int *projected_mc,
+				   struct enic_mac_addr *macs,
+				   struct enic_vf_mac_op *ops,
+				   u16 *num_ops)
+{
+	struct netdev_hw_addr *ha;
+	u16 pos = *num_ops;
+
+	netdev_hw_addr_list_for_each(ha, list) {
+		struct netdev_hw_addr *peer;
+		unsigned int *projected, *count;
+		unsigned int limit;
+
+		if (!enic_vf_secondary_addr_valid(enic, ha))
+			continue;
+		if (is_multicast_ether_addr(ha->addr)) {
+			projected = projected_mc;
+			count = &enic->mc_count;
+			limit = ENIC_MULTICAST_PERFECT_FILTERS;
+		} else {
+			projected = projected_uc;
+			count = &enic->uc_count;
+			limit = ENIC_UNICAST_PERFECT_FILTERS - 1;
+		}
+		peer = enic_vf_link_local_peer(other, ha);
+		if (add) {
+			if (ha->sync_cnt || !enic_vf_addr_wanted(ha) ||
+			    *projected >= limit)
+				continue;
+			/* Keep the owner, or prefer dev->mc. */
+			if (peer && (peer->sync_cnt ||
+				     (ha->type == NETDEV_HW_ADDR_T_UNICAST &&
+				      enic_vf_addr_wanted(peer))))
+				continue;
+		} else {
+			if (!ha->sync_cnt || enic_vf_addr_wanted(ha))
+				continue;
+			if (enic_vf_addr_wanted(peer)) {
+				/* Transfer this filter's sync reference. */
+				ha->sync_cnt--;
+				ha->refcount--;
+				peer->sync_cnt++;
+				peer->refcount++;
+				continue;
+			}
+			WARN_ON_ONCE(!*projected);
+		}
+		if (pos == ENIC_MBOX_MAX_MAC_OPS)
+			return -E2BIG;
+
+		ether_addr_copy(macs[pos].addr, ha->addr);
+		macs[pos].flags = add ?
+			cpu_to_le16(ENIC_MAC_ADDR_FLAG_ADD) : 0;
+		ops[pos].ha = ha;
+		ops[pos].filter_count = count;
+		pos++;
+		if (add)
+			(*projected)++;
+		else if (*projected)
+			(*projected)--;
+	}
+
+	*num_ops = pos;
+	return 0;
+}
+
+static int enic_vf_sync_mac_filters(struct enic *enic,
+				    struct netdev_hw_addr_list *uc,
+				    struct netdev_hw_addr_list *mc)
+{
+	unsigned int projected_mc = enic->mc_count;
+	unsigned int projected_uc = enic->uc_count;
+	struct enic_vf_mac_op *ops;
+	struct enic_mac_addr *macs;
+	bool permanent_add = false;
+	bool retryable_add = false;
+	bool has_delete = false;
+	bool reconnect = false;
+	u16 num_ops = 0;
+	unsigned int i;
+	int err = 0;
+
+	/* A class can contribute at most its installed perfect filters as
+	 * deletes and its finite perfect-filter limit as adds. Keep the wire
+	 * batch large enough for both classes so an update always fits in one
+	 * transaction and -E2BIG remains only a defensive state-corruption
+	 * check.
+	 */
+	BUILD_BUG_ON(ENIC_MBOX_MAX_MAC_OPS <
+		     2 * (ENIC_UNICAST_PERFECT_FILTERS - 1 +
+			  ENIC_MULTICAST_PERFECT_FILTERS));
+
+	macs = kcalloc(ENIC_MBOX_MAX_MAC_OPS, sizeof(*macs), GFP_KERNEL);
+	if (!macs)
+		return -ENOMEM;
+	ops = kcalloc(ENIC_MBOX_MAX_MAC_OPS, sizeof(*ops), GFP_KERNEL);
+	if (!ops) {
+		err = -ENOMEM;
+		goto free_macs;
+	}
+
+	/* Collect all stale deletes before any add. Projected occupancy reserves
+	 * only replies which could fit after those deletes; actual counts change
+	 * below only for successful per-operation results.
+	 */
+	err = enic_vf_collect_mac_ops(enic, uc, mc, false,
+				      &projected_uc, &projected_mc,
+				      macs, ops, &num_ops);
+	if (err)
+		goto free_ops;
+	err = enic_vf_collect_mac_ops(enic, mc, uc, false,
+				      &projected_uc, &projected_mc,
+				      macs, ops, &num_ops);
+	if (err)
+		goto free_ops;
+	has_delete = num_ops != 0;
+
+	err = enic_vf_collect_mac_ops(enic, uc, mc, true,
+				      &projected_uc, &projected_mc,
+				      macs, ops, &num_ops);
+	if (err)
+		goto free_ops;
+	err = enic_vf_collect_mac_ops(enic, mc, uc, true,
+				      &projected_uc, &projected_mc,
+				      macs, ops, &num_ops);
+	if (err || !num_ops)
+		goto free_ops;
+
+	/* Keep exact-filter operations in one MAC request. Packet-filter mode
+	 * transitions may issue separate requests in the same callback.
+	 */
+	err = enic_mbox_vf_add_del_macs(enic, macs, num_ops);
+	if (err) {
+		/* A rejected DELETE can leave a stale filter installed. Fresh
+		 * registration retires it. Ordinary ADD-only rejections retry.
+		 * Reply validation has already requested reconnect for an
+		 * unrecognized status, including for ADD-only requests.
+		 */
+		if (err == -EIO && has_delete &&
+		    !READ_ONCE(enic->mbox_tx_poisoned) &&
+		    !READ_ONCE(enic->vf_mbox_reconnect_required))
+			enic_mbox_vf_require_reconnect(enic);
+		goto free_ops;
+	}
+
+	for (i = 0; i < num_ops; i++) {
+		u16 flags = le16_to_cpu(macs[i].flags);
+		bool add = flags & ENIC_MAC_ADDR_FLAG_ADD;
+
+		if (flags & ENIC_MAC_ADDR_FLAG_SKIPPED) {
+			if (add)
+				retryable_add = true;
+			else
+				reconnect = true;
+			continue;
+		}
+		if (flags & ENIC_MAC_ADDR_FLAG_PERMANENT_MASK) {
+			if (add)
+				permanent_add = true;
+			else
+				reconnect = true;
+			continue;
+		}
+
+		if (add) {
+			ops[i].ha->sync_cnt++;
+			ops[i].ha->refcount++;
+			(*ops[i].filter_count)++;
+		} else {
+			ops[i].ha->sync_cnt--;
+			ops[i].ha->refcount--;
+			if (WARN_ON_ONCE(!*ops[i].filter_count))
+				err = -EIO;
+			else
+				(*ops[i].filter_count)--;
+		}
+	}
+
+	/* A failed DELETE can leave hardware accepting an address no longer in
+	 * the requested list.  Registration is the fail-closed cleanup boundary.
+	 * A skipped ADD changes no acceptance state and can use the bounded core
+	 * retry path.  Permanent ADD denials remain stable policy results.
+	 */
+	if (reconnect) {
+		enic_mbox_vf_require_reconnect(enic);
+		err = -EIO;
+	} else if (err != -EIO) {
+		/* Do not let a retryable or permanently-denied ADD overwrite an
+		 * installed-filter counter inconsistency (-EIO) detected above.
+		 */
+		if (retryable_add)
+			err = -EAGAIN;
+		else if (permanent_add)
+			err = -EACCES;
+	}
+
+free_ops:
+	kfree(ops);
+free_macs:
+	kfree(macs);
+	return err;
+}
+
+static int enic_set_vf_rx_mode(struct net_device *netdev,
+			       struct netdev_hw_addr_list *uc,
+			       struct netdev_hw_addr_list *mc)
+{
+	struct enic *enic = netdev_priv(netdev);
+	unsigned int uc_count, mc_count;
+	u16 flags;
+	u16 broad_modes = CMD_PFILTER_PROMISCUOUS |
+			  CMD_PFILTER_ALL_MULTICAST;
+	bool target_filter_updated = false;
+	bool broad_enable_needed;
+	bool broad_withdrawal;
+	u16 prefilter_flags;
+	bool filter_needed;
+	u16 applied_broad;
+	u16 applied_flags;
+	int err;
+
+	/* IFF_UP can survive a failed internal reopen. The next successful
+	 * open will replay receive mode after the datapath is ready.
+	 */
+	if (!READ_ONCE(enic->datapath_open))
+		return 0;
+
+	if (!READ_ONCE(enic->vf_registered))
+		return -ENODEV;
+
+	enic_vf_count_addrs(enic, uc, mc, &uc_count, &mc_count);
+	flags = enic_rx_mode_to_pkt_filter(netdev, uc_count, mc_count);
+	if (enic_vf_uc_needs_promisc(uc_count))
+		flags |= CMD_PFILTER_PROMISCUOUS;
+
+	filter_needed = !enic->vf_pkt_filter_valid ||
+			 enic->vf_pkt_filter_requested != flags ||
+			 (flags & broad_modes);
+	applied_broad = enic->vf_pkt_filter_valid ?
+		enic->vf_pkt_filter_applied & broad_modes : 0;
+	broad_enable_needed = flags & broad_modes & ~applied_broad;
+	broad_withdrawal = applied_broad & ~flags;
+	if (broad_enable_needed) {
+		/* Establish newly required broad coverage before an independent
+		 * exact-address rejection can block it. Retain currently applied
+		 * broad modes while establishing the newly required modes.
+		 */
+		prefilter_flags = flags;
+		prefilter_flags |= applied_broad;
+		err = enic_vf_set_pkt_filter(enic, prefilter_flags,
+					     &applied_flags);
+		if (err) {
+			/* A combined transition retains the old applied broad mode
+			 * until the new one is established. If that request fails, the
+			 * stale mode may remain active outside the requested policy.
+			 */
+			if (broad_withdrawal &&
+			    !READ_ONCE(enic->mbox_tx_poisoned) &&
+			    !READ_ONCE(enic->vf_mbox_reconnect_required))
+				enic_mbox_vf_require_reconnect(enic);
+			return err;
+		}
+		target_filter_updated = prefilter_flags == flags;
+		enic_vf_report_pkt_filter_denial(netdev, flags, applied_flags);
+	}
+
+	if (broad_withdrawal) {
+		/* Withdraw stale broad acceptance before installing its finite
+		 * replacement. Complete both phases in this callback so a synchronous
+		 * receive-mode operation cannot return between them.
+		 */
+		err = enic_vf_set_pkt_filter(enic, flags, &applied_flags);
+		if (err) {
+			/* The previously applied broad mode may still be active.  Do
+			 * not rely on the core's bounded retry budget to narrow it.
+			 * Fresh registration is the fail-closed policy boundary.  A
+			 * local send timeout is already terminal and cannot use ordinary
+			 * reconnect recovery.
+			 */
+			if (!READ_ONCE(enic->mbox_tx_poisoned) &&
+			    !READ_ONCE(enic->vf_mbox_reconnect_required))
+				enic_mbox_vf_require_reconnect(enic);
+			return err;
+		}
+		target_filter_updated = true;
+		enic_vf_report_pkt_filter_denial(netdev, flags, applied_flags);
+	}
+
+	/* Install and retain the finite exact-filter subset even for an
+	 * overflowing class. Broad mode covers the remaining addresses when PF
+	 * policy permits it. Deletes are applied first so later updates can fill
+	 * newly available exact-filter slots.
+	 */
+	err = enic_vf_sync_mac_filters(enic, uc, mc);
+	if (err == -EACCES) {
+		/* Do not spend the core retry budget repeating an exact operation
+		 * that the PF rejected permanently. Finish any independent packet
+		 * policy change below before returning success.
+		 */
+		err = 0;
+	}
+	if (err)
+		return err;
+
+	if (!target_filter_updated && filter_needed) {
+		err = enic_vf_set_pkt_filter(enic, flags, &applied_flags);
+		if (err)
+			return err;
+	} else if (!target_filter_updated) {
+		applied_flags = enic->vf_pkt_filter_applied;
+	}
+
+	enic_vf_report_pkt_filter_denial(netdev, flags, applied_flags);
+
+	return 0;
+}
+
 /* netif_tx_lock held, BHs disabled */
 static void enic_set_rx_mode(struct net_device *netdev)
 {
 	struct enic *enic = netdev_priv(netdev);
-	int directed = 1;
-	int multicast = (netdev->flags & IFF_MULTICAST) ? 1 : 0;
-	int broadcast = (netdev->flags & IFF_BROADCAST) ? 1 : 0;
-	int promisc = (netdev->flags & IFF_PROMISC) ||
-		netdev_uc_count(netdev) > ENIC_UNICAST_PERFECT_FILTERS;
-	int allmulti = (netdev->flags & IFF_ALLMULTI) ||
-		netdev_mc_count(netdev) > ENIC_MULTICAST_PERFECT_FILTERS;
+	u16 filter_flags = enic_rx_mode_to_pkt_filter(netdev,
+					       netdev_uc_count(netdev),
+					       netdev_mc_count(netdev));
+	int directed = !!(filter_flags & CMD_PFILTER_DIRECTED);
+	int multicast = !!(filter_flags & CMD_PFILTER_MULTICAST);
+	int broadcast = !!(filter_flags & CMD_PFILTER_BROADCAST);
+	int promisc = !!(filter_flags & CMD_PFILTER_PROMISCUOUS);
+	int allmulti = !!(filter_flags & CMD_PFILTER_ALL_MULTICAST);
 	unsigned int flags = netdev->flags |
 		(allmulti ? IFF_ALLMULTI : 0) |
 		(promisc ? IFF_PROMISC : 0);
@@ -2292,9 +2759,13 @@ static int enic_open(struct net_device *netdev)
 {
 	struct enic *enic = netdev_priv(netdev);
 	bool vf_mac_added = false;
+	unsigned int vf_mc_count;
+	unsigned int vf_uc_count;
 	bool clear_cqs = false;
-	unsigned int i;
+	u16 vf_filter_applied;
+	u16 vf_filter_flags;
 	int stop_err = 0;
+	unsigned int i;
 	int err, ret;
 	unsigned int max_pkt_len = netdev->mtu + VLAN_ETH_HLEN;
 	struct page_pool_params pp_params = {
@@ -2391,7 +2862,6 @@ static int enic_open(struct net_device *netdev)
 
 	if (!enic_is_dynamic(enic) && !enic_is_sriov_vf(enic))
 		enic_dev_add_station_addr(enic);
-
 	if (enic_is_sriov_vf_v2(enic)) {
 		bool admin_mac_pending;
 
@@ -2429,9 +2899,31 @@ static int enic_open(struct net_device *netdev)
 		enic_vf_station_addr_set(enic, netdev->dev_addr);
 		enic_vf_station_sync_reset(enic);
 		vf_mac_added = true;
+
+		netif_addr_lock_bh(netdev);
+		enic_vf_count_addrs(enic, &netdev->uc, &netdev->mc,
+				    &vf_uc_count, &vf_mc_count);
+		netif_addr_unlock_bh(netdev);
+
+		vf_filter_flags = enic_rx_mode_to_pkt_filter(netdev,
+							     vf_uc_count,
+							     vf_mc_count);
+		if (enic_vf_uc_needs_promisc(vf_uc_count))
+			vf_filter_flags |= CMD_PFILTER_PROMISCUOUS;
+		err = enic_vf_set_pkt_filter(enic, vf_filter_flags,
+					     &vf_filter_applied);
+		if (err) {
+			netdev_err(netdev,
+				   "Failed to configure VF packet filter: %d\n",
+				   err);
+			goto err_out_disable_wq;
+		}
+		enic_vf_report_pkt_filter_denial(netdev, vf_filter_flags,
+						 vf_filter_applied);
 	}
 
-	enic_set_rx_mode(netdev);
+	if (!enic_is_sriov_vf_v2(enic))
+		enic_set_rx_mode(netdev);
 
 	netif_tx_wake_all_queues(netdev);
 
@@ -2635,6 +3127,7 @@ static int enic_stop(struct net_device *netdev)
 
 static int _enic_change_mtu(struct net_device *netdev, int new_mtu)
 {
+	struct enic *enic = netdev_priv(netdev);
 	bool running = netif_running(netdev);
 	int err = 0;
 
@@ -2651,6 +3144,8 @@ static int _enic_change_mtu(struct net_device *netdev, int new_mtu)
 		err = enic_open(netdev);
 		if (err)
 			return err;
+		if (enic_is_sriov_vf_v2(enic))
+			netif_rx_mode_schedule_update(netdev);
 	}
 
 	return 0;
@@ -3300,6 +3795,12 @@ static void enic_reset(struct work_struct *work)
 		netdev_err(enic->netdev,
 			   "Failed to reopen datapath after reset: %d\n", err);
 		goto reset_out;
+	} else if (enic_is_sriov_vf_v2(enic)) {
+		/* Internal reset bypasses __dev_open(), which normally schedules the
+		 * asynchronous receive-mode upload after ndo_open. Schedule an update
+		 * after enic_reset_addr_lists() marked the lists unsynchronized.
+		 */
+		netif_rx_mode_schedule_update(enic->netdev);
 	}
 
 	/* A PF reopens its admin channel after the datapath and re-pushes link
@@ -3433,6 +3934,8 @@ static void enic_hang_reset(struct enic *enic, bool mailbox_recovery)
 		netdev_err(enic->netdev,
 			   "Failed to reopen datapath after hang reset: %d\n", err);
 		goto hang_reset_out;
+	} else if (enic_is_sriov_vf_v2(enic)) {
+		netif_rx_mode_schedule_update(enic->netdev);
 	}
 
 	/* A PF reopens its admin channel after the datapath and re-pushes link
@@ -3715,6 +4218,30 @@ static const struct net_device_ops enic_netdev_dynamic_ops = {
 	.ndo_features_check	= enic_features_check,
 };
 
+static const struct net_device_ops enic_netdev_vf_v2_ops = {
+	.ndo_open		= enic_open,
+	.ndo_stop		= enic_stop,
+	.ndo_start_xmit		= enic_hard_start_xmit,
+	.ndo_get_stats64	= enic_get_stats,
+	.ndo_validate_addr	= eth_validate_addr,
+	.ndo_set_rx_mode_async	= enic_set_vf_rx_mode,
+	.ndo_set_mac_address	= enic_set_mac_address_dynamic,
+	.ndo_change_mtu		= enic_change_mtu,
+	.ndo_vlan_rx_add_vid	= enic_vlan_rx_add_vid,
+	.ndo_vlan_rx_kill_vid	= enic_vlan_rx_kill_vid,
+	.ndo_tx_timeout		= enic_tx_timeout,
+	.ndo_set_vf_port	= enic_set_vf_port,
+	.ndo_get_vf_port	= enic_get_vf_port,
+	.ndo_set_vf_mac		= enic_set_vf_mac,
+#ifdef CONFIG_NET_POLL_CONTROLLER
+	.ndo_poll_controller	= enic_poll_controller,
+#endif
+#ifdef CONFIG_RFS_ACCEL
+	.ndo_rx_flow_steer	= enic_rx_flow_steer,
+#endif
+	.ndo_features_check	= enic_features_check,
+};
+
 static const struct net_device_ops enic_netdev_ops = {
 	.ndo_open		= enic_open,
 	.ndo_stop		= enic_stop,
@@ -4399,7 +4926,9 @@ static int enic_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	 */
 	enic->rx_coalesce_usecs = enic->tx_coalesce_usecs;
 
-	if (enic_is_dynamic(enic) || enic_is_sriov_vf(enic))
+	if (enic_is_sriov_vf_v2(enic))
+		netdev->netdev_ops = &enic_netdev_vf_v2_ops;
+	else if (enic_is_dynamic(enic) || enic_is_sriov_vf(enic))
 		netdev->netdev_ops = &enic_netdev_dynamic_ops;
 	else
 		netdev->netdev_ops = &enic_netdev_ops;
@@ -4565,9 +5094,12 @@ static void enic_remove(struct pci_dev *pdev)
 
 		/* Close the admin channel and unregister from the PF before
 		 * unregister_netdev() to prevent a late PF notification from
-		 * touching a netdev that is being torn down. VF_UNREGISTER is the
+		 * touching a netdev that is being torn down.  VF_UNREGISTER is the
 		 * protocol teardown operation: the PF removes all VF-requested
 		 * configuration, including the station address, before replying.
+		 * Detach first while holding RTNL so any running asynchronous
+		 * receive-mode update has completed and queued updates cannot enter
+		 * the mailbox callback.
 		 */
 		if (enic_is_sriov_vf_v2(enic)) {
 			if (READ_ONCE(enic->vf_registered)) {

-- 
2.43.0

