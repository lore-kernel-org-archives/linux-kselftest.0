Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701127;
	b=duBYQ7oFMPIDKZF9XhxLGGol9pcmFEu6dV7W0fV98IOneBJBItOYEmR1yMddsapNnc6C
	 lontREqkIuZUeRvauXnER8hDfDBIVqksvSyaZxB2sF4RTdgvME02kWnIDq313NeZx5gtc
	 tG0AgeN612UQGoIanWeEzUnINmJ9nRNESly+BJUb8U0V1Hl9VMxsS35+0f0Nd7wejlILM
	 ZwebN/NK1GrMmBM9OGgn3W+UXXZhQFK1mcSBiA/BJ/OrM3cg+KVzSq8WDSolH4KDsh4ug
	 Q8pGmWAGGxdYDQ94RLA+pn79MEaty5/y06IVtskHq7HmX/bCUsh6C0kdOzp9GAakQKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cKp2PZFXWl1coUpy/N8jqSI/Lkr/VpRmx3tfXA/MXPA=;
	b=TQqPqWrhBPLd+wjwDQIskrkXduS4iG/gVIkfoQEPAQ9O7r/PDHmOPfnx3Zj3QaHyyufC
	 PDUIJbYf8TBDh9PkIbOAi5QXYO6pvWYJOPFz0xsgvFNHOLGdWEG1EiBpvlXNGIXu/zWzE
	 ewmxiY+303eYU4xblM8Yk/JOlJJxD05KtvbPIFUoYF3heg7KgWZu2YryK4eHyjbX4CSIy
	 J44znJJYN6M+QwHMNtZM9Ui9pEu9QWZvd6RIbLCWVP3tSaxNZsWwpOQEqTgurf/f3ZeNs
	 QCF4Hkyr5uO/8NpAc2hLJVO3YZBdM/Cc2Q0TaSzDyk1VwkDP9QEBVgHlhXLu4ihYyJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WEcKofzj;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C2C606A31D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 03:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6C2C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WEcKofzj
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5545be0390so155855866b.2
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 19:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701125; x=1797305925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cKp2PZFXWl1coUpy/N8jqSI/Lkr/VpRmx3tfXA/MXPA=;
        b=WEcKofzjBa6i/qClgUVrT6rAsgYPZ3yPm8yK/7n1ogmZ61tPXc7BYsxeR2sWI1L0id
         ICeryeyb4P6iYwT/JANtTa2IPJN/+Kmzp8r1OByckyNMpuWMdYFSUDUME3/A+vLNnJAu
         oic9XtjufBctNSkEp+3x0u1VStWvSUKzspNN/hYRui6dLaByc/i5DSm+KTc9YI0rTBPt
         fc2/cQTh/zgOyT9JW1O2RLUaj3StjNES1/7xnUvVmmTUaJDmLu4OQHyM8H8f5AwjBCz2
         Qzjd6xvuSq2jU8atf9DogAWL9EUfgXVgUmmABqWtmj+WFN8uda3oqTY8RpSVjTqxwmd5
         F+1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701125; x=1797305925;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cKp2PZFXWl1coUpy/N8jqSI/Lkr/VpRmx3tfXA/MXPA=;
        b=k5SDNUkkmIxbpPHGUekKWEOjDh9RAwRz9NY+KDMEOhdjch2AeOBCxZ+t3pO1k7RrJh
         hDe7VPXPdY0kje1xkMp9KGkKCgrK+B8SNlY3ukbKobeipY8aUTEOH/qBG49bzBz/oDP1
         1W26ivL4y8zF/DKQLDhB5yioqk5Bx06u0tnOHGjjUnN2URSBjTgpG2SXChpOrV4koO4B
         IDrGtLwsNLggEb34OnW7+0O767vNOtoCUpsj+0pOSyiAD6g9ZdMCDWCPnPX3rTEyUUZG
         PGoMGzhGU7dEOoUGa/A3B76w2KLVWc6ZNDPhgkk1NwTPUl5M1ClEZvdybUfDBv+k9pHP
         kXSg==
X-Forwarded-Encrypted: i=1; AL+hErHStlJE0zMod5o9DnYfj9wfjbK3irlYi1NcG9mAn0IJzxuOAIpwo6DlnHHRtBnARo/t/Ea7w3d7GWki2BDRdiY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ktmRUIJwFtFoglvXvd+PZPozRh7EqPW5iEWC4ZoD5NGea8Mq2
	5MEFjM4GbZRGsfsk9ad6Y1gx9MPSiO5XCwB/5JzSCUoI4u/9h5zG5o6B
X-Gm-Gg: AZFdTZcgxgHab1wV+dZe29Dkna9EYJnRDMAN8KkTxmR+Thz7qqif5dAMMqz8FfdQZBN
	dRKbORHLWBN1EX0XNQ+6lRrYjKWj52HIptQEUjCVSobixexXnctRQejuCwTFuXzGMgb1jQOPYGs
	PobWUHH/xWGMN5QQ14b2u1x6pR7Jb2su7uuy7Gfr5RnZxPycC+4obDmUQGf1G+p+uUhOCU3zrZK
	Tzf5FeyX6G09W7q9cNA62iZmFKiRONaKAbtbg7pQQLXgUdDavXr+ZQPC7CcTkIxFHOR8O8jcqZS
	RPdlba6T3RVNNhJlGpfzWKaGkFABkHgPCuqcprz/wrkjspS+o1UhCHy0Gc9yiOU6A1B4P6An+bZ
	T5dOcMVUhi2hoQDY8KSoV939ZF5BXjTpUBTlDNlICICvPrx8q6z85624jZZJg+nOo0ppDB/dTvn
	1c5B1cGFH01qeqDjxoO8uBUVaasm6ebklwtnMkEog2NrP+yo5107Ptois6+g9iaVOOj3OXEK1rf
	hh6rTOJWFWkU7Ho0EyzDchdJlYuAiaMvr0349zKsMevoOpk1+8iSxch/LcoM1ISgQF2OrXw7pXv
	IKSi6qL3/fBs/y4dUKPNEx7MFk60owtpYKM1v8EMP6Xq5ZvSBZKj1twpCr5t9HRHeZ9WkLKybQ=
	=
X-Received: by 2002:a17:907:3c82:b0:c50:4983:5d8c with SMTP id a640c23a62f3a-c52624702afmr906467566b.34.1796701125072;
        Mon, 07 Dec 2026 19:38:45 -0800 (PST)
Received: from dau-home-pc.. ([95.139.238.191])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b381f73sm483469066b.22.2026.12.07.19.38.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:38:43 -0800 (PST)
From: Anton Danilov <littlesmilingcloud@gmail.com>
To: netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Florian Westphal <fw@strlen.de>,
	William Tu <u9012063@gmail.com>,
	Meenakshi Vohra <mvohra@vmware.com>,
	Matthias May <matthias.may@westermo.com>,
	Mazin Al Haddad <mazin@getstate.dev>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v9 2/5] erspan: take the COS from the mirrored frame, not from the tunnel family
Date: Tue,  8 Dec 2026 06:38:21 +0300
Message-ID: <20261208033824.215908-3-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208033824.215908-1-littlesmilingcloud@gmail.com>
References: <20261208033824.215908-1-littlesmilingcloud@gmail.com>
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

erspan_build_header() and erspan_build_header_v2() take the TOS for
the COS field from ip_hdr(skb)->tos when the tunnel is IPv4 and from
the IPv6 traffic class when the tunnel is IPv6. But is_ipv4 describes
the tunnel, not the mirrored frame, so

 - an IPv4 frame mirrored to ip6erspan gets its COS from the IPv4
   version/IHL byte and the high TOS nibble: always 2, whatever the
   DSCP;
 - an IPv6 frame mirrored to erspan gets its COS from the low nibble
   of the traffic class: 4 instead of 5 for EF;
 - a frame that is neither gets its COS from whatever lies at the
   network header offset, which for a short frame is past its end.

Pick the IP version by the frame instead: by skb->protocol or, when
that is a VLAN type, by the version field at the network header. Read
the two bytes that hold the TOS or traffic class with
skb_header_pointer(). Return COS 0 if those bytes are unavailable or
the protocol is not recognized as IPv4 or IPv6 by this rule.

Keep the existing DSCP-to-COS mapping. This change bounds the reads
and removes the tunnel family from the interpretation of the inner
IP header; it does not introduce a new QoS policy based on VLAN PCP, MPLS
TC or skb->priority. The latter is a queueing priority, not necessarily
a three-bit class of service, and would need an explicit mapping.

For skb->protocol carrying a VLAN type, the version field is only a
heuristic, not validation of the encapsulated protocol. A non-IP
payload such as an MPLS label can begin with the same nibble as IPv4
or IPv6 and still produce a nonzero COS. Its COS can also differ from
the old tunnel-family-based result. Classifying arbitrary non-IP
VLAN payloads is outside this change; no COS 0 guarantee is made for
them. The two-byte read is bounded regardless of that classification.

The TOS is still read at the network header supplied by the caller.
This supports IP packets mirrored from L3 devices and frames mirrored
from a DSA conduit with a switch tag ahead of the IP header. Correct
COS requires the network header to point to the inner IP header.

A QinQ frame mirrored from tc ingress on the lower device is another
case where that offset points to a VLAN tag. The receive path removes
the outer tag before ingress, leaving the network header on the inner
TCI. Restoring the outer tag for ERSPAN transmit preserves that offset.
The version heuristic can then interpret the inner TCI as an IP header.
With DEI 0, PCP 2 selects IPv4 and PCP 3 selects IPv6. The resulting COS
depends on VID bits. A tagged frame written by a packet socket under
an IP sll_protocol can also have its network header on the tag.

In a VM, the same frame with an outer 802.1ad tag, inner 802.1Q VID
0x4e0, DEI 0 and IP DS field 0xb8 was mirrored from veth tc ingress to
erspan and ip6erspan. With inner PCP 2, the base gave COS 7 and 2.
With the full series it gave 7 and 5. Changing only PCP to 3 left the
base at 7 and 2, while the full series gave 2 and 5. These results
matched for inner IPv4 and IPv6 and both ERSPAN versions. Thus the
existing QinQ COS error on IPv4 erspan persists, with some incorrect
values changing. The later ip6_gre classification patch places the
network header on the inner IP header for this path on ip6erspan.

Drop the is_ipv4 argument, and with it the stale forward declaration
of erspan_build_header() in ip_gre.c, which would have had to follow.

The wrong COS and the read past the end were found by an AI code
review agent, in a review of another series that touches these
functions, and confirmed in a VM on an unmodified kernel:

 - EF (DSCP 46) frames mirrored with tc from a veth give COS 2 for
   IPv4 over ip6erspan v1 and v2, COS 4 for IPv6 over erspan v1 and
   v2, and COS 5 in the other four combinations. With the patch all
   eight give COS 5. So do the same frames with the EtherType at
   offset 12 overwritten by tc pedit as a switch tag would, sent
   through a VLAN device, and IP packets mirrored from a tun device:
   48 cases in all;
 - a 14 byte non-IP frame gives a KMSAN report when the packet is
   received on the other side; with the patch it does not.

Together with the preceding VLAN-read fix, this bounds the remaining
DS-field read in the ERSPAN builders for short non-IP frames.

Fixes: 84e54fe0a5ea ("gre: introduce native tunnel support for ERSPAN")
Fixes: 5a963eb61b7c ("ip6_gre: Add ERSPAN native tunnel support")
Fixes: f551c91de262 ("net: erspan: introduce erspan v2 for ip_gre")
Signed-off-by: Anton Danilov <littlesmilingcloud@gmail.com>
---
 include/net/erspan.h | 53 ++++++++++++++++++++++++++++++++++++--------
 net/ipv4/ip_gre.c    | 13 ++++-------
 net/ipv6/ip6_gre.c   | 10 ++++-----
 3 files changed, 52 insertions(+), 24 deletions(-)

diff --git a/include/net/erspan.h b/include/net/erspan.h
index 6bda757b6da2..c272b3fb9bfd 100644
--- a/include/net/erspan.h
+++ b/include/net/erspan.h
@@ -58,9 +58,11 @@
  * GRE proto ERSPAN type I/II = 0x88BE, type III = 0x22EB
  */
 
+#include <linux/if_vlan.h>
 #include <linux/ip.h>
 #include <linux/ipv6.h>
 #include <linux/skbuff.h>
+#include <net/dsfield.h>
 #include <uapi/linux/erspan.h>
 
 #define ERSPAN_VERSION	0x1	/* ERSPAN type II */
@@ -170,9 +172,46 @@ static inline u8 tos_to_cos(u8 tos)
 	return cos;
 }
 
+/* TOS of the mirrored frame, for the COS field, read at the network
+ * header.  The IP version comes from skb->protocol or, for a VLAN type,
+ * from the version field there, and not from the tunnel family.  The
+ * bytes are read with skb_header_pointer(), so a frame that does not
+ * have them gets 0.
+ */
+static inline u8 erspan_frame_tos(const struct sk_buff *skb)
+{
+	/* Align the two-byte buffer as struct iphdr, since
+	 * skb_header_pointer() may return its address as iph.
+	 */
+	__be16 _prefix __aligned(__alignof__(struct iphdr));
+	int offset = skb_network_offset(skb);
+	__be16 type = skb->protocol;
+	const struct iphdr *iph;
+
+	if (offset < 0)
+		return 0;
+
+	/* Version and DS field fit in the first 16 bits of either IP header. */
+	iph = skb_header_pointer(skb, offset, sizeof(_prefix), &_prefix);
+	if (!iph)
+		return 0;
+
+	if (eth_type_vlan(type)) {
+		if (iph->version == 4)
+			type = htons(ETH_P_IP);
+		else if (iph->version == 6)
+			type = htons(ETH_P_IPV6);
+	}
+
+	if (type == htons(ETH_P_IP))
+		return iph->tos;
+	if (type == htons(ETH_P_IPV6))
+		return ipv6_get_dsfield((const struct ipv6hdr *)iph);
+	return 0;
+}
+
 static inline void erspan_build_header(struct sk_buff *skb,
-				u32 id, u32 index,
-				bool truncate, bool is_ipv4)
+				u32 id, u32 index, bool truncate)
 {
 	enum erspan_encap_type enc_type;
 	struct erspan_base_hdr *ershdr;
@@ -184,9 +223,7 @@ static inline void erspan_build_header(struct sk_buff *skb,
 	u8 tos;
 	__be32 *idx;
 
-	tos = is_ipv4 ? ip_hdr(skb)->tos :
-			(ipv6_hdr(skb)->priority << 4) +
-			(ipv6_hdr(skb)->flow_lbl[0] >> 4);
+	tos = erspan_frame_tos(skb);
 
 	enc_type = ERSPAN_ENCAP_NOVLAN;
 
@@ -265,7 +302,7 @@ static inline u8 erspan_detect_bso(struct sk_buff *skb)
 
 static inline void erspan_build_header_v2(struct sk_buff *skb,
 					  u32 id, u8 direction, u16 hwid,
-					  bool truncate, bool is_ipv4)
+					  bool truncate)
 {
 	struct erspan_base_hdr *ershdr;
 	struct erspan_md2 *md2;
@@ -279,9 +316,7 @@ static inline void erspan_build_header_v2(struct sk_buff *skb,
 	u8 sgt = 0;
 	u8 tos;
 
-	tos = is_ipv4 ? ip_hdr(skb)->tos :
-			(ipv6_hdr(skb)->priority << 4) +
-			(ipv6_hdr(skb)->flow_lbl[0] >> 4);
+	tos = erspan_frame_tos(skb);
 
 	/* Unlike v1, v2 does not have En field,
 	 * so only extract vlan tci field.
diff --git a/net/ipv4/ip_gre.c b/net/ipv4/ip_gre.c
index 745bd12dcd68..7e8606074979 100644
--- a/net/ipv4/ip_gre.c
+++ b/net/ipv4/ip_gre.c
@@ -111,9 +111,6 @@ static struct rtnl_link_ops ipgre_link_ops __read_mostly;
 static const struct header_ops ipgre_header_ops;
 
 static int ipgre_tunnel_init(struct net_device *dev);
-static void erspan_build_header(struct sk_buff *skb,
-				u32 id, u32 index,
-				bool truncate, bool is_ipv4);
 
 static unsigned int ipgre_net_id __read_mostly;
 static unsigned int gre_tap_net_id __read_mostly;
@@ -630,14 +627,14 @@ static void erspan_fb_xmit(struct sk_buff *skb, struct net_device *dev)
 
 	if (version == 1) {
 		erspan_build_header(skb, ntohl(tunnel_id_to_key32(key->tun_id)),
-				    ntohl(md->u.index), truncate, true);
+				    ntohl(md->u.index), truncate);
 		proto = htons(ETH_P_ERSPAN);
 	} else if (version == 2) {
 		erspan_build_header_v2(skb,
 				       ntohl(tunnel_id_to_key32(key->tun_id)),
 				       md->u.md2.dir,
 				       get_hwid(&md->u.md2),
-				       truncate, true);
+				       truncate);
 		proto = htons(ETH_P_ERSPAN2);
 	} else {
 		reason = SKB_DROP_REASON_UNHANDLED_PROTO;
@@ -790,13 +787,11 @@ static netdev_tx_t erspan_xmit(struct sk_buff *skb,
 		__clear_bit(IP_TUNNEL_SEQ_BIT, flags);
 	} else if (tunnel->erspan_ver == 1) {
 		erspan_build_header(skb, ntohl(tunnel->parms.o_key),
-				    tunnel->index,
-				    truncate, true);
+				    tunnel->index, truncate);
 		proto = htons(ETH_P_ERSPAN);
 	} else if (tunnel->erspan_ver == 2) {
 		erspan_build_header_v2(skb, ntohl(tunnel->parms.o_key),
-				       tunnel->dir, tunnel->hwid,
-				       truncate, true);
+				       tunnel->dir, tunnel->hwid, truncate);
 		proto = htons(ETH_P_ERSPAN2);
 	} else {
 		reason = SKB_DROP_REASON_UNHANDLED_PROTO;
diff --git a/net/ipv6/ip6_gre.c b/net/ipv6/ip6_gre.c
index 38c5c519986d..51f4311bebfa 100644
--- a/net/ipv6/ip6_gre.c
+++ b/net/ipv6/ip6_gre.c
@@ -1019,15 +1019,14 @@ static netdev_tx_t ip6erspan_tunnel_xmit(struct sk_buff *skb,
 		if (md->version == 1) {
 			erspan_build_header(skb,
 					    ntohl(tun_id),
-					    ntohl(md->u.index), truncate,
-					    false);
+					    ntohl(md->u.index), truncate);
 			proto = htons(ETH_P_ERSPAN);
 		} else if (md->version == 2) {
 			erspan_build_header_v2(skb,
 					       ntohl(tun_id),
 					       md->u.md2.dir,
 					       get_hwid(&md->u.md2),
-					       truncate, false);
+					       truncate);
 			proto = htons(ETH_P_ERSPAN2);
 		} else {
 			goto tx_err;
@@ -1053,14 +1052,13 @@ static netdev_tx_t ip6erspan_tunnel_xmit(struct sk_buff *skb,
 
 		if (t->parms.erspan_ver == 1) {
 			erspan_build_header(skb, ntohl(t->parms.o_key),
-					    t->parms.index,
-					    truncate, false);
+					    t->parms.index, truncate);
 			proto = htons(ETH_P_ERSPAN);
 		} else if (t->parms.erspan_ver == 2) {
 			erspan_build_header_v2(skb, ntohl(t->parms.o_key),
 					       t->parms.dir,
 					       t->parms.hwid,
-					       truncate, false);
+					       truncate);
 			proto = htons(ETH_P_ERSPAN2);
 		} else {
 			goto tx_err;
-- 
2.47.3

