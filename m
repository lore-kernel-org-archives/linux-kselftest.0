Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291306;
	b=gXa0gCJEEdMy2fUzwUKS28zNHNKCj1L/tCfbKtHuNlC/Gjr8wU9KsIAJuMYZUg0mJ6kQ
	 sQAeU3N5VG1CA41bEJK9Vn56pV1F2fBZJRVB9AhP7af7Hbep0x3hTPew40IRx5pUo2smO
	 1mEbJ4lDAknfg5/va2b73NJ1zBOtw1kV4+j/f5skIa2eN+dYBWTaBvx3ILSdFSu0E6Y0c
	 aFSOX9DwZZtXQn7bueYxQjSjnMDNLm8s9fk9ASDzBmi5IETX5AuHuBEELUWUPFDV3HD8v
	 m8CWz6/NI9YIvkt7WELbSNeVrSUxfbs2/QToBQrIhYXNyhIBCabW9Mcch9SVaAn0kDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bmlujl38bYjaDF/Sm1HaVlqSBkY7KOjJeG+B3CX4vOg=;
	b=OVwhFBBQc7H4VNbCX0z0ayyRHjdCENylJSaTaS4RNfV/yfzj18jNrTubdmI7PaGkc9vS
	 ovyaxaHk4YTsysR7DNEXZa6a+d54EbrVDgQ+yEUD8cf/So4FdCp/HxprCzn+Z+BcNGMTr
	 z4UzmgdSydz5/PK/A8TmJftfXCuZeZANToNVrP/0khRjDy2Qq2f1Tgclyfp9fbzAwJdcg
	 BsFWjW+7ZLMB/jtjnaSVrDrnCmyBlBvm1s17TZekRpZtqI1HUO9d6M/LE6Aesm/cCNRyf
	 XcIxiCscg6Aea2N2ewrfIyRadK+FyZ3iYpzV7Be5PAhEZYXq/NETbN90B7qSmCD75bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=rQkHrUHh;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02EC5606A6B1
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 23:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02EC5606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=rQkHrUHh
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3282db206d3so238424eec.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 15:35:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797291304; x=1797896104; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bmlujl38bYjaDF/Sm1HaVlqSBkY7KOjJeG+B3CX4vOg=;
        b=rQkHrUHhOzXCFFvPHYWjh2BlqC4wmK3SJ084CUCwzOz3yv+oQxQIwZKF12P7UhNlwp
         oFfZigZAsSGlgpTzpZFo+peID5A6X6OAI+EkGIcFVZcSfw2Co5i3jWbH8G5xLRHp3fhU
         PHjGtckC2iEdHlsHUXCfAtHTlBhAp7t0ZlYEF4lAkwYZm0ypP8meBiRzZDeBxS+SIaqI
         Y8y8XMuqeFwkCbwfISiTwAYG9KgBo+nslEoxHLBMif8cwnNTEJoraDJJYYir0ZHgdlWK
         1OAdPjQdKydg57Lu7k1TudRypnueqPFg+9Tyo+kBPnh+OL5h/1+TUtSCOPywEal07i1n
         873w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291304; x=1797896104;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bmlujl38bYjaDF/Sm1HaVlqSBkY7KOjJeG+B3CX4vOg=;
        b=fe1/aplo6C5bNjy4CHNR5fzetL0j2dw4T0Sjvt62jBvX6GRjObnVstomRqSAEsdruC
         YS04VAMvLRaQ439yx0kleMRQgoJN3iONXWyQ7dOlsmDfKtPnMj72FKlMRdmSLtYkf2j4
         oMhiAt4aN0qh6k0aYn5/bjdL2zu83j46hqRHzleHZhwitV2lVU4LWbb0YPNLNnmaEf+C
         4y/8IBBx4VNMYZV+phGyr0DVW1MvVPfstgFy6a84E7HhNSgfmG5lCevPR5MmW+pAjqMo
         8TJdvVYfgeNC4mnnP+bUTDKwz1dWhjJgOpepZVBFgU3+sF/IFWYBNYSqxQraIQWU/ZtO
         oyZg==
X-Forwarded-Encrypted: i=1; AL+hErH9HIWCXRrcfoGsi/tRXEnIMZEigCC6zKmJqnZ9AWMORil8g2nmVjptM30FDMd1O7uaXP1hWDnHYVBVw295obk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEA7yPT6QFlbIu1ECOWaSGOSoZV1jWU+k8IycYAvGFahXGR6ge7
	WA6ylyNe5o+Q7GAi4t6qBLpyIQSK8WNVJ9m1G6OTNDexH6UCg6w1LZDByJtcb0+d+4E=
X-Gm-Gg: AZFdTZeZfbphhVsIo2r+96M7dJM7aeiliNH2F/SjNR9XyK+IJsgjFvwwtArZJbC5EFb
	yfF687rdL0/eEHdGm3vZvJcn1eCCs0ebIuRq2OVHpF7VwMtKL7nZh5/HM2SG2b06e+ELn461mK7
	f8O+ba0LolcBBOJhjJyBmiiI5TrdJ8xb7/TYYTfiRX1HM0n4qM7hDTu4C52H9XPiB/s002KIP3K
	PNQ/4RmzQ/J+Ztgex/mkv+Eu0Zi9ZtbnGCMm7Tq049shzP+dsLBdw0Y9116T8k4mY7L5b1HdfLL
	JFAlsrE1V0f2+cqQaONzE/mmqrWPao2LK9c4enr8ctorC+l5JoHE20RbkdRrej4lZj9dKiOONIW
	YPW9hbMqLjyXRwoR9BpP0npL2w7CCQW/VHVH0BTXFUcL9mMs41iLJU+e8v3yVf/jady5U+/vE5e
	nJ373lD020tlH7AAz4ab1qFW0ZAHbFbVLIPltUnoW5Re3CmHfqQI6b/ix8HAmigyfh+x7ZwSfbp
	m1edT9RLwWrvpgQ5zfWow5/JXvxuwLqSKjFXhiRMLdxUd4N0A8ZBzrCgieqnF2x4xyrc2HV3m3X
	Y6sGEFOjzf4qPMjPZ9uYylVxaP9O9E7Nn4LEYKS3/LV6C537ia7/m60DWaOvf7He3sm+SvMaOSP
	z/OMbiHUixuHO04qwfNzxgdqfTXE=
X-Received: by 2002:a05:693c:3116:b0:386:e9bb:d9d3 with SMTP id 5a478bee46e88-389fc9623f8mr10772125eec.28.1797291303873;
        Mon, 14 Dec 2026 15:35:03 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm250035eec.19.2026.12.14.15.35.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:35:03 -0800 (PST)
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
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Subject: [PATCH net-next v7 03/12] amt: key relay tunnels on a union amt_addr endpoint
Date: Mon, 14 Dec 2026 23:34:45 +0000
Message-ID: <20261214233455.666983-4-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214233455.666983-1-omar@blockcast.net>
References: <20261214233455.666983-1-omar@blockcast.net>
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

A relay finds a tunnel by the gateway's IPv4 address, a __be32 taken
from ip_hdr(skb)->saddr, and its UDP port. On an IPv6 outer transport
that would read four bytes from the middle of the source address.

Store the endpoint as a union amt_addr, moved above struct
amt_tunnel_list. Its ip6 member is not under CONFIG_IPV6, so code that
only copies or compares an endpoint needs no #if, and the tunnel needs
no family of its own, as the socket fixes it. amt_outer_saddr() copies
the outer source by value before a pull can move the header, and
amt_update_handler() and amt_request_handler() use it. The Update MAC
becomes amt_relay_mac(), one siphash() over {address, port, nonce}; only
the relay checks it, so the IPv4 value is not visible on the wire.

The per-source tunnel cap counts an IPv6 /64, not an address
(amt_same_source()), because a host can use any address in its /64 and
a per-address cap would not bound it. Unrelated gateways in one /64, as
on a SLAAC link or a hosting provider's subnet, share the cap and one
of them can use it up; they keep their own tunnels, found by full
endpoint, and a full table refuses new gateways and evicts none. A
party delegated a shorter prefix still gets one source per /64 it
routes: with the default max_tunnels the cap is 16, so eight /64s fill
the table, as eight addresses do for IPv4. The relay cannot see the
delegation size; the cap bounds one source's share, not the number of
sources.

amt_v6() is still false for every device, so there is no functional
change.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c | 113 +++++++++++++++++++++++++++++++---------------
 include/net/amt.h |  18 ++++----
 2 files changed, 86 insertions(+), 45 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index f4d45781d..29e518687 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -96,6 +96,29 @@ static bool amt_v6(const struct amt_dev *amt)
 	return IS_ENABLED(CONFIG_IPV6) && !ipv6_addr_any(&amt->local_ipv6);
 }
 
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
+/* One siphash() over the padded endpoint serves both families. */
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
@@ -187,6 +210,19 @@ static bool amt_addr_equal(union amt_addr *a, union amt_addr *b)
 	return !memcmp(a, b, sizeof(union amt_addr));
 }
 
+#define AMT_SRC_PREFIX6_LEN	8
+
+/* One source for the per-source tunnel cap: an IPv4 address or an IPv6
+ * /64, so that one host cannot reach the cap from each of its addresses.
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
@@ -699,10 +735,16 @@ static void __amt_update_relay_status(struct amt_tunnel_list *tunnel,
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
 
@@ -1287,12 +1329,12 @@ static void amt_send_multicast_data(struct amt_dev *amt,
 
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
@@ -2723,21 +2765,21 @@ static bool amt_membership_query_handler(struct amt_dev *amt,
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
- */
+/* An eighth of the table per source, within 1..AMT_MAX_TUNNELS_PER_SRC. */
 static u32 amt_max_tunnels_per_src(const struct amt_dev *amt)
 {
 	return clamp_t(u32, amt->max_tunnels / 8, 1,
@@ -2751,10 +2793,10 @@ static u32 amt_max_tunnels_per_src(const struct amt_dev *amt)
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
@@ -2771,12 +2813,14 @@ static struct amt_tunnel_list *amt_tunnel_get_or_create(struct amt_dev *amt,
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
@@ -2803,7 +2847,7 @@ static struct amt_tunnel_list *amt_tunnel_get_or_create(struct amt_dev *amt,
 	}
 
 	tunnel->source_port = sport;
-	tunnel->ip4 = saddr;
+	tunnel->addr = *saddr;
 	tunnel->amt = amt;
 	spin_lock_init(&tunnel->lock);
 	for (i = 0; i < amt->hash_buckets; i++)
@@ -2833,7 +2877,7 @@ static struct amt_tunnel_list *amt_tunnel_get_or_create(struct amt_dev *amt,
  * second amt_tunnel_get_or_create() call, which creates its replacement.
  */
 static bool amt_update_tunnel(struct amt_dev *amt, struct sk_buff *skb,
-			      __be32 saddr, __be16 sport, bool v6)
+			      union amt_addr *saddr, __be16 sport, bool v6)
 {
 	struct amt_tunnel_list *tunnel;
 	int i;
@@ -2873,12 +2917,13 @@ static bool amt_update_handler(struct amt_dev *amt, struct sk_buff *skb)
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
@@ -2905,10 +2950,7 @@ static bool amt_update_handler(struct amt_dev *amt, struct sk_buff *skb)
 	} while (read_seqcount_retry(&amt->key_seq, seq));
 
 	for (i = 0; i < ARRAY_SIZE(key); i++) {
-		u64 mac = siphash_3u32((__force u32)saddr,
-				       (__force u32)sport,
-				       (__force u32)nonce,
-				       &key[i]) >> 16;
+		u64 mac = amt_relay_mac(&saddr, sport, nonce, &key[i]);
 
 		if (response_mac == mac) {
 			verified = true;
@@ -2942,7 +2984,7 @@ static bool amt_update_handler(struct amt_dev *amt, struct sk_buff *skb)
 			return true;
 		}
 
-		if (!amt_update_tunnel(amt, skb, saddr, sport, false))
+		if (!amt_update_tunnel(amt, skb, &saddr, sport, false))
 			return true;
 
 		skb_push(skb, sizeof(struct ethhdr));
@@ -2961,7 +3003,7 @@ static bool amt_update_handler(struct amt_dev *amt, struct sk_buff *skb)
 			return true;
 		}
 
-		if (!amt_update_tunnel(amt, skb, saddr, sport, true))
+		if (!amt_update_tunnel(amt, skb, &saddr, sport, true))
 			return true;
 
 		skb_push(skb, sizeof(struct ethhdr));
@@ -3153,8 +3195,8 @@ static bool amt_request_handler(struct amt_dev *amt, struct sk_buff *skb)
 	struct amt_header_request *amtrh;
 	struct amt_tunnel_list *tunnel;
 	bool full, have = false;
+	union amt_addr saddr;
 	struct udphdr *udph;
-	struct iphdr *iph;
 	siphash_key_t key;
 	u32 per_src = 0;
 	u64 mac;
@@ -3162,7 +3204,7 @@ static bool amt_request_handler(struct amt_dev *amt, struct sk_buff *skb)
 	if (!pskb_may_pull(skb, sizeof(*udph) + sizeof(*amtrh)))
 		return true;
 
-	iph = ip_hdr(skb);
+	amt_outer_saddr(amt, skb, &saddr);
 	udph = udp_hdr(skb);
 	amtrh = (struct amt_header_request *)(udp_hdr(skb) + 1);
 
@@ -3186,10 +3228,12 @@ static bool amt_request_handler(struct amt_dev *amt, struct sk_buff *skb)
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
@@ -3198,15 +3242,12 @@ static bool amt_request_handler(struct amt_dev *amt, struct sk_buff *skb)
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
index 4c096590d..82ab63876 100644
--- a/include/net/amt.h
+++ b/include/net/amt.h
@@ -251,6 +251,12 @@ struct amt_relay_headers {
 	};
 } __packed;
 
+/* ip6 exists without CONFIG_IPV6, so copy and compare code needs no #if. */
+union amt_addr {
+	__be32			ip4;
+	struct in6_addr		ip6;
+};
+
 struct amt_tunnel_list {
 	struct list_head	list;
 	/* Protect All resources under an amt_tunne_list */
@@ -272,18 +278,12 @@ struct amt_tunnel_list {
 	 */
 	bool			dead;
 	__be16			source_port;
-	__be32			ip4;
+	/* Outer address of the gateway endpoint, in the outer family */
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
@@ -423,7 +423,7 @@ struct amt_dev {
 #define AMT_SECRET_TIMEOUT	60000
 #define IANA_AMT_UDP_PORT	2268
 #define AMT_MAX_TUNNELS         128
-/* Upper bound of amt_max_tunnels_per_src(), the per-address tunnel cap */
+/* Upper bound of amt_max_tunnels_per_src(), the per-source tunnel cap */
 #define AMT_MAX_TUNNELS_PER_SRC 16
 #define AMT_MAX_REQS		128
 #define AMT_GW_HLEN (sizeof(struct iphdr) + \
