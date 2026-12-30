Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=189.12.113.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798665457;
	b=LNmtVTSKbQfWV0VdxbTsUNGb0QHfKVBENNHS0Tq6gbT6ERkCwSNk07KVbGf8DjqmsE19
	 2q7yMwUbxJ1bSeVQv/vN8PAHOMNGdhio1TKLWBr0sKKaDJlE0EQNO8Lm0n7DnaqYx0F9R
	 Fzxic8PKZWzJNUO0YBV53XVnfvpX12S4mWvY3+jfvt6vPmMmZ+tfzRaM2WVHe5U6x57Co
	 ZhourKBdPJ9rJQ1lxVOz8QdkF7naAXZSAYhJxUCZHA8CRrShJuqGDUdSjyDa6PDW/VPnm
	 GRu3sSyuLYmNsA0sO9eohuI+SWsoYsmCbVkFplEWECh/ip3YAIsvv8wyXB7EBkHNciw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665457;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Last-TLS-Session-Version;
	bh=43/pIjm6TTh95wOwfjQB5QPhL75br4kcm5sFnwexLeU=;
	b=z0Oc4K0FV5bgu4nGHkshG35wHj1SGJ2AUsODRLMedeiY6A1h0AQ8CDh7YZmfF/Kc21pP
	 SyXHyBH05gvuBgosng0+jEVKKH9mdV8c01sjxzxO8zAew/IBpZjdL4Wz5NMy4fCC1xCQf
	 7PBlohbWTyL7nLFvNz50IiX8l9ftuMMwH0rlut6Pxnqi8mCLYTxzbYR4rVsvFulUJ3fDk
	 Fsg/l+X2ifywu915Gv0B6InXlCvP0/Tpf6JoYkfALurLYjTRmhsY4CVGmuHLmqO9BTUs3
	 0XfJG2aP81fRRX28U3qso15IowE1FHJkh2unNPm+b8WShiL+bpvIme4Ovvu75WFOlXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marliere.net;
	spf=pass smtp.mailfrom=marliere.net;
	dkim=pass header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=guETF0iw;
	arc=none smtp.remote-ip=189.12.113.213
Received: from mail.marliere.net (srv2254331.hstgr.cloud [189.12.113.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB33A606A683;
	Wed, 30 Dec 2026 21:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB33A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=marliere.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marliere.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=guETF0iw
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1E7E6E34CF;
	Wed, 30 Dec 2026 20:11:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marliere.net;
	s=dkim; t=1798661482;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=43/pIjm6TTh95wOwfjQB5QPhL75br4kcm5sFnwexLeU=;
	b=guETF0iwzrM+VQtjKJhObQEQuR9++8PQ/4Rs3TI+OjU6YKpEddn/5h6IsKt2m7BZczq9Kf
	d+/3jYg31w8UtdgFL4zCkeL3cX8iX0veXS8w1N4vH/L/fLgjmqK+6KNqdk5jrIp7OsG/+n
	dWHSQEID4KeYsH9+As4hGmEKrCkp5kLB8TnCnBkjucJFVtZ6durPwvUn+QZ58frgbGoIR8
	hI9g65xE7I7fQy3VO94eJ08bynn8J0/I7OG7wKwSL5ezdUu66FzSSvllKF6XPm5OCW8QZB
	2kzr0rZ5YDydMdlfeWRGSrfGN+hN9ShY8/eXXHwqgtEiCfcMvKAOaU3AFevsxA==
From: =?utf-8?q?Ricardo_B=2E_Marli=C3=A8re_=28SUSE=29?= <ricardo@marliere.net>
Date: Wed, 30 Dec 2026 17:11:11 -0300
Subject: [PATCH 4/6] selftests: net: gre_gso: Wait for IPv6 DAD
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
Message-Id: <20261230-selftests-net-sporadic_fixes-v1-4-9ab985826116@marliere.net>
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
X-Developer-Signature: v=1; a=openssh-sha256; t=1798661473; l=2063;
 i=ricardo@marliere.net; h=from:subject:message-id;
 bh=dkMU/fnDqRL9B9Yx+q7tHsEaZMdpMCsWJUvH+yB/gmM=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgguRCc5X8/UX9M40lkMnr//aFGOhce
 x5ezt8MFNUFlqYAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QEnYHIngbHI+85eN5Z65Hp/gz6LxytoGNM2XmFZdUjxsGkURj/e61UKyuE6zrgx2zxTGBkKDMrA
 62z2XXHEx6ws=
X-Developer-Key: i=ricardo@marliere.net; a=openssh;
 fpr=SHA256:pzhe0fJpYLz+3cZ33FFPhIfaUElk9CXPFFXmalIH+1g
X-Last-TLS-Session-Version: TLSv1.3

gre_gso.sh builds its GRE tunnel on top of the IPv6 link-local addresses of
veth0 in both namespaces. These addresses are subject to DAD, and
ip6_tnl_xmit_ctl() rejects a tentative local address, so the tunnel drops
packets until DAD completes.

DAD starts up to rtr_solicit_delay (1 second) after the link comes up and
then takes retrans_time (1 second), so the fixed "sleep 2" the test relies
on leaves no margin. On a loaded machine the first transfer then misses its
1 second timeout:

 [ 2253.199818][  T213] ip6_tunnel: gre1 xmit: Local address not yet configured!
 ...
 TEST: GREv6/v4 - copy file w/ TSO                                   [FAIL]

This was seen in a CI run, where only the first check failed.

Replace the sleep with a wait for the veth0 addresses to leave the
tentative state in both namespaces.

Tested by stretching DAD to about 6 seconds with dad_transmits=3 and neigh
retrans_time_ms=2000 on veth0. The unmodified test failed 10 of 10 runs,
the fixed one passed 10 of 10.

Signed-off-by: Ricardo B. Marlière (SUSE) <ricardo@marliere.net>
---
 tools/testing/selftests/net/gre_gso.sh | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/net/gre_gso.sh b/tools/testing/selftests/net/gre_gso.sh
index 4ebe1ed6e9c9..9cff97e2606e 100755
--- a/tools/testing/selftests/net/gre_gso.sh
+++ b/tools/testing/selftests/net/gre_gso.sh
@@ -70,6 +70,14 @@ get_linklocal()
 	return 0
 }
 
+# The tunnel underlay uses the veth0 link-local addresses, which are
+# unusable while DAD is in progress.
+veth0_dad_done()
+{
+	[ -z "$(ip -6 addr show dev veth0 tentative)" ] &&
+	[ -z "$($IP -6 addr show dev veth0 tentative)" ]
+}
+
 gre_create_tun()
 {
 	local a1=$1
@@ -127,7 +135,7 @@ gre6_gso_test()
 	ip  -6 addr add 2001:db8:1::1/64 dev gre1 nodad
 	$IP -6 addr add 2001:db8:1::2/64 dev gre1 nodad
 
-	sleep 2
+	slowwait 10 veth0_dad_done
 
 	gre_gst_test_checks GREv6/v4 172.16.2.2 4
 	gre_gst_test_checks GREv6/v6 2001:db8:1::2 6

-- 
2.98.0

