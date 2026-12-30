Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=189.12.113.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798667556;
	b=IPwLi9ybErt8UvhXSr88lqwBaITcISFqUsNlysAZ2svUQsQjg2sEkbpjkj4Xhe4NfwAE
	 avO3v6eg7KERZUwFhBfbfupJVC757DWvAbUXpnYzgOZfAKYVG6x8UU5XDbNSIK19nqYeV
	 ncWo4imRtq66lJd/cATCOBuDRnZNAq3wGft8tISWaY4lUNvqwddpUSeg0Piv3QHydUAdR
	 1ZksUS3LkPJF/5ecOo2yHSsDfERb1sN/Zv+erSRGzhQWKz27DIDe4PHUMYdDSMMgKu+WP
	 E/hVueXVdTmIgLICQH71pI1ud6PSqewNuns5EUIPGZs0sAx7teB1YslypDYJDc+OPfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798667556;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Last-TLS-Session-Version;
	bh=XUHNVM8rNY3VSBF2gmmSFuCWpoXCkSvU6Ib7z2vzxH8=;
	b=GPcv3oKQEbmB+RZF3hhPb0bQGzKRHoUbHgb3UjPiOg9DLqdEGbNTZCsahETmTQyyC6x7
	 vKe3Yl31+vDBK6tlRfp+zhG+CNKg8+VWCLUqPRVmAQWgLzOKgx+aUMiojfR3w50W76qy1
	 REF4UkL5z2nHl2tksacJr0BYQChkOv0zJqIESC/EJ4pzTTxvUg1sGYLpGPac60SNQuGFe
	 JNTn3Y4SpxoY6R/jKt0DnkOwXryZ/50zFsB6IN6wJmulURVcVK3abqRCU30u+lVnxH6yg
	 StHAKfpZCDxRDb9j5HPpaCbDNB6PUPILMMjumJN/TZW216njt5wp1vJaEDtTgO20Zfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marliere.net;
	spf=pass smtp.mailfrom=marliere.net;
	dkim=pass header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=jTDtqB3G;
	arc=none smtp.remote-ip=189.12.113.213
Received: from mail.marliere.net (srv2254331.hstgr.cloud [189.12.113.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F9B606A31F;
	Wed, 30 Dec 2026 21:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38F9B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=marliere.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marliere.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=jTDtqB3G
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 23E74E34D0;
	Wed, 30 Dec 2026 20:11:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marliere.net;
	s=dkim; t=1798661483;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=XUHNVM8rNY3VSBF2gmmSFuCWpoXCkSvU6Ib7z2vzxH8=;
	b=jTDtqB3GmLDMMzxyX7Atq9zerVpNjJ1lRFXNnJqHc1VT8Im7gs1sgmohHo8efDyrdursyb
	Jetrr4HIvupZYAH9beekaAGugoQYjxSW76sOg1E8GSknL03+qpopmhNd0KGQ/5tjLBT914
	AMNva93um9gmvLDPbfQSKSswj/5Uq0Eps7OYG9+QVxBAjemX6DJwCCWchaSzVUAdutb1BG
	TAOGkaXmKfrdQiH+S0eVGoB2P4sExhOQHLVlSrysK9UIfFkMuzAkCgUKJVTKtu9SYNNwjU
	SR6lWbVnnvWOJ6q/XvYjrz1j6dzkqweWCHxR3K+F2G85jRHJprVWk9npgXDM1g==
From: =?utf-8?q?Ricardo_B=2E_Marli=C3=A8re_=28SUSE=29?= <ricardo@marliere.net>
Date: Wed, 30 Dec 2026 17:11:12 -0300
Subject: [PATCH 5/6] selftests: net: icmp: Wait for IPv6 neighbour
 resolution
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
Message-Id: <20261230-selftests-net-sporadic_fixes-v1-5-9ab985826116@marliere.net>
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
X-Developer-Signature: v=1; a=openssh-sha256; t=1798661473; l=2656;
 i=ricardo@marliere.net; h=from:subject:message-id;
 bh=yyyaUvcf2okoc/ziXpz/OTmHiOyPAbTgjl2xBgp3Ki0=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgguRCc5X8/UX9M40lkMnr//aFGOhce
 x5ezt8MFNUFlqYAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QOAEA3sBasfJcexV57Gg1YVHmCjMdnPDmsmpuBXm4JGe9xR1YFe7vt4aoUZ5pCGIMOvzlHkt8va
 ZmEsHGUIDRQg=
X-Developer-Key: i=ricardo@marliere.net; a=openssh;
 fpr=SHA256:pzhe0fJpYLz+3cZ33FFPhIfaUElk9CXPFFXmalIH+1g
X-Last-TLS-Session-Version: TLSv1.3

The IPv4 route to the ping target goes via an IPv6 nexthop, so the single
ping sent by icmp.sh depends on ns1 resolving 2001:db8:1::2 via NDP. Since
commit c6b97e579ea3 ("selftests: net: fix race condition in icmp.sh causing
CKI sporadic failures") replaced the 3 second tcpdump run with a single
"ping -c 1", the test fails sporadically:

 FAIL - expected 1 ICMP unreachable from 192.0.0.8, got 0

The neighbour solicitations for the queued IPv4 packet are not sent while
the link-local address of veth0 in ns1 is tentative. ndisc_solicit() only
uses the packet's source address if it is an IPv6 address of the device,
which an IPv4 header never provides, so ndisc_send_ns() falls back to
ipv6_get_lladdr() and returns without sending anything when no
non-tentative link-local address exists.

DAD of that address starts up to rtr_solicit_delay (1 second) after the
link comes up and then takes another second. The skipped probes still
count, so if DAD outlasts all of them, the entry fails, ns1 generates its
own host unreachable and ns2 never sees the echo request.

This was seen in about 2% of runs (6/300 and 9/500) in a virtual machine,
and in CI runs. With the same setup, an IPv4 ping sent right after the
addresses were configured left the entry INCOMPLETE with no neighbour
solicitation sent after 0.3 seconds, while an IPv6 ping from 2001:db8:1::1
resolved it immediately.

Wait for the nexthop to become reachable with an IPv6 ping before sending
the IPv4 one. Its solicitations are sourced from the nodad address
2001:db8:1::1, so they are sent right away. With this change 1000
consecutive runs pass.

Signed-off-by: Ricardo B. Marlière (SUSE) <ricardo@marliere.net>
---
 tools/testing/selftests/net/icmp.sh | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/testing/selftests/net/icmp.sh b/tools/testing/selftests/net/icmp.sh
index 0714e8b34d12..f1340d536cf8 100755
--- a/tools/testing/selftests/net/icmp.sh
+++ b/tools/testing/selftests/net/icmp.sh
@@ -56,6 +56,14 @@ ip netns exec $NS1 tc filter add dev veth0 ingress \
 	src_ip 192.0.0.8 ip_proto icmp type 3 code 0 \
 	action pass
 
+# The IPv4 ping below cannot resolve its IPv6 nexthop while the link-local
+# address of veth0 is tentative. Resolve it first with an IPv6 ping, whose
+# solicitations are sourced from the nodad address.
+if ! slowwait 10 ip netns exec $NS1 ping -6 -c 1 -W 1 $H2_IP6 >/dev/null 2>&1; then
+    echo "FAIL - $H2_IP6 not reachable from $NS1"
+    exit 1
+fi
+
 # Send ping to trigger ICMP unreachable from ns2
 ip netns exec $NS1 ping -c 1 $PINGADDR >/dev/null 2>&1
 

-- 
2.98.0

