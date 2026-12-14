Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.79.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240890;
	b=zcK3fIZpAyEdY6VggwkqwYdHbQACX4ykdRccTou6OMWp4zMUKyk9CdElci6T3bRDf+k9
	 oxl4AfydGmLb4ADEc5DECbIb2RtKs3M2G5VaMUP3i53Mozp8YAfWOVYA3hgkXQmhx+lTr
	 W9xa8dAtMPfvO/BnSysj8DiVGXTVtCaonAESILGU0e6tlPotorOgyDZXsA6Qinei4Dmo9
	 PpHF1ccIAnJcOpGe3rIj8Gu7yuyZMXp/kaxSPLgwKY1y2J8MH0LrwWitEaaPNSU2OaWu2
	 5FlV1elOqJny5Qiw3QgrwN7mD7imEhQmxMP/ASLLjTedrksN31i9kzc5iJw2Xgnc0sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240890;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=ELMOGjT24rfQy8wGwI2krjy5A21Md8YP1c76QLqfDlI=;
	b=J0+RF49vuUJ8TZGnr410MD9V5zFVxfxC+H5fy89MIoMNLQzRQhlWiYX+2xlM8ZsVAjFe
	 9yghQEX9C3MFoEn6TQD4LYsczmlBkl9gabbJQhWZ7DgTvARW/WX6iF2rjpdTApfkRlDvd
	 7WB3sOag6//RXnZhL0if+WOzR7E8Hd830MjyA4OVuAxAI623IDycNuQIDD78irLqdxZ7Z
	 Ixzy/vB39mXn6+26FdaCWvnv46ASNhBQ9t6uc3l9bEF9LOS3VNxEFsV9M0uhuoJclbdvu
	 uQyvocC9teOUVBYlcaGvBUN4I4vQHjh2JxL7ugSy8YrsZ41mvAPCjzMuVxOlWwLAevw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=verdict.gg;
	spf=pass smtp.mailfrom=verdict.gg;
	dkim=pass header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=mYVJHgJu;
	arc=none smtp.remote-ip=57.103.79.53
Received: from outbound.st.icloud.com (st-2005c-snip4-11.eps.apple.com [57.103.79.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A67EC606A33C
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 09:34:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A67EC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=verdict.gg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=verdict.gg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=verdict.gg header.i=@verdict.gg header.a=rsa-sha256 header.s=sig1 header.b=mYVJHgJu
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-20-percent-0 (Postfix) with ESMTPS id 167C41800792;
	Mon, 14 Dec 2026 09:34:44 +0000 (UTC)
X-ICL-RepId: 01a273e7-8e3c-71b6-bb89-6b8834b805af
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=verdict.gg; s=sig1; t=1797240887; x=1828776887; bh=ELMOGjT24rfQy8wGwI2krjy5A21Md8YP1c76QLqfDlI=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=mYVJHgJuxEXbzMI4XdGU6MfvCXM8nDKz47WZPXoVX5L4lgX3C/0djR0WOtI/XSWQ+rCz+FycacyAf6wBp4IezTRlnObG9Lv6iKhQRLWjFrst1jpYe0NiOfL23PPeKGQMpYt89aIrSlvjuk6D4p4Tdt34Weu71q7L/y+5Rulc4rlIXjJhwszFjm6zM9gxbeF2ZLkrfVd1YumZxJvGCcbRGQ9QsWZoXuNQidfQSfCSnl58PbaLFP0iDl++mFibuWO0QHbkCLucNFKVgxpYbSvcqDyhF9QNK+ZdNbo9g9ujFXzb0/Si/6pWE6/Ophxo6mrESq5JP0icFTfKuN4GNGd0eQ==
mail-alias-created-date: 1621344842221
Received: from DelNac.mail.msk (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-20-percent-0 (Postfix) with ESMTPSA id 0A1951800101;
	Mon, 14 Dec 2026 09:34:41 +0000 (UTC)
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
Subject: [PATCH net-next v7 0/2] ipv6: Cache pmtu for all paths of a multipath route
Date: Mon, 14 Dec 2026 12:34:26 +0300
Message-ID: <20261214093428.38906-1-deliran@verdict.gg>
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
X-Authority-Info-Out: v=2.4 cv=V+LoQuni c=1 sm=1 tr=0 ts=6b1fb836
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kibvr5HLtuNvmma_iept:22 a=th0q2FIQvm5gKUiVmdG8:22 a=VwQbUJbxAAAA:8
 a=yTSxMEvtOl1RrOtnUN4A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX9O7FU6LWOhfn
 mMbewmytJ7C6I+EvpEguTQhH0KGRzLtwZg/yxMx5mzPa9CMYyR6ycj8ef6EPJ06x3JelKYRAdAT
 XRbmQsWVBi09MQOc8JIrCkKUATzXJJ0=
X-Proofpoint-GUID: Bt6e8ztOXcp-ZUQWrC033meUiKRjiFyA
X-Proofpoint-ORIG-GUID: Bt6e8ztOXcp-ZUQWrC033meUiKRjiFyA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfXyfGmalokc9WG
 TUAThI/cFClxGd3NcQlrI1EgSoB21Hblxc73/N5urA7nN5oyJTNKpA3QiYg/W8xTI6q0pW1PCNJ
 GxO1NfCm3qpJzXXE+pZhbtL4h24bxfeccF4cZl6VVidtfC0ScvuRr5ULGJcLw+uLPcITswA3iMQ
 xC+qmMR3ZS5b60sPj88Otl8bbg5GyFhy++UiJIR4cVhEk4HCdiVUYxKchNbpm9YWS85tbMRMsla
 hrWEDFhPSiN5Wvho88Z/ibOx4FPCinpCqIIAEkT+KIOxdn/Sb2FrDgjkMSOMxSyQVjQ4XXPfBrq
 ivl3F6MnA6ViDDjo4RV8gbigtGiRiAu7fgZlxYrqnPvzLjbfmF0Xb2qqRuuZQo=
X-JNJ: AAAAAAABQq05BopnOail8GhctaIs36SiGs/WKDhnuI4IeZGZk+Zw3LpP4bWqW100FlQFMe
 fysw2rHeAyLoAm7ZjGTO5KbfPAkJ92rsCwXKIV1wE5qikg/7G0+9X9PfeXM7taCYP8RkJ+
 kc/yv3JLkY9zvCSplkQawByJAFQRPM85IYvLZ9gVt3xOgQMWeHyerq3ZcD1C1dHuKihQaW
 FyBunC5ns8q3RsWxA1z1V61dVqkO0ly2h+eS+7bQSVwY9uyQfx5gZ5gquEehcnK0BRNiqL
 kux0c04U4h0i4q0Rt6A0IDv3KmKYmezYRRJDKFrWxPeOPCRW3jh/bx7KHBdaU9F1/SKCls
 0a6xDRhtPZlVVbhdf8eqztrI7+H+MwpICHLRdtB03L6v3MpDet4JYaxvZpEg67QOEISmnf
 kazbBfyrPbZ5H0LESlf3NHyZarJOjdOFB1OvH6xugXZikLGjZvDvHaDe9cnrVcDUo+yEv+
 mYZqNDbx9waNCwgb6U+dORMUOSnwsCY+db5ZiZ1HThcdoWT9zkB9FfZWDr0VQc/WE2q0jL
 fy0ou97fSjwW/NBQ62OxVa+3qFiRl2CC1R/PAshaEHVTN4CIi5OCRkyQpv4nCLD8msGtbY
 7Zs7SjzKQduaUz5NdhpkipUK/h7/YKZON7x96Jbjs9uL5cq2z1CR1Czg7jX6odfGRagXxy
 VpPEWBhCyvLBhc5N1XJVlQUJLAOui7MaZr9KeI9ZbiZvOHRSfqlOwuPlI8cN0zo7FO8Gqv
 WnK1eKle80gFuHv79Niwxmff7rxL0dghRZI9DfrlARYEURIxB6IivHkcZob51UYoxZmQwe
 h37BKJPIEFNZdQSSZO/TL3w4Cexj6I7fyz7P8Negp9c92A3ryWZdSmgD4X7d2PhdRyoQm/
 kyvnSAOk1Myv/wvHflpRLyhujqlnsgIWy9S1L6I9GDmss2fSv2WLlCH0yHmsfrbgMRsB7l
 rKPeRhny2X+Cpr+nUTJryqd0BBnzi39tC2KlL2XMXdZJ7zxUtL7UNaKI+atXCj89xfkTaW
 TbLDMTIy6dP+CcooxIeCPhQR4WE8xIhN3ZOLLGTdqSstl6CnYSZ2uXzCOLkwPNe+eTvzU7
 fBzSyHzY2/3cull9wXPYnCcqDOwWv2AyJSameoCVEORIz1FotfepvieQWPylTE6dNseguI
 hIrZSX/8PJ44835zFz1zDeyhrmfHG87iU1Bj7gnpq10n4v99ss+YGuTF1qReud4AU5BMra
 nlyf36qePx6OwhIq2Gbdl1Ozpli01TaxUARS4NlU0tBFFzjOtjn0jicDV78AqPQwXeo9X3
 U=

Commit 7d3f3b4367f3 fixed an IPv4 PMTU issue that caused packet loss
on flows behind two ECMP uplinks in production. This series addresses
the IPv6 case deferred at the time [1]. The IPv4 change from v4 was
merged separately [2].

When a Packet Too Big reports an MTU below that of the looked-up
route, patch 1 checks each nexthop and lowers its PMTU where needed.
Patch 2 tests IPv6 paths with equal and unequal MTUs.

v7:
- Skip insertion when the new IPv6 route has dst.error set (Ido).
- Share address setup between the legacy and nexthop object tests and
  remove the extra blank line before setup_multipath().
v6: https://lore.kernel.org/netdev/20261208182940.78609-1-deliran@verdict.gg/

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

 net/ipv6/route.c                    | 119 ++++++++++-----
 tools/testing/selftests/net/pmtu.sh | 217 ++++++++++++++++++++--------
 2 files changed, 244 insertions(+), 92 deletions(-)


base-commit: a53bed0517b24acc34c90244e81c675f9afa6056
-- 
2.56.0

