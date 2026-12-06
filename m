Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796552681;
	b=URgxTibiGS+pxY2/k5uzAuMMFg0eJmCT0jO7v7kIBMx8ZsQEziOlFwpox1sC/vIPVFOI
	 HzCcfar3/7cCruvM5lS3C7ibW4zW+zaJvhx2xBPQTPpqU7QrMgNiQQ/lflKFHGX4AydBo
	 uI1XQFgPG4OD40ZAIiVerKMmfDhSJYqDHuWXqJAeF8oI46r7NIdzJkzj9Up9Un9aK0+Vq
	 7K+f+YaNMwubkLr1g/bnKZ+BP2EqPyCD9bPP7h2W1iRZoNWhxqrAmoBOPDZYIWtFxYUzg
	 Nqziqcp1H7H2YGe5ssWGXCUSCgYDV405wmhOOHC15Gvrh7h+JKG4OQN/ZqVa5Q2ddjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552681;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rLpsG0mdZ19jQbxtoKlFdnT1x+KGeCJsRx1YMqmpJVA=;
	b=dreWyXNwwgQ3CTy6YMqdbkOh6C10ZjPKM1LQ1vcCbpU01pWNK270ZMd9iUf6H17G3qek
	 ic4SujSoJ8y/zaq8MGpsvjCJihLTj5PblIOFLm3Q7jr4EbDKOFhFfjIO5td2Mfwxxnl45
	 wYHnZQIhi1ey7u+weXTPSkDgvYrf3J8Sj2GFlPVsqaunugf+p3BpO7qwaDHjSDW3dik1c
	 T+U9sWUhiL5JOj91/LemxYC7ElvyjDYG0seOJ1vi4GZdknnso+BavGLCWQQJPJW3ThDW2
	 5Rv/wg0Db4hGBWF4PJTUrGOz+G0qqsr15DwfvvZKoZZD3LC0xtn/BInONuEkmW1NXgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g5qwqFEd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF980606A332;
	Sun,  6 Dec 2026 10:24:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g5qwqFEd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796552680;
	b=JWuhoDHKi4IFm4O3DSY2lbkghbKpCd7PE+Tr1bQMSsiLmcbcqcQfOGzZHjI4OabSK5Iq
	 mDHwU65D9Sb2IRnj/m6sJtXQwwTH+6XlwnVRACwQL+p+d1oQV/MjdlbflQ6dWqm+AX1Li
	 iP46PkDXUJxH1ixqlShmwSlV4iMbiBPU4IzMonFmKzTvc4GbJVDQLfYYbPAu/cnWB/Q/o
	 6ehjLDGFthKkXR9DPsLdnWt3cqc8FtoRjD/Czk6PK59ex77/eyf0kyFZKWoGMeBPn9LfO
	 YB7WYMDkLNvw2KePyPPF4uwjAvcClSdmIMTSPsMcVcMyhkNAMSdTHNfPEUEC+0cTKZw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796552680;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rLpsG0mdZ19jQbxtoKlFdnT1x+KGeCJsRx1YMqmpJVA=;
	b=PVlw7AuhWBGi9s7zobmc3+qMxMSnxv0EvEFETaNRSkeC8gBdY/WOXrNkwK7vLNe0DFqg
	 KuQTkiYy328AG1Kmu49CxLhQiXVZ6ltwIcccUoJdQe2UtQrEWH8X3PNdEx1oHpjnLU1gK
	 1OFxcRj4ZD6Kc/KhHtkwCIcVmi3ebQAj40MkpCzOnbVNPC31/3G1I5ynYyfITdZjhgCPQ
	 ROoexmHh1GLFYN4okFfo76Y2fc7LW1okF7EjWJx0GzsSD4Xa4j2HdWKlzKmZA0qMo2CXs
	 8NQRm3/egj/Zy00nofWwiyoze2jV7IeRqpmuCjwSsS4xDSPkt7k/tPepYuDGUyI/txg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 316BA1F00A10;
	Sun,  6 Dec 2026 10:24:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796552680;
	bh=rLpsG0mdZ19jQbxtoKlFdnT1x+KGeCJsRx1YMqmpJVA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=g5qwqFEdOMC52aPkfRFKSlzxThsSGuvbvitXIBT/1r6o0tQrxWqcXcHrq+J/rwH7F
	 P4DbTVh4f3394hu6qT1UaUlJtdbdF4uAD16NZkqGaSfzF2KPkgkamRws1f6ugzWYDD
	 T1l+no/BfqBnru9MB9zvwqRU4ndMSfkoUo17A0Vebqieqe6Uog5gOGmR3Zdij7XBfQ
	 QchFx9+1Dm0vNhD/3DVlbWb41Ag0nZNGij77ydN06mEFNyTMcvuDET/Lqup3wBmtDN
	 1KlVTpV8pYLtaeTjBXSlomtUX8vg2xDbDtYLx1+dKS5EO3oPXz9vkp5N/E/jVdNGMw
	 x6IWoOEps6oZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B1B1E506F8;
	Sun,  6 Dec 2026 10:24:39 +0000 (UTC)
From: Ramses de Norre via B4 Relay <devnull+ramses.well-founded.dev@kernel.org>
Date: Sun, 06 Dec 2026 12:24:38 +0200
Subject: [PATCH net-next v3 2/2] selftests: bonding: test that the ARP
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
Message-Id: <20261206-bonding-arp-reseed-v3-2-fb916bc02d26@well-founded.dev>
References: <20261206-bonding-arp-reseed-v3-0-fb916bc02d26@well-founded.dev>
In-Reply-To: <20261206-bonding-arp-reseed-v3-0-fb916bc02d26@well-founded.dev>
To: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Jiri Bohac <jbohac@suse.cz>, 
 Eric Dumazet <edumazet@kernel.org>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Nikolay Aleksandrov <razor@blackwall.org>, 
 Hangbin Liu <hangbin.liu@linux.dev>, Shuah Khan <shuah@kernel.org>, 
 Ramses de Norre <ramses@well-founded.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796552678; l=4617;
 i=ramses@well-founded.dev; s=20260817; h=from:subject:message-id;
 bh=XuclwutymMjdNCg27ihb/lYHSL7IMusbb5sOc5Frb+8=;
 b=wXL+JIuHluLsf2sbRFU5IAXMpTfh/z0vci2RpfHQ1zy7UdlBBMTp+TrtnzFKEsmCvSsHix+SG
 BE9WFvm0x3ZC7LhQyEq3QsGfcs3GAD4QDjsXF4Nk7174Kh3i/xRs+KF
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


