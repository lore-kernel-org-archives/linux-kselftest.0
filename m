Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796904120;
	b=Ebt2sHmrmPIXu2HQmgqs6J1lS8jLilDx4bSN6GobK2ZDX8dDozDEBC/HwazreUs986CZ
	 FP7twgQYf0x9lHEI4VRXTwrjRBuHjRXOSOCQcNnnexpYTj8LO8T7PCcFNMOtmVYIxT2ln
	 jbBvrbr5VTi7UrCZ65/kFjoCGsqvxU0QUQV4A5ePopnWxa+SMUVKGDeCdrVdgkpMAXF/W
	 YcKYR4ObCtV/fGai4APr66NyddVbc54gnb0/RxtNf8K1vunhMizew0baothrO7/xeJMlm
	 ahUQC57lhDkSMqfVXPCcOc1McK7HdwuvHa3NwOyz8fYYtruqsG6jdgIIpovYBkv/8/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904120;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o1LreXzIrQ49doLx5IQQbYf1CT3/bD4I9OgYIQw9Xv8=;
	b=UTyTPhEpQDryVIGpusamiCTCKTwHmWa0F8bS6pfrLdfXg64JvpOtPXJXQBbtcpC84L96
	 NXprKqwxYozvc6koB/sA/EcHpnXI9vWb0zAPrzw+hFOMsEK7GvgwIll7mVyTfOJs5QcD1
	 kbaHknory0bIoi/FZ8lkmaPvUjxbtsngOu69Rtc+oKDI4mcqHTUAtKP59N3eYHNZ34V0E
	 Vz5uHxVbWMhC5K7wCZKSxS0Qr1KsYCVlWarxzzDk8qXo9hUceaTWuLM0hf40LE8Yw0DAd
	 NYCl7iGY0JInbwmVoQ3/Z5/GJdSAMJD1jH0wHHK453TnW55S1Qv9xsvCfMlCE+CBP1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GOc/Xw2J";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1AF8606A335;
	Thu, 10 Dec 2026 12:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOc/Xw2J
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796904120;
	b=PPsNkkPdHAvx5QG/IFB2Z5m1u4DfjSolwlZmVLRKeAEZemGg75T4sbLMsA/HREJaZQOR
	 1iCPQ9sGNLROmEAWm+vs7QyZERL5/ZeEb2zplK2fJcrIU/3WJPuLgBaEavbB8ywPyuuXY
	 lDCMyTSFUUGZQeDEqJlXecuOHfuh6n6emyexvbtn+BvurJHpTc/c8YChjwRinjONzu9TX
	 32omB+yZ65TvTkeD9zxgM/JZSuo4mttd46pfPbeXhgMO79UJ5p0YG5TFrkkRSNAalrdes
	 GJXN6bPaqrsB+l2SYq8th2ojOtqE+1/BKG2djPKrtjBqecAIv38q66jkfYcoVHLGgcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796904120;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o1LreXzIrQ49doLx5IQQbYf1CT3/bD4I9OgYIQw9Xv8=;
	b=O30B3Dpidh5qBptkL4qygdFm2o/Vj4ZpZNODOZLWy8G4PEBbBNkuVeLooPtnEYdaCEEc
	 Chs+s/e0S7vSpRQ6y5Su3pFf5oEZUH3PmdX4d+/1XOQ5wax7tWX/2ryjWbRSjNviHEDi/
	 //G/7hLCA/BKQwuSH0P24BAyvW8oMrb0cCwLn2W0ASuxnLeOdilbyLI0W/CaRtbWr6aiU
	 JVomoWfyY6RdlVE11OvtKDBZd0K/EaVtbrJ67yGMrnWdbj7eDwJNMI287yFiNb1xc4aZF
	 lq5X6bDAWwJIuOlT3VyRF9HoqPbuXO5YV4BGXVmiPIqzbNTNF4eVZN/S0AJT6UAj+Yw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A0FEB1F00A04;
	Thu, 10 Dec 2026 12:01:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904120;
	bh=o1LreXzIrQ49doLx5IQQbYf1CT3/bD4I9OgYIQw9Xv8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GOc/Xw2JqPaPQmy1HJFq/F/HJkMzuocxQ+r8VmRIS8ClImwYP7eHKWoPCwEcYzYCx
	 xVLryOIC6Nz8WjiP2vEpYSR9+4UL9tmJaeNb+p3IIXxFeQuOg8PN7o7oKXQXuoZFAz
	 FL7atMpoA9yyehYab6p0v0rXleiyoGIMsE6qwlxdzLpf/7NXvDX68J9L8GnyeKO1vz
	 yFpPDfbKCUEmfJIN2ENGQ9rLhBaaibcGuVVDAhbb2k6NUDa53vZiNM+i/pG+GBX1+I
	 BKbpLh1DfY+3Q0T7G0oKXRu3oXVEs3DMl4zSwtn3Bkxs1+bbVQkoSdMyuOJGPxcOW2
	 ETUGO1uMSdtyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3084D51FE5;
	Thu, 10 Dec 2026 12:01:59 +0000 (UTC)
From: Ramses de Norre via B4 Relay <devnull+ramses.well-founded.dev@kernel.org>
Date: Thu, 10 Dec 2026 14:01:52 +0200
Subject: [PATCH net-next v4 2/2] selftests: bonding: test that the ARP
 monitor keeps UP slaves when it starts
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
Message-Id: <20261210-bonding-arp-reseed-v4-2-9c4f41d83123@well-founded.dev>
References: <20261210-bonding-arp-reseed-v4-0-9c4f41d83123@well-founded.dev>
In-Reply-To: <20261210-bonding-arp-reseed-v4-0-9c4f41d83123@well-founded.dev>
To: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Jiri Bohac <jbohac@suse.cz>, 
 Eric Dumazet <edumazet@kernel.org>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Nikolay Aleksandrov <razor@blackwall.org>, 
 Hangbin Liu <hangbin.liu@linux.dev>, Shuah Khan <shuah@kernel.org>, 
 Ramses de Norre <ramses@well-founded.dev>, 
 Hangbin Liu <hangbin.liu@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796904117; l=4667;
 i=ramses@well-founded.dev; s=20260817; h=from:subject:message-id;
 bh=kC2cOKc2bdBAP8UZdSsJ+1qCMuITM61pL2NaCbyrmeE=;
 b=dmgW+kiMgBjC16SixFe/er/ZVjgsrNHs37Ry4Hda3ZKBDihx9OwOEBpUTO44wGpotCE9c0rbi
 f2S6E0f9qdbC5RWFZen6KN71jRWxJfK14XKRmp/meB7WyysQXRG3DoJ
X-Developer-Key: i=ramses@well-founded.dev; a=ed25519;
 pk=1vBXHBVeJBMaC+2Zuonl0QQhEgGIQHERyF5RZNnrCmw=
X-Endpoint-Received: by B4 Relay for ramses@well-founded.dev/20260817 with
 auth_id=957
X-Original-From: Ramses de Norre <ramses@well-founded.dev>
Reply-To: ramses@well-founded.dev
Content-Transfer-Encoding: 7bit

From: Ramses de Norre <ramses@well-founded.dev>

Test both ways the ARP monitor can start after enslavement: bond up, and
arp_interval replacing miimon. Both fail without the previous patch.

Signed-off-by: Ramses de Norre <ramses@well-founded.dev>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
---
 .../testing/selftests/drivers/net/bonding/Makefile |   1 +
 .../drivers/net/bonding/bond_arp_monitor_start.sh  | 145 +++++++++++++++++++++
 2 files changed, 146 insertions(+)

diff --git a/tools/testing/selftests/drivers/net/bonding/Makefile b/tools/testing/selftests/drivers/net/bonding/Makefile
index 46d9fede59185..12276c942506e 100644
--- a/tools/testing/selftests/drivers/net/bonding/Makefile
+++ b/tools/testing/selftests/drivers/net/bonding/Makefile
@@ -6,6 +6,7 @@ TEST_PROGS := \
 	bond-break-lacpdu-tx.sh \
 	bond-eth-type-change.sh \
 	bond-lladdr-target.sh \
+	bond_arp_monitor_start.sh \
 	bond_ipsec_offload.sh \
 	bond_lacp_independent_control.sh \
 	bond_lacp_prio.sh \
diff --git a/tools/testing/selftests/drivers/net/bonding/bond_arp_monitor_start.sh b/tools/testing/selftests/drivers/net/bonding/bond_arp_monitor_start.sh
new file mode 100755
index 0000000000000..0676a3ff189f9
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/bonding/bond_arp_monitor_start.sh
@@ -0,0 +1,145 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Check that the ARP monitor keeps UP slaves up when it starts after they
+# were enslaved: on bond up, and when arp_interval replaces miimon.
+#
+#  +------------------------+
+#  |  bond0 192.0.2.1/24    |  h_ns
+#  |  eth0          eth1    |
+#  +---+-------------+------+
+#      |             |
+#  +---+-------------+------+
+#  |  sw0           sw1     |  sw_ns
+#  |  br0 192.0.2.254/24    |
+#  +------------------------+
+
+# shellcheck disable=SC2034,SC2329
+ALL_TESTS="
+	arp_monitor_start_on_open
+	arp_monitor_start_on_interval_set
+"
+lib_dir=$(dirname "$0")
+# shellcheck disable=SC1091
+source "$lib_dir"/../../../net/lib.sh
+
+require_command jq
+
+# Assigned by setup_ns.
+h_ns=""
+sw_ns=""
+
+ARP_INTERVAL=100
+# Longer than arp_missed_max intervals, so the enslave seeds are stale.
+ENSLAVE_WAIT=1
+MONITOR_WAIT=1
+
+setup_prepare()
+{
+	setup_ns h_ns sw_ns
+	defer cleanup_ns "$h_ns" "$sw_ns"
+
+	ip -n "$sw_ns" link add br0 type bridge
+	ip -n "$sw_ns" link set br0 up
+	ip -n "$sw_ns" addr add 192.0.2.254/24 dev br0
+
+	for i in 0 1; do
+		ip -n "$h_ns" link add "eth$i" type veth \
+			peer name "sw$i" netns "$sw_ns"
+		ip -n "$sw_ns" link set "sw$i" master br0
+		ip -n "$sw_ns" link set "sw$i" up
+	done
+}
+
+bond_create()
+{
+	ip -n "$h_ns" link add bond0 type bond mode active-backup \
+		primary eth0 primary_reselect failure \
+		arp_ip_target 192.0.2.254 "$@"
+	defer ip -n "$h_ns" link del bond0
+	ip -n "$h_ns" addr add 192.0.2.1/24 dev bond0
+}
+
+bond_enslave()
+{
+	ip -n "$h_ns" link set eth0 master bond0
+	ip -n "$h_ns" link set eth1 master bond0
+}
+
+active_slave_get()
+{
+	ip -n "$h_ns" -d -j link show bond0 | \
+		jq -r '.[].linkinfo.info_data.active_slave'
+}
+
+link_failures_get()
+{
+	local dev=$1; shift
+
+	ip -n "$h_ns" -d -j link show "$dev" | \
+		jq '.[].linkinfo.info_slave_data.link_failure_count'
+}
+
+active_slave_is()
+{
+	[[ $(active_slave_get) == "$1" ]]
+}
+
+slaves_check()
+{
+	local dev
+
+	slowwait 5 active_slave_is eth0
+	check_err $? "eth0 did not become the active slave"
+
+	sleep "$MONITOR_WAIT"
+
+	active_slave_is eth0
+	check_err $? "eth0 is no longer the active slave"
+	for dev in eth0 eth1; do
+		[[ $(link_failures_get "$dev") == 0 ]]
+		check_err $? "$dev went down when the ARP monitor started"
+	done
+}
+
+arp_monitor_start_on_open()
+{
+	RET=0
+
+	bond_create arp_interval "$ARP_INTERVAL" arp_validate all
+	bond_enslave
+	sleep "$ENSLAVE_WAIT"
+	ip -n "$h_ns" link set bond0 up
+
+	slaves_check
+
+	log_test "ARP monitor started by bringing the bond up"
+}
+
+arp_monitor_start_on_interval_set()
+{
+	RET=0
+
+	bond_create miimon 100
+	ip -n "$h_ns" link set bond0 up
+	bond_enslave
+	slowwait 5 active_slave_is eth0
+	check_err $? "eth0 did not become the active slave with miimon"
+	sleep "$ENSLAVE_WAIT"
+	# arp_validate and miimon cannot be set in one request.
+	ip -n "$h_ns" link set bond0 type bond arp_interval "$ARP_INTERVAL" \
+		arp_validate all
+	check_err $? "Failed to switch to the ARP monitor"
+
+	slaves_check
+
+	log_test "ARP monitor started by setting arp_interval"
+}
+
+trap defer_scopes_cleanup EXIT
+
+setup_prepare
+
+tests_run
+
+exit "$EXIT_STATUS"

-- 
2.56.1


