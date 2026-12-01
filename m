Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796120448;
	b=z79aVeyEo3w+ZsIqZnafUlF5fPAtZ+zv0VcnpivuLceiBqA0Gz9IagVmcnUT6KUPsHW7
	 Yjjlr4BH7QH20krf5ghrgZjNoG5yAxbu5HW9vrksTFm51xezYsyEFceSjQPRjU7QZw9C0
	 EIrjCrtGyL/Jcf7OsM3upkzfRF2tPQRAd0lqFb3JbNf7wk3BZFuskHGnlTeawVe8fc81P
	 YSheliGP3JFFyQCoavISqluCFfpCcGybNbmfrtvTgud6e1tMqvXCYcLvQQ/ki6z4uH5DT
	 LLgExxlL4GSvCGUmzvMuQoGrM9au1kxuh7JPv4HcgcGkkpmJ85FuXBIK0SWbGz16cOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120448;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VplgRSwlkjs5R9lmX9/rxEASuMFbvG/VOSuE5QhXkw4=;
	b=GptozkYCVEMnRxwDjbkcdG9CqHK3StDrwkR7xV5u6xq6iFpG2ZlEZgczzfvZsQW0D5xi
	 QQWcgRflpnS/2KiOCez8iFZXQhwA0r55X5GFEcxOy+ESbGcC31Ywon9FKRKzPLVmZQQ4B
	 oSdsUhWFxQTca9RrRa+N+5+V+BXIRY93FnPIsSq83X2MMP8wEGMPQ5CFNsBPUTkFeGfVP
	 pIXo16/Qa/5T90P1JtdP0QMBZmxvBhtvL/26OzHTycTNHvsw9qVwGB1eI/sOxBltoer29
	 QGCwc9BC1AATseFEZUhKrwi+kyMMQAr7UTfKLfzvCjFXPn1mECSDjETkujeViznyHog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KyH38+VL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D54606A31A;
	Tue,  1 Dec 2026 10:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KyH38+VL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796120447;
	b=Dc46YuyVv9wcHGrsFWOfd30nbqKpljOxsDEhb59nJmkIglqXy7qB705VyXMNBS8l3ZVH
	 pfvRc0cIEnCQn5fUBLkzdP+arDDlVTjceOZ/KujE3Kr0tBvw+ByUSK3a3NF8KAtu6YUEK
	 YwoJCRsNYEvz/PqB3izDWOSvsHBVSJQcxKopzBOPgrZujHb+QYhisWLQo+pVuDbFsFDM/
	 ciPS5I0dMfBVM7gMhsuuhrv9A74MYolEJAdatjxO4GApf8Z9/7dOOXW9cplVfkkMgFojH
	 eIMJaxWJOPH+b7pUnBAIDCTzbmvBrRH7YUe29UFvd1VrkNIjrYG3mxJQM8Vk2993U+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796120447;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VplgRSwlkjs5R9lmX9/rxEASuMFbvG/VOSuE5QhXkw4=;
	b=3squAP/k5StUNDkCmekwL0BDV8nBEhfCeNRueGwWUc5ZrF6sR6u4aSlaeuvlLoAlhErA
	 p9MtdTyIFMtJXK0UV3dbh8Oks7YHuoeLEVb3GLLo5AT/H9HroOiitAcwZ50+Pj2sooLRg
	 TKsQ+zkyO3XWoZAXvab+CgPN66fpfSR6x6CwXyMPFn4UncdaVK9a86UlugC9xZLY8cDYw
	 pp/uMBZp+SjyLxmFPlj/49Z9Dpux7urnXay8LF1fWNyCquj5Tj/BE7Z/3pa8Pn+R9uHd4
	 9Yab4GEfF5wtjHuxUOLsZjV7P32gFqSco21Dq0XopH5UwOGXXa55C+grrer+LKbt7rQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A3F271F00898;
	Tue,  1 Dec 2026 10:20:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796120447;
	bh=VplgRSwlkjs5R9lmX9/rxEASuMFbvG/VOSuE5QhXkw4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KyH38+VLVnaqGCG13nXVOa2nrU/Lh49c3uLwVt14kCKH+Yti3QKsVnUZt+CctZYf/
	 zlPrCFEqV1HefVhsydnRitMP7//66oWGSXpxF/86cgz7qIGp0sSMzLtI9N96mYwTXE
	 wd4BDmcSupoiyhwNs3S7vZevHDD1wrIvCWjqmQ9VHF4yJroC60BTlTXrTuUeESA1H4
	 q7MA2PLPMGMdGwOHa03PK6lcyu2/3BMNc/Ee0r0a8VAMyrpAYmQ2yplzvr/dSyiuGx
	 7pgc5e9qb/q4JqvxSY2ZrJcfGJeKOzo4eoLeB69co2EGC1lSTC0vWyKgpbUBRhLsE+
	 r/K3ZZdNL0GTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2F9874ECFE;
	Tue,  1 Dec 2026 10:20:33 +0000 (UTC)
From: Ramses de Norre via B4 Relay <devnull+ramses.well-founded.dev@kernel.org>
Date: Tue, 01 Dec 2026 12:20:30 +0200
Subject: [PATCH net-next 2/2] selftests: bonding: test that the ARP monitor
 keeps UP slaves when it starts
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
Message-Id: <20261201-bonding-arp-reseed-v1-2-984d4a3991cb@well-founded.dev>
References: <20261201-bonding-arp-reseed-v1-0-984d4a3991cb@well-founded.dev>
In-Reply-To: <20261201-bonding-arp-reseed-v1-0-984d4a3991cb@well-founded.dev>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796120430; l=5493;
 i=ramses@well-founded.dev; s=20260817; h=from:subject:message-id;
 bh=yyiU24XDeBwQweTHPEK4/1F8B/nHIwxBcUgme9o3D2A=;
 b=g+Q7g/MpFXzKBnl3DLHB0H9n8LIYmLlTAocNBEZDME+gGRho4m1iAFzZwVUKVB/rIpR4hlJA+
 0bNRhbV/iuFDAYCGBTfAAgQlR/U+R7SVP7Rne4UWqk7p9+XS7Hqez2h
X-Developer-Key: i=ramses@well-founded.dev; a=ed25519;
 pk=1vBXHBVeJBMaC+2Zuonl0QQhEgGIQHERyF5RZNnrCmw=
X-Endpoint-Received: by B4 Relay for ramses@well-founded.dev/20260817 with
 auth_id=957
X-Original-From: Ramses de Norre <ramses@well-founded.dev>
Reply-To: ramses@well-founded.dev
Content-Transfer-Encoding: 7bit

From: Ramses de Norre <ramses@well-founded.dev>

Add a test for the two ways the ARP monitor can start after the slaves
were enslaved: bringing the bond up after enslaving into it while it is
down, and setting arp_interval on a running bond that uses miimon. In
both cases the test waits longer than the arp_missed_max window before
the monitor starts, and checks that the primary stays active and that no
slave gets a link failure.

Without the previous patch, both cases fail: the first monitor run takes
both slaves down and the bond comes back on eth1, where it stays with
primary_reselect=failure.

Signed-off-by: Ramses de Norre <ramses@well-founded.dev>
---
 .../testing/selftests/drivers/net/bonding/Makefile |   1 +
 .../drivers/net/bonding/bond_arp_monitor_start.sh  | 154 +++++++++++++++++++++
 2 files changed, 155 insertions(+)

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
index 0000000000000..a718292172244
--- /dev/null
+++ b/tools/testing/selftests/drivers/net/bonding/bond_arp_monitor_start.sh
@@ -0,0 +1,154 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Check that the ARP monitor does not take UP slaves down when it starts
+# after the slaves were enslaved. That happens when the slaves are enslaved
+# while the bond is down, or when arp_interval is set on a running bond
+# that used miimon. The monitor must give the slaves a full arp_missed_max
+# window from when it starts, not from when they were enslaved.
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
+REQUIRE_MZ=no
+NUM_NETIFS=0
+lib_dir=$(dirname "$0")
+# shellcheck disable=SC1091
+source "$lib_dir"/../../../net/forwarding/lib.sh
+
+require_command jq
+
+# Assigned by setup_ns.
+h_ns=""
+sw_ns=""
+
+ARP_INTERVAL=100
+# Longer than the arp_missed_max window of the slaves, so that their
+# enslave time seeds are stale when the monitor starts.
+ENSLAVE_WAIT=1
+# Let the monitor run several times before checking the slaves.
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
+	# arp_validate cannot be set while miimon is in use. bond_changelink()
+	# sets arp_interval first, which turns miimon off.
+	ip -n "$h_ns" link set bond0 type bond arp_interval "$ARP_INTERVAL" \
+		arp_validate all
+	check_err $? "Failed to switch to the ARP monitor"
+
+	slaves_check
+
+	log_test "ARP monitor started by setting arp_interval"
+}
+
+trap cleanup EXIT
+
+setup_prepare
+setup_wait
+
+tests_run
+
+exit "$EXIT_STATUS"

-- 
2.56.1


