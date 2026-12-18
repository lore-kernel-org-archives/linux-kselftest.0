Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564532;
	b=RxpB/+kpSpf0xtMhyDWqyeHK2sedURjJ981+NI2ii06wWyPHZ+TC8Dpit4uP1749E+PG
	 knATz9Bgtu6g6ags7kZqFWFatH/JtqN4mdJQ89zV+T+9CdXDqyswR5s1xcHT92ahMbgo1
	 KiGow5aORY/iOekDOt1GkBauI7mxV1EIejMLjDQ5hu2ByoknjNrRuT8oMWtdinnRPMOxU
	 xiuQBdjdozBNQFZLNgLiiwrZNsiLS50LOVzCgtZRBu/SvoSYF66IvQS8fK/0/V3T0r1n0
	 +AUe54h3ZvwOhkRTkO7+vMryyNScIi8oo+32Xh6KqpNHF3gg1u7WxXepNgWDLVSCO4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lnhQqDARQ6shOfBdrFKvcMM6zsTawx7Flo6bUls/ylU=;
	b=Dgh6gLcpIe4EVGG2Mz34WmRlV0BQkBq8RDsC+QELivUAOTfj7xQehe24qeBHjjPEm186
	 dCyOKgYRcJpwpu61hQl9UdU30V/q2JdaUTgANjG9qt3lavYHmilOebuioIdp8fOdhGD2X
	 kCP8Ps7pC4zrO8L3I+8hMUD0ULVyhqYOxpH06axoy73B2qgfkKKqIhI5ee4mLveDDeo0T
	 kulRUzDoFtdbBnE3Jivkwl06nFnCmIGYZMGD3eBfdM2h0IhsvovhqB6s3CfSblRmXLdU6
	 QaoiWlmML12rRkIh+W/ljkiaNiJkGUb7sby1QbA5rgJCdZdAw9DT482BG166lQEVuJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJH3ybqv;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 538AB606A69B
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 03:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 538AB606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJH3ybqv
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1451708c88.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 19:28:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564531; x=1798169331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lnhQqDARQ6shOfBdrFKvcMM6zsTawx7Flo6bUls/ylU=;
        b=dJH3ybqv/X6s8Sa0u8E5cvqiW4O9mEr0X0jYooxqBc3EiEiVPSXjW1cCEVVaU0jCGL
         am/QkwyScDUNcykjVRfFUSCoYICPBHu0M9SdVxqAtZpF/qXhSDI3E5YcjNK06cqRZm1+
         LyYyr6XjEL44zSv96x2uNveO/H8IqT4yCXsh0FqKGVCO+Gr3iQZEDcG0buKjpGUJMMi1
         2bfa6JOJZHanjP43zICckouu8r8aUlWUOgGM0XC9bXBRqEOiE/gYGunVB9QWqBe+Cgec
         TMJGfVwZokJLMS4tWDYxpwnxj2crjX7o8pPO3RdmBmpsxFDS5z/oOAsrCgfzL8LXB05i
         VTuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564531; x=1798169331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lnhQqDARQ6shOfBdrFKvcMM6zsTawx7Flo6bUls/ylU=;
        b=uAbXj3Ogk1GbKxQPRYEl9zZf9sYl0Hn76lKvGk+5JZ1EPtYGnvlju5v/fn5d307mYM
         Kwbb5mCOWCj28FQIbxVOPwY7i/Nxm+NHPWxmg2w6Pn0MlzZGswluH4p98400rjhTyKGB
         0C6WcfKIWWnfY/U6uwWrBp0GdAj8M09gOBeJ5iwK9Ni1hd/3OMYPArJRmfvZFuUdcu45
         7VTXSsRMsV2oal2IuGLmnvX7YijID1KV7yyXeiOa26CFAvG3DnJQMgfmWoyZRZZ+0zn4
         S9lwnGHUndAf3dblnXZA6l9YSeqNtST/D6quJuzfxRhycPTpTXFt3gJ08/IZsYpQ3MPX
         Jp4g==
X-Forwarded-Encrypted: i=1; AL+hErHy1x+UW77vKht6qwKxsJcVjjjW3N6zlIBVsLG/d0b1MDBH1JzR5j7LR6yQB9BUeLMkcypQWIjiSlZLAo6fWYU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZn/ntDeQ6hJ9dDmsxsK7IpgR47P9+Gcnzkf9rtykTzFPwuOBc
	Q20ePB/+JQREFRa/xs0CVCzBiEyGeIlSS65loFnBEdNV5ygIETbJFiU+
X-Gm-Gg: AZFdTZc/F/h81MWtKBaKpNn8MASX4SVrZ3mljxhMc84s+n3MRdxFfjyK1/TUQo/C5ji
	j3XIf8c6IHP/VtU91XMcYzI4gS8BVNxMrdvoa6XViLsoR2Wt9NR+cfXbhVHQf/S9jBeoxqLoqPw
	YdY9h+MZR2SJNAvBjbyxTtKKgQWL8tqcWGnYOWyOiYuZqVxvVV3vglDLuTTPan1Db2/5Faqg8PY
	ccl9CMi8vaWOYuWWX6W1QywFK9M+lV16p1FasS/5iAzWJXruXdbQtM9hwmu3OPUBAYob3/Gx7Y3
	4COUEwfAx21h2wJg9M1WrBwi0DOxxaMJHOo8Y3tBnmsTNWvcgj8WwScll8x+JnM5BnTwOnWepiu
	WB2tHZ2aoFKVQEbsCVJ8t29b1AfkDKs4JHCv/mUiQ4IINDyu9nJlt9CIz7P5LP/kiF0if7NJNXL
	Viziz7YmMG9d/pUQ+dz2WuKqHiMRcexE+P3PoC89AzqsVC3CrmPZtN7MDRB0zAvEeoTDXkpAtM8
	tnrQOXzA35LKAX096zd0Tp4mnxowpfB4wot7RGajyXA+iom/IEU9hxz+7HEyynTQ/T88UC9LG9w
	27rwuuOLVWEdDkt8H19yKPdUWBTljd6bdEZ/LW8zAEQR2Uw+o1ahfuwu04NdLGksB6ZCPp44d4b
	IZB3iIaiR3PX7D8c8Lbk/cOQPB7HXuS6zokpN5/X+Gw==
X-Received: by 2002:a05:701a:cbcc:20b0:1b6:2c3a:ad13 with SMTP id a92af1059eb24-1bc086fc95dmr3785711c88.12.1797564531189;
        Thu, 17 Dec 2026 19:28:51 -0800 (PST)
Received: from cmgs-mbp14.turtle-clownfish.ts.net ([116.88.205.165])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1be1836f8a2sm3321203c88.2.2026.12.17.19.28.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 19:28:50 -0800 (PST)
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
	linux-kselftest@vger.kernel.org
Subject: [PATCH net v8 2/2] selftests: net: add a test for vxlan snooping moving a MAC
Date: Fri, 18 Dec 2026 11:28:32 +0800
Message-ID: <20261218032832.26394-3-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218032832.26394-1-ilskdw@gmail.com>
References: <20261218032832.26394-1-ilskdw@gmail.com>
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

This test was written with the help of an AI coding assistant.

Signed-off-by: Zhefu Peng <ilskdw@gmail.com>
---
 tools/testing/selftests/net/Makefile          |   1 +
 .../selftests/net/test_vxlan_snoop_move.sh    | 228 ++++++++++++++++++
 2 files changed, 229 insertions(+)
 create mode 100755 tools/testing/selftests/net/test_vxlan_snoop_move.sh

diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index baea3e7f0..69d440c5b 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -118,6 +118,7 @@ TEST_PROGS := \
 	test_vxlan_mdb.sh \
 	test_vxlan_nh.sh \
 	test_vxlan_nolocalbypass.sh \
+	test_vxlan_snoop_move.sh \
 	test_vxlan_under_vrf.sh \
 	test_vxlan_vnifilter_notify.sh \
 	test_vxlan_vnifiltering.sh \
diff --git a/tools/testing/selftests/net/test_vxlan_snoop_move.sh b/tools/testing/selftests/net/test_vxlan_snoop_move.sh
new file mode 100755
index 000000000..e4df6d587
--- /dev/null
+++ b/tools/testing/selftests/net/test_vxlan_snoop_move.sh
@@ -0,0 +1,228 @@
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
+
+# shellcheck disable=SC2154,SC2329 # set by setup_ns, run by tests_run
+source lib.sh
+
+ALL_TESTS="
+	test_move_behind_router
+	test_move_to_link_local
+	test_same_remote_keeps_via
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
+	if [[ ! $CPU =~ ^[0-9]+$ ]]; then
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
+test_same_remote_keeps_via()
+{
+	local name="Traffic from the same remote keeps the via device"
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
+	bridge -n "$ex" fdb add "$MAC" dev vx0 dst 10.0.1.2 via e0 dynamic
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
+cleanup()
+{
+	defer_scopes_cleanup
+}
+
+require_command taskset
+CPU=$(awk '/^Cpus_allowed_list:/ { print $2 }' /proc/self/status)
+CPU=${CPU%%[-,]*}
+
+trap cleanup EXIT
+tests_run
+
+exit "$EXIT_STATUS"
-- 
2.54.0

