Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797193210;
	b=23NfdM30av8Ms4wwBmFJskn551Wn3kmlN88Hd04evBNPpL1FejA4ysK2FOyPfaXjyhmj
	 pBAy6mprzmpIh0LdyLkGLnpTk6c1paCeDGDOYvoZAFCFrvNptzVj5rRK0JOznqa+CUV3q
	 M78POWpqNO9D6Qoaa04/LryNE4iQtn+3+otq6FCC5Esy0VmaocLuIfOSAmkp2g85aTc/4
	 5BdhfAeg5/lfTCd1kyOzknNV8oawBemkRBBu02O3gYwODUixcrXZlut+PruEtNEH7o5Fx
	 sr2PaJl4WqeADK1NQDppkulBIEI1f2xXw7iYGRpydZ3m4iSIQSFm2Ntkwoic5ZxXA1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193210;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=RhQwG/6bXhv+1h3vceoDHRIQzDrQI2T18AXaLDZ990w=;
	b=C9PgjrTrYLMJ6alYeESIWWHZ15lW2+eWe0uuZOx/wPk4QCSWFI+YlSkkGPUYZ4RJqZwL
	 72915hhQGXLHCHMP9ig63jNUcQJyHME6anse/AsOFav9X6Y8D5zj7VAj8LbfU9vqvWVUJ
	 C6hcoaO1o1kiUO4+g/fxxpJuBUGF2L71iHVLSAsRwgFcb+OkUQhCX7F1WrxZ/X9ygKfbF
	 fjwLYUMSOF8MPEGVowzS61H+fGIepU7ixyY0CXK25Zt/ZdHrBcZ5BnScA8uhcMIxHrzc6
	 edSkGxuI8KV1x4tqzXYbBVOmJA5P9/y/zGqc3SAZzDmZX8LzSdHVZCG5UxxdsviGHBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATErQwzB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBBEE606A31D;
	Sun, 13 Dec 2026 20:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATErQwzB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797193210;
	b=MPwtgcWGun21aYHDy6c/82ggvflK54Pms38wiy95MRk1eKMSeMkXJKrSskH1ZPxNF33S
	 OP6OywV33vUMc2JiUV87yB5MjrS7tYjFBy+MFyMgNM3duzSmwmlrIggQdnGKAuq1kMMCn
	 37x6MwCvA3UDyAyLnZitsG1heUJjEMGnDJiulgt6GIN/6hdIX6t6onVV5Da42ngMIH1/U
	 IHJBUJSmV9zAiB7G7HAYNiG5XHvzGDVllUM/8Q0IJLffXj75IO3NV1C9rdV+GhjB1eDOT
	 Mi7gDv2ZmqwXKVwXxD+fJsNnb0BLfmb/JNa+es6FTS1/Iy3IaDaZZl7dGqlvZOCcK1Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797193210;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=RhQwG/6bXhv+1h3vceoDHRIQzDrQI2T18AXaLDZ990w=;
	b=lDC7w5XQB1CVUfvepLvZiV1zLcjmNYco//mGC4UhkqKe6n3Fju74QPkzSYPfzj8a+Xgi
	 YXtBAceLolEFXnmJO2dtieux3vkHh4ysH1Fd/WSiYZ0hvMTyJXmezyHOTt1h7Wppkuzac
	 BvW4DDuq3ODm2KKnthTPEn9G83LPz0gkCOwpeXJfrSRq5pAvRK5VEpaKdz0oBDf256W0M
	 GDDjgoEPWU+mhcxT7lGpqNItnM3EdfgSAEoySAAF1kbrzlcaB1h2cbObvBUybOlghFM9t
	 qvEpIWZJwI3MTAq5xqPrTX9/eVC6ezvkeFfBlnvPHfIg7pfjgTCN+DkRdDUWSWP4slw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CDDBB1F01562;
	Sun, 13 Dec 2026 20:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193210;
	bh=RhQwG/6bXhv+1h3vceoDHRIQzDrQI2T18AXaLDZ990w=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ATErQwzBBcHaem9RZCr8w1DUCfdXGMyMcKnDlOIrrKY3fthmD/7wC7PLrN1ldBzh1
	 gsGBQ8qKDcnrO/NSAOPR5sGv35BGGQJqN3H0W8rC9azx0of8hSzSCCsTDIT/bHs03F
	 naTDhrqxjEYLAlEh1DO0PXGwx6hS4UfMSMyMLuxLCwYNnBxYFl0qzdOLWZKX7pmFRx
	 DHgpVg++q/Jmblkv22KWrt2LcOqjwyvDZO04p22ARSMEETou+wxdIt4XToZF5MBNFm
	 neC1hnpmgwDqB6jxT9ND32NGfvE6dQluetQ6gYGACE2ZYeoGEOlJtoyuq/XZB9ECBs
	 irBc8vXUG+p/w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 24D9D53697;
	Sun, 13 Dec 2026 20:20:09 +0000 (UTC)
From: Vincent Jardin via B4 Relay <devnull+vjardin.free.fr@kernel.org>
Subject: [PATCH net-next 0/2] ip_tunnel: add a dst cache to the ip6
 lwtunnel state
Date: Sun, 13 Dec 2026 21:20:02 +0100
Message-Id: <20261213-vj_ip6_tun_dst_cache_v1-v1-0-46cc060776f6@free.fr>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPL9HmsC/x3MQQrCMBBG4auUWRswI5TqVUSGmPy142IsSQyF0
 rsbXH6L93YqyIpCt2GnjKZFP9bhTwPFJdgLTlM38ZlHz/7i2lt0HaV+TVKpEkNcIM2758Rx4pA
 S5iv1es2Ydfuf72SozrBVehzHD/Q1Z75zAAAA
To: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Vincent Jardin <vjardin@free.fr>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797193208; l=1538;
 i=vjardin@free.fr; s=20260525; h=from:subject:message-id;
 bh=Ty+BTT+ZDcddDMpBceZcoqwCp+mrskpiAJ7UZvkWnZU=;
 b=SrOsVePdo6aT3V1w4b6peRONH8Ua32RlyeEVK0c6DNPCpLVO5XkJcrL0Jy37XdIrj6NX2H0Ke
 Ce+mM3VJUVgBr2kuUwlNLMcXUHmY1M0KEQ4WWxw7HhrWtjHOuoAqReE
X-Developer-Key: i=vjardin@free.fr; a=ed25519;
 pk=hppgLeFpGpKOi7LNwGEZ4jOYofJCoGd4Jf1ltAabiLw=
X-Endpoint-Received: by B4 Relay for vjardin@free.fr/20260525 with
 auth_id=871
X-Original-From: Vincent Jardin <vjardin@free.fr>
Reply-To: vjardin@free.fr

The "encap ip6" lwtunnel state gets the dst cache that "encap ip" has:
a metadata UDP tunnel no longer looks up its IPv6 route per packet.

The selftest lwt_ip_dst_cache.sh counts the FIB lookups of a bareudp
tunnel for "encap ip" and "encap ip6", checks that a device that sends
from another netns fills no cache, that the tunnel follows a change of
its route, and that states with a filled cache are replaced and deleted.

Benchmarks:
                                      FIB lookups      time
  1000 pings, before                         2000     21 ms
  1000 pings, after                             2     16 ms
  20000 pings, 500 more IPv6 addresses
  on the path, before                       40000   1491 ms
  the same, after                               4    212 ms

Signed-off-by: Vincent Jardin <vjardin@free.fr>
---
Vincent Jardin (2):
      ip_tunnel: add a dst cache to the ip6 lwtunnel state
      selftests: net: test the dst cache of the ip lwtunnel states

 net/ipv4/ip_tunnel_core.c                       |   9 +
 net/ipv6/ip6_udp_tunnel.c                       |  28 +-
 tools/testing/selftests/net/Makefile            |   1 +
 tools/testing/selftests/net/config              |   2 +
 tools/testing/selftests/net/lwt_ip_dst_cache.sh | 425 ++++++++++++++++++++++++
 5 files changed, 464 insertions(+), 1 deletion(-)
---
base-commit: 5d3c93171e62a9892679b0c19d591533521a24bc
change-id: 20261213-vj_ip6_tun_dst_cache_v1-b82c82addef9

Best regards,
-- 
Vincent Jardin <vjardin@free.fr>


