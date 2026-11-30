Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020978;
	b=21a5wGzB+O2v8fOppBREaEB0LimyohlurJ6Tq9xZASRheedwNLlOVST05PmfdNLEWTl1
	 v4/44opq7Ib1reN+r/8r6qHVYb5juMcVPfl5xc+acgYKOVzpzsmOGQ1yBm8GkW5haqCIu
	 iaS6BwaqhDXoUbANBj0EZRn/LRX4vBtIOLHnSnfYmUKunjr7V0F3CPt4um9M2uHW2DqRz
	 0x9L7BcqFrHLRSYNjIafTe9s2z8BVPFbjzPW65YFZ7dTKeCWzeAXnuehuLbP8FBZsnXvL
	 9HMPLRELSzb5Q027ZJ7zUV8DnJWi75XdEcrN8WRBILVIHj80aB8WXS5pE0vVy1zBpGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rN4zzwZ+VDU4LekRohAVCdx1vs6Zvs0rfZj2ujk21Lo=;
	b=AFGnr+caS+8OHHfseJGlSKEG6WvSQRcG5Iuv7u4icK5SAKS+hG3QHiXb3pJRlLTu6BD8
	 jm02Yp8ZkqJ8+Q0vYIAcuccGOHvRCwzVM2eY9ZXDO2gykq9LUT1LX+u6juFTi9WMNuHie
	 J5XZXOXqedTz+3pZkX5LthAWONhIWuI6Xv5/+FS/uv37eVFJJqphOvuyJqxoe4DihxXDc
	 Z3IWrs2QH+wl5uM1/t0td79heZ0chgUiSklvACbmsCqHp97PbbfhNHe58c2M1xGMJSoWK
	 Meumfsei5GwUrQUCQN+qtt2a38Krbk9m28HshmLAGcTM1KCWfkjI5kuCIgorHXiDDTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=hfzMun0m;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D9DB606A330
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 06:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D9DB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=hfzMun0m
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386c71feeeaso7009921eec.0
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 22:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796020977; x=1796625777; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rN4zzwZ+VDU4LekRohAVCdx1vs6Zvs0rfZj2ujk21Lo=;
        b=hfzMun0m2WaYtrs2Mf15KwW4fqtDkZHc1/otj+5/jlzZbTDcGcSXSjngI8S6Wg8KwK
         L+i4rEQgEzVyv1PBBg3SrKwhMbMns3cab1mHw7vcr7mGbj4xtyKcMPScxV9wv/hOa+LM
         hbzuukYOAsZUzz1fV/GZp3mREpypizo8eBmWZeo8Gti4a9rp41gB+uke4KJ6YXvJPhB5
         InkoyamTrHlJHU/yyelloHvf17cMeNe4C/f7othcSYGu1Xi5VcbLLxVPSOD/FR6sxzQu
         EPn+QcZMk4Y9kKQnEhoTnXTs1Sm73dkYk+Q0XLT3jZ9gQt8q5g2KUdgJhMqCrV2GSUXa
         DzoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020977; x=1796625777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rN4zzwZ+VDU4LekRohAVCdx1vs6Zvs0rfZj2ujk21Lo=;
        b=jNh/abhxWAoKRo3RNZCmnxLYPgI6VTQIAmrAQs0zyAQ8PWeNqaEhKNDxUSvjPHjcQF
         UTpuGuaJgI9c4NNxaM0AL4orW5gAXtxceFJQSKult+OkAtm/ae2bb9CfxjvBMfnEUL+A
         Hno+PFCw07DFmem8iM/2uRdCj0UdIEFHz6eCB4vHJs2wWazXA+5LWU4Qw8aLj7OmK0Vc
         Wh/uKhh4H1dtXLdOuDmtGwTGkpVe+ukxa0n+KKVHpQ0MLnhuWYSAmvAelnCzLQaQDmGm
         i5t2AsOc9z0fEaj+LhoZz9fXuvUCbemzxflRma+0K5l3Fu1I9Cq7BvVo+pl8HXFalOON
         qM9g==
X-Forwarded-Encrypted: i=1; AL+hErGUBxd46jVTh9ASrNXaBdJ8q6Ue+3owK/UeoOnDfvJvMQPMPgIVJbFG2LJWny/BLjuvc6Nc/VRPgQgt4i5hOgU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8AjHzQMc064Qjc6m2jj5/aZHK0FSMmjt6g26f6LbzWcybUqj7u
	k4/lheASsx250tdRhfkXcOid6oHLPR24S7nC0fkKJG3KqpCMl3fmIInMtAeggtVeY2E=
X-Gm-Gg: AZFdTZdHvtTCmOasY1fd7sGt2pROmAuv5dJTea/2G5oTrERkMnL+V/DUGMczUdDGGnd
	EmeJi7dYejgvhz4YLbNifv1w/Oe1oZr0Bn7SgLiw6OVDlBLvyeLqfhOIpnnlnidWN6NaQ+bqEAo
	88rwOX+nP1TES0ayCsOpD5d8En+QZP3JMQTs5xegRvEshlT+CWLAZ1tVO+BN/+6dgUAiKGPm+qE
	9wTRFJgBVQNzNGizmNbz1Q+FZaP322A7V4O0NLJ+nxTb04QBnE58rBKGlWcJzlgd3tMhsolQjV+
	8cjQ0ebq9/uF8WK8Tah2S0Mu9Cl2ME6TqdZEOgbdJOa5O+OpiH5szLBB+l8PlCDvJAnGUZevWxT
	7aPEJyot6/fjvmdTxB51vktoZsENcyugGtA+YLD8axXpYeMrznuDQECyZkgsfPV0/fhL5q1UavD
	co20IXndHRu93krYPRNE6Wb1HFNpYAIrymDd3k7weSsW7X2clt385jrZ0GKcrcgMYvH7icPFfAb
	WJddrdlr8pg1cvv33/2guaedtJ7HLV37it6rthPKFz6s+wT+RT8460Quu/mP5SGuYShgoC/iydf
	349I0ePv0gsGo1g18FdpsR6VFZCBhpoiYqIS3A9XkJmaWVw3V1wipxPg71ChC3G1g55fxpj5kwP
	HaTzwXVqqjkhF4n3qLOTmvQE8ggM=
X-Received: by 2002:a05:7300:ce8f:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38570b336f4mr28979931eec.23.1796020976591;
        Sun, 29 Nov 2026 22:42:56 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672c6f31sm94744995eec.15.2026.11.29.22.42.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:42:55 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH net-next v5 03/12] amt: key relay tunnels on a union amt_addr endpoint
Date: Mon, 30 Nov 2026 06:42:40 +0000
Message-ID: <20261130064249.1874523-4-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130064249.1874523-1-omar@blockcast.net>
References: <20261130064249.1874523-1-omar@blockcast.net>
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

A relay keeps one struct amt_tunnel_list per gateway endpoint and finds
it by the gateway's IPv4 address, stored as __be32 ip4 and taken from
ip_hdr(skb)->saddr, together with its UDP source port. On an IPv6 outer
transport that would read four bytes from the middle of the IPv6 source
address, and the field cannot hold the gateway's address anyway.

Store the endpoint as a union amt_addr, which group and source nodes
already use, and move the union above struct amt_tunnel_list so the
tunnel can embed it. Its ip6 member is no longer under CONFIG_IPV6, so
code that only copies, compares or prints an endpoint compiles without
an #if and relies on amt_v6() being false. A kernel without IPv6 pays 12
bytes per group and source node, which it already zeroes. The tunnel
needs no family of its own: the relay's socket is bound to one family,
so every tunnel has the device's family, which amt_v6() reports.

amt_outer_saddr() copies the outer source address of a received message
by value into a zeroed union amt_addr. amt_update_handler() takes that
snapshot before pskb_may_pull() and iptunnel_pull_header() can
reallocate the header; amt_request_handler() takes it after its only
pskb_may_pull() and pulls nothing more. amt_update_handler() passes it
to amt_update_tunnel(), which hands it on to amt_tunnel_get_or_create()
and amt_tunnel_lookup(); amt_request_handler() walks the tunnel list
itself, with the same matching, and uses the snapshot for the MAC and
the Query. Tunnels are matched on their endpoint with the existing
amt_addr_equal(); the union is zero-padded for IPv4, so one memcmp()
serves both families.

The per-source tunnel cap counts differently. An IPv6 host normally owns
a whole /64, so a count per address would let it open the cap's worth of
tunnels from each of its addresses and keep the table full.
amt_request_handler() and amt_tunnel_get_or_create() count the tunnels
of one source with amt_same_source(), which compares the whole address
for IPv4 and the /64 for IPv6. Gateways that share a /64 share the cap;
each still has its own tunnel, found by its full endpoint. The kernel-doc
and comments of the cap say source, not address.

The Membership Update MAC becomes amt_relay_mac(), one siphash() over the
packed {address, port, nonce} tuple instead of siphash_3u32() over the
IPv4 address. The Request and Update handlers both compute it with the
helper. Only the relay computes and checks the MAC; the gateway echoes it
verbatim, so the different IPv4 value is not visible on the wire.

The IPv4 senders and the relay status debug message are converted to
tunnel->addr.ip4, and the debug message prints an IPv6 endpoint with
%pI6c. amt_v6() is still false for every device, so there is no
functional change.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c | 120 ++++++++++++++++++++++++++++++++--------------
 include/net/amt.h |  22 +++++----
 2 files changed, 98 insertions(+), 44 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index 52ccaca08..386dec11a 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -98,6 +98,32 @@ static bool amt_v6(const struct amt_dev *amt)
 	return IS_ENABLED(CONFIG_IPV6) && !ipv6_addr_any(&amt->local_ipv6);
 }
 
+/* Snapshot the outer source address of a received AMT message. */
+static void amt_outer_saddr(const struct amt_dev *amt,
+			    const struct sk_buff *skb, union amt_addr *addr)
+{
+	memset(addr, 0, sizeof(*addr));
+	if (amt_v6(amt))
+		addr->ip6 = ipv6_hdr(skb)->saddr;
+	else
+		addr->ip4 = ip_hdr(skb)->saddr;
+}
+
+/* The Membership Update MAC for a gateway endpoint.  The gateway only echoes
+ * it, so one siphash() over the zero-padded endpoint serves both families.
+ */
+static u64 amt_relay_mac(const union amt_addr *addr, __be16 port, __be32 nonce,
+			 const siphash_key_t *key)
+{
+	struct {
+		union amt_addr	addr;
+		__be16		port;
+		__be32		nonce;
+	} __packed in = { .addr = *addr, .port = port, .nonce = nonce };
+
+	return siphash(&in, sizeof(in), key) >> 16;
+}
+
 static void __amt_source_gc_work(void)
 {
 	struct amt_source_node *snode;
@@ -189,6 +215,23 @@ static bool amt_addr_equal(union amt_addr *a, union amt_addr *b)
 	return !memcmp(a, b, sizeof(union amt_addr));
 }
 
+/* Bytes of an IPv6 source that make up its /64. */
+#define AMT_SRC_PREFIX6_LEN	8
+
+/* Whether @a and @b are one source for the per-source tunnel cap. An IPv6
+ * host normally owns a whole /64, so counting per address would let it
+ * reach the cap from each of its addresses and fill the table; the cap
+ * therefore counts per /64. For IPv4 a source is an address. Tunnels
+ * themselves are still found by their full endpoint.
+ */
+static bool amt_same_source(const struct amt_dev *amt,
+			    const union amt_addr *a, const union amt_addr *b)
+{
+	if (amt_v6(amt))
+		return !memcmp(&a->ip6, &b->ip6, AMT_SRC_PREFIX6_LEN);
+	return a->ip4 == b->ip4;
+}
+
 static u32 amt_source_hash(struct amt_tunnel_list *tunnel, union amt_addr *src)
 {
 	u32 hash = jhash(src, sizeof(*src), tunnel->amt->hash_seed);
@@ -701,10 +744,16 @@ static void __amt_update_relay_status(struct amt_tunnel_list *tunnel,
 {
 	if (validate && tunnel->status >= status)
 		return;
-	netdev_dbg(tunnel->amt->dev,
-		   "Update Tunnel(IP = %pI4, PORT = %u) status %s -> %s",
-		   &tunnel->ip4, ntohs(tunnel->source_port),
-		   status_str[tunnel->status], status_str[status]);
+	if (amt_v6(tunnel->amt))
+		netdev_dbg(tunnel->amt->dev,
+			   "Update Tunnel(IP = %pI6c, PORT = %u) status %s -> %s",
+			   &tunnel->addr.ip6, ntohs(tunnel->source_port),
+			   status_str[tunnel->status], status_str[status]);
+	else
+		netdev_dbg(tunnel->amt->dev,
+			   "Update Tunnel(IP = %pI4, PORT = %u) status %s -> %s",
+			   &tunnel->addr.ip4, ntohs(tunnel->source_port),
+			   status_str[tunnel->status], status_str[status]);
 	tunnel->status = status;
 }
 
@@ -1292,12 +1341,12 @@ static void amt_send_multicast_data(struct amt_dev *amt,
 
 	memset(&fl4, 0, sizeof(struct flowi4));
 	fl4.flowi4_oif         = amt->stream_dev->ifindex;
-	fl4.daddr              = tunnel->ip4;
+	fl4.daddr              = tunnel->addr.ip4;
 	fl4.saddr              = amt->local_ip;
 	fl4.flowi4_proto       = IPPROTO_UDP;
 	rt = ip_route_output_key(amt->net, &fl4);
 	if (IS_ERR(rt)) {
-		netdev_dbg(amt->dev, "no route to %pI4\n", &tunnel->ip4);
+		netdev_dbg(amt->dev, "no route to %pI4\n", &tunnel->addr.ip4);
 		kfree_skb(skb);
 		return;
 	}
@@ -2728,20 +2777,22 @@ static bool amt_membership_query_handler(struct amt_dev *amt,
  * race with amt_tunnel_expire() creates the replacement.
  */
 static struct amt_tunnel_list *amt_tunnel_lookup(struct amt_dev *amt,
-						 __be32 saddr, __be16 sport)
+						 union amt_addr *saddr,
+						 __be16 sport)
 {
 	struct amt_tunnel_list *tunnel;
 
 	list_for_each_entry_rcu(tunnel, &amt->tunnel_list, list) {
-		if (tunnel->ip4 == saddr && tunnel->source_port == sport &&
+		if (amt_addr_equal(&tunnel->addr, saddr) &&
+		    tunnel->source_port == sport &&
 		    !READ_ONCE(tunnel->dead))
 			return tunnel;
 	}
 	return NULL;
 }
 
-/* Most tunnels one source address may hold: an eighth of the table, at
- * least one and at most AMT_MAX_TUNNELS_PER_SRC.
+/* Most tunnels one source (an IPv4 address or an IPv6 /64) may hold: an
+ * eighth of the table, at least one and at most AMT_MAX_TUNNELS_PER_SRC.
  */
 static u32 amt_max_tunnels_per_src(const struct amt_dev *amt)
 {
@@ -2756,10 +2807,10 @@ static u32 amt_max_tunnels_per_src(const struct amt_dev *amt)
  * bounds the number of *verified* gateways rather than the number of
  * unverified Requests anyone can send.  A per-source cap derived from the
  * table, amt_max_tunnels_per_src(), additionally limits the tunnels one
- * verified source address may hold.
+ * verified source (an IPv4 address or an IPv6 /64) may hold.
  */
 static struct amt_tunnel_list *amt_tunnel_get_or_create(struct amt_dev *amt,
-							__be32 saddr,
+							union amt_addr *saddr,
 							__be16 sport)
 {
 	struct amt_tunnel_list *tunnel;
@@ -2776,12 +2827,14 @@ static struct amt_tunnel_list *amt_tunnel_get_or_create(struct amt_dev *amt,
 	 * count how many tunnels this source already holds on the same walk.
 	 * Skip dead tunnels, as amt_tunnel_lookup() and the Request path do, so
 	 * a tunnel being freed neither stands in for its endpoint nor counts
-	 * against its address.
+	 * against its source.
 	 */
 	list_for_each_entry(tunnel, &amt->tunnel_list, list) {
-		if (tunnel->ip4 != saddr || READ_ONCE(tunnel->dead))
+		if (!amt_same_source(amt, &tunnel->addr, saddr) ||
+		    READ_ONCE(tunnel->dead))
 			continue;
-		if (tunnel->source_port == sport) {
+		if (amt_addr_equal(&tunnel->addr, saddr) &&
+		    tunnel->source_port == sport) {
 			spin_unlock_bh(&amt->lock);
 			return tunnel;
 		}
@@ -2808,7 +2861,7 @@ static struct amt_tunnel_list *amt_tunnel_get_or_create(struct amt_dev *amt,
 	}
 
 	tunnel->source_port = sport;
-	tunnel->ip4 = saddr;
+	tunnel->addr = *saddr;
 	tunnel->amt = amt;
 	spin_lock_init(&tunnel->lock);
 	for (i = 0; i < amt->hash_buckets; i++)
@@ -2838,7 +2891,7 @@ static struct amt_tunnel_list *amt_tunnel_get_or_create(struct amt_dev *amt,
  * second amt_tunnel_get_or_create() call, which creates its replacement.
  */
 static bool amt_update_tunnel(struct amt_dev *amt, struct sk_buff *skb,
-			      __be32 saddr, __be16 sport, bool v6)
+			      union amt_addr *saddr, __be16 sport, bool v6)
 {
 	struct amt_tunnel_list *tunnel;
 	int i;
@@ -2878,12 +2931,13 @@ static bool amt_update_handler(struct amt_dev *amt, struct sk_buff *skb)
 	struct ethhdr *eth;
 	struct iphdr *iph;
 	unsigned int seq;
+	union amt_addr saddr;
 	u64 response_mac;
-	__be32 saddr;
 	__be32 nonce;
 	__be16 sport;
 
-	saddr = ip_hdr(skb)->saddr;
+	/* Snapshot the outer source before any pull can move the header. */
+	amt_outer_saddr(amt, skb, &saddr);
 
 	hdr_size = sizeof(*amtmu) + sizeof(struct udphdr);
 	if (!pskb_may_pull(skb, hdr_size))
@@ -2910,10 +2964,7 @@ static bool amt_update_handler(struct amt_dev *amt, struct sk_buff *skb)
 	} while (read_seqcount_retry(&amt->key_seq, seq));
 
 	for (i = 0; i < ARRAY_SIZE(key); i++) {
-		u64 mac = siphash_3u32((__force u32)saddr,
-				       (__force u32)sport,
-				       (__force u32)nonce,
-				       &key[i]) >> 16;
+		u64 mac = amt_relay_mac(&saddr, sport, nonce, &key[i]);
 
 		if (response_mac == mac) {
 			verified = true;
@@ -2947,7 +2998,7 @@ static bool amt_update_handler(struct amt_dev *amt, struct sk_buff *skb)
 			return true;
 		}
 
-		if (!amt_update_tunnel(amt, skb, saddr, sport, false))
+		if (!amt_update_tunnel(amt, skb, &saddr, sport, false))
 			return true;
 
 		skb_push(skb, sizeof(struct ethhdr));
@@ -2966,7 +3017,7 @@ static bool amt_update_handler(struct amt_dev *amt, struct sk_buff *skb)
 			return true;
 		}
 
-		if (!amt_update_tunnel(amt, skb, saddr, sport, true))
+		if (!amt_update_tunnel(amt, skb, &saddr, sport, true))
 			return true;
 
 		skb_push(skb, sizeof(struct ethhdr));
@@ -3165,8 +3216,8 @@ static bool amt_request_handler(struct amt_dev *amt, struct sk_buff *skb)
 	struct amt_header_request *amtrh;
 	struct amt_tunnel_list *tunnel;
 	bool full, have = false;
+	union amt_addr saddr;
 	struct udphdr *udph;
-	struct iphdr *iph;
 	siphash_key_t key;
 	u32 per_src = 0;
 	u64 mac;
@@ -3174,7 +3225,7 @@ static bool amt_request_handler(struct amt_dev *amt, struct sk_buff *skb)
 	if (!pskb_may_pull(skb, sizeof(*udph) + sizeof(*amtrh)))
 		return true;
 
-	iph = ip_hdr(skb);
+	amt_outer_saddr(amt, skb, &saddr);
 	udph = udp_hdr(skb);
 	amtrh = (struct amt_header_request *)(udp_hdr(skb) + 1);
 
@@ -3198,10 +3249,12 @@ static bool amt_request_handler(struct amt_dev *amt, struct sk_buff *skb)
 	 */
 	rcu_read_lock();
 	list_for_each_entry_rcu(tunnel, &amt->tunnel_list, list) {
-		if (tunnel->ip4 != iph->saddr || READ_ONCE(tunnel->dead))
+		if (!amt_same_source(amt, &tunnel->addr, &saddr) ||
+		    READ_ONCE(tunnel->dead))
 			continue;
 		per_src++;
-		if (tunnel->source_port == udph->source)
+		if (amt_addr_equal(&tunnel->addr, &saddr) &&
+		    tunnel->source_port == udph->source)
 			have = true;
 	}
 	rcu_read_unlock();
@@ -3210,15 +3263,12 @@ static bool amt_request_handler(struct amt_dev *amt, struct sk_buff *skb)
 	if (!have && (full || per_src >= amt_max_tunnels_per_src(amt)))
 		return true;
 
-	mac = siphash_3u32((__force u32)iph->saddr,
-			   (__force u32)udph->source,
-			   (__force u32)amtrh->nonce,
-			   &key) >> 16;
+	mac = amt_relay_mac(&saddr, udph->source, amtrh->nonce, &key);
 	if (!amtrh->p)
-		amt_send_igmp_gq(amt, iph->saddr, udph->source, amtrh->nonce,
+		amt_send_igmp_gq(amt, saddr.ip4, udph->source, amtrh->nonce,
 				 mac);
 	else
-		amt_send_mld_gq(amt, iph->saddr, udph->source, amtrh->nonce,
+		amt_send_mld_gq(amt, saddr.ip4, udph->source, amtrh->nonce,
 				mac);
 
 	return false;
diff --git a/include/net/amt.h b/include/net/amt.h
index 52d77bc6b..117515f67 100644
--- a/include/net/amt.h
+++ b/include/net/amt.h
@@ -252,6 +252,14 @@ struct amt_relay_headers {
 	};
 } __packed;
 
+/* ip6 is present without CONFIG_IPV6 too, so that code which only copies
+ * or compares addresses needs no #if; amt_v6() is then false.
+ */
+union amt_addr {
+	__be32			ip4;
+	struct in6_addr		ip6;
+};
+
 struct amt_tunnel_list {
 	struct list_head	list;
 	/* Protect All resources under an amt_tunne_list */
@@ -273,18 +281,14 @@ struct amt_tunnel_list {
 	 */
 	bool			dead;
 	__be16			source_port;
-	__be32			ip4;
+	/* Outer source address of the gateway endpoint, in the device's
+	 * outer family (amt_v6()).
+	 */
+	union amt_addr		addr;
 	struct rcu_head		rcu;
 	struct hlist_head	groups[];
 };
 
-union amt_addr {
-	__be32			ip4;
-#if IS_ENABLED(CONFIG_IPV6)
-	struct in6_addr		ip6;
-#endif
-};
-
 /* RFC 3810
  *
  * When the router is in EXCLUDE mode, the router state is represented
@@ -424,7 +428,7 @@ struct amt_dev {
 #define AMT_SECRET_TIMEOUT	60000
 #define IANA_AMT_UDP_PORT	2268
 #define AMT_MAX_TUNNELS         128
-/* Upper bound of amt_max_tunnels_per_src(), the per-address tunnel cap */
+/* Upper bound of amt_max_tunnels_per_src(), the per-source tunnel cap */
 #define AMT_MAX_TUNNELS_PER_SRC 16
 #define AMT_MAX_REQS		128
 #define AMT_GW_HLEN (sizeof(struct iphdr) + \
