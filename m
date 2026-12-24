Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104070;
	b=P623i1GMWAggrTRkE2S7GVcPsfh934nYNLCsPImGLi+mSkEGUj1Xe3NBVDycEYCdJ060
	 GEftug5eo7GFlbXMCLl5yUR3nBVaYz/aB03ExsumjPdNwZmRatqXM9dyoUdhroPLDmVcm
	 M0TQlQxdha2LyiJnyVCYINmG04FI+2CRrFEz7vplNd8+jf0U8voTex7HjZE/BRN8A5Np1
	 ksSZmjwM0soENNLdb/vVQQznTBtSmbab8LiStv0g7Kj0eYsFqRaFr1RW5BUbU1xDkVt6L
	 pMtY9Ys/cCgGpqxDwJxLccuI/mIMEuSnEDvfrFGzM8fVmuZpQnsOydERpm7gkqkkwAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104070;
	h=DMARC-Filter:DKIM-Signature:References:X-Mailer:
	 Content-Transfer-Encoding:X-Lms-Return-Path:To:Date:Message-Id:
	 Mime-Version:In-Reply-To:X-Original-From:Content-Type:Cc:From:
	 Subject;
	bh=m/rqgnDurmqnsJCxXBqRMmOKYhSoTXgj3Hb59N7zBTE=;
	b=5XlLY82/90plfSD46WD0p+r9X0hnNkWmiF5LX1qe01T2LHo0pRRmfcRxx4kjZJ+OpYcq
	 6aN8E36A4OZb4zTQqLxtST4WGsWUNU/p24c0IUujzAdPZZ9YIUyExphlVeqAdWYSMcX88
	 j4A+QDYABMzwoH4/1x45zWsQJ/A7B32Pzbs8GGL0UgSrXjqBqwNzJ2+wYJVVgPsec+o/7
	 ZA89JaACP7eoJbLuHTrp6aNPHKRkU6fczo7pBAqZzbHJPojMi00ct2N5U8IOS1e5/Bw17
	 dtxTzVS0IPm2TBln6xSJrqK+vx0lnRS1d06QtXTKmgkrAECi32eJ/GyR8AN+SpnSLTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=EpdoOIXX;
	arc=none smtp.remote-ip=209.127.231.114
Received: from va-2-114.ptr.blmpb.com (va-2-114.ptr.blmpb.com [209.127.231.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 828C0606A31F
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 09:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 828C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=EpdoOIXX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798104065; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=m/rqgnDurmqnsJCxXBqRMmOKYhSoTXgj3Hb59N7zBTE=;
 b=EpdoOIXXY48WwEgO8vS+8GnZ/GEuqpM/aHSFoo2n4N0Bi3Icn0m0EVrn2wpEjFZUb3tfUD
 ESJePRW/ZqEb8E9wvOuUHboYNmYJWkg02o3whzWCsTMrSOqxxtYOXLIflLR9V6u3BltYWh
 QDwTm2KOXdJaHHDzAm8PUUJ3VLCoD/fPEr1vXuUPhpbbzZTqqPTPKvK035jcels9Sjs32C
 1H9Cvx2BHdR9nd3qoJxUQKjL8YKVYPFGjN+Xwa+u4q5SkpFE2rR7Tq8evZHbNIJyMIUpMa
 GILbRMLyx3PNXgKxwG/+wxltDw1UNdzY+elrltNcup+Hs2xSpenuoJ/82WG5aA==
References: <20261224091848.37556-1-wangliang.w@bytedance.com>
X-Mailer: git-send-email 2.50.1
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b2ce400+fd4d4e+vger.kernel.org+wangliang.w@bytedance.com>
To: "Zhefu Peng" <ilskdw@gmail.com>
Date: Thu, 24 Dec 2026 17:20:49 +0800
Message-Id: <20261224092049.38758-1-wangliang.w@bytedance.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <20261224091848.37556-1-wangliang.w@bytedance.com>
X-Original-From: Wang Liang <wangliang.w@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Cc: <netdev@vger.kernel.org>, <andrew+netdev@lunn.ch>, <davem@davemloft.net>, 
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>, 
	<horms@kernel.org>, <kuniyu@google.com>, 
	<mschiffer@universe-factory.net>, <nicolas.dichtel@6wind.com>, 
	<willemb@google.com>, <shuah@kernel.org>, 
	<linux-kselftest@vger.kernel.org>, <idosch@nvidia.com>, 
	"wangliang . w" <wangliang.w@bytedance.com>
From: "Wang Liang" <wangliang.w@bytedance.com>
Subject: [PATCH net] selftests: net: expand VXLAN snoop migration coverage

From: wangliang.w <wangliang.w@bytedance.com>

Extend test_vxlan_snoop_move.sh on top of Zhefu Peng's v9 VXLAN migration
series. Keep its existing route-cache, global-to-link-local and pinned-via
cases, and add migration of the same link-local VTEP address between two
lower interfaces in both directions.

Monitor FDB notifications after traffic settles, using a separate marker
entry to prove the monitor has subscribed before checking for unwanted
updates. Exercise concurrent global/link-local snoops and verify that the
final remote and scope interface reflect the last sender. This checks
snoop writer state; it does not claim to close the separate concurrent TX
route-cache refill window proposed for a net-next follow-up.

Select the cached-route test's CPU from the intersection of the process's
allowed and online CPUs and check usable affinity. Preserve SKIP if that
CPU becomes unavailable. Skip IPv6 cases when IPv6 is unavailable while
retaining the existing namespace-setup skip policy and both DAD settings.
Other cases still run when taskset is absent.

The additions were requested in the v9 collaboration discussion. LLM
assistance was used to implement the shell changes, run validation and
prepare this description. Inputs were the v9 series, the review findings,
and the existing networking selftest helpers.

Validated on the declared v9 networking baseline with both v9 patches.
The original four cases pass, and the enhanced eight checks pass in
normal, restricted-affinity, offline-CPU and inherited-DAD guests.
Unavailable namespaces or IPv6 skip correctly; missing taskset skips
only the cached-route case. The matching unpatched control fails the
three original bug cases and all three added behavioral cases.
Shellcheck, syntax checks and checkpatch pass.

Signed-off-by: wangliang.w <wangliang.w@bytedance.com>
---
Applies on top of Zhefu Peng's two-patch VXLAN v9 series:
https://lore.kernel.org/netdev/20261223040634.68930-1-ilskdw@gmail.com/

The same-remote pinned-via semantics of v9 are retained. The separate
TX cache-lifetime follow-up is not part of this test contribution.

 .../selftests/net/test_vxlan_snoop_move.sh    | 276 +++++++++++++++++-
 1 file changed, 270 insertions(+), 6 deletions(-)

diff --git a/tools/testing/selftests/net/test_vxlan_snoop_move.sh b/tools/testing/selftests/net/test_vxlan_snoop_move.sh
index c424e6788cf4..b8fee9fd6d67 100755
--- a/tools/testing/selftests/net/test_vxlan_snoop_move.sh
+++ b/tools/testing/selftests/net/test_vxlan_snoop_move.sh
@@ -22,9 +22,14 @@ ALL_TESTS="
 	test_move_to_link_local
 	test_same_remote_keeps_via
 	test_static_via_accepts_remote
+	test_move_link_local_interface
+	test_settled_snoop_notifications
+	test_concurrent_snoop_writers
 "
 
 MAC=02:00:c0:a8:00:0a
+EX_MAC=02:00:c0:a8:00:01
+sw="" ex="" a="" r="" b=""
 
 ping_ns()
 {
@@ -37,8 +42,12 @@ ping_pinned()
 {
 	local ns=$1; shift
 
-	taskset -c "$CPU" ip netns exec "$ns" ping -c 3 -W 1 -i 0.2 "$@" \
-		&> /dev/null
+	if taskset -c "$CPU" ip netns exec "$ns" ping -c 3 -W 1 -i 0.2 "$@" \
+		&> /dev/null; then
+		return 0
+	fi
+	taskset -c "$CPU" true &> /dev/null || return "$ksft_skip"
+	return 1
 }
 
 add_sw_port()
@@ -55,6 +64,7 @@ add_sw_port()
 test_move_behind_router()
 {
 	local name="IPv4 move to a remote behind a router"
+	local status
 
 	RET=0
 
@@ -102,7 +112,12 @@ test_move_behind_router()
 	ip -n "$a" link set vx0 up
 
 	ping_pinned "$ex" 192.168.0.10
-	check_err $? "ping before the move failed"
+	status=$?
+	if ((status == ksft_skip)); then
+		log_test_skip "$name"
+		return
+	fi
+	check_err "$status" "ping before the move failed"
 
 	ip -n "$a" link set vx0 down
 	ip -n "$b" link set vx0 up
@@ -112,7 +127,12 @@ test_move_behind_router()
 	check_err $? "fdb entry did not move to the new remote"
 
 	ping_pinned "$ex" 192.168.0.10
-	check_err $? "ping after the move failed"
+	status=$?
+	if ((status == ksft_skip)); then
+		log_test_skip "$name"
+		return
+	fi
+	check_err "$status" "ping after the move failed"
 
 	log_test "$name"
 }
@@ -130,6 +150,11 @@ test_move_to_link_local()
 	fi
 	defer cleanup_ns "$sw" "$ex" "$a" "$b"
 
+	if ! ipv6_available "$ex"; then
+		log_test_skip "$name"
+		return
+	fi
+
 	for ns in "$sw" "$ex" "$a" "$b"; do
 		ip netns exec "$ns" sysctl -wq net.ipv6.conf.all.accept_dad=0
 		ip netns exec "$ns" sysctl -wq \
@@ -230,13 +255,252 @@ test_static_via_accepts_remote()
 		"Traffic from the remote of a static via entry is accepted"
 }
 
+
+ipv6_available()
+{
+	local ns=$1; shift
+
+	ip netns exec "$ns" test -e /proc/sys/net/ipv6/conf/all/disable_ipv6 &&
+		[[ $(ip netns exec "$ns" sysctl -n net.ipv6.conf.all.disable_ipv6) == 0 ]]
+}
+
+setup_scoped_remotes()
+{
+	local global_a=${1:-0}
+	local ns
+
+	setup_ns ex a b || return "$ksft_skip"
+	defer cleanup_ns "$ex" "$a" "$b"
+	ipv6_available "$ex" || return "$ksft_skip"
+
+	for ns in "$ex" "$a" "$b"; do
+		ip netns exec "$ns" sysctl -wq net.ipv6.conf.all.accept_dad=0 \
+			net.ipv6.conf.default.accept_dad=0 || return 1
+	done
+	ip link add e0 netns "$ex" type veth peer name a0 netns "$a" || return 1
+	ip link add e1 netns "$ex" type veth peer name b0 netns "$b" || return 1
+	ip -n "$ex" link set e0 up || return 1
+	ip -n "$ex" link set e1 up || return 1
+	ip -n "$a" link set a0 up || return 1
+	ip -n "$b" link set b0 up || return 1
+	ip -n "$ex" addr add 2001:db8:7::1/64 dev e0 nodad || return 1
+	ip -n "$a" addr add 2001:db8:7::2/64 dev a0 nodad || return 1
+	ip -n "$ex" addr add fe80::1/64 dev e0 nodad || return 1
+	ip -n "$ex" addr add fe80::1/64 dev e1 nodad || return 1
+	ip -n "$a" addr add fe80::2/64 dev a0 nodad || return 1
+	ip -n "$b" addr add fe80::2/64 dev b0 nodad || return 1
+
+	ip -n "$ex" link add vx0 address "$EX_MAC" type vxlan id 42 \
+		dstport 4789 local 2001:db8:7::1 learning || return 1
+	bridge -n "$ex" fdb add "$MAC" dev vx0 dst fe80::2 \
+		via e0 dynamic || return 1
+	ip -n "$ex" addr add 192.0.2.1/24 dev vx0 || return 1
+	ip netns exec "$ex" sysctl -wq net.ipv6.conf.vx0.disable_ipv6=1 || return 1
+	ip -n "$ex" link set vx0 up || return 1
+	ip -n "$ex" neigh replace 192.0.2.10 lladdr "$MAC" \
+		dev vx0 nud permanent || return 1
+
+	if ((global_a)); then
+		ip -n "$a" link add vx0 address "$MAC" type vxlan id 42 \
+			dstport 4789 local 2001:db8:7::2 remote 2001:db8:7::1 \
+			nolearning || return 1
+	else
+		ip -n "$a" link add vx0 address "$MAC" type vxlan id 42 \
+			dstport 4789 local fe80::2 remote fe80::1 dev a0 \
+			nolearning || return 1
+	fi
+	ip -n "$b" link add vx0 address "$MAC" type vxlan id 42 \
+		dstport 4789 local fe80::2 remote fe80::1 dev b0 \
+		nolearning || return 1
+	for ns in "$a" "$b"; do
+		ip -n "$ns" addr add 192.0.2.10/24 dev vx0 || return 1
+		# Inner IPv6 control traffic must not move the shared test MAC.
+		ip netns exec "$ns" sysctl -wq \
+			net.ipv6.conf.vx0.disable_ipv6=1 || return 1
+		ip -n "$ns" link set vx0 up || return 1
+		ip -n "$ns" neigh replace 192.0.2.1 lladdr "$EX_MAC" \
+			dev vx0 nud permanent || return 1
+	done
+}
+
+check_scoped_setup()
+{
+	local status=$1; shift
+	local name=$1; shift
+
+	if ((status == ksft_skip)); then
+		log_test_skip "$name"
+		return 1
+	fi
+	check_err "$status" "scoped topology setup failed"
+	if ((RET)); then
+		log_test "$name"
+		return 1
+	fi
+}
+
+check_scoped_fdb()
+{
+	local addr=$1; shift
+	local dev=$1; shift
+
+	bridge -n "$ex" fdb show dev vx0 | grep -q "$MAC dst $addr via $dev "
+}
+
+test_move_link_local_interface()
+{
+	local name="IPv6 link-local MAC move between lower interfaces"
+
+	RET=0
+	setup_scoped_remotes
+	check_scoped_setup $? "$name" || return
+	ip -n "$b" link set vx0 down
+	check_err $? "could not disable the second VTEP"
+	ping_ns "$a" 192.0.2.1
+	check_err $? "ping from the first VTEP failed"
+	check_scoped_fdb fe80::2 e0
+	check_err $? "first link-local interface not learned"
+	ping_ns "$ex" 192.0.2.10
+	check_err $? "ping to the first VTEP failed"
+
+	ip -n "$a" link set vx0 down
+	ip -n "$b" link set vx0 up
+	ping_ns "$b" 192.0.2.1
+	check_err $? "ping from the second VTEP failed"
+	check_scoped_fdb fe80::2 e1
+	check_err $? "unchanged address did not move to the second interface"
+	ping_ns "$ex" 192.0.2.10
+	check_err $? "ping to the second VTEP failed"
+
+	ip -n "$b" link set vx0 down
+	ip -n "$a" link set vx0 up
+	ping_ns "$a" 192.0.2.1
+	check_err $? "ping after returning to the first VTEP failed"
+	check_scoped_fdb fe80::2 e0
+	check_err $? "link-local interface did not move back"
+	ping_ns "$ex" 192.0.2.10
+	check_err $? "ping after moving back failed"
+	log_test "$name"
+}
+
+stop_monitor()
+{
+	local pid=$1; shift
+
+	kill "$pid" 2> /dev/null || true
+	wait "$pid" 2> /dev/null || true
+}
+
+monitor_ready()
+{
+	local output=$1; shift
+	local marker=02:00:c0:a8:00:bb
+
+	bridge -n "$ex" fdb replace "$marker" dev vx0 dst 10.0.1.2 \
+		static || return 1
+	bridge -n "$ex" fdb del "$marker" dev vx0 dst 10.0.1.2 || return 1
+	grep -q "$marker" "$output"
+}
+
+test_settled_snoop_notifications()
+{
+	local name="Settled remote produces no further FDB notifications"
+	local output pid status
+
+	RET=0
+	check_command stdbuf || return
+	same_remote_via dynamic "Settled remote setup"
+	status=$?
+	if ((status == ksft_skip)); then
+		log_test_skip "$name"
+		return
+	fi
+	((RET == 0)) || return
+	output=$(mktemp) || {
+		check_err 1 "could not create the monitor output"
+		log_test "$name"
+		return
+	}
+	defer rm -f "$output"
+	stdbuf -oL bridge -n "$ex" monitor fdb > "$output" 2>&1 &
+	pid=$!
+	defer stop_monitor "$pid"
+	if ! busywait "$BUSYWAIT_TIMEOUT" monitor_ready "$output"; then
+		check_err 1 "FDB monitor did not receive its readiness probe"
+		log_test "$name"
+		return
+	fi
+	ping_ns "$a" 192.168.0.1
+	check_err $? "ping from the settled remote failed"
+	sleep 0.1
+	grep -q "$MAC" "$output"
+	check_fail $? "settled remote triggered another FDB notification"
+	log_test "$name"
+}
+
+test_concurrent_snoop_writers()
+{
+	local name="Concurrent snoops settle on the last remote and interface"
+	local first_pid second_pid
+
+	RET=0
+	setup_scoped_remotes 1
+	check_scoped_setup $? "$name" || return
+	# Loss while the MAC moves is allowed. This case checks writer state,
+	# not the separately discussed concurrent TX route-cache refill race.
+	ip netns exec "$a" ping -c 30 -i 0.02 -W 1 192.0.2.1 \
+		&> /dev/null &
+	first_pid=$!
+	ip netns exec "$b" ping -c 30 -i 0.02 -W 1 192.0.2.1 \
+		&> /dev/null &
+	second_pid=$!
+	wait "$first_pid" || true
+	wait "$second_pid" || true
+	ip netns exec "$b" ping -c 1 -W 1 192.0.2.1 &> /dev/null || true
+	check_scoped_fdb fe80::2 e1
+	check_err $? "final link-local remote/interface was not learned"
+	ip -n "$b" link set vx0 down
+	ip netns exec "$a" ping -c 1 -W 1 192.0.2.1 &> /dev/null || true
+	bridge -n "$ex" fdb show dev vx0 | grep -q "$MAC dst 2001:db8:7::2 "
+	check_err $? "final global remote was not learned"
+	bridge -n "$ex" fdb show dev vx0 | grep "$MAC " | grep -q ' via '
+	check_fail $? "global migration retained the old scoped interface"
+	log_test "$name"
+}
+
 cleanup()
 {
 	defer_scopes_cleanup
 }
 
-CPU=$(awk '/^Cpus_allowed_list:/ { print $2 }' /proc/self/status)
-CPU=${CPU%%[-,]*}
+select_cpu()
+{
+	local allowed online range cpu first last
+	local online_range online_first online_last
+
+	command -v taskset > /dev/null || return 1
+	allowed=$(awk '/^Cpus_allowed_list:/ { print $2 }' /proc/self/status)
+	online=$(cat /sys/devices/system/cpu/online) || return 1
+	for range in ${allowed//,/ }; do
+		first=${range%-*}
+		last=${range#*-}
+		for ((cpu = first; cpu <= last; cpu++)); do
+			for online_range in ${online//,/ }; do
+				online_first=${online_range%-*}
+				online_last=${online_range#*-}
+				if ((cpu < online_first || cpu > online_last)); then
+					continue
+				fi
+				taskset -c "$cpu" true &> /dev/null || continue
+				echo "$cpu"
+				return 0
+			done
+		done
+	done
+	return 1
+}
+
+CPU=$(select_cpu) || CPU=
 
 trap cleanup EXIT
 tests_run
-- 
2.50.1 (Apple Git-155)
