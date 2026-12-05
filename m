Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505599;
	b=iR3JbJzS+5+OqHQ33BC0Y7u54y+r+s796/e39COXucqp8DOEkhnqzt1mKZXP8JNmZV41
	 8RoByUVTryaApdkPgN6znPKMaHlEqasviID3UnwyDXdp1rFV8jHg1h7JAO6zF4tZA1/FL
	 wxT7QkhgQaX9W70iWn+ECj3XxCQlvuEmbMjFbg7s+yAUmhUNBdTO+PnZ8N61xJjQD+EuJ
	 HqgVQwwLxKprJfvCMxjqkP5ec3g1cGJ9RakwtE78+SuBe4eHensmO+inacslaVlBKgX8v
	 0jV1gqIRpWRFp32ukbCMDJxiWfSTg2eeusZbKFrmPLi8WYl5NNfsKigVjoP5jKC/Eeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VRKtUOAJ4by1Zp/Qykyh1z74YA8tsnHNxtPZM4F8m2M=;
	b=L0UTPMERk8g2+34zc1EIkTGveQ4Q2v9pQx2ajupzxIIU/jHv6jqMXe9D+Nl6IjXb9MgX
	 AMMkc7L0LxpAUjxMjW0uqUwYLOwrYq8QeOmgvPa/otucTatk1uGORldBTlhO4+LBEVMZC
	 lIVozZcbBa2elNk08aiAb3QRpInjK4hdoLKIF5YebIg4RCgxaHu6oUfaAB902HLdCDdws
	 3jWmPWD4LmL4yIWRtJHk90GWZiABFSi73zbHugojC7o76RY7jSKklUwVTay3prnyR2/VJ
	 LlBaPA97N33vi9d5qta5skLga5trW7M4vvtUBg2/wOsNzPe0Xh1IEBZw3tGhRae3Mtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AadsH+Eg;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD49606A33A
	for <linux-kselftest@vger.kernel.org>; Sat,  5 Dec 2026 21:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DD49606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AadsH+Eg
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5126505cb3so332329366b.0
        for <linux-kselftest@vger.kernel.org>; Sat, 05 Dec 2026 13:19:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796505598; x=1797110398; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRKtUOAJ4by1Zp/Qykyh1z74YA8tsnHNxtPZM4F8m2M=;
        b=AadsH+EgYJ6Oonp+f4IyOf1p+BO5tsK85Hja5FfMMBBOvTleVpvQH2FyP+bGegqeoB
         9DVxgPF+E6xjK4UbBQt/wTlKdFVnUz76WfCxIj2yKWvdwlHildemG+a4ttYkeSAj7hCg
         qlPe0F+/+0snitR1YNKJutgt/WtJ3TaVDGHBfyOzNspl3RYYolIMuLNolBVD0S63sHhZ
         MTv+2Lb/cJ+KcPXMsZKVL+VNsloc7DFqGoZyuS2eZkpVgvyNlwuXSd93B/l32K638ocI
         LvKbZxzRNF76eO6zbHlE3Ihl3Nz/uQcf11xS+uxxOXjwis2JP6DDJLztRrrkqAK5qWyc
         bgTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796505598; x=1797110398;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VRKtUOAJ4by1Zp/Qykyh1z74YA8tsnHNxtPZM4F8m2M=;
        b=rI5ctYUWAcEUsZR3KrwUeXS1Wa9Tm8HT0w8gZ0k8zL6tMayjJWBIwFCXwgA8e4PEgM
         vnMxNRo7bsZ/wQUDxCQpyuO30E1JSWI7YEJjUUTFp8LKoYqR7krTAeInxsXofItMj2jh
         XXc6gDEfAWRNZzxB5mX0tANtG7ZwuZNDXqds92w4512oLEmZSzN6/CEfif3oAKrT6IZy
         s8KFQSwESqS89Mw730THDrNrMQaQrnFmPeC0q4s12AAoYGhXXEws8sCmxIeJp0/jl0H5
         omb1TrClA8cmKiIYcPKE/hdcXbh6v9ZiBoY6YrBL1KTCYTSpM/oG+atC70LJdpuhfF2X
         sfNA==
X-Forwarded-Encrypted: i=1; AL+hErFH/3KI9YEo8Drlf0DbEKD1+lS+nLfrV1bjabETVXXO8V+VfZAmSA51E9o1YiBuYR20qKeW1Jqi20cVLBKPFfw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VCfKfeO79HfrhVbMnMAHf6rp9sVBsRobryiWah64GlhTXRxe1
	/9kvN5b/iEWfEDH5J7A78ops+083BbafMcmqlHclICrwQ/0GywWe7vhTQUc1YMeesA==
X-Gm-Gg: AZFdTZci0r10Mj76QwOl+ESy+VfqOEwxRFKozxPj3X4rh2vFI6c1OEeRwocF/89TLwx
	s4s5OAYeghTYdfu1yflHgv008aLnNjI5Vt3/TRidmQJC9lvlITCR2WovJNZsgAt2UsyIdOU9Bzf
	jbmaaIvQlo79yKY9OigY9ACIpwXrK06NqtxooGTwAbXDx026Ju/l0im6nuTJSIr9hcwJQY+2v9W
	69sxoG3u98jP0s++ygFTzkUrNn0j/RSFXeZP3IU9J/sV6N1kpxq13qqW4cjxd2hTzDWt5sz0Z7Y
	0iJGIMIlU4JuXgSnUaEX8R2AnI7azLqe22koU8kwfVnl3u0GJ65l6UyDUs2NYYfWkvN6CXAXvnZ
	3JceJE2E4w0608pShCN1ZoJAvvSdsNqASbgA3IxHBjHVpznHkhSfbvQcVMqgG1bitkMRR2Mnh7/
	3QXld81yc84Xs7Ha6vo1te5aTbRhyjE7ekk4ccJEMJGisPPTNBqJQEUSFkLObuUtHryufT/XRW6
	tNJfzDGEFkvX8Jrf6Qsmod2PrBFsTJjd5sWNPfG1ZEPdeYEP9zb+OrC0SqsZajuds9X3ki3pa64
	5nZkRl+8pioyUEnZXF51CgdUO3kMEpYLuQwIBYwpGzf9PXHs3HiH5jShkzdZqT/kV89dnCMFnDM
	tU/cBhPI+ZSjGSbiLVO6xh9k/M5ALvNljjWnzIxaE8j7zXnZooDFpuikWkdUHt5m1kA0ZM1DS4q
	+jO/DFbKCYdo1jSj/Am5rDr6gLpjUe1NTS1jEuiFm1kHvWRxqzGCwWdjHvdTsWHy6cMPuUGJZjY
	ZwF7eixw6i7ECzHHkyeyT82vxN1awY1fPvNmZZsFzOetWsAxIcMM6HWtD4CfmMcoT4rvuzkCwPZ
	vopnV1rWkVko
X-Received: by 2002:a17:907:d03:b0:c41:7e99:c6c2 with SMTP id a640c23a62f3a-c52624d3410mr412478566b.44.1796505597403;
        Sat, 05 Dec 2026 13:19:57 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.106])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64bf15sm282593966b.75.2026.12.05.13.19.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:19:56 -0800 (PST)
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
Subject: [PATCH nf 1/2] netfilter: flowtable: leave the untagged pvid of a bridge port out of the flow
Date: Sat,  5 Dec 2026 22:19:53 +0100
Message-ID: <20261205211954.22155-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205211954.22155-1-julius@bairaktaris.de>
References: <20261205211954.22155-1-julius@bairaktaris.de>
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
index 09874c26fd13..8d72d0c2014f 100644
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
index 19cafae748ab..17d47c9c4e02 100644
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
index 841f099434d9..cf33fa2a6012 100644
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

