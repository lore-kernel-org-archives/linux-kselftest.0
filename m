Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.64.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235963;
	b=ydBxPYXyvM2IVM67l/yOFvJeRRNR3/j3qXTDGElOMwrM4bAupgKN4+2YaG2BXmGUi2GO
	 k9EhKPuVw2KCwZvMuitMLmV2VEVlSY2LRiq2cUvfWQkx+SsqzHU514bFbuQURkSb3XNZi
	 TNr9ImrwOSITw+SX4FQf3HFNB9eeHgpWn5ZXwStnPhtlK3Ghhe5jLnzoBoclgnS49qLDW
	 vTR7fulLoCr6PXObojsQSgh3PdHqlw7wfiNfUIicdv6XTbRYtiPYYqSIFkWsLYfUH4Ws/
	 wmWGmCOsI/AHSo/8fJbnVvHXbfQcvW45waIxGcEU2QnsX00TQEFfX6ErT9x3C9hPepw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235963;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Info-Out:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-JNJ;
	bh=TzZv94MFflLyJSuqUqrzLPwC+GyYp6jxQSTPuhol5Kg=;
	b=qpACFFhR1KOg5k27MEyGqVhu16dxUwl3b0PhHLaqNrIelKzHX3zD6A9KfM+gtGksH2hX
	 tgKP/votu2JAgY/LMjsKkywlo0JAiuPzMd6ISbbZmHpXDaugxDwVW+2efulg04Ow3I/YP
	 +xwrMWjwvDgTYZwenU/9ibovSnhmYnFQdaC9RYc1lFR/nr5GXrQE+Sli530R59GijgrXF
	 /XIab2e5If3qCm8s3l4L21w+mgQMWAF8YbtLiCWDGo2pF9XJGk+n4iOsNx9QQu2svnNqY
	 dtCHgeZUKUCPwebjfhAfyDVAeN/N4SnSQ1tpoSXjqGJouxTxtg8f4wCwB7KlrFhsLOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=verdict.gg;
	spf=pass smtp.mailfrom=verdict.gg;
	dkim=pass header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b="bN//oJak";
	arc=none smtp.remote-ip=57.103.64.8
Received: from outbound.pv.icloud.com (pv-2001k-snip4-5.eps.apple.com [57.103.64.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59CF8606A32C
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 18:26:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59CF8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=verdict.gg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=verdict.gg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=bN//oJak
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-6 (Postfix) with ESMTPS id D2C9518003D6;
	Wed, 02 Dec 2026 18:25:57 +0000 (UTC)
X-ICL-RepId: 01a23801-951c-711b-bc5e-fa0880e07402
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verdict.gg; s=sig1; t=1796235961; x=1827771961; bh=TzZv94MFflLyJSuqUqrzLPwC+GyYp6jxQSTPuhol5Kg=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=bN//oJakJoxD7zAoO/RiRzG0noZGdbwRk8qPeDoDYricXzCPrijrnONoOQCrgPggQKrGerU8iHwM0sN/eur5so3OtW9PJACBKzcgtxEJwuLD8GVSLyFH4CUCvbnZbSamKnJ2JTu9DButkobXTpfV/uXJsEEybKPnmbUgNSXnDCbDSnxujOV1Gq9OSQxJT27pI7EzXoG8r5lUbGkbB5gDBJmDwZS5hpgwcCs5kf5W7v3Ogxiarh4SYRmlgihTVQ22Fw60mEWAdJXvvd5LWiUS23IAone8WW/Ic7qL2O4rW43ot5JSpCUqW6XL6vLmheTUoVGmT06Ofc7WIbnBGCjt0w==
mail-alias-created-date: 1621344842221
Received: from DelNac.mail.msk (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-6 (Postfix) with ESMTPSA id 3DD9618003C5;
	Wed, 02 Dec 2026 18:25:54 +0000 (UTC)
From: Vladimir Vdovin <deliran@verdict.gg>
To: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Vladimir Vdovin <deliran@verdict.gg>
Subject: [PATCH net-next v5 0/2] ipv6: Cache pmtu for all paths of a multipath route
Date: Wed,  2 Dec 2026 21:25:43 +0300
Message-ID: <20261202182545.19656-1-deliran@verdict.gg>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MyBTYWx0ZWRfX5OKF6Xbqmjux
 uPiuUmmEyYNzl7O0qY4OU+X42NQUKbLF420hOldejAIW1vjqQM3SlswNnNNm8Kn4HbQ0BYC/crn
 /Syw/+D1hEuxD1noJLezPlEjuoOuObUxfE5bfnSeeDdjq8J4h+NnFIUBlxLDX1/EDx4qVhuX/wv
 qI4Mso7INCpQ0VXTBls3HRrNQqDMstvJb82hhbmEPKG/WNM68TsJB7rz0KC9hk0xsKA0XbiY1ZB
 vT+Ii55EooIYpPgUr1hdFBj4CNfbbUY539LR2PRGI4AwX/LNO6TNCLe77up2CnWdtQbf/938N5w
 SQTfT8HIuVchczmECcl52Ih619gnLG6t4nqTddSPIfgwmseoyTlVQPMB83eqCk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MyBTYWx0ZWRfX/xLvY7uoGYIs
 9un3VH9Q7MLcuI1I9J14HQqJnASTg8gA4xMsy3CO1wPF3T9SAOPJOWB/44vAxZuzPOiUujoE/p/
 0QF7ygPQ1EUUJMHpNrDJtlfPKO2E1V0=
X-Authority-Info-Out: v=2.4 cv=fOusTpae c=1 sm=1 tr=0 ts=6b1062b7
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=51JdnUhQRHFq8RItG6ly:22 a=4GsDPjnj1rRSRYFN1aBu:22 a=VwQbUJbxAAAA:8
 a=NxwRcKYxBaqO6J3nSAcA:9
X-Proofpoint-GUID: y1v4GYi1ASXnH18JLmMhsnFgVN18g1qF
X-Proofpoint-ORIG-GUID: y1v4GYi1ASXnH18JLmMhsnFgVN18g1qF
X-JNJ: AAAAAAABWz4xuxIyUWmuj7GO20t+K5qqNJM03Ajhp+1zRI2LBEnu4HTmsm+3aNmUzmGTuG
 tWN+r88hsv87dmOLzgB1Nt6YgC4WGNdZjMmT3ogJ7YqwaFKmlNyzOrx8oClq3FqGN/yXFL
 8jC/e23CxVTogNzNSpcc++ZUpb6/JQ6nNdH8h6PZPewPazAOTt8vJFDj2UHTjyly6cV1jH
 rOstHY/HqA3Ta48C+xfIybWVE0reMXs/Bzt6wpODOkMj5biCqRh2+ID7A/op8o4f/BadV7
 uyhak2KDaswZwkmRsk8aBdudfpowBiKdzgN6ScDi9q7bBU3O3VCf19M/1DWoJOQh0PcIiH
 G846+yRp1CIpf5oWgpoPFC7u76C8Nl8aEIyGYqlWbzLmKrcLWakuBJMY4i6qyeBuNa8RXd
 p/lHV5bfSglIr5JI0VGhEsUjIHtQwIH/56HBWsuEEtHbNP/TNl2xA7PPoojRSXmmkXNkBR
 dIyCXy2t6lnd1dBiKIJUtdP2tSAS2DobVSif0dJ906YFix7rqL3uCPzKbcT/h/z7GTRcyE
 vY1byrbqz2zykpZXmUaT078OA6o4YaKgq+jh++y/peZ9hlhN9sDuA4KpOHYwMnJjf5ibKp
 6FSEHo+N2zHVlk9VaVllaGUi6/OeokTNvFS4v3I1vJhCE0jq9kiQO3g2K2F6MX1SmvW5Wb
 qA2iHEXH1ncogyuZFeHeDVwELAmHDQkRGAkDW8YdUtY/l4RmEV/msfrpaM1Gr7z/1pbICP
 Wb1Q3fuzq12uFaCsqYLNf3mmaSUedHRkoOB9/p62axHeXnGSz1K72WrsyApC0yUJR0MWc8
 Z6rGqo7FwrrOUjU5K2YVKY+XeWFbbhlVxWmcuXztsKjuoyblPGTloQ2PTwa5QFXJbZU+oJ
 ofKvqgYJn6LtHgqOvT46AOXAv3qXvY7+KRQN3aWSqAcgGy563KK0qjyJiLahIMr1Mv4PG7
 pvgUA5rJhi6eJ9/UTl4Z0zsKzoPR5RW6YgOpG3uGqk+aMja/Cjz8fyC4iqLMpWp54l4zlk
 J7Rw8C4G26aWAJMFXqRjpTaPqqh8FzTitP9ppkYAUwxnIg6DFho8c/ar9B22BOLpj+Hf51
 pmQewkZ53sClom7S0cdb4E+6SQq+PWngLOhRdNteNDL3m1lhktCOoUHHpI5xdZrY7z/hyP
 9F05VuNePWOc/n00prgDL9IBrRRwzv2dnoTvP1jIfKNqzElePaWjEeD3dbPkprauVC6ym4
 O9HfefE7JI0EwRbaYAPCInEHpve1Nuygbh7kd0worExHx4h7k2B0DU1wRqu7EaPpUnhL2u
 WeSmR89uLS5NmmaGsBQR85NLYNJoGa

IPv6 counterpart of commit 7d3f3b4367f3 ("net: ipv4: Cache pmtu for
all packet paths if multipath enabled"), a production issue, flows
blackholing behind two ECMP uplinks; the IPv6 side was deferred back
then [1]. The IPv4 part of v4 went separately [2].

Patch 1 caches a Packet Too Big on every path of a multipath route,
patch 2 adds the IPv6 variant of the pmtu.sh multipath test and one
with paths of different MTU. Both fail without patch 1.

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

 net/ipv6/route.c                    | 122 ++++++++++----
 tools/testing/selftests/net/pmtu.sh | 253 +++++++++++++++++++++-------
 2 files changed, 281 insertions(+), 94 deletions(-)


base-commit: 41055751bb7b27c1317c679a9252baeebc4aa638
-- 
2.56.0

