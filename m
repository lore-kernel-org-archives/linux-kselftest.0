Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397922;
	b=vflATg7RuDu9PVGnVGa0gAVPUT/6BPGhiX+UPbWdWTH/cgSPufTLaKg4h56BWWYQv15Y
	 ap8GIE4RCElzyD4JGUehGr3ofc8q4qdByqmqZius8i4UBKDAaqOABRzdryeeW71bBPffD
	 IJ9t5/AoREjGySrqgZpenjihGeGFTbeanx/nGNCnSorrgS7wEJGKcawkYOJzo/crW8BYQ
	 QzAGW8q0kswKmsCbhfIyk3/i7VdUfbKYA7h5BROLVKvI4rC7EkfPRPcMbD+uYJPkurh52
	 pjATOghw4BSf70ZBgs5bkHoinXkkFpr6yfvrgya19bK67tjrw7O7vhYcw7NUYlDoHNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397922;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4llZbnPzBv7oS26Fm/4vglxAicEkFl+hoBG6M/Q73AE=;
	b=rvO6kB2Rt6nXLGREj481/S8DwyzuEZn/wZJq2qMDf90TtyG6kTahqkJYld2U3n/pKU7b
	 BwmAV6Wfoj+RGjSQzRuHcLozBeY8FVD9fWf3FQIWtwo+2aMMX+SI2f2oP2cdO2t/TAHC2
	 bxOR5wGw5oA9i+VqKNUKU10RU+mEa6F9u/ljF5kryX7/PkMhCVru50YvtGeDaymeG4/MM
	 cTH+GyNLX9YyfXreK1gZ91Wd5DoqInnnckTk3z5YMq7GnrHdI60tWxyI6QwjqAcX9WaP1
	 Z/B2PnM/jszT51awspSRx6h9D824hSHU9skx4Z9PqjDBnGS6ygPBr+ply36HjYUrFZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=s0mHXTNf;
	arc=none smtp.remote-ip=43.163.128.47
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.47])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5571606A322;
	Wed, 16 Dec 2026 05:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5571606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=s0mHXTNf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797397912;
	bh=4llZbnPzBv7oS26Fm/4vglxAicEkFl+hoBG6M/Q73AE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=s0mHXTNfex0rjZb0aWjDtI+9qintDyADfm5D7iB+8VsHsMSF7o718Ct7Omc9jtzzp
	 81ik5PxNYA8pYBVXAozkMBppiLlWhokWWXF6sQSRScQpbFFU78qstBDTm26KFhSZL4
	 oVm5QVjJKvMMf0P4J67aw1LWLoewXD/M3OHKMPAg=
Received: from plucky.tail0b73e1.ts.net ([64.186.242.134])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 2C8010A2; Wed, 16 Dec 2026 13:11:08 +0800
X-QQ-mid: xmsmtpt1797397905tcwp3ozkc
Message-ID: <tencent_F0074C096498A9226760DCB9C145B902D407@qq.com>
X-QQ-XMAILINFO: N3XY51QNRmxm+UOQAQuTjgfJQVf/OTWQ6yjJOfUziTQ2eCtSjubs23+vR9KGNa
	 yEGdEb1gSTL0Ok+VY2pGm8ZOJub+12yomEnObkuss0CmsNktHTKFP+Tc8hcknxuXtZJ8wNoanYm1
	 jn6Nh5oH2noBrOgEEJljwEPxeqZUIAWamDCIG3aPXp0fyrZ6gKQlMi/pkf8l5f7LXrm1DHRPkShz
	 vysmXXUxgv+ai323xk2aLCbvpjEYQbzpFIA9oVT4RdBPAqt1erb35e3Jwr4qveAxiQpY21SpdnIa
	 Z3u5EiguHCi4GsVzh8tQsqHBzWwyR7GRV8PyRSwh720RGz92cwKNLFawzEFM7sn3ObmEz7LjrL5a
	 RT4m8zE5ZoQ2TAi5qWh6JICZ71XetrcgO2FBQyxSz+ZWApVmlVgQ/cCwlna2PbrLQ/hq8pxyRogJ
	 SPu+i5jCSBj+XgaeVYd94P5Vh/xA25ZsDKUYoXBDq3j/6lQqPUc/y4DsscW5HZSOi+Xh8W3r5/0j
	 5PvlkLcuAQFa162GNtAs2PDZm/5UQg+vJA5wdfGczaP9lODqi9avfKFGsp3msCxC3dq4qvSwWJEb
	 qPP8q2CtGT/cFtsFc5Jc9/i8nw8qV4sVB7Xs4X7wZYBThvoC+TXqawAkZTYPQjncG2GO4q7edDf9
	 XUKEUk6XtlDmkCMT/RgdtDXTMHWqqlF3tRzfn/abY5GfdK1XNjCbfb3W8PqmdeTQTb1KHbhBnamm
	 uFbZLPv539Lu2gYrYeZ45/8SgiaQ8k6GmonGwY79bl9CwruMdp59PUls++3N6XQkLO3LuuXb9SBl
	 5+kSJKw1H2QHEpgQwI7ZRwcyVIow5gS9G00rm1uaTmbJBjtmFJf7SlOaB8QPCOI6EXnRAU4deZ6b
	 zmgbyMRpNDzDdd4zghfM48DQ1hjBR5nmKX76hKR3kHmxxeMXFnsg6q9itKeaxFQH22HH08M98Zus
	 tYA3Gsy6JN+MI+Fl/rJG0tKpzA9aYHZ58SgItzY65is4OMJv8O95P/nfzwl81+DYJqWETs8lNosh
	 3KEQ8EQdOTPiTNoArVFwUOklDxfkT60AVp3QZb905s2gauG+tBg+v2Sd0OIvh6fdKkS93ItKVpaT
	 6zDupG/VJ9OkJY/yM/sbfIjYpQZoaxDsaDvQAqfdWYD6yhN0JN3whcqESGwjC7SpM7B4P3lJhRpz
	 UqDoU=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Zhenchen Wang <zhenchenwang@foxmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhenchen Wang <zhenchenwang@foxmail.com>
Subject: [PATCH net-next 5/5] selftests: net: test skb scrubbing across network namespaces
Date: Tue, 15 Dec 2026 21:11:07 -0800
X-OQ-MSGID: <20261216051107.1248419-6-zhenchenwang@foxmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216051107.1248419-1-zhenchenwang@foxmail.com>
References: <20261216051107.1248419-1-zhenchenwang@foxmail.com>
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

Add a selftest for VLAN, macvlan (bridge and source) and ipvlan
(L2). Set a mark and priority with tc on the lower device and count
matching ICMP echo requests with nftables on the upper device. Fail
if tc cannot install the filter, since unmarked packets could make a
cross-namespace test pass.

Expect all three echo requests to arrive with the expected mark and
priority. Across namespaces both are zero. Within a namespace,
macvlan and ipvlan keep both values; VLAN keeps the mark, and its
default ingress map sets priority to zero.

Enable CONFIG_NET_ACT_SKBEDIT for the skb edit action.

Signed-off-by: Zhenchen Wang <zhenchenwang@foxmail.com>

---
 tools/testing/selftests/net/Makefile          |   1 +
 tools/testing/selftests/net/config            |   1 +
 .../selftests/net/upper_netns_scrub.sh        | 211 ++++++++++++++++++
 3 files changed, 213 insertions(+)
 create mode 100755 tools/testing/selftests/net/upper_netns_scrub.sh

diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 7f9f95094e0c..79f134d9d4ce 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -134,6 +134,7 @@ TEST_PROGS := \
 	udpgso.sh \
 	udpgso_bench.sh \
 	unicast_extensions.sh \
+	upper_netns_scrub.sh \
 	veth.sh \
 	vlan_bridge_binding.sh \
 	vlan_hw_filter.sh \
diff --git a/tools/testing/selftests/net/config b/tools/testing/selftests/net/config
index 18dfb45fb914..c0044fbf0750 100644
--- a/tools/testing/selftests/net/config
+++ b/tools/testing/selftests/net/config
@@ -77,6 +77,7 @@ CONFIG_NET_ACT_CT=m
 CONFIG_NET_ACT_GACT=m
 CONFIG_NET_ACT_MIRRED=m
 CONFIG_NET_ACT_PEDIT=m
+CONFIG_NET_ACT_SKBEDIT=m
 CONFIG_NET_ACT_TUNNEL_KEY=m
 CONFIG_NET_CLS_BASIC=m
 CONFIG_NET_CLS_BPF=m
diff --git a/tools/testing/selftests/net/upper_netns_scrub.sh b/tools/testing/selftests/net/upper_netns_scrub.sh
new file mode 100755
index 000000000000..b0c4696d14e8
--- /dev/null
+++ b/tools/testing/selftests/net/upper_netns_scrub.sh
@@ -0,0 +1,211 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Send echo requests from NS_SND through veth_l in NS_LOW. Test each
+# upper device twice, once in NS_LOW and once in a separate namespace
+# (NS_UP).
+#
+# Check the mark and priority on arrival at the upper device. Both
+# must be zero after crossing namespaces. VLAN uses its default
+# ingress map, which sets the priority to zero in either case.
+
+source lib.sh
+
+ALL_TESTS="
+	test_vlan
+	test_macvlan_bridge
+	test_macvlan_source
+	test_ipvlan_l2
+"
+
+MARK=0x1234
+PRIO=1:2
+UPPER_ADDR=192.0.2.2
+SND_ADDR=192.0.2.1
+
+setup_counters()
+{
+	local ns=$1; shift
+	local mark=$1; shift
+	local prio=$1; shift
+
+	ip netns exec "$ns" nft "
+		table ip scrub_test {
+			chain input {
+				type filter hook input priority 0;
+				iifname upper icmp type echo-request jump check_skb
+			}
+			chain check_skb {
+				counter comment \"all\"
+				meta mark $mark counter comment \"mark\"
+				meta priority $prio counter comment \"prio\"
+			}
+		}"
+}
+
+counter_get()
+{
+	local rules=$1; shift
+	local name=$1; shift
+
+	jq -er --arg name "$name" '.nftables[].rule |
+		select(.comment == $name) | .expr[].counter.packets // empty' <<< "$rules"
+}
+
+setup_devices()
+{
+	local kind=$1; shift
+	local ns_upper=$1; shift
+	local tx=veth_s
+	local mac
+
+	ip -n "$NS_LOW" link add veth_l up type veth peer name veth_s \
+		netns "$NS_SND" || return 1
+	ip -n "$NS_SND" link set veth_s up || return 1
+	# Keep the lower device from answering ARP for the upper device.
+	ip netns exec "$NS_LOW" sysctl -qw net.ipv4.conf.all.arp_ignore=1 || return 1
+
+	case $kind in
+	vlan)
+		ip -n "$NS_SND" link add link veth_s name veth_s.10 up \
+			type vlan id 10 || return 1
+		tx=veth_s.10
+		ip -n "$NS_LOW" link add link veth_l name upper type vlan id 10 || return 1
+		# Use a distinct MAC address to exercise the PACKET_OTHERHOST
+		# check in vlan_do_receive().
+		ip -n "$NS_LOW" link set upper address 02:00:00:00:00:22 || return 1
+		;;
+	macvlan_bridge)
+		ip -n "$NS_LOW" link add link veth_l name upper \
+			type macvlan mode bridge || return 1
+		;;
+	macvlan_source)
+		ip -n "$NS_LOW" link add link veth_l name upper \
+			type macvlan mode source || return 1
+		mac=$(ip -n "$NS_SND" -j link show veth_s | jq -er '.[0].address') || return 1
+		ip -n "$NS_LOW" link set upper type macvlan macaddr add "$mac" || return 1
+		;;
+	ipvlan_l2)
+		ip -n "$NS_LOW" link add link veth_l name upper \
+			type ipvlan mode l2 || return 1
+		;;
+	esac
+
+	if [[ $ns_upper != "$NS_LOW" ]]; then
+		ip -n "$NS_LOW" link set upper netns "$ns_upper" || return 1
+	fi
+	ip -n "$ns_upper" link set upper up || return 1
+	ip -n "$ns_upper" addr add "$UPPER_ADDR/24" dev upper || return 1
+	ip -n "$NS_SND" addr add "$SND_ADDR/24" dev "$tx"
+}
+
+check_packets()
+{
+	local ns=$1; shift
+	local exp_mark=$1; shift
+	local exp_prio=$1; shift
+	local rules all mark prio
+
+	ip netns exec "$NS_SND" ping -q -c 3 -i 0.1 -W 1 "$UPPER_ADDR" \
+		> /dev/null
+	check_err $? "ping to the upper device failed"
+
+	if ! rules=$(ip netns exec "$ns" nft -j list chain ip scrub_test check_skb) ||
+	   ! all=$(counter_get "$rules" all) ||
+	   ! mark=$(counter_get "$rules" mark) ||
+	   ! prio=$(counter_get "$rules" prio); then
+		check_err 1 "failed to read nftables counters"
+		return
+	fi
+
+	[[ $all == 3 ]]
+	check_err $? "expected 3 echo requests, got $all"
+	[[ $mark == 3 && $prio == 3 ]]
+	check_err $? "$mark/3 requests had mark $exp_mark, $prio/3 had priority $exp_prio"
+}
+
+run_case()
+{
+	local kind=$1; shift
+	local where=$1; shift
+	local exp_mark=$MARK exp_prio=$PRIO
+	local desc="the same netns"
+	local namespaces=(NS_SND NS_LOW)
+	local ns_upper name
+
+	RET=0
+	if [[ $where == cross ]]; then
+		namespaces+=(NS_UP)
+		desc="a different netns"
+		exp_mark=0
+		exp_prio=0:0
+	fi
+	if [[ $kind == vlan ]]; then
+		exp_prio=0:0
+	fi
+
+	name="$kind: upper device in $desc"
+	if ! setup_ns "${namespaces[@]}"; then
+		log_test_skip "$name"
+		return
+	fi
+	defer cleanup_all_ns
+	ns_upper=$NS_LOW
+	if [[ $where == cross ]]; then
+		ns_upper=$NS_UP
+	fi
+
+	if ! setup_devices "$kind" "$ns_upper"; then
+		check_err 1 "failed to set up devices"
+	elif ! tc -n "$NS_LOW" qdisc add dev veth_l clsact; then
+		check_err 1 "failed to add clsact to veth_l"
+	elif ! tc -n "$NS_LOW" filter add dev veth_l ingress matchall \
+			action skbedit mark "$MARK" priority "$PRIO"; then
+		check_err 1 "failed to set mark and priority on veth_l"
+	elif ! setup_counters "$ns_upper" "$exp_mark" "$exp_prio"; then
+		check_err 1 "failed to set up nftables counters"
+	else
+		check_packets "$ns_upper" "$exp_mark" "$exp_prio"
+	fi
+	log_test "$name"
+}
+
+test_vlan()
+{
+	in_defer_scope run_case vlan same
+	in_defer_scope run_case vlan cross
+}
+
+test_macvlan_bridge()
+{
+	in_defer_scope run_case macvlan_bridge same
+	in_defer_scope run_case macvlan_bridge cross
+}
+
+test_macvlan_source()
+{
+	in_defer_scope run_case macvlan_source same
+	in_defer_scope run_case macvlan_source cross
+}
+
+test_ipvlan_l2()
+{
+	in_defer_scope run_case ipvlan_l2 same
+	in_defer_scope run_case ipvlan_l2 cross
+}
+
+cleanup()
+{
+	defer_scopes_cleanup
+}
+
+require_command ip
+require_command jq
+require_command nft
+require_command ping
+require_command tc
+
+trap cleanup EXIT
+tests_run
+
+exit "$EXIT_STATUS"
-- 
2.56.0

