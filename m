Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679847;
	b=lePLGaBIzbLEWkrjfbyA6+6iUHW44tsA1mtQAKzaurFM63HxlV4meYJulsuL5KqmWJEa
	 RuwzoiYIFZhbSiWDfjFDEV3tu07loXgSE/Kr6LUoNYiB4eIF/LrB2tfV/7nb5IVv9eY9i
	 64Gq1A1TuUyVeF7dv7Hm5j4z3WJFYrkC5ny/hrPnev41sZJCf6rr57iFkdec9Xt2ILlov
	 s+DwyEid9pwFe3SmzPf9r3QTlbh0kNbP4QTFOIi9JnlAywrQKKCUa/MJclTHX77CZSW1/
	 U6ydBNINFxcZwGdXQmoYZQkgzXkg0EtajNFPcfsgAK6U/8ZBLfAkjtXJgnjhZcrCV3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MmCJyQj3TBikQCYsIyOveLhj0dAPBI9nmXFF4ELK8m4=;
	b=IHOMqbMPVqbA+xQq34mRTaLGtVb0h7cQCoFjyPfjJhhT+0zDgERRlI0yTJTBZuSvVWLL
	 cmmIEYMil52CANVPkvefF4wNQiZjQ3HrLR4oUIht8saqePbDto+ZXkKPlnOnrNU+vZYDS
	 cyA0Q0H+pK57w2N24xFSgujwGUnAmF92SrUCAf+pD6f9JrI72/aq959rdcCLvi5edW1ll
	 5tZR3SDErVoDAe8Q/oiCHrscr9oQ0vipIV4Fk8Rf93wxOr3FpQv3kvQIcR4L9xxsQBJxp
	 ZAfZT7zQCZZDV22ebF2E7VAzWEEKk77Z23e4k43kYS/0qnAgBnS1eUV2R34MlVm4eOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OHvOIO6+;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96058606A32F
	for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 11:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96058606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OHvOIO6+
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5552e47aa3so391600466b.3
        for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 03:30:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797679845; x=1798284645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MmCJyQj3TBikQCYsIyOveLhj0dAPBI9nmXFF4ELK8m4=;
        b=OHvOIO6+SQo4FE5tNXA0xXXc72Z6/VZ/S4iKcVl2efukx5cg/1IJ5R6DZJyl0byzIu
         IY3Vl8YzfIxJTZ/Ad3217nkKAwuYd6QppAsLk5h3ZJ4nxic/Lv8wAk9qtnnlVsy7xGrK
         4sL4Bvt7giOpOGPPMCLttsH6CY69oy2iu6hdh4ZxfrIo2AfQpB4cG97qWrpJo87JfUDZ
         pCa+D2Tr/q0kwgRADW/H/rb/RSWtUp92yojf02YqyaeDmUiSmxMgVnrXfQXwdkoo6iZ4
         wI3+lnGAsIhnqJ/kRTwar6S0kFjzx7D0a5ChzkufSTO7xBUQAnLozDp7I9M5bteh8Ozg
         XAhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679845; x=1798284645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MmCJyQj3TBikQCYsIyOveLhj0dAPBI9nmXFF4ELK8m4=;
        b=09l7c1Kaxql/SNEEG+R2Fwm4gpGjBC/9UcGwuVlS9Snp5jbDdmLP+GCajA0AW0Z8Jh
         5eSuqGs2yp6H+BEIM+g0J1TD4b+Qua5bSKhr1gqjHsyPkKJENN830xADisdkk0YG0Ynl
         fIYXvlK5vxFJnS71BnLJmgk4YMnYCgxBjDHkQqWQb3XUkGuKIZUP0wKhfmdQwprEf4cV
         YJoPD9OIEc9Sfad+CkbVOqtkkpfDsIYDA1ny+gydQhwyx1lge23eF9ebaVABgrFZvf9X
         YE+PEvYXQUkzZ5PwwdJNFdComvXaRFSVBmZRKooCubbSN2RPWZbt2xC1iJE/vC816tHJ
         p4VQ==
X-Forwarded-Encrypted: i=1; AL+hErGBOWbjfLPJpWd8RKVa34VyTyxXILpR4WzBEK7IrrVohuSng23gSBlgOPlAU4o+e80JFfG0f7x75ARrTy+FamA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmBCcpEIbmaLdJyTRgcz5tICKuiewU4I7zwCxYVJdpMkUcOfwO
	btt45GiDXh+lH0nqJg6KGhuzNxtpqZfFXZTq6SGl5LAYxxloPXZejNdvNan1Cf2OKw==
X-Gm-Gg: AZFdTZfF4fN+0xYpjyrRU7FIBDePywtrNOjybmNlm96VYsAwTCkRHIPOU8IF4gbnyS9
	xC4WtCYCQeHKp+A+qmXPXenZaQpnY8RGqjYNHljXfbNg+CAGwhJnRIH4ZIwcjUe/+vDk29i1yMk
	opb+AYIlF4Obh5wXEIMPgNHo1qWjVKgg0rNR6q67rZ5NxxjEV0rWpc2mIxTzTSSRZ/+bWHt/j0o
	ZC0is2fs0f57qoGe1iRCCSzMI1ax4S2y8NL/HS6k/9uExDAZakR/ISg4NYlgkE9fQfLNs/pbGFK
	LeFrclF4TeXRPjVCv6JuvniDSMUzRfBRtmKE3nNZK4QMvUBuIqO6glZGUX3rbSnh4DRkKPk+jUo
	K3WlTBKDAhWDkGYFRq9nNAetLSLPDrZ4R8iG6T6CbI0wyW09EMMRd0Sb8vXt/AiFKH3tdIQXsZX
	uPjqPI4rzlOyHm2xmk+MU6Nsa+/bKrj+zbH2rlJs5xS3n8Wi2J1+BZChOZyUX3cFRmDLK7hz/qp
	xcwFU+gfIecp2Aw9/SLXlORYq7ALgpkmRWoeKTzMXXDAUwCdMi7AqFOuTk/sUNj6A+63WgD0CpH
	o3tkpMPFrghfGhJXMBAIuDhMwQ1PeMYJqJ+QeR759+zi/JsV+7yD3P3qkwxzXOR8yXtISRkvePO
	bHimfTGU1zq/4RuwfeDM7thyAttcK4oA+NeazqzYB26ZeWaR4+Iu/FrnQQYBkrod0NRBVou+Lfr
	o013i9Yyvg6DgdpmZYaaM1Rrp4e0HMhd/sngyUoKzj2KgOwoJ1iNQIYT3rEg/gGfl5ank8O1DWd
	rf5cRDDScRE7S7ItPQrvAJ/9SlFhpJFJThMskxMbdK/4nH6o2QCzteBl4vivfwHzVrx6mXs3PdI
	Q4nvD7uQnV/xI7mLbFwNfXTZO7V9WjnDkByMA2yyw872/d8T7wFFI4o=
X-Received: by 2002:a17:907:86a0:b0:c56:6eb3:e070 with SMTP id a640c23a62f3a-c599c6e21famr66288966b.19.1797679844945;
        Sat, 19 Dec 2026 03:30:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374fdsm34057666b.62.2026.12.19.03.30.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:30:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	Felix Fietkau <nbd@nbd.name>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf v3 1/4] netfilter: flowtable: leave the untagged pvid of a bridge port out of the flow
Date: Sat, 19 Dec 2026 12:30:38 +0100
Message-ID: <20261219113041.2591059-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219113041.2591059-1-julius@bairaktaris.de>
References: <20261219113041.2591059-1-julius@bairaktaris.de>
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
VLAN. The hardware rule does not change: nf_flow_rule_match() and
nf_flow_rule_route_common() left this VLAN out because the forward path
marked it in ingress_vlans, and now the flow does not carry it. Nothing
else sets ingress_vlans, so remove it, in_vlan_ingress and their checks.

Leaving the VLAN out only for DSA ports does not work: the DSA core
removes the tag only for drivers that set untag_vlan_aware_bridge_pvid,
and the other drivers that tag the PVID towards the CPU would stop
matching. The bridge is asked only for a frame that carries a tag and
arrives on a bridge port. A VLAN device on the port itself receives such
a frame before the bridge does and its flow carries the VLAN, so the tag
stays in the lookup when the port has one for it. It stays as well when
the frame carries a second tag of the same protocol: the bridge puts such
a frame into the PVID, not into the VLAN of the inner tag.

The flowtable now asks the bridge for the port's VLAN, so it cannot be
built in when the bridge is a module with VLAN filtering, and loading it
loads the bridge module then.

Fixes: 26267bf9bb57 ("netfilter: flowtable: bridge vlan hardware offload and switchdev")
Fixes: c653d5a78f34 ("netfilter: flowtable: inline vlan encapsulation in xmit path")
Link: https://github.com/openwrt/openwrt/issues/27001
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 include/net/netfilter/nf_flow_table.h |  6 ++--
 net/netfilter/Kconfig                 |  1 +
 net/netfilter/nf_flow_table_core.c    |  2 --
 net/netfilter/nf_flow_table_ip.c      | 50 +++++++++++++++++++++++++--
 net/netfilter/nf_flow_table_offload.c | 10 ++----
 net/netfilter/nf_flow_table_path.c    | 31 ++++++++++++-----
 6 files changed, 74 insertions(+), 26 deletions(-)

diff --git a/include/net/netfilter/nf_flow_table.h b/include/net/netfilter/nf_flow_table.h
index 5b22d31cb1407..eca953e254591 100644
--- a/include/net/netfilter/nf_flow_table.h
+++ b/include/net/netfilter/nf_flow_table.h
@@ -153,8 +153,7 @@ struct flow_offload_tuple {
 					xmit_type:3,
 					encap_num:2,
 					needs_gso_segment:1,
-					tun_num:2,
-					in_vlan_ingress:2;
+					tun_num:2;
 	u16				mtu;
 	u32				dst_cookie;
 	struct dst_entry		*dst_cache;
@@ -227,8 +226,7 @@ struct nf_flow_route {
 			} encap[NF_FLOW_TABLE_ENCAP_MAX];
 			struct flow_offload_tunnel tun;
 			u8			num_encaps:2,
-						num_tuns:2,
-						ingress_vlans:2;
+						num_tuns:2;
 		} in;
 		struct {
 			u32			ifindex;
diff --git a/net/netfilter/Kconfig b/net/netfilter/Kconfig
index 09874c26fd135..950facb870774 100644
--- a/net/netfilter/Kconfig
+++ b/net/netfilter/Kconfig
@@ -710,6 +710,7 @@ config NF_FLOW_TABLE_INET
 
 config NF_FLOW_TABLE
 	tristate "Netfilter flow table module"
+	depends on BRIDGE || !BRIDGE_VLAN_FILTERING
 	depends on NETFILTER_INGRESS
 	depends on NF_CONNTRACK
 	depends on NF_TABLES
diff --git a/net/netfilter/nf_flow_table_core.c b/net/netfilter/nf_flow_table_core.c
index 2aa2647ed9df0..512230b10bdda 100644
--- a/net/netfilter/nf_flow_table_core.c
+++ b/net/netfilter/nf_flow_table_core.c
@@ -115,8 +115,6 @@ static int flow_offload_fill_route(struct flow_offload *flow,
 	for (i = route->tuple[dir].in.num_encaps - 1; i >= 0; i--) {
 		flow_tuple->encap[j].id = route->tuple[dir].in.encap[i].id;
 		flow_tuple->encap[j].proto = route->tuple[dir].in.encap[i].proto;
-		if (route->tuple[dir].in.ingress_vlans & BIT(i))
-			flow_tuple->in_vlan_ingress |= BIT(j);
 		j++;
 	}
 
diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index 19cafae748abe..c1dcdc7678285 100644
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
@@ -156,8 +157,44 @@ struct nf_flowtable_ctx {
 		/* IP tunnel protocol */
 		u8 inner_proto;
 	} tun;
+	bool			br_pvid;
 };
 
+/* A vlan-filtering bridge port sends its untagged pvid without a tag, so the
+ * flow does not carry that vlan. A switch may still add it to the frames it
+ * hands to the cpu; leave it out of the lookup as well, unless a vlan device
+ * on the port receives the tagged frame before the bridge does.
+ */
+static bool nf_flow_br_pvid_untagged(const struct net_device *in,
+				     const struct sk_buff *skb)
+{
+	struct net_device *dev = (struct net_device *)in;
+	u16 vid = skb_vlan_tag_get_id(skb);
+	struct bridge_vlan_info vinfo;
+	struct net_device *br, *vdev;
+	u16 proto, pvid;
+
+	/* an inner tag of the same protocol is a vlan inside the pvid */
+	if (!netif_is_bridge_port(dev) || skb->protocol == skb->vlan_proto)
+		return false;
+
+	if (br_vlan_get_pvid_rcu(dev, &pvid) || vid != pvid)
+		return false;
+
+	br = netdev_master_upper_dev_get_rcu(dev);
+	if (!br || !netif_is_bridge_master(br) || !br_vlan_enabled(br) ||
+	    br_vlan_get_proto(br, &proto) || skb->vlan_proto != htons(proto))
+		return false;
+
+	if (br_vlan_get_info_rcu(dev, vid, &vinfo) ||
+	    !(vinfo.flags & BRIDGE_VLAN_INFO_PVID) ||
+	    !(vinfo.flags & BRIDGE_VLAN_INFO_UNTAGGED))
+		return false;
+
+	vdev = __vlan_find_dev_deep_rcu(dev, skb->vlan_proto, vid);
+	return !vdev || vlan_dev_real_dev(vdev) != dev;
+}
+
 static void nf_flow_tuple_encap(struct nf_flowtable_ctx *ctx,
 				struct sk_buff *skb,
 				struct flow_offload_tuple *tuple)
@@ -170,9 +207,13 @@ static void nf_flow_tuple_encap(struct nf_flowtable_ctx *ctx,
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
@@ -435,6 +476,9 @@ static void nf_flow_encap_pop(struct nf_flowtable_ctx *ctx,
 	struct vlan_hdr *vlan_hdr;
 	int i;
 
+	if (ctx->br_pvid)
+		__vlan_hwaccel_clear_tag(skb);
+
 	for (i = 0; i < tuplehash->tuple.encap_num; i++) {
 		if (skb_vlan_tag_present(skb)) {
 			__vlan_hwaccel_clear_tag(skb);
diff --git a/net/netfilter/nf_flow_table_offload.c b/net/netfilter/nf_flow_table_offload.c
index 4365859220e6a..4fbc92615960f 100644
--- a/net/netfilter/nf_flow_table_offload.c
+++ b/net/netfilter/nf_flow_table_offload.c
@@ -120,7 +120,7 @@ static int nf_flow_rule_match(struct nf_flow_match *match,
 
 	mask->meta.ingress_ifindex = 0xffffffff;
 
-	if (tuple->encap_num > 0 && !(tuple->in_vlan_ingress & BIT(0)) &&
+	if (tuple->encap_num > 0 &&
 	    tuple->encap[0].proto == htons(ETH_P_8021Q)) {
 		NF_FLOW_DISSECTOR(match, FLOW_DISSECTOR_KEY_VLAN, vlan);
 		nf_flow_rule_vlan_match(&key->vlan, &mask->vlan,
@@ -129,7 +129,7 @@ static int nf_flow_rule_match(struct nf_flow_match *match,
 		vlan_encap = true;
 	}
 
-	if (tuple->encap_num > 1 && !(tuple->in_vlan_ingress & BIT(1)) &&
+	if (tuple->encap_num > 1 &&
 	    tuple->encap[1].proto == htons(ETH_P_8021Q)) {
 		if (vlan_encap) {
 			NF_FLOW_DISSECTOR(match, FLOW_DISSECTOR_KEY_CVLAN,
@@ -701,9 +701,6 @@ nf_flow_rule_route_common(struct net *net, const struct flow_offload *flow,
 	for (i = 0; i < tuple->encap_num; i++) {
 		struct flow_action_entry *entry;
 
-		if (tuple->in_vlan_ingress & BIT(i))
-			continue;
-
 		if (tuple->encap[i].proto == htons(ETH_P_8021Q)) {
 			entry = flow_action_entry_next(flow_rule);
 			if (!entry)
@@ -717,9 +714,6 @@ nf_flow_rule_route_common(struct net *net, const struct flow_offload *flow,
 	for (i = 0; i < other_tuple->encap_num; i++) {
 		struct flow_action_entry *entry;
 
-		if (other_tuple->in_vlan_ingress & BIT(i))
-			continue;
-
 		entry = flow_action_entry_next(flow_rule);
 		if (!entry)
 			return -1;
diff --git a/net/netfilter/nf_flow_table_path.c b/net/netfilter/nf_flow_table_path.c
index 841f099434d98..699cfa3441cc3 100644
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
@@ -92,7 +93,6 @@ struct nft_forward_info {
 	struct flow_offload_tunnel tun;
 	struct dst_entry *tun_dst;
 	u8 num_tuns;
-	u8 ingress_vlans;
 	u8 h_source[ETH_ALEN];
 	u8 h_dest[ETH_ALEN];
 	bool needs_gso_segment;
@@ -102,6 +102,24 @@ struct nft_forward_info {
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
@@ -161,12 +179,6 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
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
@@ -175,8 +187,10 @@ static int nft_dev_path_info(struct net_device_path_stack *stack,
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
@@ -257,7 +271,6 @@ static int nft_dev_forward_path(const struct nft_pktinfo *pkt,
 	}
 
 	route->tuple[!dir].in.num_encaps = info.num_encaps;
-	route->tuple[!dir].in.ingress_vlans = info.ingress_vlans;
 
 	if (info.xmit_type == FLOW_OFFLOAD_XMIT_DIRECT) {
 		memcpy(route->tuple[dir].out.h_source, info.h_source, ETH_ALEN);
-- 
2.53.0

