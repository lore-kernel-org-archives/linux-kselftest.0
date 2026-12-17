Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526459;
	b=BrshvWoGqHKweCboM+LBHuY4PK/Oj0R2ofkxAwvGB0QlI3+Sh4SrLc7UsA+Invb3y3C4
	 JpiAHP5B28r/j3gEgMM0WY0PZs0TnLbTSriq/xnN7GyDsJCgcbYclGuc2eKt9CdS7amap
	 GHLchMm0pJDC9ZDJS0znr17yv0qMc0fX5TRR7FUSNP+biW/69n5sit1Oj1JdCB7OinqRG
	 raqxf1/2hz3dvSgKSQgf36AWZwNtKHSuutAIVNM/cU3lPziKNhWkcxkO+ufAyYlBPCk8K
	 FoiUao3ZEe2UA7hQ3Igt8in3G9LAH3aEn7jlxomtdeYgSn5TSDW7RPWeoDZWKn9O4Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526459;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zsoQU6EOaeOStE+yozmwhsMV+UOOPjKO3p18K26hz8M=;
	b=X8oCIBSrErYj8BxOc6vtK174dYEWH9GwI5gzzaPmVS5TqyR7AkBZ2mbJUAMii5VKF+uy
	 uGLYmsWNUMyphYdtIkyksRrlBAGyttNh44ApDvhXRzv3OS++wVQroO4cU7OM7gNJDHY90
	 4XSxwAh0KPMSpEAqNe9z3waua4wZNDxOoEWF0jYEp0DJAZ4b48hbG2OHhcrs4DEh6TAkt
	 BIb5q4xHaowSNwZRiYMcVfsf0SwXqXTi6AbllE2P89VhYJRCtcyFTFz+aJFf7EQN4WsbQ
	 5cTYUqvQ+slr0V/m/RDgJwlq6iQpjeC200lBvDAq2AUPrYcVN3JfriCfwptrvg6+Kkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B040606A6B0;
	Thu, 17 Dec 2026 16:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B040606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 6C7EBC9344; Fri, 18 Dec 2026 01:54:15 +0900 (JST)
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
Subject: [PATCH RFC net v14 05/15] selftests: net: tun: send the pseudo-header sum with NEEDS_CSUM
Date: Fri, 18 Dec 2026 01:54:05 +0900
Message-ID: <20261217165415.20980-6-zakinko@snowrabbit.org>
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

build_udp_packet_csum() summed udph->len bytes with the length still in
network byte order and the old checksum in place, and the tunnel tests
set VIRTIO_NET_HDR_F_NEEDS_CSUM on packets whose inner UDP checksum
field held that value instead of the pseudo-header sum.  Nothing
noticed: a CHECKSUM_PARTIAL packet is delivered without being verified.
When the checksum is completed in software it comes out wrong, and the
packet is dropped.

Sum the datagram, and leave the pseudo-header sum in the inner field
once the outer checksum has been taken over the completed one.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 tools/testing/selftests/net/tun.c            | 11 ++++++++++-
 tools/testing/selftests/net/tuntap_helpers.h | 11 +++++++++--
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/tun.c b/tools/testing/selftests/net/tun.c
index 34de2580e32e..041bba5952cd 100644
--- a/tools/testing/selftests/net/tun.c
+++ b/tools/testing/selftests/net/tun.c
@@ -938,7 +938,7 @@ static int build_gso_packet_into_tun(const FIXTURE_VARIANT(tun_vnet_udptnl) *
 	int tunnel_type = variant->tunnel_type;
 	int payload_len = variant->data_size;
 	int gso_size = variant->gso_size;
-	uint8_t *outer_udph, *cur = buf;
+	uint8_t *outer_udph, *inner_udph, *cur = buf;
 	void *sip, *dip, *smac, *dmac;
 	bool is_tap = variant->is_tap;
 
@@ -983,11 +983,20 @@ static int build_gso_packet_into_tun(const FIXTURE_VARIANT(tun_vnet_udptnl) *
 	else
 		cur += build_ipv6_header(cur, IPPROTO_UDP, 0, pktlen, dip, sip);
 
+	inner_udph = cur;
 	cur += build_udp_packet(cur, UDP_DST_PORT, UDP_SRC_PORT, payload_len,
 				inner_family, false);
 
 	build_udp_packet_csum(outer_udph, outer_family, false);
 
+	/* The virtio header asks for the inner checksum
+	 * (VIRTIO_NET_HDR_F_NEEDS_CSUM): the field then holds the sum of
+	 * the pseudo-header, which whoever completes the checksum starts
+	 * from.  The outer checksum above was taken over the completed
+	 * inner one, as local checksum offload would have it.
+	 */
+	build_udp_packet_csum(inner_udph, inner_family, true);
+
 	return cur - buf;
 }
 
diff --git a/tools/testing/selftests/net/tuntap_helpers.h b/tools/testing/selftests/net/tuntap_helpers.h
index d6c0437136ec..6fa213f4d5d1 100644
--- a/tools/testing/selftests/net/tuntap_helpers.h
+++ b/tools/testing/selftests/net/tuntap_helpers.h
@@ -334,9 +334,16 @@ static inline void build_udp_packet_csum(uint8_t *buf, int family,
 	sum = add_csum(buf - 2 * ipalen, 2 * ipalen);
 	sum += htons(IPPROTO_UDP) + udph->len;
 
-	if (!csum_off)
-		sum += add_csum(buf, udph->len);
+	if (csum_off) {
+		/* Left for the kernel to complete: the field holds the sum
+		 * of the pseudo-header, not its complement.
+		 */
+		udph->check = ~finish_ip_csum(sum);
+		return;
+	}
 
+	udph->check = 0;
+	sum += add_csum(buf, ntohs(udph->len));
 	udph->check = finish_ip_csum(sum);
 }
 
-- 
2.54.0 (Apple Git-157)

