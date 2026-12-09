Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.220.120.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859235;
	b=aJIG0Zn+8C4Ywtw5hfYiRCni7t75r8fHPYfjzkqis/oFPD1/L4z67myW1OZe+hWmIqS2
	 gCzhNEGX98x4VTnHrzL8W+Aq79JTvfJOl9aMkkDf7bJsdOOaeAcqUwaD5U/C0eiBgFQTz
	 sWhFbSPes9PhoSJjGQ4h/PH7fFaOXrii9/1rXaWQiLiYiQCOVT/c/tO5BSQbvjeiYXc6i
	 LtHsKZyGRbvzHYhQfluJeIM9NxlE0ZukTFP7q+jjV+rJTyaZcks3srnknimTbNq8t55h8
	 2olyqInVHbJZn3xsgdrgkwtbtjMFX2VJKWoEF7VlmDjLTP3FjB9vi68GFw6pZHqUpwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859235;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=RbykgyT0Hi/p28IZsx7vXRz9QOtHsFhowqa+NHJtTSc=;
	b=uCPl97XvoCXwKHgNTVPoXl0cInwoPNzkaieSWLrvEm49EbheW7hGDGVfbNVJRjCu3cyf
	 TVlbYuD3BDshW0Z8p87ss6/0G10Bnhlu8rMWQEp7i0u0yeOssBK95e4yS0ne1IsBv3K8W
	 GxMPppE2Trlnnexm89TBfmxmMFOYnQMoEtzWt+IPll4nwIiUldoQF6bAQKUSVHCclXSwc
	 6UPECjAnS7T72An8/mVwCR3k3eeiN2TxgPeiqVd9imxD5VJA5UIl6LRwjG6e236XV8wPi
	 oBI5gADD7pFcNtoxlqkKQH2z3l7ZJWkJpJWsv2jWO915T9OAMowdTCtNb8jlpszvcLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=grapheneos.org;
	spf=pass smtp.mailfrom=grapheneos.org;
	dkim=pass header.d=grapheneos.org header.i=@grapheneos.org header.a=rsa-sha256 header.s=default header.b=Os8ECZWT;
	arc=none smtp.remote-ip=206.220.120.4
Received: from mail.grapheneos.org (mail.grapheneos.org [206.220.120.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD7B4606A31A;
	Wed,  9 Dec 2026 23:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD7B4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=grapheneos.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=grapheneos.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=grapheneos.org header.i=@grapheneos.org header.a=rsa-sha256 header.s=default header.b=Os8ECZWT
Received: by mail.grapheneos.org (Postfix) id 5AA293C08EF3C;
	Wed, 09 Dec 2026 23:33:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=grapheneos.org;
	s=default; t=1796859227;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=RbykgyT0Hi/p28IZsx7vXRz9QOtHsFhowqa+NHJtTSc=;
	b=Os8ECZWTPyINPggzvo8KIpE7JbZRODQaB7JdD0EF79/lDyNNBaPyz2O3bqDYCN4wSZfOE9
	Toj6QFrpRIMaR2akWDKqQnZ9x+dilO2besg2FUdUBnLR+mDzxLaPaOFi0F8VhO1JZOFGab
	Vdi88pwjFzBRvFVbaZaeQ5y1xu9yo1lnx/NiwtLw5UpEpxez/XId870NQCoLnkjNdAap+p
	ZjDcocrabpyPugIBJ/aGHFEJ9JcNB6RbKroSnaAfdE+XTuabVrlTL521OjspoSGot3fzPP
	lXK/AR1VRMUcmyAWUHB+QK/jjg6uH2fmRWLLlwdIB7BX1BaB4Tf8jjpGz/TvBA==
From: liamsmith827 <liamsmith827@grapheneos.org>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	liamsmith827@grapheneos.org,
	Liam Smith <liamsmith827@proton.me>
Subject: [PATCH net-next 0/2] ipv4: add net.ipv4.fib_output_require_lookup
Date: Wed,  9 Dec 2026 23:33:29 +0000
Message-ID: <20261209233331.76979-1-liamsmith827@grapheneos.org>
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

From: Liam Smith <liamsmith827@proton.me>

ip_route_output_key_hash_rcu() builds some output routes without
consulting the FIB, or ignores lookup errors:

1. With an oif, traffic to 224.0.0.0/24 or 255.255.255.255, and all
   IGMP, is sent straight through the oif without a lookup.
2. Without an oif, multicast and limited broadcast with a local
   source address are sent through the device that owns the address,
   without a lookup.
3. With an oif, multicast outside 224.0.0.0/24 is looked up, but any
   lookup error (prohibit, unreachable, blackhole or miss) is ignored
   and the packet is sent on-link through the oif.

This is a problem for Android, which implements its VPN "kill switch"
using prohibit rules, with the expectation that all outgoing packets
traverse the rules, and that prohibit is enforced when it is
encountered. Unprivileged applications can choose the oif
(IP_MULTICAST_IF, IP_UNICAST_IF, IP_PKTINFO, etc.) or bind() to an
interface's address and trivially bypass the VPN.

For non-VRF IPv6 aside from MLD and NDP, there are no such shortcuts.
Output routes come from fib6_rule_lookup(), and per-device ff00::/8
routes in the local table keep multicast reachable.

Solve this by adding the per-netns fib_output_require_lookup sysctl
which mandates that IPv4 output routing consults the rules and routes
for these destinations, and that restrictions (prohibit, unreachable,
blackhole) are honored [1]. The sysctl limits the on-link fallback to 
lookup misses for interface-bound sends outside a VRF.

For consistency with kernel-generated IPv6 MLD, interface-bound IGMP can
still use the selected output interface directly. This applies to both
kernel-generated IGMP and userspace raw IGMP sockets.

Patch #1 adds the sysctl, and patch #2 tests it.

These changes can introduce regressions in existing networking
configurations. The intention is that the administrator who enables this
sysctl will update their rules and routes accordingly. Additionally,
userspace processes can now encounter certain existing socket errors in
different circumstances.

[1]
 # ip link add dev dummy0 type dummy
 # ip link set dev dummy0 up
 # ip addr add 198.51.100.1/24 dev dummy0
 # ip -4 rule add pref 100 oif dummy0 prohibit
 # sysctl -w net.ipv4.fib_output_require_lookup=0
 net.ipv4.fib_output_require_lookup = 0
 # ip -4 route get 224.0.0.9 oif dummy0
 multicast 224.0.0.9 dev dummy0 src 198.51.100.1 rt_offload_failed uid 0
   cache <mc>
 # sysctl -w net.ipv4.fib_output_require_lookup=1
 net.ipv4.fib_output_require_lookup = 1
 # ip -4 route get 224.0.0.9 oif dummy0
 RTNETLINK answers: Permission denied

Liam Smith (2):
  ipv4: add net.ipv4.fib_output_require_lookup
  selftests: net: test net.ipv4.fib_output_require_lookup

 Documentation/networking/ip-sysctl.rst        | 23 +++++++
 .../net_cachelines/netns_ipv4_sysctl.rst      |  1 +
 include/net/netns/ipv4.h                      |  2 +
 net/ipv4/route.c                              | 20 ++++--
 net/ipv4/sysctl_net_ipv4.c                    |  9 +++
 tools/testing/selftests/net/fib_tests.sh      | 67 ++++++++++++++++++-
 6 files changed, 116 insertions(+), 6 deletions(-)

-- 
2.47.3

