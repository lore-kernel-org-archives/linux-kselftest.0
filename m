Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706931;
	b=Snr5mWQZPP1coHkeJ7/DcU+XaSaLMgT2MsxGDwzFWZwdJreNUkbf/jESEtRf20OevAMP
	 32pUmcRUh6jPJBGHonWB8zB83rjvTnBQgxQumyPzU2exd0YAfsYyJQFxJ3cHDkb99cs9J
	 HDLkyNPbvGfHCo/W/fT++Evgsxwxe2oLcuyKHn1HWc4WZk6Mpj1kPDG9izrfrcmY7CSh4
	 7vVHqzxnCppgr+iEouh35YIVXUGI1gSfMr+9Fl7swRxv6sFpTxjpnCd3dj4zl0MROTBIz
	 onqWkJmjSnJpDAR2m3Qo+cxbQu1k742AdsoiDEDxZnpy/V74ax126eq4MASyDbgdS9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706931;
	h=DMARC-Filter:DKIM-Signature:X-Mailer:Content-Type:From:Date:
	 In-Reply-To:X-Lms-Return-Path:References:Subject:Cc:Message-Id:
	 Mime-Version:Content-Transfer-Encoding:X-Original-From:To;
	bh=KLSH9JecsSXY9/xoewQ8PEgAy6n1pWTV4b/Idm9NLTg=;
	b=NE6l23734/EyDGz8zDfXJpTgIjOtsde1b80uElt/ipNUXHf2tdUfWSVbd436cCVpLmUg
	 mXaKQPhPZJgACgl8guI45kVCZfLwVHPZSCoJ/kUz8L/GlBgYD89klZwKnO/xzHTS2FmPw
	 7sOsNBhFnObbBT9FgKexvE6GvKfldxkNgpW5PHc3X8w/7BEUbq/w5Aiit1c4RnwutahE+
	 AOcuQUkZf2VMUUiK47eube+lDJL/ihjo/EXPNFk7/wq2MATZhdfe5grOwDrwlNRs1MsWL
	 4xpfY/tbCoBaAdmEksi+w7NKotCq8z6jsv5IcMt0jwsodD6Dp94Huo/HXrQNtsWkcZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b="hhc8TB/m";
	arc=none smtp.remote-ip=209.127.231.112
Received: from va-2-112.ptr.blmpb.com (va-2-112.ptr.blmpb.com [209.127.231.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0450E606A32D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 05:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0450E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=hhc8TB/m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796706927; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=KLSH9JecsSXY9/xoewQ8PEgAy6n1pWTV4b/Idm9NLTg=;
 b=hhc8TB/msu4085UEEkuIgKWRqrM5yD5K26wuNvz4EQfjCWacidvnU1HfdLdcM/AlCtvk4K
 pzoRrAzlnTLFP02xxunyefj/Ua8DyBGrE5UZmVOTB7DKYuDe44UScE0dcgh2NNcFeDuUgp
 LWkQn7XEX4sVj+RcQrrYHFNYGZiiGNEhVtRO/jGN8TUfxGAsSWJfuN62RHPcl7be6pEY2o
 4rE/uN1JCjtmJLVjz/A9Jobup1EYnXEbsUUUROTt+3KFSMYBp9E0i8KOMPkal+BT7bTFAc
 lSBhk7YgoXEQ7kvjqGpCwpGvqfsr7uuZ/kFYNeH/7Og27fcWdEgu7Mw0lBcQ9w==
X-Mailer: git-send-email 2.50.1
Content-Type: text/plain; charset=UTF-8
From: "Wang Liang" <wangliang.w@bytedance.com>
Date: Tue,  8 Dec 2026 13:14:05 +0800
In-Reply-To: <20261208051402.62287-4-wangliang.w@bytedance.com>
X-Lms-Return-Path: <lba+26b17926e+a62694+vger.kernel.org+wangliang.w@bytedance.com>
References: <20261208051402.62287-4-wangliang.w@bytedance.com>
Subject: [PATCH net 2/2] selftests: net: cover learned VXLAN FDB migration
Cc: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>, 
	<kuba@kernel.org>, <pabeni@redhat.com>, <willemb@google.com>, 
	<horms@kernel.org>, <shuah@kernel.org>, 
	<linux-kselftest@vger.kernel.org>, 
	"wangliang.w" <wangliang.w@bytedance.com>
Message-Id: <20261208051402.62287-6-wangliang.w@bytedance.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
X-Original-From: Wang Liang <wangliang.w@bytedance.com>
To: <netdev@vger.kernel.org>

From: "wangliang.w" <wangliang.w@bytedance.com>

Exercise a learned MAC moving between VTEPs reached through different
underlay gateways and interfaces. Warm the destination cache on up to
two allowed CPUs, trigger migration with an Ethernet frame from the new
VTEP, and check the FDB destination separately from unicast delivery.

Cover IPv4 and IPv6 outer tunnels and migration in both directions.
Keep the underlay routes and neighbours unchanged during migration so
route invalidation cannot mask a stale VXLAN destination cache.
Disable DAD in the temporary IPv6 namespaces to avoid racing link-local
address readiness during topology setup.

LLM assistance (TRAE) generated the test script, its Makefile
registration, and this changelog. Inputs were the VXLAN migration
proposal, kernel source, and existing networking selftest conventions.
Prompt summary: construct a network-namespace topology with distinct
VTEP routes, warm per-CPU caches with CPU affinity, check FDB migration
separately from packet reception for IPv4 and IPv6, and handle IPv6
address readiness.

The test was run on two-CPU upstream kernel guests. Without the cache
reset, both outer families fail the unicast check after migration from
VTEP A to B. With the reset, all 12 checks pass, including delivery
after migration back to VTEP A.

Signed-off-by: wangliang.w <wangliang.w@bytedance.com>
---
 tools/testing/selftests/net/Makefile          |   1 +
 .../selftests/net/test_vxlan_fdb_migration.sh | 280 ++++++++++++++++++
 2 files changed, 281 insertions(+)
 create mode 100755 tools/testing/selftests/net/test_vxlan_fdb_migration.sh

diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 875ce0443814..0ffc922cc08c 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -116,6 +116,7 @@ TEST_PROGS := \
 	test_neigh.sh \
 	test_so_rcv.sh \
 	test_vxlan_fdb_changelink.sh \
+	test_vxlan_fdb_migration.sh \
 	test_vxlan_mdb.sh \
 	test_vxlan_nh.sh \
 	test_vxlan_nolocalbypass.sh \
diff --git a/tools/testing/selftests/net/test_vxlan_fdb_migration.sh b/tools/testing/selftests/net/test_vxlan_fdb_migration.sh
new file mode 100755
index 000000000000..52dfa81db26a
--- /dev/null
+++ b/tools/testing/selftests/net/test_vxlan_fdb_migration.sh
@@ -0,0 +1,280 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+
+# A learned MAC moves between two VTEPs reached through different gateways
+# and interfaces. Warm the per-CPU destination caches before each move and
+# check both the learned FDB destination and delivery of unicast packets.
+# No underlay routes or neighbours are changed during migration, since that
+# could invalidate the cached routes and hide the bug.
+
+if [[ $(uname -s) != Linux ]]; then
+	echo "SKIP: This test requires Linux"
+	exit 4
+fi
+
+source lib.sh
+
+ALL_TESTS="ipv4 ipv6"
+LOCAL_MAC=02:00:00:00:00:01
+REMOTE_MAC=02:00:00:00:00:02
+PACKETS=10
+CPUS=()
+
+cleanup()
+{
+	cleanup_all_ns
+}
+
+select_cpus()
+{
+	local mask range first last cpu
+
+	mask=$(awk '/^Cpus_allowed_list:/ { print $2 }' /proc/self/status)
+	for range in ${mask//,/ }; do
+		first=${range%-*}
+		last=${range#*-}
+		for ((cpu = first; cpu <= last; cpu++)); do
+			CPUS+=("$cpu")
+			((${#CPUS[@]} == 2)) && return
+		done
+	done
+}
+
+setup()
+{
+	local family=$1
+	local ns addr
+
+	setup_ns local_ns a_ns b_ns || return $?
+
+	# Avoid waiting for DAD of automatically generated link-local addresses.
+	if [[ $family == 6 ]]; then
+		for ns in "$local_ns" "$a_ns" "$b_ns"; do
+			ip netns exec "$ns" sysctl -qw \
+				net.ipv6.conf.default.accept_dad=0 || return 1
+		done
+	fi
+
+	ip -n "$local_ns" link add veth-a type veth \
+		peer name eth0 netns "$a_ns" || return 1
+	ip -n "$local_ns" link add veth-b type veth \
+		peer name eth0 netns "$b_ns" || return 1
+	ip -n "$local_ns" link set veth-a up || return 1
+	ip -n "$local_ns" link set veth-b up || return 1
+	ip -n "$a_ns" link set eth0 up || return 1
+	ip -n "$b_ns" link set eth0 up || return 1
+
+	if [[ $family == 4 ]]; then
+		local_ip=203.0.113.1
+		a_ip=203.0.113.2
+		b_ip=203.0.113.3
+		ip -n "$local_ns" addr add 192.0.2.1/24 dev veth-a || return 1
+		ip -n "$a_ns" addr add 192.0.2.2/24 dev eth0 || return 1
+		ip -n "$local_ns" addr add 198.51.100.1/24 dev veth-b || return 1
+		ip -n "$b_ns" addr add 198.51.100.2/24 dev eth0 || return 1
+		ip -n "$local_ns" addr add "$local_ip/32" dev lo || return 1
+		ip -n "$a_ns" addr add "$a_ip/32" dev lo || return 1
+		ip -n "$b_ns" addr add "$b_ip/32" dev lo || return 1
+		ip -n "$local_ns" route add "$a_ip/32" \
+			via 192.0.2.2 dev veth-a || return 1
+		ip -n "$local_ns" route add "$b_ip/32" \
+			via 198.51.100.2 dev veth-b || return 1
+		ip -n "$a_ns" route add "$local_ip/32" \
+			via 192.0.2.1 dev eth0 || return 1
+		ip -n "$b_ns" route add "$local_ip/32" \
+			via 198.51.100.1 dev eth0 || return 1
+	else
+		local_ip=2001:db8:3::1
+		a_ip=2001:db8:3::2
+		b_ip=2001:db8:3::3
+		ip -n "$local_ns" -6 addr add 2001:db8:1::1/64 \
+			dev veth-a nodad || return 1
+		ip -n "$a_ns" -6 addr add 2001:db8:1::2/64 \
+			dev eth0 nodad || return 1
+		ip -n "$local_ns" -6 addr add 2001:db8:2::1/64 \
+			dev veth-b nodad || return 1
+		ip -n "$b_ns" -6 addr add 2001:db8:2::2/64 \
+			dev eth0 nodad || return 1
+		ip -n "$local_ns" -6 addr add "$local_ip/128" \
+			dev lo nodad || return 1
+		ip -n "$a_ns" -6 addr add "$a_ip/128" dev lo nodad || return 1
+		ip -n "$b_ns" -6 addr add "$b_ip/128" dev lo nodad || return 1
+		ip -n "$local_ns" -6 route add "$a_ip/128" \
+			via 2001:db8:1::2 dev veth-a || return 1
+		ip -n "$local_ns" -6 route add "$b_ip/128" \
+			via 2001:db8:2::2 dev veth-b || return 1
+		ip -n "$a_ns" -6 route add "$local_ip/128" \
+			via 2001:db8:1::1 dev eth0 || return 1
+		ip -n "$b_ns" -6 route add "$local_ip/128" \
+			via 2001:db8:2::1 dev eth0 || return 1
+	fi
+
+	for ns in "$local_ns" "$a_ns" "$b_ns"; do
+		if [[ $ns == "$local_ns" ]]; then
+			addr=$local_ip
+		else
+			[[ $ns == "$a_ns" ]] && addr=$a_ip || addr=$b_ip
+		fi
+		ip -n "$ns" link add vx type vxlan id 100 \
+			local "$addr" dstport 4789 ageing 3600 || return 1
+		if [[ $ns == "$local_ns" ]]; then
+			ip -n "$ns" link set vx address "$LOCAL_MAC" || return 1
+		else
+			ip -n "$ns" link set vx address "$REMOTE_MAC" || return 1
+			bridge -n "$ns" fdb add "$LOCAL_MAC" dev vx \
+				self permanent dst "$local_ip" || return 1
+			tc -n "$ns" qdisc add dev vx clsact || return 1
+			tc -n "$ns" filter add dev vx ingress pref 1 \
+				protocol all flower skip_hw src_mac "$LOCAL_MAC" \
+				dst_mac "$REMOTE_MAC" action pass || return 1
+		fi
+		ip -n "$ns" link set vx up || return 1
+	done
+
+	# Resolve the underlay neighbours before warming the VXLAN caches.
+	for addr in "$a_ip" "$b_ip"; do
+		ip netns exec "$local_ns" ping -"$family" -q \
+			-c 1 -W 2 -I "$local_ip" "$addr" >/dev/null || return 1
+	done
+}
+
+fdb_check()
+{
+	local addr=$1
+
+	bridge -n "$local_ns" -j fdb show dev vx | \
+		jq -e --arg mac "$REMOTE_MAC" --arg addr "$addr" \
+		'any(.[]; .mac == $mac and .dst == $addr)' >/dev/null
+}
+
+learn()
+{
+	local ns=$1 addr=$2
+
+	ip netns exec "$ns" mausezahn vx -a "$REMOTE_MAC" \
+		-b "$LOCAL_MAC" -c 1 -p 100 -q || return 1
+	busywait "$BUSYWAIT_TIMEOUT" fdb_check "$addr" >/dev/null
+}
+
+packet_count()
+{
+	local ns=$1
+
+	tc -n "$ns" -j -s filter show dev vx ingress pref 1 | \
+		jq -er '[.[] | select(.options.actions) |
+			.options.actions[].stats.packets] | add'
+}
+
+send_and_check()
+{
+	local ns=$1
+	local cpu before after
+
+	for cpu in "${CPUS[@]}"; do
+		before=$(packet_count "$ns") || return 1
+		ip netns exec "$local_ns" taskset -c "$cpu" \
+			mausezahn vx -a "$LOCAL_MAC" -b "$REMOTE_MAC" \
+			-c "$PACKETS" -p 100 -q || return 1
+		after=$((before + PACKETS))
+		busywait "$BUSYWAIT_TIMEOUT" until_counter_is "== $after" \
+			packet_count "$ns" >/dev/null || return 1
+	done
+}
+
+migration_test()
+{
+	local family=$1
+
+	RET=0
+	setup "$family"
+	check_err $? "Topology setup failed"
+	if ((RET)); then
+		log_test "IPv$family topology setup"
+		cleanup
+		return
+	fi
+
+	learn "$a_ns" "$a_ip"
+	check_err $? "Failed to learn the MAC at VTEP A"
+	log_test "IPv$family learn VTEP A"
+	if ((RET)); then
+		cleanup
+		return
+	fi
+
+	# The cache initialized with the FDB must survive its reset jiffy.
+	sleep 0.1
+	send_and_check "$a_ns"
+	check_err $? "Failed to warm the caches with traffic to VTEP A"
+	log_test "IPv$family warm VTEP A caches on CPUs ${CPUS[*]}"
+	if ((RET)); then
+		cleanup
+		return
+	fi
+
+	sleep 0.1
+	learn "$b_ns" "$b_ip"
+	check_err $? "The FDB did not migrate to VTEP B"
+	log_test "IPv$family FDB migration A to B"
+	if ((RET)); then
+		cleanup
+		return
+	fi
+
+	RET=0
+	sleep 0.1
+	send_and_check "$b_ns"
+	check_err $? "Unicast did not follow the MAC to VTEP B"
+	log_test "IPv$family unicast after migration A to B"
+	if ((RET)); then
+		cleanup
+		return
+	fi
+
+	RET=0
+	sleep 0.1
+	learn "$a_ns" "$a_ip"
+	check_err $? "The FDB did not migrate back to VTEP A"
+	log_test "IPv$family FDB migration B to A"
+	if ((RET)); then
+		cleanup
+		return
+	fi
+
+	sleep 0.1
+	send_and_check "$a_ns"
+	check_err $? "Unicast did not follow the MAC back to VTEP A"
+	log_test "IPv$family unicast after migration B to A"
+	cleanup
+}
+
+ipv4()
+{
+	migration_test 4
+}
+
+ipv6()
+{
+	migration_test 6
+}
+
+trap cleanup EXIT
+trap 'exit 1' INT TERM
+
+for cmd in ip bridge tc jq mausezahn taskset ping; do
+	require_command "$cmd"
+done
+
+if ((EUID != 0)); then
+	echo "SKIP: This test requires root privileges"
+	exit "$ksft_skip"
+fi
+
+select_cpus
+if ((${#CPUS[@]} == 0)); then
+	echo "SKIP: No allowed CPUs"
+	exit "$ksft_skip"
+fi
+
+tests_run
+exit "$EXIT_STATUS"
-- 
2.50.1 (Apple Git-155)
