Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797175686;
	b=LLIv9PUWA+0fvVscBYLN3P5mAVdYsTrIWFUbQX1pKXKxl3U+NfQ+RTb2VPg2JPmC1bye
	 MinWLISx+oIIVvZnGZwjr7P0skpTT5AVUrFV+cVQZZ8LNxyAqLLG53oJyViesk5P77EoR
	 GjcAxyNw+tKai+1wE1mUOX57s1+bdTgl1jcpZLnoWiWONKr4jEyZTeXerjhE2vo6xE+JJ
	 9jxcysLE5GT8CVfdNl8sWY6IGFEjxfuby/0j+UYqZmBCpCOwfE090+YYlYov+oxI+CxVk
	 l9ami+Hv3/fnamEQVLnZNFaxkdHLBq8YWUf9XWhLX6+da0DiLEx+1kGl0nqi/fM0KKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A+aU9SIn2Zhiu/uvRNR7gVgAVOlE/lo6ePmTFuyRaj0=;
	b=HuIw/jq379gICOoaIq4d+2Pw4kjHIB830gk+0IXnuIZjO/f7nSlbUMR1R0dpIn+dJfQy
	 gmnOnVsPgrQDpDEzwN6kSwVFwtNKrvuYNsURGN77kiFxVgAApu98mO1Ga4c+wdLj4YjNh
	 A+LuB4rbfypHAPZfV39J6Jw2IWj4hs06PDhx2haIVJatD3BuRs57cqnCrgNI+Ju7kcIHF
	 TleGKdm/iWyZzuWf/11vqvSAfCLGJDGlVIZDxOvwabCPbxb61TR/d5YLACnicCFM4kpzf
	 GJXiIMCOuK5JR0ACKd2mgUF25km5C4tyj7v8zpz6D74mR9DEmWJcfLQGEoyJZJfHECw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="i/Fy6LBy";
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 839EA606A32D
	for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 15:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 839EA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i/Fy6LBy
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso1162700a91.2
        for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 07:28:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797175686; x=1797780486; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A+aU9SIn2Zhiu/uvRNR7gVgAVOlE/lo6ePmTFuyRaj0=;
        b=i/Fy6LByn9BKQd8DoBxjEqKRFxEkicWMjQr2qKVMkipXUjPEoF1YOIMOLaJpfeIUW5
         lJZ57nXWZgIK9O2Ca3McfIJkrHQkwyUedqEzLycxpx7wceRUa4KoXjSgd7ydlA9tB70x
         j4QQIjabyaKN5/1qOwgYRwSrGiO1gptJtvwNzzGJSo3ZUPoq0kpzcD3MmQbUBBF2PcNP
         su5STLbIl0VFLuKvpgQQDVXjAm2H5J2Qz100ZC97eZPiVWg3ZJ8RYBhjjZuoMhyJzYWp
         fSCh3RwWpZdlq4eRo2oNS20RQOD6fVkNpyszOySkiARmxjNWV+iq6Xy/QDVRYvKTkZ40
         jLiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175686; x=1797780486;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A+aU9SIn2Zhiu/uvRNR7gVgAVOlE/lo6ePmTFuyRaj0=;
        b=wsJKIMq7QLsPdE5WuWHlqDrhisXZxaedo9kagRC95mpb1302E+eB0Lk35ARB/sguiA
         Z600cllI6oOcPzPiya10x6vlqH/xy6Mahw1qx48bFNmFs/WvQRM2b8PTzY5i1PenB+ce
         8rKH3UBQXbz5Y7rPcZiJmNhq81YBsr+NrATyBDjXTGjS2+gocWISukvyPrJjKfjivkG0
         53EWDPUIIXrQ8cZbtPRYbOR6a0c/xe23++xoyiz/Fs3dCxU8AR1BhED26jf9+yuxy8Tm
         FJ3/uhZJP5cxexg9wgttecBcn5XxJxkPmIjUkMbacIN4c0bpgNh6a19A5rgomfY6LMZv
         Bj/Q==
X-Forwarded-Encrypted: i=1; AL+hErGK3pd/YK/1BOpEaa0m9d3ntlFHohoyyFxSV1jYokFOy4wnjTDGtc4s4vYmcVw3YY62uD71Ul2Jz6rZ6Q0iSVA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCUXF1kqC6pdRpmYRh2sjh9yMeGFo2M/MfLdFUGHHU07O8VQRd
	yyT50Y+uW4bmP5qIowClJASH0QBqCOegoKBbJ0xvcC+OReIDFw9BmFKC
X-Gm-Gg: AZFdTZdrgIEHlr/R7gdSlpVSyr/expfFKywJwG3UiCXi3RCKv9td9FJfMUd2t499/zO
	TCYE3AtVSz17920TcZVx2ibaN2QHDMgMJXmwdZu3MO0vPrT/TlG/BThzNyQUTul3NO6bNsZ2/RH
	rBIB2S1sfhV1fJ/2PvGGySCUu6MokVatjpPw6IA7z6VoUkrFwDhp3ZPM0OQWcJaTaGrC/k4oxM1
	iLAsN01AzzI2MZ11QqsgZguxpG4KPwb8myleTf651LbleeYfAUAKcyWGCpwQHODo/JnxLJp6uN3
	ToWHkO9RfPwQEp0QWsmgCDWCKKjxSdwZ/l0eeVapEf9taMlrkpgfyvpJr9O9ZftO/TJL0+Pb0t9
	wAF+cCbx4Dp/GPzo4zYztJH+cwIo3qJjfDYLwCVRSRL1vG/46uReRapFqPgNgd7RyGMbQu7LO9b
	8MMweQxENpmmTlONaEorjO7nwZjBkETK1N2kPOma9rpJM6nsirfeqSWjWDSUqo/NwDuv+ngaKRx
	ypxcb2W1UThYVrcqnB5sk7IeJ3JsFQhg+FQmWTvjbBNlYUwDYBc6fsrK/0TgXf57ZBaVM5RBtSa
	V84BEvJiZEa8bStNvWrvnycayJ3PsUVf7GK/OrbmaXmjdHGlkkNHV4t6cGycaPcbd1CN3gYhz17
	4ajMf82aIAlSaTQ==
X-Received: by 2002:a17:90b:5188:b0:3b8:b407:3d1 with SMTP id 98e67ed59e1d1-3b8e062484fmr2977251a91.20.1797175685520;
        Sun, 13 Dec 2026 07:28:05 -0800 (PST)
Received: from localhost.localdomain ([2402:9d80:24b:4aee:ec33:9507:378b:2303])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c8d99sm12383859a91.17.2026.12.13.07.28.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 07:28:05 -0800 (PST)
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
Subject: [PATCH net v7 RESEND 2/2] selftests: net: add a test for vxlan snooping moving a MAC
Date: Sun, 13 Dec 2026 22:27:46 +0700
Message-ID: <20261213152746.1354-3-ilskdw@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261213152746.1354-1-ilskdw@gmail.com>
References: <20261213152746.1354-1-ilskdw@gmail.com>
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
 .../selftests/net/test_vxlan_snoop_move.sh    | 222 ++++++++++++++++++
 2 files changed, 223 insertions(+)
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
index 000000000..e1f0ebb19
--- /dev/null
+++ b/tools/testing/selftests/net/test_vxlan_snoop_move.sh
@@ -0,0 +1,222 @@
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
+CPU=$(taskset -pc $$ | sed 's/.*: //; s/[-,].*//')
+
+trap cleanup EXIT
+tests_run
+
+exit "$EXIT_STATUS"
-- 
2.54.0

