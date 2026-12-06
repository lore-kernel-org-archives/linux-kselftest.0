Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598321;
	b=GTiq7b4F3zmZKG4IFRjLUVa1XJLAg4aqHQeUJqyLqZlQOv45ddfsQQUZMlOVynBm3+3q
	 0g76tL7taQJr+T4L9Hd3yJ2i+/lVPFLdb8H8EgQlb6F2dnXgGTqWMbFGaybIjckb5mMj+
	 KZ7MWKWl13NgBu/qyZdZqiU+4ecgCkqMSZnIwJS/5X3xnI1Ud7P0krP+bM0m6CwIjF9yM
	 gHozyGMPN5TzR8Mf68C1w3xjeqzEyI8eLmxWIKe3emXB12iPpdLPamSNPoFjaGEGoDCDj
	 mu7CMAgv/smsdKEOelwQe1T+WIzes4RncD/tdFEh610L5Z+/BIFFrshl1yiAt4T2/8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uxY1SnhWCjewUrqFDraIqBqzQXsVyGwk1c93BS8Pqy4=;
	b=DEjZ7icZ6xasgDshiBFbtLVo4rWJjq3YJu2hNEL1kIfi++3fyS9gtNZdIJfO2LMh/Ofl
	 8lleEnX+lmk9SSsM3qbcWbgN8SAdzCq0O8wkv5ORtnty1tbafqZDigKII4xDWKGmqxsaE
	 e8v1Dg+1+oCX8eHdkrjkv37S1Bq/dV308sZ46WY5K/uJuQtkphTrMns+jkvUtRhAtpVeK
	 468jn7+SE5stpSt9dx8zJkyCtnqDmt5d6Ufi5a+qXY5/5jttgk1Nu86zaQ7QIWFQNAnOT
	 TSESuO9ZT0rt5jVoGgMG6rFTJLD3nMmrq+TWsEVeiyvnMi9bPQ3DfxsQ2Zuas45Z/MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=dYjhwXwI;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C7660A3810
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 23:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96C7660A3810
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=dYjhwXwI
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5273da69b9so307656366b.0
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 15:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598319; x=1797203119; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uxY1SnhWCjewUrqFDraIqBqzQXsVyGwk1c93BS8Pqy4=;
        b=dYjhwXwIQCFRKDU0qsom65EqDqmDqAJSUUmZwcNHYJpShIYgUYhoF0Eq2+L8Vi0jBQ
         SyM5Fpkax3m3AQ5qg7Q4jTEpincrVjfX8u8nBQ9/OTU0JkXzn3tSeZ+oC7UVI0zgmbsG
         97nFE3lDbSKlv2EnjUjMmB+/inBv+Zj7ap4TrjvHCx2nw0CQhdYgiohXzOY2efPPJynY
         Ra217BYC/opBeeFRqoj84Y6Gjk7rlJ/reCfYVDsfn62q8knP4N8y4QPmECbrKawsZ9fB
         m14wpITKaxLKoV8gI+dAvZBCjvUAKKj7RAiJggBVjSTm5ztj4bLtVoWUY+1DRcXl1sAG
         2VWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598319; x=1797203119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uxY1SnhWCjewUrqFDraIqBqzQXsVyGwk1c93BS8Pqy4=;
        b=K34logIhceMAh/CLa0qQoQyhKJXY0F63Ipdd0RM0vParlL6xWsrYHc9ViaXfYyzj9B
         BWay5Nzutd3yyvSv8D78JPCPS/O/rsqUppJ6pu17yBcXPxflX8I2BLKM5ak+8YFtsD0F
         OH5VyxOdv3PAGSTjNo6r8/6pliFvXsepJcl64LiPud++xLB+0BWwWVh3EjXtxIsKDhoj
         0RdF/RgAIsLAmw1OnYiSJQwMO20aCr50YdN96q05LrzfKVkQxwjwMY0ptNSr6jOdFfVe
         jbP8GG4YhNsmOPwGHkTmpRjQ5CSN/yu6OwrZ8Q0EbOvQ83sFZKWrfZLATX+MNCMvD8P1
         MRdA==
X-Forwarded-Encrypted: i=1; AL+hErHuP0IJHNGozT+2BrwB9mF9+lLbaWo/irgk/yTO4TZsQOoSDt8t5mlsqITLtEQh+yRlNUYO4i4o/Ux3NKl2tzA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WBGM8FuxKaEqshSCSKOJYHD2YWKao0hAci+gO7dd+loeCGeBZ
	SOq37p1G5Tt5yD7tnBpuxc2WGtCqugnn/zAadHJXWAzI94tMKrKrFMmiU5WZIvZMcw==
X-Gm-Gg: AZFdTZeixdSwhAMXKA6iYBOnQgRnDnhPos/r2rdildbxcPRG8GGrP0JafLiNwelT9v/
	AhLQLvaGNuGlQZ01F5npT6HNRQWz1uBxZ0mzpU5dFGNfOdHklRUgU+c767+PFZrZ5v/f8QGdugu
	JewYdEteKscC1cMcVngCnaO1kaArv36W67ugWucfVLLCTw5lzH3XZlEinh4Pe3B628sKmncb7Rl
	B+sq+BW94/psmzkbhpl2obJ+9U7ddUT9zlbmDwzqdVsOxGf+h0Rv6kxBM+bfWrd63tRtmcFqoCK
	54aQoBe2O4lDv6Ivtce5doWGLzbFTw6WRoYoutsmR3WZNOFYzQ1poylkviklCuOsrha0/+0MB4h
	iIYJ4WiPqLpDpDw23IaxHWkJ0HJufGMpM8VclryX+nqAF3R2DRvPZN/J+O9G316pf59kHQlnzNn
	jwCgVN0RWxdhigymUyI8yS1eOM46kM/VC97qk0AZg2Y+o+RG7B6iQqxWiRetIb5XXtO3Ei9wzWu
	oukEqsLpDVSVgQ3ulX4aE+vXhGTXMShkroCaSFhCG3ZdxHdMI/OmvvvIOaGEhrUY+Pyk7F04xwQ
	TiuJrDgsvBzQ97XTHwKT3PoH0LHrnNKIPtVk1a/m6fAfx7xhGMN6ZnMQsZVFkVgbzkz7YTkAO8o
	IedBeZe44noZW8SPpf665Os8nuKZ2GSfay3i53UmVB19OCP6/e42iMxvi2CGxnTY/g1UzXsUv61
	EAHIb2mgDebIsPr+hxqA9sSc/a2Py2JkPt42naiQDtA9tiALGDTse1HuLRNc8iapPH0cUh6TnCE
	WT2Z82rnCxp3+8C95AjmerC35v9UCE2eCr7BYONGKYM0XGbvfdCqImDhVR8KM8st958/B7mvOhD
	p0V3JTeg6i038Hoip/wQF6o2Qu5QloKmPcsQgTWj9lU=
X-Received: by 2002:a17:907:8e08:b0:c55:5db6:a65d with SMTP id a640c23a62f3a-c555db6a796mr91086866b.41.1796598319050;
        Sun, 06 Dec 2026 15:05:19 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b724esm369946266b.42.2026.12.06.15.05.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:05:17 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Felix Fietkau <nbd@nbd.name>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf v2 1/4] netfilter: flowtable: leave the untagged pvid of a bridge port out of the flow
Date: Mon,  7 Dec 2026 00:05:13 +0100
Message-ID: <20261206230517.631458-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230517.631458-1-julius@bairaktaris.de>
References: <20261206230517.631458-1-julius@bairaktaris.de>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On a router whose LAN is a VLAN-filtering bridge over switch ports, with
the ports untagged members of the bridge VLAN and the address on a VLAN
device of the bridge, the software flowtable does not work for the LAN:
on switches that deliver such frames untagged, packets from the LAN
never match the flow, and packets towards the LAN leave the port tagged.

When the switch offloads the bridge VLAN, the forward path reports such
a port as DEV_PATH_BR_VLAN_UNTAG_HW. The flow keeps the VLAN in the tuple
that enters on the port, for a switch that adds the tag towards the CPU,
and the transmit path pushes it again. Whether the tag reaches the stack
depends on the switch: mt7530 and b53 have the DSA core remove it,
gswip, bcm_sf2, ksz9477 and sja1105 keep it.

Handle DEV_PATH_BR_VLAN_UNTAG_HW like DEV_PATH_BR_VLAN_UNTAG, and leave
the PVID of a VLAN-filtering bridge port out of the lookup when the port
sends it untagged and the frame carries it: the bridge puts an untagged
frame and one tagged with the PVID into the same VLAN. Offload only a
VLAN that is the untagged PVID of the port, since an untagged frame from
the port belongs to the PVID and must not match the flow of another
VLAN. The hardware rule does not change, since nf_flow_rule_match() and
nf_flow_rule_route_common() already left this VLAN out.

Leaving the VLAN out only for DSA ports does not work: the DSA core
removes the tag only for drivers that set untag_vlan_aware_bridge_pvid,
and the other drivers that tag the PVID towards the CPU would stop
matching. The bridge is asked only for a frame that carries a tag and
arrives on a bridge port.

The flowtable now asks the bridge for the port's VLAN, so it depends on
BRIDGE || BRIDGE=n, as DSA does, and loading it loads the bridge module
when that is built with VLAN filtering.

Fixes: 26267bf9bb57 ("netfilter: flowtable: bridge vlan hardware offload and switchdev")
Fixes: c653d5a78f34 ("netfilter: flowtable: inline vlan encapsulation in xmit path")
Link: https://github.com/openwrt/openwrt/issues/27001
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/netfilter/Kconfig              |  1 +
 net/netfilter/nf_flow_table_ip.c   | 41 +++++++++++++++++++++++++++---
 net/netfilter/nf_flow_table_path.c | 29 ++++++++++++++++-----
 3 files changed, 61 insertions(+), 10 deletions(-)

diff --git a/net/netfilter/Kconfig b/net/netfilter/Kconfig
index 09874c26fd135..8d72d0c2014fb 100644
--- a/net/netfilter/Kconfig
+++ b/net/netfilter/Kconfig
@@ -710,6 +710,7 @@ config NF_FLOW_TABLE_INET
 
 config NF_FLOW_TABLE
 	tristate "Netfilter flow table module"
+	depends on BRIDGE || BRIDGE=n
 	depends on NETFILTER_INGRESS
 	depends on NF_CONNTRACK
 	depends on NF_TABLES
diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index 19cafae748abe..17d47c9c4e021 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -8,6 +8,7 @@
 #include <linux/ipv6.h>
 #include <linux/netdevice.h>
 #include <linux/if_ether.h>
+#include <linux/if_bridge.h>
 #include <linux/if_vlan.h>
 #include <net/gre.h>
 #include <net/gso.h>
@@ -156,8 +157,35 @@ struct nf_flowtable_ctx {
 		/* IP tunnel protocol */
 		u8 inner_proto;
 	} tun;
+	bool			br_pvid;
 };
 
+/* A vlan-filtering bridge port sends its untagged pvid without a tag, so the
+ * flow does not carry that vlan. A switch may still add it to the frames it
+ * hands to the cpu; leave it out of the lookup as well.
+ */
+static bool nf_flow_br_pvid_untagged(const struct net_device *dev,
+				     const struct sk_buff *skb)
+{
+	struct bridge_vlan_info vinfo;
+	struct net_device *br;
+	u16 proto;
+
+	if (!netif_is_bridge_port(dev))
+		return false;
+
+	br = netdev_master_upper_dev_get_rcu((struct net_device *)dev);
+	if (!br || !br_vlan_enabled(br) || br_vlan_get_proto(br, &proto) ||
+	    skb->vlan_proto != htons(proto))
+		return false;
+
+	if (br_vlan_get_info_rcu(dev, skb_vlan_tag_get_id(skb), &vinfo))
+		return false;
+
+	return (vinfo.flags & BRIDGE_VLAN_INFO_PVID) &&
+	       (vinfo.flags & BRIDGE_VLAN_INFO_UNTAGGED);
+}
+
 static void nf_flow_tuple_encap(struct nf_flowtable_ctx *ctx,
 				struct sk_buff *skb,
 				struct flow_offload_tuple *tuple)
@@ -170,9 +198,13 @@ static void nf_flow_tuple_encap(struct nf_flowtable_ctx *ctx,
 	int i = 0;
 
 	if (skb_vlan_tag_present(skb)) {
-		tuple->encap[i].id = skb_vlan_tag_get_id(skb);
-		tuple->encap[i].proto = skb->vlan_proto;
-		i++;
+		if (nf_flow_br_pvid_untagged(ctx->in, skb)) {
+			ctx->br_pvid = true;
+		} else {
+			tuple->encap[i].id = skb_vlan_tag_get_id(skb);
+			tuple->encap[i].proto = skb->vlan_proto;
+			i++;
+		}
 	}
 	switch (skb->protocol) {
 	case htons(ETH_P_8021Q):
@@ -435,6 +467,9 @@ static void nf_flow_encap_pop(struct nf_flowtable_ctx *ctx,
 	struct vlan_hdr *vlan_hdr;
 	int i;
 
+	if (ctx->br_pvid)
+		__vlan_hwaccel_clear_tag(skb);
+
 	for (i = 0; i < tuplehash->tuple.encap_num; i++) {
 		if (skb_vlan_tag_present(skb)) {
 			__vlan_hwaccel_clear_tag(skb);
diff --git a/net/netfilter/nf_flow_table_path.c b/net/netfilter/nf_flow_table_path.c
index 841f099434d98..cf33fa2a6012c 100644
--- a/net/netfilter/nf_flow_table_path.c
+++ b/net/netfilter/nf_flow_table_path.c
@@ -3,6 +3,7 @@
 #include <linux/module.h>
 #include <linux/init.h>
 #include <linux/etherdevice.h>
+#include <linux/if_bridge.h>
 #include <linux/netlink.h>
 #include <linux/netfilter.h>
 #include <linux/spinlock.h>
@@ -102,6 +103,24 @@ struct nft_forward_info {
 static bool nft_flowtable_find_dev(const struct net_device *dev,
 				   struct nft_flowtable *ft);
 
+/* A flow leaves out the vlan that its bridge port sends untagged. Only the
+ * untagged pvid of the port comes back without that vlan, see
+ * nf_flow_tuple_encap(), so offload no other untagged vlan.
+ */
+static bool nft_dev_br_pvid_untagged(const struct net_device_path_stack *stack,
+				     int i)
+{
+	struct bridge_vlan_info vinfo;
+
+	if (i + 1 >= stack->num_paths ||
+	    br_vlan_get_info_rcu(stack->path[i + 1].dev,
+				 stack->path[i].bridge.vlan_id, &vinfo))
+		return false;
+
+	return (vinfo.flags & BRIDGE_VLAN_INFO_PVID) &&
+	       (vinfo.flags & BRIDGE_VLAN_INFO_UNTAGGED);
+}
+
 static int nft_dev_path_info(struct net_device_path_stack *stack,
 			     struct nft_forward_info *info,
 			     unsigned char *ha, struct nft_flowtable *ft)
@@ -161,12 +180,6 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
 				memcpy(info->h_source, path->dev->dev_addr, ETH_ALEN);
 
 			switch (path->bridge.vlan_mode) {
-			case DEV_PATH_BR_VLAN_UNTAG_HW:
-				if (info->num_encaps == 0)
-					goto err_out;
-
-				info->ingress_vlans |= BIT(info->num_encaps - 1);
-				break;
 			case DEV_PATH_BR_VLAN_TAG:
 				if (info->num_encaps >= NF_FLOW_TABLE_ENCAP_MAX)
 					goto err_out;
@@ -175,8 +188,10 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
 				info->encap[info->num_encaps].proto = path->bridge.vlan_proto;
 				info->num_encaps++;
 				break;
+			case DEV_PATH_BR_VLAN_UNTAG_HW:
 			case DEV_PATH_BR_VLAN_UNTAG:
-				if (info->num_encaps == 0)
+				if (info->num_encaps == 0 ||
+				    !nft_dev_br_pvid_untagged(stack, i))
 					goto err_out;
 
 				info->num_encaps--;
-- 
2.53.0

