Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.68.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754602;
	b=5LzvAArAhQH/Bb7fSWwE49EApQIa+nW8YO+ymSadE9b7fYhtlzq2K7/yUz/2bxCZLCR+
	 bo35vwLN0QApcsLytbOfMs3Vk9y4QX9rvw5QPu1YDOi51TqylvQg7om3CIsEayfTYp0hs
	 CDUrg4GcjEbQr8afCfaVmdy4XBINRnUiruP4IvIUahGoh6SVd3te8Bp3DdF/XjOONmups
	 zyWKhkhCpL+718uOD33xIYiYz/SZPC3K0qjnjskHXe3qevGmSJoGmDo2MZmEhZK9GA3If
	 0h9KSJJtgsjSKFeci/i/GBROcc6y2WlEcGkQjEi8WkqJzWH2OluiSYDvHXNU3P2g0Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754602;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Info-Out:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=RM7zgB//ubUMI2xD7zwIe0mzDP22Z8EPg8E+zeyImE4=;
	b=T2at9dOBi2KHwCOZpkIOzLtFwQCwMU3Gq6n9CGmoK0egHXE9Ge/UM4nrCGUljpoICr1d
	 wvpUXie8x0gruxAPtlDOoKocY+GHPClIj86pIAQXRv3cCEXFICNXXK6iLKrmPIJqTlGxJ
	 4vo6tHV9PPW7fsMtcDjCCcxf2Sv5Nl3/zQYj5dwnjmED3kaIOz1q/mF0Rw662kGFs3TXR
	 OPA+YJ58Zb4zAjCPSCPh8+GJbQu17eD1P0Y/FJyhsOLnIA5NsRKgql45XhneGPi6G75Im
	 oHBZuLxAYvwS73plg1ea59z6nqdknfDBQkQbk7QnwjrpVVKKakM5yF+DSmG/v5zSy7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=verdict.gg;
	spf=pass smtp.mailfrom=verdict.gg;
	dkim=pass header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=PZhH9xbn;
	arc=none smtp.remote-ip=57.103.68.123
Received: from outbound.mr.icloud.com (mr-2001j-snip4-11.eps.apple.com [57.103.68.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3FF606A33E
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 18:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC3FF606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=verdict.gg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=verdict.gg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=PZhH9xbn
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-3 (Postfix) with ESMTPS id 9C1E91800105;
	Tue, 08 Dec 2026 18:29:58 +0000 (UTC)
X-ICL-RepId: 01a256eb-6a20-70e6-b8b6-a16d5a7c818b
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verdict.gg; s=sig1; t=1796754599; x=1828290599; bh=RM7zgB//ubUMI2xD7zwIe0mzDP22Z8EPg8E+zeyImE4=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=PZhH9xbn6xH5d/hFGFWRriarxL5jYaPUf8tjlsBeYbWQ9xtKBLl1abXnq/YziiuTa7IsoWEmidTRMS2m/B/InQIZjM9QhJkuaVMZT1uvRjZ84wxS3rgLLc9ef8vblHb4bUw6CjGUrzYzIK3W9ZpbpNdaK5cljWP6EmVMmoeidlLY9r2KDcQOldItOUbnh68pYlB5gU9H7FRmejq5T9voxm7eWEruV2jS3apoOfQ7F+5HIkiOBJuWWHohHd4LQnR0JpnmI8ziCl6fXJwmuJCRtIi0dmJ69Ow5v9hBVq5uwdjA0yc0TzlukWNFhVlWzGmz0bPtCEMPVerifdSWOfYWTg==
mail-alias-created-date: 1621344842221
Received: from DelNac.mail.msk (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-100-percent-3 (Postfix) with ESMTPSA id B40171800710;
	Tue, 08 Dec 2026 18:29:55 +0000 (UTC)
From: Vladimir Vdovin <deliran@verdict.gg>
To: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Vladimir Vdovin <deliran@verdict.gg>
Subject: [PATCH net-next v6 0/2] ipv6: Cache pmtu for all paths of a multipath route
Date: Tue,  8 Dec 2026 21:29:38 +0300
Message-ID: <20261208182940.78609-1-deliran@verdict.gg>
X-Mailer: git-send-email 2.56.0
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2NiBTYWx0ZWRfX10kuAW3qBAaC
 m0phR9GONARJul6ct8E2c5o0D3BKH3/8AxP8FnyQqi/JOwjXd/5S/SK2ErbOZR2Wt2DkI64QWZm
 WISexXpjfgb0kPD9W/rwutYCUtm8eKg=
X-Authority-Info-Out: v=2.4 cv=C658WgP+ c=1 sm=1 tr=0 ts=6b184ca6
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Lz8lNifEoAKVmCoaIBl5:22 a=E8jVII2KK7UpWL7BkZCs:22 a=VwQbUJbxAAAA:8
 a=TMXLuFI0AHPqnMfZkS0A:9
X-Proofpoint-GUID: LBrcwUBLEC8O55iO7PeJNw-L0N67R8pe
X-Proofpoint-ORIG-GUID: LBrcwUBLEC8O55iO7PeJNw-L0N67R8pe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2NiBTYWx0ZWRfX22TaW+jxOEs5
 igJ2+N7n+zlUizlkLnlw225LLJq9vngmxsWP7obRQAcVqzWxo9pVeuzu81ihsw/LNDAlxL7JPRC
 9G5349ZHPrevGdWTR6tseincMhcU5uW8kEGrajDAb0cM/5NaMcw4uBv1VTUD8j2O7xCoi4UEgBH
 Dl9OCaxrmu9bfKVWlYwECMfR3f5R6mmJZzJKcFVdbC1SioGB0c2klOJPUfoe0Mzsm2ZP4FVaG+K
 beNYa5HWrmZkqgvXyMuQqEYtfpNebX8TybDCu8CJu9iWfmG8uB8qpTvqifJaFHawUf0iCXag4PV
 xGJu1FmgfBFXvJ9grXXuNMjPKWsvREikX3GZTX61uphiMbYZRSxPeanRBDDUYw=
X-JNJ: AAAAAAABjZkRp3mfk4Qm/YsxdGXQSzeO2m8GrzZZ3VeS7Q/iUG04Egu9HSrYo99fMWLnnR
 LCQfZXfu5IfO54AD+fpYSE6mDzexEVTHuSAgOUvFxI4rPemuCWus38ncHRT0l+HjFnuwda
 C5HDnS9uLZi5Ou/EbhyZwRp2zdOgkgei+oUA0rZAkl38R8JFQ4G7cv0JmAErmqCibYOlVo
 3lxE0b3TfYyWVAlhzqAfPYw7VoPKz8iCPytAKy1sINfue+x2wErd/RFZS+Fosv7PgW9Wv+
 E1OUwsF+fjqwa9+vXLRLdSEvjH1pX1e4hU1al4pS8dO1Jl8wbuyCjNIdoSpAGfdeK88jy6
 Gr6Wj3uQlf7EK+UiFxyS6K85OYEWJZ4PVePOlJuKmJuoAxNhdn01l6hxdYyZzSsQbkqB+0
 XqF6sIjbPP2TAhR80zb3HBaHd+FebFs/rqK1vY2TkRJY0iQkK2VRdZc99/Xy3Oz1MmAB4y
 CZ+ONEg/6OX/P1qlwJRfNn6FNDX4X+OYCsUK9JASRkerguVkdEb6YE8Q8DK5elrGf5XB28
 zJ+Xap3kpGPS91Z5THo2pe7LyP/L6twA6KDkj5YhRAEoKZVTmU7Vl1IrLQiBdgfD6agef0
 3B+T82dGiIrGRlZoq5neIYL/sWM/xAPz4yScwMCy3hvVtKFp4nOCp9re8MbPbIN7GfowBM
 neLxi1G8lvMyrU1OApQxHWneqtu6wxrUgevgqdZiM2pfLixv5hRCqO7xwyTMNClcP6WmXI
 CDCPO2CmoQmuX2OtTzZkKLVSnvPM4QTomvZnC2wh2x+rUEefXd2sSdyNHTrYo6auawqkXj
 PBpe7qPQaZF5+L5vtOWrD/2wgn+nhgSTjQZvuZHWek4QeM9DxuDDfXN6/HYZN+9BH79Nyv
 ofwQKcP/i6OHPxHt6wO5i+TpD2qUoNsMlJ0jHelYvtgVx9HnETDrPLjOc0qTZxO5oMl6K3
 PN2CyXBV8cNb3+L3LfrYl0/tSFWCloWpeEeP4EEtO/1udDg5jXmO4kQGk54tcC3325K8nK
 akxRbyXrOBhtIGRGnxdrl1IXNqJdcmIhLYcr4TU69ojdjeKgTdBx22Ojp5oxi5ZmiaXuoI
 JLRMo0/fmhIK8//H0G1sl0xapjs176l6H8CrsuFJVsKjL7vpO0uQm0z8RMsfewiW+YiSCi
 +zeKEary76l9sLrS9QM+YhR5mhjhPjD0fRhCGnfUPr8n/Qn/EqNjhyiPpGNmS0icUf2901
 YJw9SyqsxLUVR3Eh5X8kVERrrvRq81CotZF54q2K1D0ZAbnmYF3JgvK7yrh0rTHWqUyo4g
 0Zu+dbN3Je605c2R0b

Commit 7d3f3b4367f3 fixed an IPv4 PMTU issue that caused packet loss
on flows behind two ECMP uplinks in production. This series addresses
the IPv6 case deferred at the time [1]. The IPv4 change from v4 was
merged separately [2].

When a Packet Too Big reports an MTU below that of the looked-up
route, patch 1 checks each nexthop and lowers its PMTU where needed.
Patch 2 tests IPv6 paths with equal and unequal MTUs.

v6:
- Explain when the PTB lookup can skip an update on the original path
  and why IPv6 keeps the same early return as IPv4.
- Fix local variable ordering and drop an unrelated blank line.
- Clarify comments in the route update and the selftest.
v5: https://lore.kernel.org/netdev/20261202182545.19656-1-deliran@verdict.gg/

v5, after the review of v4 by Ido:
- the paths are walked for every caller, as for IPv4; v4 kept the walk
  to ip6_update_pmtu() so that a tunnel's mtu, pushed on its own dst,
  would not land on the other paths of the inner route, IPv4 lets it
- the looked-up dst is checked as before, a Packet Too Big at or above
  its mtu ends the update
- a blackhole fib6_nh is skipped inside the walk, from the Sashiko
  review of v4: a replace between nexthop_is_blackhole() and the walk
  could land an exception on it
- the IPv4 patch and its test went separately [2]
v4: https://lore.kernel.org/netdev/20261117193141.27004-1-deliran@verdict.gg/

v4, after the Sashiko review of v3:
- ipv4: each path checks the mtu for itself, the early returns on the
  dst are skipped when it was looked up for the Fragmentation Needed;
  a locked mtu goes no higher than what a path uses, a path with a
  locked pmtu is left alone
- ipv6: walk the paths only from ip6_update_pmtu(), where dst comes
  from a lookup; sockets and tunnels update their own dst as before,
  a tunnel mtu no longer lands on the other paths of the inner route
- ipv6: skip a blackhole nexthop and siblings not in the tree
- tests: ping with ICMP sockets, a raw socket handles a Packet Too Big
  a second time and could pass the IPv6 tests without the fix
- tests: the IPv6 addresses on lo are added with nodad, the pings
  through R2 are 1280 bytes to stay below the 1350 link
v3: https://lore.kernel.org/netdev/20261113122237.88990-1-deliran@verdict.gg/

v3, after the Sashiko review of v2:
- compare the mtu with what each path uses now, not once with the
  looked-up dst, so no path gets a pmtu above what it can carry
- ipv6: keep updating a cached dst itself, the walk may not find it
- ipv4: Fixes: tag, Fragmentation Needed wording
- tests: MTU 1350 on the link to R2, so a Packet Too Big from R1 must
  not be cached on the path via R2
- tests: return routes on R1 and R2, hex flow labels, skip when
  "ip route get" has no flowlabel
v2: https://lore.kernel.org/netdev/20261110095903.84813-1-deliran@verdict.gg/

v2, after the Sashiko review of v1:
- update an existing exception in place, on every Packet Too Big
- don't walk the siblings of a fib6_info no longer in the tree
- commit message: the lookup in ip6_update_pmtu() hashes without
  protocol and ports
- new ipv4 patch, tests with paths of different MTU
v1: https://lore.kernel.org/netdev/20261017210508.71849-1-deliran@verdict.gg/

[1] https://lore.kernel.org/netdev/ad29493c-9e48-4a94-b327-e47af3a9d137@kernel.org/
[2] https://lore.kernel.org/netdev/20261124153730.56549-1-deliran@verdict.gg/

Vladimir Vdovin (2):
  ipv6: Cache pmtu for all paths of a multipath route
  selftests: net: pmtu: Add IPv6 multipath tests

 net/ipv6/route.c                    | 119 +++++++++----
 tools/testing/selftests/net/pmtu.sh | 253 +++++++++++++++++++++-------
 2 files changed, 278 insertions(+), 94 deletions(-)


base-commit: 32f501970f1d0449b2f30e037de77afc8adc0689
-- 
2.56.0

