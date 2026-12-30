Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=189.12.113.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798665457;
	b=TG0bjk/L0/tp0V3+AGr7Po/zP6DgXK/b2yKr03H2RfLzV1Mi6PuioIIQ5OZ4650waiRT
	 KBvw3CLfRYKd8wGnc1p6CyMPoNCCaJkvxGVgdiiyAID/qskl6CVgeo3WiHOly8i3uMwKL
	 WvaISUejYrC2R4GJEBHSIJqE+LiZgkUII0dskifX4CuavZCY5yB6nNQk4MoE9jTMB7VHj
	 cBEkyc6Vk91XZp+SIPn5t3Yh1cRB7xA3dDhkI+cES6oFxiDYBwfNGtI3kVpq9NAzW2DWe
	 sFkaV7MFQzBqL+efoRhDLnLEXops3TKc5MpTO9tDClf/zPQh9bWccIwrwWEDKQFycRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665457;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Last-TLS-Session-Version;
	bh=ukLNJO5CaQLpqoAVQt93NYKBVrRqu6rvvvtbmAAmxLs=;
	b=35uE6gPjoiqQeByyAf0Zr405dA64omAte31iDP9cvuIjNaRlGkyrsCT9A4FkGkG4WAuk
	 /8WdGaL/jBu2L52EfzgHHRsRm1gW81xGX9Rt+NuhqH4+2XfXmO/agvDnsV/BL4e27oFLk
	 Ju7IVu0rlWpbdWk5Lif6WEvhvfFDQEGOmwmgWIlryaZ1q60p5F9O9ZhMAXkWz7XTRgPIJ
	 Udju4FkTqTCp2hkELPLmhbYCGQxkbT9EbqAFawPSepF3jnEwDEr3Qpy7WyOGTUJn9Tzro
	 feNT9gsigWxwpW3uYrLnHHuSb7xwyEnVOXpNQeBjgjxuKnYvWJAB9Agq7OluRYjTrSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marliere.net;
	spf=pass smtp.mailfrom=marliere.net;
	dkim=pass header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=Izo8g0oz;
	arc=none smtp.remote-ip=189.12.113.213
Received: from mail.marliere.net (srv2254331.hstgr.cloud [189.12.113.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB328606A31F;
	Wed, 30 Dec 2026 21:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB328606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=marliere.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marliere.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=Izo8g0oz
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8265BE34C7;
	Wed, 30 Dec 2026 20:11:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marliere.net;
	s=dkim; t=1798661481;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ukLNJO5CaQLpqoAVQt93NYKBVrRqu6rvvvtbmAAmxLs=;
	b=Izo8g0ozLgqnIzM+D5xLscxDzIr1oRfsDB1+raGksgDLdKFtZm+ZZx5LgQ4Ae+zq0mSc2R
	HTF6AZNLIlG+Pu7C+BJh2EIz+qJORr1oqKCbyTuTIZadqiQEcV/CrrbvldxZahWt9ZVwtR
	XAQo73lklysHhZ4vdy9d20NIPdtd3utaEEkQOppkmFuXM3ToGytyil7dLb7LXC2LaWFOU4
	ZEV7uhPxTlf19m2woJfGRaCaA9n5fbf6Rrt6PY1mbuwpem0XBGkDCWk4m0aawyImJdWWXQ
	xwJb7r2eXF9yDTitVq6nQd2IHrCa5Z3IVkU0v9GqN/ZJDfHtho0YYXdKkpSIxg==
From: =?utf-8?q?Ricardo_B=2E_Marli=C3=A8re_=28SUSE=29?= <ricardo@marliere.net>
Date: Wed, 30 Dec 2026 17:11:10 -0300
Subject: [PATCH 3/6] selftests: forwarding: dual_vxlan_bridge: Disable IPv6
 autogen on w2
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-selftests-net-sporadic_fixes-v1-3-9ab985826116@marliere.net>
References: <20261230-selftests-net-sporadic_fixes-v1-0-9ab985826116@marliere.net>
In-Reply-To: <20261230-selftests-net-sporadic_fixes-v1-0-9ab985826116@marliere.net>
To: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 =?utf-8?q?Ricardo_B=2E_Marli=C3=A8re_=28SUSE=29?= <ricardo@marliere.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798661473; l=1750;
 i=ricardo@marliere.net; h=from:subject:message-id;
 bh=5ij5Ai6pKfQRmomJksfWPjjV24ZTAp01KH5ijbd6qBE=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgguRCc5X8/UX9M40lkMnr//aFGOhce
 x5ezt8MFNUFlqYAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QN7iI8Z8MFsJ79st4R3R+xTapUHhbc2P3PlUbB/KDQDHW6UplOoqRMFWy8aujULZyfcFUvtqrPP
 uWqyVWTWSvAA=
X-Developer-Key: i=ricardo@marliere.net; a=openssh;
 fpr=SHA256:pzhe0fJpYLz+3cZ33FFPhIfaUElk9CXPFFXmalIH+1g
X-Last-TLS-Session-Version: TLSv1.3

In ns2, w2 and its VLAN upper w2.20 share a MAC address. On the other side
of the veth pair, w1 and its VLAN upper w1.20 are both ports of br3. Only
w2.20 has an IPv4 address.

w2 still autogenerates an IPv6 link-local address, so it sends untagged
IPv6 frames (router solicitation, neighbor discovery, MLD). br3 then
sometimes learns the shared MAC on the untagged port w1 instead of w1.20.
If that happens before the second ping test, the echo requests are
forwarded untagged to w2, which has no IPv4 address, and are dropped
(IP_RPFILTER). No reply is sent, so the FDB entry is not corrected, and the
ping fails:

 TEST: ping: local->remote 2 through VxLAN with an 802.1d bridge     [FAIL]

The first test is not affected, since ns1 has no VLAN-upper port in br3.

Disable IPv6 address autogeneration on w2, like
commit c801533304ca ("selftests: forwarding: dual_vxlan_bridge: Disable
IPv6 autogen on bridges") did for br1.

The test failed in 4 out of 60 runs before the change and in 0 out of 120
after it.

Signed-off-by: Ricardo B. Marlière (SUSE) <ricardo@marliere.net>
---
 tools/testing/selftests/net/forwarding/dual_vxlan_bridge.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/testing/selftests/net/forwarding/dual_vxlan_bridge.sh b/tools/testing/selftests/net/forwarding/dual_vxlan_bridge.sh
index 68ee92df3e07..f5fcf4429b76 100755
--- a/tools/testing/selftests/net/forwarding/dual_vxlan_bridge.sh
+++ b/tools/testing/selftests/net/forwarding/dual_vxlan_bridge.sh
@@ -242,6 +242,7 @@ ns_init_common()
 	ip link set dev br3 up
 
 	ip link add name w1 type veth peer name w2
+	ip link set dev w2 addrgenmode none
 
 	ip link set dev w1 master br3
 	ip link set dev w1 up

-- 
2.98.0

