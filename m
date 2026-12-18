Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600093;
	b=fcLS8eGwLrC7et6slIMXywMP+1lgu+HR25lfPv6viCVHjMv/kVD1yCLqSp0Zh7aLA7IT
	 PMEtx653eCq9ezhiOsDAG0MhyvfDVw3hJE8GGgmIn1Y5Y4/j739rPwg6iT+DolysUHHpg
	 6E5UO3lCXse9UNzEw1St+zuipism1brLRmpYjYOxteq0AC2kVwnLRRsCJrK5zUV906rOy
	 Fzdsd8UpWtHGo3G3WgfkosHyiFp+XP8FDP1mwpccY7NPiTRkVCNxj5Ph9zmi9UxoDZIs0
	 3wzrNWM289YZdkcHrdv7uMM7dVtC232Tu9K87xW3F/Xvtw1bh4QM8czkMSfMsTiAszA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s7VE7OpcGuVSF4cOX56sDGt5HEzgq55LfF+3s4g7r88=;
	b=iuWjGglRoNJZEVDfDd7XNx16fUwy43l3KL6QQOP6oIOYmkj5Qwvn6lExuTGKxrdh8Soh
	 CMOnRzfMO+D095U+7kbKbw48BHKax8MrOQ3/4XXDWuVUNVhjLeoT9oRPyZyiqOJ+0MoaY
	 ch9WIzs22ZQjHR4HYE1oTTOAzAwa0Cswwy3a+Pr8nWmFSXkYYITvpLu95ZdxV6DTNRVtl
	 DSLTiNtK8Pe9S0GtR5jNDAOoPZ4+pILrgeAQC0eZgrRWXYCCDWeyeGks+x503WDbCDBd1
	 caO1C92J/UcJ7BPygiZgxkFVecCmXHNiY6IoHlwWD/B+VAjVydlGJHBYiRig9Koeb+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mN8SkoiX;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B96C606A33D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 13:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B96C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mN8SkoiX
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c56c646b924so82698866b.3
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 05:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797600091; x=1798204891; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s7VE7OpcGuVSF4cOX56sDGt5HEzgq55LfF+3s4g7r88=;
        b=mN8SkoiXXiTzLrBmSPpKb1Xf0e4XkR3jmKRLoug8xxrTCqwsXVO7N1yl/A1DOx18gp
         DHS9F5VEXCQFE3zO44Kshx5YDKgLw5+nJ02lPpSvA7koXf9gCSxm54EgJWc28K2uJo7g
         h95nvDw8F7fL83ZEMTKRaRKrq06/orKibZVH5SlsaDoQO4WOwpDXDve5gVyhwyeoGVuz
         E12jnQv2oEv/HG2rxwRZiDsXbTfgdoCSZKC3M/W0cExSfeXVAzX+THYsajVuh/g8d/Jz
         dZmoTDOvlXsc+pRr2nY0iq5A2dT4FEihNUbUa+AJLZMptxd2wJdHeCBXVyDpONmvqR8+
         exDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600091; x=1798204891;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s7VE7OpcGuVSF4cOX56sDGt5HEzgq55LfF+3s4g7r88=;
        b=LKK8n43iXX/Y/2klt0P5dj5eTUtZ2Lng4HFOhBL0XnoIwOMTulpgtXAB4ntSBK1VLt
         tV6WwYVQK/GbHVtMCEeJ44Q+TIPlIM+xQLfUGKWJksnzRjiOcdFAT5AnDa07w14JKPE8
         L9G+gjjbkCj/0rbwJ+fPJy1oY/xQlqnoVEAGLqY65VLthMcuhpAfDD8se3ew4XxOAYvT
         IHZ9BoHC0qoCmOtmAioaDcEJ9wNuo0BVbhcW91Z1auWIPAE1g3WCiQtd79NnPYxUP9wE
         AKkKxiAOwmjmc0h7nh4vJokp5IXwxtbg15srpds8FZfM8XFKaS6EB6t4ru7775h0+jtI
         rNNg==
X-Forwarded-Encrypted: i=1; AL+hErGbzzE6FRi5QUuEAobxneKsEtrIRbFGzBekopfDdyi+HFbjaMdDQfx6KfF+IjSg64+aE2m0cZJIHtLexqlCxrM=@vger.kernel.org
X-Gm-Message-State: AB4q+uESu3up3VdrSq2uMmP3TUUvCzFAG9LpwbVT5iJTAYlcPMUHMHI4
	NVt0hQulC55MrpJQZGL+WGXsI5zhXhap689Gl5AABvcYJg2c+fDp/aqXbPj5qXpOGQ==
X-Gm-Gg: AZFdTZfTzvn3PTUD0Nl1KlgnYqESz8a3IJMWWw1A9mRuN79mU/Q9MQu8Ge13p2CrHdK
	a0lyKJQa0iiB+Hak8AzpfJCakCXbxDfdIhMaKCavJpf2qEpMaXayfDdO9n3xOc1lV7RnMpuH65j
	qoAosc0SmvnCImBj+tQ8/PGqH/Gxhk5f/yQ77PhGXbuuedk7z6S/aNHAph1lUboOuv/vnqAoPK2
	bJq7qdA7JlI7r9K/rBI86di4BEO1K9VgcCbh6FhO8GjlCSvdnGYaLcW/I7M8DMmXkSaP06riBiq
	/0Mgh+rkchb3HVp2llHA4BNzJIA2XxoGyteV3y6NRct07FiEzwPT/NkWvjeSJHewAULLpN/UFtM
	a/APnXUg0gnkiiyc07TfV6l4Kt+deabEQY5TioWcIDGse+MDg88MqmoWp0mxrNNKVc/9GtYpFGq
	+kN+nxIiylQ76wU1YXcFhClW+i4MDA7J/C+pYa5KqnjCZmRJP2K5iFPgu5qE0dM7ufSkkuZ1Xxv
	eRqn0qFbqr/x9LyRIaHOOwNPPr4JfHDNGq6XSRyJq+5cNW3lFCQ6WVrMmGf+honLcG5psfh2evp
	r3uOJ4m9fyMMrijDkAJvXRrDKIkXebIyX4RpH0L2XUOBOTbNQt6dnSzuoqQHVZnOBwi7gvBhi4/
	LWncgA4R5cc4Qx+gecBrKqC/IqdkhZ5oJth6ctyyvZoZfE4Pr8WTg0ly8RSGlLTtTx8MjaOeLb5
	+ZHS7IH82eSphtVCHxSeAIcH+2/YeQaGm8A/VoAvApgB/UqiZL7F9FBfrEVyyp7NHaBfhZu51/O
	M133QGVdpQ/ZjlgAtqG8IrB+4ETdacN8l4LxVx//jEkg4dAtGQRRPrIKn2Aoz2/gLioOQW7zSGM
	LIU4AulKWcW+iMzPbtiVOQHarRr0oU3CMoy1OqmQou3pgsqdu0jbLNAVYhlV/gg=
X-Received: by 2002:a05:6938:e051:10b0:c56:bff3:774b with SMTP id a640c23a62f3a-c56bff37cc7mr122996266b.28.1797600090653;
        Fri, 18 Dec 2026 05:21:30 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513d69.dip0.t-ipconnect.de. [217.81.61.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c569682a870sm160713766b.23.2026.12.18.05.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:21:30 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	steffen.klassert@secunet.com,
	nbd@nbd.name,
	kuniyu@google.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 1/2] net: gso: give every fraglist segment the TTL of the forwarded packet
Date: Fri, 18 Dec 2026 14:21:24 +0100
Message-ID: <8ec915f93f8e41423054391dd002a300b983e933.1797599766.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797599766.git.julius@bairaktaris.de>
References: <cover.1797599766.git.julius@bairaktaris.de>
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

GRO with rx-gro-list chains the packets of a flow into one
SKB_GSO_FRAGLIST packet whose members keep their own headers. Forwarding
updates only the header of the head: ip_forward() and ipmr decrement its
TTL, ip6_forward() and ip6mr its hop limit, and the DSCP target or a
qdisc that marks CE change only its TOS or traffic class.
skb_segment_list() copies just the MAC header from the head to the other
segments, and the TCP and UDP handlers copy only addresses and ports, so
every segment but the first leaves with the TTL, hop limit and TOS it
arrived with. An IPQ8074 router that routes a UDP stream with rx-gro-list
on its LAN port sends part of the datagrams on with the TTL the sender
set.

GRO chains only packets whose TTL, TOS and DF, or hop limit, traffic
class and flow label, are equal (inet_gro_flush(), ipv6_gro_flush(),
ipv6_gro_receive()), so copying them from the head gives every segment
what forwarding set. Do it in inet_gso_segment() and ipv6_gso_segment(),
which already rewrite the network header of every segment: this covers
TCP and UDP, and inet_gso_segment() recomputes the IPv4 header checksum
afterwards.

Fixes: 9fd1ff5d2ac7 ("udp: Support UDP fraglist GRO/GSO.")
Fixes: bee88cd5bd83 ("net: add support for segmenting TCP fraglist GSO packets")
Reported-by: Eric Dumazet <edumazet@kernel.org>
Closes: https://lore.kernel.org/netdev/CAL4Wiiq+z9rcCXUWyscc1=EJPaDwvHBNbXRbFunSurVy2wiuew@mail.gmail.com/
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/ipv4/af_inet.c     | 18 +++++++++++++++++-
 net/ipv6/ip6_offload.c | 18 +++++++++++++++++-
 2 files changed, 34 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/af_inet.c b/net/ipv4/af_inet.c
index 5d03a9149b40f..d8920b2831424 100644
--- a/net/ipv4/af_inet.c
+++ b/net/ipv4/af_inet.c
@@ -1364,8 +1364,9 @@ void inet_sk_state_store(struct sock *sk, int newstate)
 struct sk_buff *inet_gso_segment(struct sk_buff *skb,
 				 netdev_features_t features)
 {
-	bool udpfrag = false, fixedid = false, gso_partial, encap;
+	bool udpfrag = false, fixedid = false, gso_partial, encap, fraglist;
 	struct sk_buff *segs = ERR_PTR(-EINVAL);
+	const struct iphdr *iph0 = NULL;
 	const struct net_offload *ops;
 	unsigned int offset = 0;
 	struct iphdr *iph;
@@ -1409,6 +1410,8 @@ struct sk_buff *inet_gso_segment(struct sk_buff *skb,
 	if (!skb->encapsulation || encap)
 		udpfrag = !!(skb_shinfo(skb)->gso_type & SKB_GSO_UDP);
 
+	fraglist = !!(skb_shinfo(skb)->gso_type & SKB_GSO_FRAGLIST);
+
 	ops = rcu_dereference(inet_offloads[proto]);
 	if (likely(ops && ops->callbacks.gso_segment)) {
 		segs = ops->callbacks.gso_segment(skb, features);
@@ -1424,6 +1427,19 @@ struct sk_buff *inet_gso_segment(struct sk_buff *skb,
 	skb = segs;
 	do {
 		iph = (struct iphdr *)(skb_mac_header(skb) + nhoff);
+		/* The members of a fraglist GRO packet keep the header they
+		 * arrived with, and forwarding only updated the head's: give
+		 * them its TTL, TOS and DF, which GRO required to be equal.
+		 */
+		if (fraglist) {
+			if (iph0) {
+				iph->tos = iph0->tos;
+				iph->ttl = iph0->ttl;
+				iph->frag_off = iph0->frag_off;
+			} else {
+				iph0 = iph;
+			}
+		}
 		if (udpfrag) {
 			iph->frag_off = htons(offset >> 3);
 			if (skb->next)
diff --git a/net/ipv6/ip6_offload.c b/net/ipv6/ip6_offload.c
index 01642900c0fa3..74767f15e201a 100644
--- a/net/ipv6/ip6_offload.c
+++ b/net/ipv6/ip6_offload.c
@@ -108,7 +108,8 @@ static struct sk_buff *ipv6_gso_segment(struct sk_buff *skb,
 	unsigned int payload_len;
 	u8 *prevhdr;
 	int offset = 0;
-	bool encap, udpfrag;
+	const struct ipv6hdr *ipv6h0 = NULL;
+	bool encap, udpfrag, fraglist;
 	int nhoff;
 	bool gso_partial;
 
@@ -139,6 +140,8 @@ static struct sk_buff *ipv6_gso_segment(struct sk_buff *skb,
 		udpfrag = proto == IPPROTO_UDP && !skb->encapsulation &&
 			  (skb_shinfo(skb)->gso_type & SKB_GSO_UDP);
 
+	fraglist = !!(skb_shinfo(skb)->gso_type & SKB_GSO_FRAGLIST);
+
 	ops = rcu_dereference(inet6_offloads[proto]);
 	if (likely(ops && ops->callbacks.gso_segment)) {
 		if (!skb_reset_transport_header_careful(skb))
@@ -156,6 +159,19 @@ static struct sk_buff *ipv6_gso_segment(struct sk_buff *skb,
 
 	for (skb = segs; skb; skb = skb->next) {
 		ipv6h = (struct ipv6hdr *)(skb_mac_header(skb) + nhoff);
+		/* The members of a fraglist GRO packet keep the header they
+		 * arrived with, and forwarding only updated the head's: give
+		 * them its hop limit, traffic class and flow label, which GRO
+		 * required to be equal.
+		 */
+		if (fraglist) {
+			if (ipv6h0) {
+				*(__be32 *)ipv6h = *(const __be32 *)ipv6h0;
+				ipv6h->hop_limit = ipv6h0->hop_limit;
+			} else {
+				ipv6h0 = ipv6h;
+			}
+		}
 		if (gso_partial && skb_is_gso(skb))
 			payload_len = skb_shinfo(skb)->gso_size +
 				      SKB_GSO_CB(skb)->data_offset +
-- 
2.53.0

