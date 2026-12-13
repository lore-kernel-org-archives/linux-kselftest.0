Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797193952;
	b=vuUNUehC/WO6lwnPR5quW1Rt+/z85sTBvMZRU2h6j8PaZceifUajYPBauwdwaMU92YU7
	 ugEZgyetVkWozgSJxRkNtHBNHBwsiyy4oIejkzLIo0iADKijqC/JveESJyAPQFpOVoJ9X
	 BU/ZZbU9DXvLuxFQ9kriF2duFA0rsGAwYc2/Ep54Po3dVLdt6CiHaSGzNRE1QasdRM79v
	 pDWS+chiNPgjSvcHliTYYzKpnMaQYxLZw9At7q/WNZcX3Jcc7ZzpVXgsfX/dDOuu5NmZw
	 fTpv4JJPU3XOoUMApo2QQgXAnU5he7lewz0eCp7Rc/CnRTaWrWaoeVYVQc2HrKcUBfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193952;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pquBcfaxdc08BSA1kroucac/Pz8yRfE3bxXju0m2qJc=;
	b=Qz8gDEvLPo8K/gc2SAlqnMtQgy/Zgecx7YUWSVrej8ay09QxFMRzuj/3OWTtCmtI9Bop
	 jLtXCOLrHacFqY99Nsk8gH2Yva7o+vc7Gvn1S4V0x9GtRuPvRa24UVXtUXahtZ9onePhb
	 l/h043Won7f0YMfWnl1Zy/nhjG/gfEZg/Hwy+XRGW4r88Ayo3G9Uj33Nf8rA23VSSe19n
	 pMHMDb88K5iiXV/jVbOoNsK206DuNCJ2MNaqm8ynjq3EwPRQ1B4zSfNmplXrhFwai320A
	 FVspnSkHriTnARtxY+opE1t76xAkgfjavSzqw4wymmQNEELs8O4mppp4lU+av6lj/KA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g3IDyhbZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE910606A32F;
	Sun, 13 Dec 2026 20:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g3IDyhbZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797193951;
	b=Sl+wNqnItFuWDrdBI+cV09aPD4iRcDyoE7d0DvqV1nSC/8twzm6wxB3xCfodMSrimTB+
	 p5d1DWXy6FtT7X+BqgeMcn5WGlsNJXXoYLbXHICRejjPNCPi8XhYO1FvBAsygAMBVHR1K
	 j26vAApe4nvi815NTvk0FIH9s9q+wwiDhy6f42+09ZQZ5CJoiTpx5MoKYcq77GaBAiZc8
	 fKnf8ZI6kBoUWt9h6PfHJQcN0O1MbeVazeTlL+QjkIuhISsiF+TT3G3dbSSLHPbHAIzet
	 G+KFMZ1/DEk3LTRSWxFTUcf04/P0+8LLTjWCEUJ1MEUQ/2zIpTyVeuktsatIpZO9heQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797193951;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pquBcfaxdc08BSA1kroucac/Pz8yRfE3bxXju0m2qJc=;
	b=OJc5EpFyC3BHnm14h2RAyIprOpNAi4cMagOh5m95cnomVUmOuiDXlbff4ihbC0REQwoO
	 vXvCQkqmS2Ir+ZVqq5YPQ9IWJE50lFQUE2c7W3RWxHBLQOf1Kz6iCbB/HJ6hk4Wwhj5iW
	 0XEBvk0gmFNiEZae/Lm4CM1Gz0PaAYOZyUyMmu6X6EkjqHMzc3zqIEFHycAe18qEtUiFK
	 QO1ZHvWWMHHy3eRAWX2xlAWmwOjQB8AMk9RseBEw3K4hYSTHiux0nj877Cfk+fICOk7X3
	 x9CR2In63js6j5bEHv6m+BWT2539WbGRiTvJlMuQtKeBOtyJodVXKZlFtakPQameseg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3AF571F01563;
	Sun, 13 Dec 2026 20:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193951;
	bh=pquBcfaxdc08BSA1kroucac/Pz8yRfE3bxXju0m2qJc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=g3IDyhbZiu7POp2UZ1Wc/oDBAHQynbrNe5MgskHIA6HEdPyp9zZ9Z3HYbnpbz9ylD
	 YURXQfNlMO68n81IRuhUlL8CUius/tEyYMy8rDdXVSmUXtvVBq4IGbYs/0ThUiq4oL
	 UAgbOciqTyuyJCVyPp01XHi2UzSquLgSnUBvDq3+iMj5GF7arErHu/C32ty3vR1IlB
	 mVbJbkTkDfcT7yl5xOAL5URdDQ0edzLuckXfWjxxdvgH131ZlRd4KtJ1Gf4FK38uf3
	 9ar5gA8qqChaCZBsWLa0rQoAMd7ubklzSDc9qSy6WuueJkEaGUTYxjxUntb/MGsQ3h
	 BnTmXiAxd011Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B3BE3536A3;
	Sun, 13 Dec 2026 20:32:30 +0000 (UTC)
From: Vincent Jardin via B4 Relay <devnull+vjardin.free.fr@kernel.org>
Date: Sun, 13 Dec 2026 21:32:28 +0100
Subject: [PATCH net 1/2] udp_tunnel: do not cache a route of another netns
 in tunnel metadata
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
Message-Id: <20261213-vj_udp_tunnel6_md_cache_netns_v1-v1-1-99ce1c07e215@free.fr>
References: <20261213-vj_udp_tunnel6_md_cache_netns_v1-v1-0-99ce1c07e215@free.fr>
In-Reply-To: <20261213-vj_udp_tunnel6_md_cache_netns_v1-v1-0-99ce1c07e215@free.fr>
To: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Vincent Jardin <vjardin@free.fr>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797193949; l=2339;
 i=vjardin@free.fr; s=20260525; h=from:subject:message-id;
 bh=d1P3H7EDOH2LWJzvZ+x6KslYI7UcXcuJZoGcW3uCYUU=;
 b=5sVJSEJlOHHzxCCX4qq0WbLUB3Ms/K22iuUGfzKdIpPljYPbxd/qRJhLz275y9QM9pWBeZzhn
 5gzt1vrbVoWDAlHqwa9+CP881dLGW6Bzo5OPcKuyAN9g4QZiheRCX3u
X-Developer-Key: i=vjardin@free.fr; a=ed25519;
 pk=hppgLeFpGpKOi7LNwGEZ4jOYofJCoGd4Jf1ltAabiLw=
X-Endpoint-Received: by B4 Relay for vjardin@free.fr/20260525 with
 auth_id=871
X-Original-From: Vincent Jardin <vjardin@free.fr>
Reply-To: vjardin@free.fr
Content-Transfer-Encoding: 7bit

From: Vincent Jardin <vjardin@free.fr>

Fix:
  BUG: KASAN: slab-use-after-free in dst_destroy+0x2e5/0x350
  Read of size 8 at addr ffff88810c1c0d30 by task swapper/2/0
  Call Trace:
   <IRQ>
   dst_destroy+0x2e5/0x350
   rcu_do_batch+0x285/0xfd0
   rcu_core+0x33e/0x7d0
   handle_softirqs+0x242/0x9a0
  Allocated by task 246:
   copy_net_ns+0xc1/0x610
  Freed by task 13:
   cleanup_net+0x4c1/0x9d0
  The buggy address belongs to the cache net_namespace of size 8256

In metadata mode, vxlan, geneve and bareudp cache the route to the
remote in the tunnel metadata, which can outlive the link netns: an
IPv6 dst then points into a freed struct net. Skip that cache when the
link netns is neither the netns of the device nor init_net.

Fixes: d71785ffc7e7 ("net: add dst_cache to ovs vxlan lwtunnel")
Signed-off-by: Vincent Jardin <vjardin@free.fr>
---
 net/ipv6/ip6_udp_tunnel.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/net/ipv6/ip6_udp_tunnel.c b/net/ipv6/ip6_udp_tunnel.c
index 32525a051a6f..7e6d6d3a63ff 100644
--- a/net/ipv6/ip6_udp_tunnel.c
+++ b/net/ipv6/ip6_udp_tunnel.c
@@ -9,6 +9,7 @@
 #include <linux/in6.h>
 #include <net/udp.h>
 #include <net/udp_tunnel.h>
+#include <net/dst_metadata.h>
 #include <net/net_namespace.h>
 #include <net/netns/generic.h>
 #include <net/ip6_tunnel.h>
@@ -113,6 +114,23 @@ void udp_tunnel6_xmit_skb(struct dst_entry *dst, struct sock *sk,
 }
 EXPORT_SYMBOL_GPL(udp_tunnel6_xmit_skb);
 
+#ifdef CONFIG_DST_CACHE
+static bool udp_tunnel6_dst_cache_usable(const struct sk_buff *skb,
+					 const struct net_device *dev,
+					 const struct net *net,
+					 const struct dst_cache *dst_cache)
+{
+	const struct ip_tunnel_info *info;
+
+	if (net_eq(net, dev_net(dev)) || net_eq(net, &init_net))
+		return true;
+
+	info = skb_tunnel_info(skb);
+
+	return !info || dst_cache != &info->dst_cache;
+}
+#endif
+
 /**
  *      udp_tunnel6_dst_lookup - perform route lookup on UDP tunnel
  *      @skb: Packet for which lookup is done
@@ -146,6 +164,9 @@ struct dst_entry *udp_tunnel6_dst_lookup(struct sk_buff *skb,
 	struct flowi6 fl6;
 
 #ifdef CONFIG_DST_CACHE
+	if (!udp_tunnel6_dst_cache_usable(skb, dev, net, dst_cache))
+		dst_cache = NULL;
+
 	if (dst_cache) {
 		dst = dst_cache_get_ip6(dst_cache, saddr);
 		if (dst)

-- 
2.43.0


