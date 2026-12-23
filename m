Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998853;
	b=OSGl3/Duk1C3IhZoMBVppAUU4w2b4/0Vu2m0y7ajH5yOxj0Q2RaAf3taz49ssRIO0D83
	 N89K6vM8mJ4vAMdEuexmmva7jXZ0kiTNhO4n5cYtYS1uvupclFmghRx4YqlQQCRDK2Jex
	 lqJBwYNQS1RPtqBcBf1EQiU4k+iAZHLbrzlvrjgpdpXzN/Q1rcKtzmp9XMKuRJkjYOGuO
	 E7YGTp0YAuVYlDGacR+2NZw8GX1hi6bJ7DakUOV+AuLgq51yf7lp+4Qq7h2INanQGkb2J
	 bhs/ggjXIl8nLSDvFYom1Y4amczFXpEllGGAmdvjdiHsD2bbhOtSHs2/zPs7bdQiBQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6+fyjsd7KNmxH+w6d7e67jxp8fTVSALERqSFd/UIQTk=;
	b=rRM3urtpYElQ12Vz+L/7jOXHh1BuV62nTn3D9GFVQKZKKyaD6qxYhX/elIxSQCQxUJO3
	 9dAjXAmtmJF+E5mIPgK5JeHMAx0SIQEbCi6kG6ntHWzW896jcNY1NXG4IXCjuLhLc2Epv
	 wlCgpmiQZxzKrfZNLbW2CgTDoOmF4wEHT0P3a3aMliwfqpvKhHLKmric7xtD/pdgep3PM
	 B7+dlC+jtGzjp9vvkcGpuFAsmIQPPnC9/Th/s63Qnhzr93CWB0zB1SRoXbuz5aDm5xo9W
	 iPrCoUTNgq9kIXtb3l22eG0/82297xwf4DzR1g/fW1+XJ91iiQgYFXQje+fJf9HBe+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yzj07O0w;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7983D606A333
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 04:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7983D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yzj07O0w
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38aa699ce1cso2608673eec.1
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 20:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998851; x=1798603651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6+fyjsd7KNmxH+w6d7e67jxp8fTVSALERqSFd/UIQTk=;
        b=yzj07O0wLXa5N25fhb+3o3rBlRbXQ41lcFlm0GYN7ioc4ALCmDA8BdCnaCVcfdFv3f
         oGV+rvjuB3qoQXPIm0r8cmOMtxOCk87NR2fm/b/1uRT3EUI/lEVSWe4X1nSZYhC7NFXI
         sTjMsk2qeYEKaenu9wIPX6LbvjyOm+flkUBAtMNaOZ7LLUS8dGY9BVTK/+gQSiY0L0IV
         NbftP4eZ3jcga3Tvzp2XBruPAGHOzC5hzCNFgUWNZo1x/SfiNugEq1m1KZBiJIEklXBp
         aCvxJTr1IJTCTNiToXPM+ryHnE4B4pkKDZzLbuuf6eMCAQXBMVv4suBO+YzhmVUxyFMn
         yFZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998851; x=1798603651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6+fyjsd7KNmxH+w6d7e67jxp8fTVSALERqSFd/UIQTk=;
        b=tPFFsHTS4E0E94kZvIRnYm87Lc1EgGtHkc65C2wxHjtvCLPVw1xu4hIqikS0zG0xiQ
         s3WDJCHDL7jQcSaQHN8m1d8/xFvFwqbMdmdyBQmS7HyNpUn+n859wpJTFyRUATx7iPwu
         QmndawFBPL5vOkvG8MCOUoWjaPH6ok/j28qh1YaoXhk6esCs1QtAQhGVmaBAkIcNfyf5
         gr0V95r+1s0x4YIUyadlk3+OoFJIqQMPDwcoUl89AMLXi8jByyXAY6dcPTwQSsAbhjYd
         dy84gJTFeWFIrX2gTP6rYZI/B+NLlk0H4e9mWVoGWFj9buipcTQPAmHQWfZaSfkK3AHW
         IuGA==
X-Forwarded-Encrypted: i=1; AL+hErHAHSMZ1RbLUTdAJ5rWL30DurR7IMtSy4cwc/FTZASVrNF13FEP+nOBrkliaGBwg++lc+921DO20tK1gHMnb04=@vger.kernel.org
X-Gm-Message-State: AB4q+uFu9sSZ3bIRIIt0DUy0QH0rHNpUxUGKrtlt7TrsvZ7DDvD0gKnR
	RSj2bgiLeLOxPErUQVnelWP0K/ZQ8hGGfaeUPeeRUZCylMe2a36+LQus
X-Gm-Gg: AZFdTZf0g1nLWHBwsn+s+RaH1b5uSmt1AyTceknQg9gApVtSh47FidixCVY7H1/f/Sq
	XA5fapiWtkt88bLB9+iNXriJikfHckwhoJYpBBdFZ5uUdX9KG9U8Mwj0YUD15YawIGvQf/YEMWN
	cFYLF7SkgnfhKiTpZGdU71VoSACsbYzGbuutaRNgiNNA5M4qCf2aJp8726UQOOYgrlYVV7scBlb
	vqaY6cIlDAO+NQmC6xfGD6U/zItxRsL2WZ/e8yl0KqhB1crm6Nr0cbMEzvetVWWuXPLs5ORQGS7
	RPAjIa1krCOhhRvs0bMdQLf4iM/d9DMgNDyomr8G2mUmHPHpG0eY3qxlJo/fKBPjGYk9NpAWiyt
	WqIOIRENsXVOHWd9/Te0Ra7Jn9ZNW13SPfdzuQTjN1o40DMs/yrjAhaCAMgYpA3fDykZZy+inxO
	V3UcbmkPbOfdFPh6SVxbPXJDJhGU4JmI7cbQ4mhWwZo6zgvuiFIvV2soraSM1ddQGgNAKZDK/Nw
	BN3a3fvq0b423PYBEAKHzBSYiDyH/kzsnI9ihg+owQKtWS1R7Tk29MTBfz797ndwTWfTfsUjBQl
	BqJ3QF0Qsj9GefNAbTjpoJ+qD4ww49bPoGYeSw8o89OE2wD5wxk75oxuTaN6D5sKpBaOTtiKQVt
	ZObrGfxdgdAk629uZGlalO8+NevgJ84zk
X-Received: by 2002:a05:7300:8c2c:b0:383:f646:9feb with SMTP id 5a478bee46e88-38b181e6c60mr5403419eec.2.1797998851265;
        Tue, 22 Dec 2026 20:07:31 -0800 (PST)
Received: from Mac.turtle-clownfish.ts.net ([117.20.155.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm32661911eec.4.2026.12.22.20.07.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 20:07:30 -0800 (PST)
From: Zhefu Peng <ilskdw@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	kuniyu@google.com,
	mschiffer@universe-factory.net,
	nicolas.dichtel@6wind.com,
	willemb@google.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	wangliang.w@bytedance.com
Subject: [PATCH net v9 2/2] selftests: net: add a test for vxlan snooping moving a MAC
Date: Wed, 23 Dec 2026 12:06:34 +0800
Message-ID: <20261223040634.68930-3-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223040634.68930-1-ilskdw@gmail.com>
References: <20261223040634.68930-1-ilskdw@gmail.com>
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

Add a test for a learning VXLAN device that snoops a known MAC.

The first case moves the MAC from an on-link IPv4 remote to a remote
behind a router, and checks that traffic to the MAC still flows. Its
pings run on one CPU, because the route cache is per CPU and only the
CPU that filled it hits the stale entry. This case fails while the
device keeps the route cached for the previous remote.

The second case moves the MAC from a global IPv6 remote to a link-local
one, and checks that the FDB entry records the new output interface.
Both remotes are on-link, so this case checks the interface, not the
route cache.

The third case adds a dynamic entry with a "via" device, and checks
that traffic from the entry's remote leaves the device in place.

The fourth case does the same with a static entry, and checks that
traffic from the entry's remote is accepted.

This test was written with the help of an AI coding assistant.

Signed-off-by: Zhefu Peng <ilskdw@gmail.com>
---
 tools/testing/selftests/net/Makefile          |   1 +
 .../selftests/net/test_vxlan_snoop_move.sh    | 244 ++++++++++++++++++
 2 files changed, 245 insertions(+)
 create mode 100755 tools/testing/selftests/net/test_vxlan_snoop_move.sh

diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 5c9bec8..b2d8ab6 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -121,6 +121,7 @@ TEST_PROGS := \
 	test_vxlan_mdb.sh \
 	test_vxlan_nh.sh \
 	test_vxlan_nolocalbypass.sh \
+	test_vxlan_snoop_move.sh \
 	test_vxlan_under_vrf.sh \
 	test_vxlan_vnifilter_notify.sh \
 	test_vxlan_vnifiltering.sh \
diff --git a/tools/testing/selftests/net/test_vxlan_snoop_move.sh b/tools/testing/selftests/net/test_vxlan_snoop_move.sh
new file mode 100755
index 0000000..c424e67
--- /dev/null
+++ b/tools/testing/selftests/net/test_vxlan_snoop_move.sh
@@ -0,0 +1,244 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Check that a learning VXLAN device fully updates a remote when snooping
+# moves a known MAC to another VTEP:
+#
+# - The route cached for the old remote is dropped. The old remote is
+#   on-link and the new one is behind a router, so a stale cached route
+#   blackholes traffic to the moved MAC.
+# - The output interface follows the new remote. The MAC moves from a
+#   global IPv6 address to a link-local one, which needs an interface.
+# - Traffic from the remote of a dynamic entry keeps the entry's "via"
+#   device.
+# - Traffic from the remote of a static entry with a "via" device is
+#   accepted.
+
+# shellcheck disable=SC2154,SC2329 # set by setup_ns, run by tests_run
+source lib.sh
+
+ALL_TESTS="
+	test_move_behind_router
+	test_move_to_link_local
+	test_same_remote_keeps_via
+	test_static_via_accepts_remote
+"
+
+MAC=02:00:c0:a8:00:0a
+
+ping_ns()
+{
+	local ns=$1; shift
+
+	ip netns exec "$ns" ping -c 3 -W 1 -i 0.2 "$@" &> /dev/null
+}
+
+ping_pinned()
+{
+	local ns=$1; shift
+
+	taskset -c "$CPU" ip netns exec "$ns" ping -c 3 -W 1 -i 0.2 "$@" \
+		&> /dev/null
+}
+
+add_sw_port()
+{
+	local ns=$1; shift
+	local dev=$1; shift
+	local port=$1; shift
+
+	ip link add "$dev" netns "$ns" type veth peer name "$port" netns "$sw"
+	ip -n "$sw" link set "$port" master br0 up
+	ip -n "$ns" link set "$dev" up
+}
+
+test_move_behind_router()
+{
+	local name="IPv4 move to a remote behind a router"
+
+	RET=0
+
+	if [[ ! $CPU =~ ^[0-9]+$ || ! -x $(command -v taskset) ]]; then
+		log_test_skip "$name"
+		return
+	fi
+
+	if ! setup_ns sw ex a r b; then
+		log_test_skip "$name"
+		return
+	fi
+	defer cleanup_ns "$sw" "$ex" "$a" "$r" "$b"
+
+	ip -n "$sw" link add br0 up type bridge
+	add_sw_port "$ex" e0 s-e
+	add_sw_port "$a" a0 s-a
+	add_sw_port "$r" r0 s-r
+	ip link add r1 netns "$r" type veth peer name b0 netns "$b"
+	ip -n "$r" link set r1 up
+	ip -n "$b" link set b0 up
+
+	ip -n "$ex" addr add 10.0.1.1/24 dev e0
+	ip -n "$ex" route add default via 10.0.1.254
+	ip -n "$a" addr add 10.0.1.2/24 dev a0
+	ip -n "$r" addr add 10.0.1.254/24 dev r0
+	ip -n "$r" addr add 10.0.2.254/24 dev r1
+	ip netns exec "$r" sysctl -wq net.ipv4.ip_forward=1
+	ip -n "$b" addr add 10.0.2.2/24 dev b0
+	ip -n "$b" route add default via 10.0.2.254
+
+	ip -n "$ex" link add vx0 type vxlan id 42 dstport 4789 \
+		local 10.0.1.1 learning
+	bridge -n "$ex" fdb append 00:00:00:00:00:00 dev vx0 dst 10.0.1.2
+	bridge -n "$ex" fdb append 00:00:00:00:00:00 dev vx0 dst 10.0.2.2
+	ip -n "$ex" addr add 192.168.0.1/24 dev vx0
+	ip -n "$ex" link set vx0 up
+
+	ip -n "$a" link add vx0 address "$MAC" type vxlan id 42 dstport 4789 \
+		local 10.0.1.2 remote 10.0.1.1
+	ip -n "$b" link add vx0 address "$MAC" type vxlan id 42 dstport 4789 \
+		local 10.0.2.2 remote 10.0.1.1
+	ip -n "$a" addr add 192.168.0.10/24 dev vx0
+	ip -n "$b" addr add 192.168.0.10/24 dev vx0
+	ip -n "$a" link set vx0 up
+
+	ping_pinned "$ex" 192.168.0.10
+	check_err $? "ping before the move failed"
+
+	ip -n "$a" link set vx0 down
+	ip -n "$b" link set vx0 up
+	ip netns exec "$b" ping -c 1 -W 1 192.168.0.1 &> /dev/null
+
+	bridge -n "$ex" fdb show dev vx0 | grep -q "$MAC dst 10.0.2.2 "
+	check_err $? "fdb entry did not move to the new remote"
+
+	ping_pinned "$ex" 192.168.0.10
+	check_err $? "ping after the move failed"
+
+	log_test "$name"
+}
+
+test_move_to_link_local()
+{
+	local name="IPv6 move from a global to a link-local remote"
+	local ns
+
+	RET=0
+
+	if ! setup_ns sw ex a b; then
+		log_test_skip "$name"
+		return
+	fi
+	defer cleanup_ns "$sw" "$ex" "$a" "$b"
+
+	for ns in "$sw" "$ex" "$a" "$b"; do
+		ip netns exec "$ns" sysctl -wq net.ipv6.conf.all.accept_dad=0
+		ip netns exec "$ns" sysctl -wq \
+			net.ipv6.conf.default.accept_dad=0
+	done
+
+	ip -n "$sw" link add br0 up type bridge
+	add_sw_port "$ex" e0 s-e
+	add_sw_port "$a" a0 s-a
+	add_sw_port "$b" b0 s-b
+
+	ip -n "$ex" addr add 2001:db8:1::1/64 dev e0 nodad
+	ip -n "$ex" addr add fe80::1/64 dev e0 nodad
+	ip -n "$a" addr add 2001:db8:1::2/64 dev a0 nodad
+	ip -n "$b" addr add fe80::b/64 dev b0 nodad
+
+	ip -n "$ex" link add vx0 type vxlan id 42 dstport 4789 \
+		local 2001:db8:1::1 learning
+	bridge -n "$ex" fdb append 00:00:00:00:00:00 dev vx0 dst 2001:db8:1::2
+	bridge -n "$ex" fdb append 00:00:00:00:00:00 dev vx0 dst fe80::b via e0
+	ip -n "$ex" addr add 192.168.0.1/24 dev vx0
+	ip -n "$ex" link set vx0 up
+
+	ip -n "$a" link add vx0 address "$MAC" type vxlan id 42 dstport 4789 \
+		local 2001:db8:1::2 remote 2001:db8:1::1
+	ip -n "$b" link add vx0 address "$MAC" type vxlan id 42 dstport 4789 \
+		local fe80::b remote fe80::1 dev b0 nolearning
+	ip -n "$a" addr add 192.168.0.10/24 dev vx0
+	ip -n "$b" addr add 192.168.0.10/24 dev vx0
+	ip -n "$a" link set vx0 up
+
+	ping_ns "$ex" 192.168.0.10
+	check_err $? "ping before the move failed"
+
+	ip -n "$a" link set vx0 down
+	ip -n "$b" link set vx0 up
+	ip netns exec "$b" ping -c 1 -W 1 192.168.0.1 &> /dev/null
+
+	bridge -n "$ex" fdb show dev vx0 | grep -q "$MAC dst fe80::b via e0 "
+	check_err $? "fdb entry did not move to the new remote and interface"
+
+	ping_ns "$ex" 192.168.0.10
+	check_err $? "ping after the move failed"
+
+	log_test "$name"
+}
+
+same_remote_via()
+{
+	local state=$1; shift
+	local name=$1; shift
+
+	RET=0
+
+	if ! setup_ns sw ex a; then
+		log_test_skip "$name"
+		return
+	fi
+	defer cleanup_ns "$sw" "$ex" "$a"
+
+	ip -n "$sw" link add br0 up type bridge
+	add_sw_port "$ex" e0 s-e
+	add_sw_port "$a" a0 s-a
+
+	ip -n "$ex" addr add 10.0.1.1/24 dev e0
+	ip -n "$a" addr add 10.0.1.2/24 dev a0
+
+	ip -n "$ex" link add vx0 type vxlan id 42 dstport 4789 \
+		local 10.0.1.1 learning
+	bridge -n "$ex" fdb add "$MAC" dev vx0 dst 10.0.1.2 via e0 \
+		"$state"
+	ip -n "$ex" addr add 192.168.0.1/24 dev vx0
+	ip -n "$ex" link set vx0 up
+
+	ip -n "$a" link add vx0 address "$MAC" type vxlan id 42 dstport 4789 \
+		local 10.0.1.2 remote 10.0.1.1
+	ip -n "$a" addr add 192.168.0.10/24 dev vx0
+	ip -n "$a" link set vx0 up
+
+	ping_ns "$a" 192.168.0.1
+	check_err $? "ping from the remote failed"
+
+	bridge -n "$ex" fdb show dev vx0 | grep -q "$MAC dst 10.0.1.2 via e0 "
+	check_err $? "fdb entry lost its via device"
+
+	log_test "$name"
+}
+
+test_same_remote_keeps_via()
+{
+	same_remote_via dynamic \
+		"Traffic from the same remote keeps the via device"
+}
+
+test_static_via_accepts_remote()
+{
+	same_remote_via static \
+		"Traffic from the remote of a static via entry is accepted"
+}
+
+cleanup()
+{
+	defer_scopes_cleanup
+}
+
+CPU=$(awk '/^Cpus_allowed_list:/ { print $2 }' /proc/self/status)
+CPU=${CPU%%[-,]*}
+
+trap cleanup EXIT
+tests_run
+
+exit "$EXIT_STATUS"
-- 
2.54.0

