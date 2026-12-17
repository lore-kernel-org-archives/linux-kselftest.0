Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526460;
	b=z9bahlnDRiXhvlrxQxGXttKCpaXRvt1VeGNUR4QutaumwmkXz4egRImucb0LH17zbmST
	 OpLBUyY5TCdSMSuX0I0i0tyUoKBk+rv8rxjlaJtUxrz+EkVn67ABVmXYj2GtDGw2LvwFE
	 J5cZI4GgUi18ESgxie7JVKsvkmAXPv/uoTWl23H2E9s2Lrwc/8mv8vethkcDq0Kr2n7vX
	 C5KBJIy8AtMNrf5lhSKIQ1/s0Z7tx/ZFMTLIA3r0yevTL/deFgrClTKNS4FCyiFkcPnfg
	 bcnYi6HkrUHe9f0DMVUcn+hWTnCWcBaNYfNwMF6QL4iUgtxDJYWnD2RrhTbNIu9/Sog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526460;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=218Uq5JPSF1VIgksvnGQAOiqByQ1uT+Uduv48R6/yds=;
	b=v9DY80JpQzi8otyNjXiNugUdpdAK87uISzEs6ZxFQANSkoCal+2dpYChjcNLiFrCvbbs
	 PMRg4tAb6fnJOOTJjn9lME0JFWZZQ46ZuqA91p60c7/PJtyHRW4voITdRjOnCbRL5VsZr
	 3e2T7Ba1APnPnNdap83GE+wDGfoovhO+OYS2706S4D7iIW0GkwmcM24a62B0hF4NlzYAZ
	 NQwxUylBZZNH9JxT85gTog67hQBfBW3yPuwkKdQbtvvYRLJC8X5NdX3r+tVuHzriKwcno
	 X/5yheAUd8TRV5uCiegbvHwyEy1k2SdVmpTWhuSX/P5VXokzpoL35ZuD0XwmW6y927Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C8C0660A260E;
	Thu, 17 Dec 2026 16:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8C0660A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id C11DBC935D; Fri, 18 Dec 2026 01:54:15 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S . Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chris Arges <carges@cloudflare.com>,
	Paulos Yibelo <habte.yibelo@gmail.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Jay Vosburgh <jv@jvosburgh.net>,
	virtualization@lists.linux.dev,
	linux-um@lists.infradead.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH RFC net v14 11/15] virtio_net: validate checksum metadata behind NSH headers
Date: Fri, 18 Dec 2026 01:54:11 +0900
Message-ID: <20261217165415.20980-12-zakinko@snowrabbit.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217165415.20980-1-zakinko@snowrabbit.org>
References: <20261217165415.20980-1-zakinko@snowrabbit.org>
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

The checksum validation only finds a transport header behind IPv4 or
IPv6, so a GSO packet with NSH in front of the IP header never matches
and is dropped.  The stack can segment such a packet: nsh_gso_segment()
skips the NSH headers and hands the rest to the GSO handler of the next
protocol.  tools/testing/selftests/net/nsh_gso.sh sends exactly this
through a packet socket with a vnet header, and fails.

Skip NSH headers the same way before looking for the IP header.  Only
IP directly behind NSH is followed; an inner Ethernet frame is left
unvalidated as before.

Without an Ethernet header the protocol is taken from the IP version
nibble, which NSH does not have.  A tun device without IFF_NO_PI is
given NSH with the protocol in struct tun_pi: take it from
skb->protocol there, as the stack does.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 include/linux/virtio_net.h | 50 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
index f002c556004c..485caa7ddd0d 100644
--- a/include/linux/virtio_net.h
+++ b/include/linux/virtio_net.h
@@ -12,7 +12,9 @@
 #include <net/ip.h>
 #include <net/ip6_checksum.h>
 #include <net/ipv6.h>
+#include <net/nsh.h>
 #include <net/tcp.h>
+#include <net/tun_proto.h>
 #include <net/udp.h>
 #include <uapi/linux/tcp.h>
 #include <uapi/linux/virtio_net.h>
@@ -114,6 +116,37 @@ static inline bool virtio_net_hdr_validate_disabled(struct sk_buff *skb)
 	return disabled;
 }
 
+/* nsh_gso_segment() gives up once the GSO recursion count passes
+ * IP_TUNNEL_RECURSION_LIMIT, and the IP header behind NSH counts too.
+ */
+#define VIRTIO_NET_NSH_MAX_DEPTH	4
+
+/* Skip NSH headers as nsh_gso_segment() does, to the IP header behind
+ * them.  An Ethernet frame or MPLS behind NSH is not followed.
+ */
+static inline bool
+virtio_net_nsh_l3_start(struct sk_buff *skb, int *nhoff, __be16 *proto)
+{
+	int depth;
+
+	for (depth = 0; *proto == htons(ETH_P_NSH); depth++) {
+		const struct nshhdr *nsh;
+		unsigned int len;
+
+		if (depth == VIRTIO_NET_NSH_MAX_DEPTH)
+			return false;
+		if (!pskb_may_pull(skb, *nhoff + NSH_BASE_HDR_LEN))
+			return false;
+		nsh = (const struct nshhdr *)(skb->data + *nhoff);
+		len = nsh_hdr_len(nsh);
+		if (len < NSH_BASE_HDR_LEN)
+			return false;
+		*proto = tun_p_to_eth_p(nsh->np);
+		*nhoff += len;
+	}
+	return true;
+}
+
 /* Where does the L3 header start, and what protocol is it?
  * With @has_eth, the frame starts with an Ethernet header, possibly
  * followed by VLAN tags. Otherwise the L3 header starts at the network
@@ -161,6 +194,15 @@ virtio_net_l3_start(struct sk_buff *skb, bool has_eth, int *nhoff,
 		 */
 		if (*nhoff < 0 || (unsigned int)*nhoff >= skb->len)
 			return false;
+		/* NSH has no version nibble to tell it by (RFC 8300 2.2
+		 * has a 2-bit version of 0): here only the sender says so,
+		 * as tun does from the protocol in struct tun_pi.  The
+		 * stack goes by the same claim.
+		 */
+		if (skb->protocol == htons(ETH_P_NSH)) {
+			*proto = skb->protocol;
+			return true;
+		}
 		/* No L2 header to cross-check with: take the protocol
 		 * from the IP version at the network header.
 		 */
@@ -284,6 +326,14 @@ virtio_net_csum_partial_ok(struct sk_buff *skb, bool has_eth,
 	if (!virtio_net_l3_start(skb, has_eth, &nhoff, &proto))
 		return false;
 
+	/* Here only: virtio_net_l3_start() is shared with the UDP tunnel
+	 * GSO checks, and a tunnel GSO packet behind NSH is not one the
+	 * stack segments.
+	 */
+	if (proto == htons(ETH_P_NSH) &&
+	    !virtio_net_nsh_l3_start(skb, &nhoff, &proto))
+		return false;
+
 	return virtio_net_csum_partial_ok_at_offset(skb, hdr_gso_type, nhoff,
 						   proto);
 }
-- 
2.54.0 (Apple Git-157)

