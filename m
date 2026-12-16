Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797442599;
	b=HoAZWYh72xF9jBbfQxL9GLALfnNu1ABvA65Lw5k2xvqEKQlIBxR0JQ7pkS9aVmTPKOCu
	 oRtACkXRcJW1UXMG0C+K74fAcw8cUUzxE5kPaR1y9XlJ4f1diedYXyYskauJZA4f+H4Yj
	 ZdIG7Q0DMldSdUiRUtWOqj5jpLIKOJqvuWZCsfFD0frvI68C0tS0MF9W0UB69K9tl2Yzg
	 Pve4GLgVRr+ir8EIYaoaKeHT11SGpeZ64T0q14q+4uI+/lpuBd18hkDQ4l+7eiyQedlqm
	 wFsMt+DlP1XeDwngUs2zs6fM9N186Etiwi1oNBL2/ZamjiLxsWDKI9/HS++mq6YXCdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442599;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9wvm0xflL5CslrXAGR5BlI8wZV/cKSzlua9IewV0/E4=;
	b=byKbZBN5d5HDcap7XcUj4wEzb9/9d8iozePZzvbGk5kT483w5pLuWaf+6BRnd+bRY1r4
	 Lx4m0gXmRNeEf3m4G+kCql+ISwsuGBVR5cmWfe1mDCDSghZjLDRaoE847vjD20W2EsCVe
	 vYZJJwNN1u22t8yuQKlYKcY7nfE+PP9vJLzk6iLjbVUan9fixH+p1roFgV8Qerw/RF9+B
	 AkEAQvP2EMrz0EXepnJtMPGteiq8ynVf2xbc87rz7SBd4zAqOfW30+wdjYTtEmpdcbaQq
	 2qOckcU4jdSy970mr80Fki/Z0jqdk0e/a93UHBsT4XoVMTV8M4feg/oUvy+PeHxNCgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TEt4h1AC;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3333606A33E;
	Wed, 16 Dec 2026 17:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TEt4h1AC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797442599;
	b=lZAwLTO69kKWLuJktD5HSbuU4tyQqKGTtnWNVPrLcdcN3426ojowAIOstsUvx38uEe5/
	 gqi+P70Mqk4LK6aLCuvXqrpD/lV5KMG0FNxBKrl3ZY0ZXB1bwo0uIIKwOg3Bav9H0kdrh
	 F6tzE01rL9a4oAy45QDdWu1gYTaOtkdxuFW7Ch64XrITuZavp1S9pb0vw6RtVcfEja8E2
	 g9jBAa2+YERjitX73j94Z0MzRR/FwVnkjEvquqfYvZd0JngDPbiJS6+U60w6OSV4PLpWa
	 z5x6Fw2QSFzN1j2GOLrq5PwB3BgPvIX5LnP17pwCdwFIpN2jdclsktcBTFflFZZmfjA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797442599;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9wvm0xflL5CslrXAGR5BlI8wZV/cKSzlua9IewV0/E4=;
	b=FzR0AokwNACnnH0JWWUox/nEdiWB7JgE4fO/DGHTHLNuZIB4zuzIzsXvIei6EAhUyvUZ
	 iLbiC02sXzHsPhjMBi9ZszygBfVdbQZ+w/QlFGuBia/n1TIzAtUBZQx0kevc+qfHtlYqg
	 +aTXFxYDhpeA++lPhzNBTpA4Nyv223P3cuwUVXepDF0XoOLdEJubkkloCuR1T4r6UNOsg
	 B2/Y4F4lJy9F/+eobbn9G/p9YyXiFqo7FBm1i8NvCH8Gej1iohQr0EyYo5MeGgLRIk/mf
	 YizeRapT3cbk9xoybXfsvqQdlwFFmZkaeupu71+4TGw76iHiABpx4cZda37f2ccT3Vg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7B7CC1F01562;
	Wed, 16 Dec 2026 17:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797442599;
	bh=9wvm0xflL5CslrXAGR5BlI8wZV/cKSzlua9IewV0/E4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TEt4h1AC15KG5o2nTvBkUPFJef3GdT9OPyhAxW0JEQA0yWe4HWuFIIuY9krpOiooI
	 iS5A7rEYOFC53jPlC9oMETPwxcR1uytV9kFhmBmfREgZ1FjYnjSEZ5hsC2Dkby9OWF
	 XSxa9khp2Nsd9C00hZ84wnSMzG842yq+p0tzkdYm4BpVLGElW4/IxGlshshTRizLH6
	 sAHhn77JaXQdQX+4Ea5Cqvs57MVjxnrUyLL3kEQ+3xS7QW5InvSQtshTRZ+FBnC9bn
	 FRMW462jo6qFQehecAJHa7SquctKyxAU0Kb4Cnlssqggppl5+N6OhEJ3+RPcuKop/T
	 2Z6yQAcLrZp/A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 08CB354844;
	Wed, 16 Dec 2026 17:36:38 +0000 (UTC)
From: MiaoMing Chen via B4 Relay <devnull+miaomingc.proton.me@kernel.org>
Date: Thu, 17 Dec 2026 01:36:35 +0800
Subject: [PATCH net 2/2] selftests: net: check IPv6 prefix route selection
 in fib_tests.sh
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
Message-Id: <20261217-fix-ipv6-prefix-route-type-v1-2-069e2edcc502@proton.me>
References: <20261217-fix-ipv6-prefix-route-type-v1-0-069e2edcc502@proton.me>
In-Reply-To: <20261217-fix-ipv6-prefix-route-type-v1-0-069e2edcc502@proton.me>
To: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: David Ahern <dsahern@gmail.com>, netdev@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, MiaoMing Chen <miaomingc@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4680;
 i=miaomingc@proton.me; h=from:subject:message-id;
 bh=QSWR7ORBbNUvU3ATX1lQtVEy0B7qEJE9P7xCDlD8ZcU=;
 b=owGbwMvMwCV2o5rjz5/PbDsYT6slMWQrnVE5nX+i6+DaeO9Nx0MedzZOzt/SJvlLM8vws1QcT
 8tL+4qSjoksDGJcDJZiiizPn61tT+vK3haz26UMZg4rE8gQaZEGBiBgYeDLTcwrNdIx0jPVNtQz
 BDJ0jBi4OAVgqtOUGH4xfXkTtOimf5+TUHhCf+uia3Hv9S4Gb/yz45GnkYf/lGXHGP57tPcu/9a
 6//1Ps2zb88fa7tfyMugvOLJ382qvOYuSogW5AA==
X-Developer-Key: i=miaomingc@proton.me; a=openpgp;
 fpr=1FED23DDE64C59FA8A4433877AECF455131801AB
X-Endpoint-Received: by B4 Relay for miaomingc@proton.me/default with
 auth_id=1901
X-Original-From: MiaoMing Chen <miaomingc@proton.me>
Reply-To: miaomingc@proton.me
Content-Transfer-Encoding: 7bit

From: MiaoMing Chen <miaomingc@proton.me>

Check that replacing a /128 preserves local delivery and that setting
noprefixroute removes only the unicast route. Also delete a peer
whose address matches a subnet-router anycast address and check that
the anycast route survives while the peer route disappears.

Run on a dummy device and, when available, a device in a VRF so the
routes share a table even on kernels with multiple IPv6 tables.

Before the fix, five checks failed on both the single-table kernel
and the VRF device. All six checks passed in each of the three
setups after the fix. Codex assisted with writing and running the test.

Signed-off-by: MiaoMing Chen <miaomingc@proton.me>
---
 tools/testing/selftests/net/fib_tests.sh | 77 ++++++++++++++++++++++++++++++--
 1 file changed, 74 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/fib_tests.sh b/tools/testing/selftests/net/fib_tests.sh
index e211ea5a945e..a9ffb68d6fb9 100755
--- a/tools/testing/selftests/net/fib_tests.sh
+++ b/tools/testing/selftests/net/fib_tests.sh
@@ -8,9 +8,9 @@ ret=0
 
 # all tests in this script. Can be overridden with -t option
 TESTS="unregister down carrier nexthop suppress ipv6_notify ipv4_notify \
-       ipv6_rt ipv4_rt ipv6_addr_metric ipv4_addr_metric ipv6_route_metrics \
-       ipv4_route_metrics ipv4_route_v6_gw rp_filter ipv4_del_addr \
-       ipv6_del_addr ipv4_mangle ipv6_mangle ipv4_bcast_neigh fib6_gc_test \
+       ipv6_rt ipv4_rt ipv6_addr_metric ipv4_addr_metric ipv6_prefix_route \
+       ipv6_route_metrics ipv4_route_metrics ipv4_route_v6_gw rp_filter \
+       ipv4_del_addr ipv6_del_addr ipv4_mangle ipv6_mangle ipv4_bcast_neigh fib6_gc_test \
        ipv4_mpath_list ipv6_mpath_list ipv4_mpath_balance ipv6_mpath_balance \
        ipv4_mpath_balance_preferred ipv4_mpath_oif ipv4_mpath_oif_nh \
        ipv4_mpath_oif_vrf ipv6_mpath_oif ipv6_mpath_oif_nh ipv6_mpath_oif_vrf \
@@ -1477,6 +1477,76 @@ ipv6_addr_metric_test()
 	cleanup
 }
 
+ipv6_prefix_route_check()
+{
+	local dev=$1
+	local addr=2001:db8:101::1
+	local peer=2001:db8:102::
+	local routes="$IP -6 route show table all dev $dev"
+	local out
+
+	set -e
+	$IP -6 addr add $addr/128 dev $dev nodad
+	$routes type local exact $addr/128 | grep -q .
+	$routes type unicast exact $addr/128 | grep -q .
+	$IP -6 addr replace $addr/128 dev $dev nodad
+	set +e
+
+	$routes type local exact $addr/128 | grep -q .
+	log_test $? 0 "$dev: replace preserves the local route"
+	$routes type unicast exact $addr/128 | grep -q .
+	log_test $? 0 "$dev: replace preserves the prefix route"
+
+	addr=2001:db8:101::2
+	set -e
+	$IP -6 addr add $addr/128 dev $dev nodad
+	$routes type local exact $addr/128 | grep -q .
+	$routes type unicast exact $addr/128 | grep -q .
+	$IP -6 addr replace $addr/128 dev $dev nodad noprefixroute
+	set +e
+
+	$routes type local exact $addr/128 | grep -q .
+	log_test $? 0 "$dev: noprefixroute preserves the local route"
+	out=$($routes type unicast exact $addr/128) && [ -z "$out" ]
+	log_test $? 0 "$dev: noprefixroute removes the prefix route"
+
+	# Forwarding is enabled by setup(). Adding a /64 creates a
+	# subnet-router anycast route that can coincide with a peer route.
+	set -e
+	$IP -6 addr add 2001:db8:102::1/64 dev $dev nodad
+	$IP -6 addr add 2001:db8:103::1 peer $peer/128 dev $dev nodad
+	$routes type anycast exact $peer/128 | grep -q .
+	$routes type unicast exact $peer/128 | grep -q .
+	$IP -6 addr del 2001:db8:103::1 peer $peer/128 dev $dev
+	set +e
+
+	$routes type anycast exact $peer/128 | grep -q .
+	log_test $? 0 "$dev: deleting a peer preserves the anycast route"
+	out=$($routes type unicast exact $peer/128) && [ -z "$out" ]
+	log_test $? 0 "$dev: deleting a peer removes the unicast route"
+}
+
+ipv6_prefix_route_test()
+{
+	echo
+	echo "IPv6 prefix route type tests"
+
+	setup
+	ipv6_prefix_route_check dummy0
+
+	# A VRF puts host and prefix routes in the same table even with
+	# CONFIG_IPV6_MULTIPLE_TABLES enabled.
+	if $IP link add red up type vrf table 101 2>/dev/null; then
+		set -e
+		$IP link add dummy1 up master red type dummy
+		set +e
+		ipv6_prefix_route_check dummy1
+	else
+		echo "SKIP: Could not add a VRF device."
+	fi
+	cleanup
+}
+
 ipv6_route_metrics_test()
 {
 	local rc
@@ -3343,6 +3413,7 @@ do
 	ipv6_route_test|ipv6_rt)	ipv6_route_test;;
 	ipv4_route_test|ipv4_rt)	ipv4_route_test;;
 	ipv6_addr_metric)		ipv6_addr_metric_test;;
+	ipv6_prefix_route)		ipv6_prefix_route_test;;
 	ipv4_addr_metric)		ipv4_addr_metric_test;;
 	ipv4_del_addr)			ipv4_del_addr_test;;
 	ipv6_del_addr)			ipv6_del_addr_test;;

-- 
2.56.1


