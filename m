Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765847;
	b=j2bFqfhd72dDzTm3BglL8inOc/coEGBnobtUTyU7Rs2/MKofq7Aedc2U+kUCP6mGLkrV
	 HWBq9eCMq/TMjlSnS9wNCaYeDLx47Zh1GhLbOR69OMIKyt63BeM+CTioGKhKTWslUFzif
	 DjPX4Vk2kENKEQNpz8lA3fy2QPzqArwxOsW6RcB+nn4w1d+f5mM0W73fKGpXFrD9Ihxai
	 kzNWDC1cFjRa2vdjMEB7dJaCXqTPxrMOlAGI3+aR9DwKCX+P7BiIb6a7qYjiLQiwcSsvF
	 zAUEfTYlp2MWHQG8NB0Cq5lBpR93ysb5ocvlxUkPu40c/1bdfD3c0Ypgd0IZso6iFjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765847;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=QW2dC9xvpdSUyhKntDbHnOsSUrONjBeVghwAb3aG4Pg=;
	b=rzl69Oao5589IWufLfDUKgJBOPTcLJ6O6ZDNZJD/7pfmfAaXsQf26cTEDZLZfsexVRpm
	 V6ZHyYPRmEWCciaCqTScMw78AH0z+khxuCRyoQLPJLQ4QEyEz7hOvKZH3FkTrZ7UrUAgF
	 9dcaw6axoYVFUHyzeaowWuYHfdm/nuVSEZ/VGDziC3ad5SGceQsJU1n27ydAywG+j0I0g
	 SZAyrbgAkM8DTVTpCt6i3ji1YxUVsiIy5EtQn7C9p8f5qc+RH4FLt9Ky6aIXYOdfXMVBC
	 w6uwiGUrby7l5LPJo09eOnJdQ1cErGAqiE8PPq3y46rQDogNsTrpIN4R83jo3Mq3Mlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cTO9bnYU;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9398E606A32F
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 21:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9398E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=cTO9bnYU
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-3874cf36e63so374318eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 13:37:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765846; x=1797370646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QW2dC9xvpdSUyhKntDbHnOsSUrONjBeVghwAb3aG4Pg=;
        b=GnwJFgrwmkuQMPRYpFQPdEVUQEmhwR4iPzQoUOXbnlnPjfvG1mT646B2FU3if8aDg3
         ut8Yhcx5edh8BqgkjfTUUUUbnF02846ybQy5XRqWeoJ4nek+koiOxC3j5Vv9vaI4oU8M
         bbbSwDdltmnJA3bGv0dAEpJBej/VI46G7NL49k3GLlTwIsIFCzX051tcx/bIXRM4O8GY
         IuoPUd6vkhWeeIeONy05UWO7nOtszN1EzqxaaF23j3XJs75XUUs/dB6B+sa38Ct44IV/
         FsdZxqgW6r1wHJ/wiL79hiUqASDAdFmUWvFF/sx2EsLtqb5UPe/6/bIIdNLgaT5a3oQJ
         6E+A==
X-Forwarded-Encrypted: i=1; AL+hErEhWZaqROFRE9ZJXGp/yaWM+SjXHJh2RaQYGk00NgxdxXd67kDmlvDLizjo6+EVzG41AIbmlO63zmw7mejgy74=@vger.kernel.org
X-Gm-Message-State: AB4q+uETx/rfq3zskg5rcCvjKcaZ7GbEEfhC3dO6dR80Uo286keRQblk
	Wx5lDmqs/7x/YSaLmLnNwbYsSC8ab9VJAh0etQYYA4r3ACcqZxDOuBYrT6Oj5J1cBFI9SS+XoXt
	/btI3eNP/w7mvfkGa3nblb3vdnZwXEeNAE++krDsEtooDii/U+vBMtc8ASwjvEl6V0Teh+xKAJZ
	XrUr2RVcMfXUsrdhpoBPGVOpsstJJZFBm9i5f7KZNuOig3V0TpIc703DU5+XQPuRHNLOyk7Jhm9
	BJ8PPcnbYcmCeGay4KFMNVkN7B1
X-Gm-Gg: AZFdTZdrmUjzD7Jb72NYlk/GtPf6yJGCf/9ST361oRtst6SGEGRTujK5QwVIDfSodei
	JB7xPyJAZLEIsul2n6eXM0Kf6cfUcFVE+cPQFzfvYe+NW2420ggPmKczBVbySuk4SnYFIWIp2Y4
	V5MHHTwG6XZch1W5Sgjh628JImHZTJcoYPU736DbXBGWcjUd5lYm102+r5aBV7B8hz5YQWG0Jsp
	bAey2CQnugqcVrNxKdM0MvCt1b1US9o3HI5z60XODYnB8wIJfVakmwZNxZS2dMDT3dMwOSbe3SD
	rlz8LkyXk01pJiF94RajV7GZ92rEOL8UG85dOzl2wHHCW/d4HJjqOvu/FLWVE1b3exHTVACX8hM
	zoOqQpYD3HIv7nbW/rC1ngQEXq5jB/cA0/VyFfVEmNtX+j83Ik/8Ym2Tq5kydjN5CsDBkO4Y8KQ
	4O5v3/WkOALD6RTJLmazzdjsUKL4gAOnTuPaAlV5AC
X-Received: by 2002:a05:7300:ea16:b0:386:5adb:ac29 with SMTP id 5a478bee46e88-389bc360596mr688391eec.7.1796765845372;
        Tue, 08 Dec 2026 13:37:25 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-389beea54a8sm40179eec.15.2026.12.08.13.37.24
        for <linux-kselftest@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Tue, 08 Dec 2026 13:37:25 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1383723dfddso443416c88.0
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 13:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796765844; x=1797370644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QW2dC9xvpdSUyhKntDbHnOsSUrONjBeVghwAb3aG4Pg=;
        b=cTO9bnYUn/hr67UZFdle5WrX+UUJZffBV3j3nSM7BqSxIIvHOudOcxWgMgvMIjWeYW
         JshH5iM/T9nHW+dLVGakKWMA69DdXjAo7q8SgnSW57jMqGqb5dSYO82MkOsuMQOT6WYR
         2UpJcZ8U5tGeNM2LSJHGS+OZNWjPQTiW3ISAs=
X-Forwarded-Encrypted: i=1; AL+hErG4ajUdGuVdh+soe5dmq6WKI4t42wKNR6BUp5jnItAz9shTU1XD8njqJvKabLVwg8fMBSDfGBtpr53+io2QgNk=@vger.kernel.org
X-Received: by 2002:a05:701b:2401:b0:1b2:366a:e7d1 with SMTP id a92af1059eb24-1b5fe866202mr405663c88.32.1796765842984;
        Tue, 08 Dec 2026 13:37:22 -0800 (PST)
X-Received: by 2002:a05:701b:2401:b0:1b2:366a:e7d1 with SMTP id a92af1059eb24-1b5fe866202mr405625c88.32.1796765842205;
        Tue, 08 Dec 2026 13:37:22 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6ab090sm1135430c88.13.2026.12.08.13.37.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:37:21 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Hideaki YOSHIFUJI <yoshfuji@linux-ipv6.org>,
	David Ahern <dsahern@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Angus Peng <angus.peng@broadcom.com>,
	Maoyi Xie <maoyi.xie@ntu.edu.sg>,
	linux-kernel@vger.kernel.org (open list),
	linux-kselftest@vger.kernel.org (open list:KERNEL SELFTEST FRAMEWORK),
	bcm-kernel-feedback-list@broadcom.com
Subject: [PATCH net-next v2 2/2] selftests: net: add test for ipv6 strict_router_selection
Date: Tue,  8 Dec 2026 13:37:00 -0800
Message-ID: <051407815b226b71dddc0c4697e186deec653976.1796431651.git.florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796431651.git.florian.fainelli@broadcom.com>
References: <cover.1796431651.git.florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Add a selftest for net.ipv6.route.strict_router_selection, which
enables strict RFC 4861 6.3.6 default router selection.

The test builds a single namespace with two same-metric default
routes, via fe80::1 on r1 and fe80::2 on r2, with r1 first in FIB leaf
order. The routes use nexthop objects, since plain gatewayed routes
added from user space are merged into one ECMP route whose sibling is
picked by flow hash, which is not what RA-learned routes look like.
Neighbour entries are set by hand, so no router needs to answer
anything. The selected router is read back with "ip route
get", both for locally generated traffic and, using "iif", for
forwarded traffic, which takes the ip6_pol_route_input() path where
the incoming ifindex is handed to route scoring as the oif.

The following is checked:
 - the sysctl defaults to 0 and only accepts 0 and 1
 - disabled: with forwarding on, neighbour state is ignored, FIB leaf
   order decides and there is no round-robin
 - enabled: a router with a valid neighbour entry beats one with a
   failed or missing entry, in either leaf order, with forwarding on
   and off, on the output and input paths
 - enabled: unreachable routers are selected in round-robin, and a
   reachable router stops the rotation
 - enabled: a router whose address resolution is in progress stays
   selected instead of being rotated away, but ranks below a router
   with a valid neighbour entry
 - enabled: RFC 4191 preference only breaks ties between equally
   reachable routers
 - enabled: RFC 4191 3.5 router probing is suppressed, with a
   positive control showing a neighbour solicitation is sent with the
   sysctl off

The preference and probing tests need CONFIG_IPV6_ROUTER_PREF, which
is detected from the router_probe_interval sysctl it registers. They
are skipped when it is not enabled and fail otherwise, the other tests
run either way. The link-local address check does not depend on the
iproute2 output format, and setup failures print the reason for the
skip.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
Change-Id: Ie5831b8665de5cbe06713f0474c073da654988e7
---
 tools/testing/selftests/net/Makefile          |   1 +
 .../net/ipv6_strict_router_select.sh          | 551 ++++++++++++++++++
 2 files changed, 552 insertions(+)
 create mode 100755 tools/testing/selftests/net/ipv6_strict_router_select.sh

diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 4409ecaf0b5f..fd1616e8e6f3 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -59,6 +59,7 @@ TEST_PROGS := \
 	ipv6_flowlabel.sh \
 	ipv6_force_forwarding.sh \
 	ipv6_route_update_soft_lockup.sh \
+	ipv6_strict_router_select.sh \
 	ipvtap_test.sh \
 	l2_tos_ttl_inherit.sh \
 	l2tp.sh \
diff --git a/tools/testing/selftests/net/ipv6_strict_router_select.sh b/tools/testing/selftests/net/ipv6_strict_router_select.sh
new file mode 100755
index 000000000000..c898b8f26948
--- /dev/null
+++ b/tools/testing/selftests/net/ipv6_strict_router_select.sh
@@ -0,0 +1,551 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Test net.ipv6.route.strict_router_selection (strict RFC 4861 6.3.6 default
+# router selection).
+#
+# The device under test (DUT) has two default routers, fe80::1 behind r1 and
+# fe80::2 behind r2, installed as two same-metric default routes in the order
+# r1, r2 (i.e. r1 is first in FIB leaf order). The routes use nexthop objects
+# since plain gatewayed routes added from user space are merged into a single
+# ECMP route, which is not what Router Advertisements install and which does
+# not go through the leaf order based selection. Neighbour entries for the
+# routers are set up by hand, so no router has to answer anything, and the
+# selected router is read back with "ip route get", both for locally
+# generated traffic (output path) and for forwarded traffic (input path,
+# emulated with "iif").
+#
+#  +---------------------------+
+#  |            DUT            |
+#  | dum0                      |    PEER (no IPv6, only absorbs frames)
+#  | 2001:db8:100::1/64        |
+#  |                           |
+#  | r1 (gw fe80::1) ----------+--- r1p
+#  | r2 (gw fe80::2) ----------+--- r2p
+#  +---------------------------+
+#
+# Checked behaviour:
+#  - the sysctl defaults to 0 and only accepts 0 and 1
+#  - disabled: with forwarding on, neighbour state is ignored and FIB leaf
+#    order decides (upstream behaviour, unchanged)
+#  - enabled: a router with a valid neighbour entry beats a failed or missing
+#    one, whatever the leaf order and with forwarding on or off, on the
+#    output and on the input path
+#  - enabled: unreachable routers are selected in round-robin
+#  - enabled: a router whose resolution is in progress stays selected, but
+#    ranks below a router with a valid neighbour entry
+#  - enabled: RFC 4191 preference only breaks ties between equally reachable
+#    routers (needs CONFIG_IPV6_ROUTER_PREF)
+#  - enabled: RFC 4191 3.5 router probing is suppressed (needs
+#    CONFIG_IPV6_ROUTER_PREF)
+
+source lib.sh
+
+ALL_TESTS="
+	test_sysctl_default_range
+	test_disabled_forwarding_ignores_neigh
+	test_enabled_prefers_reachable
+	test_enabled_round_robin
+	test_enabled_incomplete_sticky
+	test_enabled_preference_tiebreak
+	test_enabled_no_probing
+"
+
+SYSCTL=net.ipv6.route.strict_router_selection
+
+GW1=fe80::1
+GW2=fe80::2
+# Used through indirect expansion in neigh_set()
+# shellcheck disable=SC2034
+LLADDR1=00:00:5e:00:53:01
+# shellcheck disable=SC2034
+LLADDR2=00:00:5e:00:53:02
+DST=2001:db8:ffff::1
+SRC_IN=2001:db8:100::2
+
+DUT=""
+PEER=""
+
+dut()
+{
+	ip netns exec "$DUT" "$@"
+}
+
+cleanup()
+{
+	# Kill any background ping before dropping the namespaces
+	[ -n "$ping_pid" ] && kill "$ping_pid" 2>/dev/null
+	cleanup_ns "$DUT" "$PEER"
+}
+
+setup_skip()
+{
+	echo "SKIP: setup failed: $*"
+	exit "$ksft_skip"
+}
+
+setup()
+{
+	setup_ns DUT PEER || setup_skip "could not create namespaces"
+
+	# No DAD, no RA/RS, no autoconf: the only NS sent on r1/r2 must be the
+	# ones we trigger ourselves. Set the defaults before the devices are
+	# created or moved so that they apply to them.
+	dut sysctl -qw net.ipv6.conf.default.dad_transmits=0 \
+		       net.ipv6.conf.default.accept_ra=0 \
+		       net.ipv6.conf.default.router_solicitations=0 \
+		       net.ipv6.conf.default.autoconf=0 ||
+		setup_skip "could not set IPv6 defaults"
+	ip netns exec "$PEER" sysctl -qw net.ipv6.conf.default.disable_ipv6=1 ||
+		setup_skip "could not disable IPv6 in $PEER"
+
+	# Shorten the router probe interval (it is in seconds, 1 is the
+	# smallest non-zero value) so that probing can be observed without
+	# waiting a minute. The sysctl only exists with
+	# CONFIG_IPV6_ROUTER_PREF, without it there is no probing and the
+	# tests which need it skip.
+	if router_pref_supported; then
+		dut sysctl -qw net.ipv6.conf.default.router_probe_interval=1 ||
+			setup_skip "could not set the router probe interval"
+	fi
+
+	ip -n "$DUT" link add dum0 type dummy ||
+		setup_skip "could not create dummy device"
+	ip -n "$DUT" link add r1 type veth peer name r1p netns "$PEER" ||
+		setup_skip "could not create veth pair"
+	ip -n "$DUT" link add r2 type veth peer name r2p netns "$PEER" ||
+		setup_skip "could not create veth pair"
+
+	ip -n "$DUT" link set dum0 up
+	ip -n "$DUT" link set r1 up
+	ip -n "$DUT" link set r2 up
+	ip -n "$PEER" link set r1p up
+	ip -n "$PEER" link set r2p up
+
+	ip -n "$DUT" addr add 2001:db8:100::1/64 dev dum0 nodad
+
+	# Make sure link-local addresses are in place before routes use them
+	slowwait 5 dut_has_lladdr r1 ||
+		setup_skip "no link-local address on r1"
+	slowwait 5 dut_has_lladdr r2 ||
+		setup_skip "no link-local address on r2"
+}
+
+# Whether <dev> has a usable (non tentative) link-local address. Do not match
+# on the end of the line: depending on the iproute2 version it carries
+# trailing blanks or "proto kernel_ll".
+dut_has_lladdr()
+{
+	local out
+
+	out=$(dut ip -6 -o addr show dev "$1" scope link)
+	[[ "$out" == *"inet6 fe80:"* && "$out" != *tentative* ]]
+}
+
+# Pristine state for every test: both routes (and their fib6_nh and the
+# round-robin pointer) recreated, no neighbour entries, strict mode off and
+# forwarding on. Extra arguments are appended to the r1 and r2 routes
+# respectively, e.g. "pref low".
+reset_state()
+{
+	local r1_opts=$1
+	local r2_opts=$2
+
+	dut sysctl -qw "$SYSCTL=0" net.ipv6.conf.all.forwarding=1
+	while dut ip -6 route del default 2>/dev/null; do :; done
+	dut ip nexthop flush &>/dev/null
+	dut ip neigh del "$GW1" dev r1 2>/dev/null
+	dut ip neigh del "$GW2" dev r2 2>/dev/null
+
+	dut ip nexthop add id 1 via "$GW1" dev r1 || return 1
+	dut ip nexthop add id 2 via "$GW2" dev r2 || return 1
+
+	# "append" is needed to get two same-metric default routes
+	# shellcheck disable=SC2086
+	dut ip -6 route append default nhid 1 $r1_opts || return 1
+	# shellcheck disable=SC2086
+	dut ip -6 route append default nhid 2 $r2_opts || return 1
+}
+
+# neigh_set <1|2> <permanent|failed|none>
+neigh_set()
+{
+	local gw=GW$1 dev=r$1 ll=LLADDR$1
+
+	if [ "$2" = none ]; then
+		dut ip -6 neigh del "${!gw}" dev "$dev" 2>/dev/null
+		return 0
+	fi
+	dut ip -6 neigh replace "${!gw}" dev "$dev" lladdr "${!ll}" nud "$2"
+}
+
+# selected_gw <out|in>: print the gateway chosen by a single route lookup
+selected_gw()
+{
+	local path=$1
+
+	if [ "$path" = in ]; then
+		dut ip -6 route get "$DST" from "$SRC_IN" iif dum0
+	else
+		dut ip -6 route get "$DST"
+	fi | grep -o ' via [^ ]*' | head -n1 | cut -d' ' -f3
+}
+
+# selected_gws <out|in> <count>: gateways chosen by <count> lookups
+selected_gws()
+{
+	local path=$1 count=$2 i
+
+	for ((i = 0; i < count; i++)); do
+		selected_gw "$path"
+	done | tr '\n' ' '
+}
+
+# check_selected <out|in> <expected gw> <description>
+check_selected()
+{
+	local path=$1 exp=$2 desc=$3
+	local got
+
+	got=$(selected_gw "$path")
+	if [ "$got" != "$exp" ]; then
+		RET=$ksft_fail
+		retmsg="$desc: $path path selected '$got', expected '$exp'"
+		return 1
+	fi
+}
+
+# Lookup paths exercised by the tests. Output is a locally generated flow, in
+# is a forwarded flow: the input path hands the incoming ifindex to the route
+# scoring in place of the output interface, so the device score never matches.
+PATHS="out in"
+
+strict_supported()
+{
+	dut test -f /proc/sys/net/ipv6/route/strict_router_selection
+}
+
+# CONFIG_IPV6_ROUTER_PREF: it enables the RFC 4191 preference and probing, and
+# is also what registers the router_probe_interval sysctl. Detect it from that
+# and not from observed behaviour, so that a regression fails instead of
+# being reported as a missing config.
+router_pref_supported()
+{
+	dut test -f /proc/sys/net/ipv6/conf/default/router_probe_interval
+}
+
+test_sysctl_default_range()
+{
+	local val
+
+	RET=0
+
+	val=$(dut sysctl -n "$SYSCTL")
+	[ "$val" = 0 ] || {
+		RET=$ksft_fail
+		retmsg="default is '$val', expected 0"
+	}
+
+	dut sysctl -qw "$SYSCTL=1" 2>/dev/null
+	val=$(dut sysctl -n "$SYSCTL")
+	[ "$val" = 1 ] || {
+		RET=$ksft_fail
+		retmsg="could not set $SYSCTL to 1"
+	}
+
+	# Write the file directly, sysctl(8) does not always report the failure
+	# in its exit status
+	dut sh -c "echo 2 > /proc/sys/${SYSCTL//.//}" 2>/dev/null
+	val=$(dut sysctl -n "$SYSCTL")
+	if [ "$val" != 1 ]; then
+		RET=$ksft_fail
+		retmsg="out of range value 2 not rejected, got '$val'"
+	fi
+
+	dut sysctl -qw "$SYSCTL=0"
+	log_test "strict_router_selection: sysctl default and range"
+}
+
+# Strict mode off: with forwarding on, reachability is not looked at at all and
+# the first route in leaf order wins even if its router is unreachable.
+test_disabled_forwarding_ignores_neigh()
+{
+	local path
+
+	RET=0
+
+	reset_state || { RET=$ksft_fail; retmsg="route setup failed"; }
+	neigh_set 1 failed
+	neigh_set 2 permanent
+	for path in $PATHS; do
+		check_selected "$path" "$GW1" "strict off, r1 failed, r2 valid"
+	done
+
+	# And no round-robin either with both routers unreachable
+	reset_state
+	local seq
+	for path in $PATHS; do
+		seq=$(selected_gws "$path" 4)
+		if [ "$seq" != "$GW1 $GW1 $GW1 $GW1 " ]; then
+			RET=$ksft_fail
+			retmsg="strict off, forwarding on: $path path rotated: $seq"
+		fi
+	done
+
+	log_test "strict_router_selection: disabled, forwarding on, neighbour state ignored"
+}
+
+test_enabled_prefers_reachable()
+{
+	local path fwd st1 st2 exp
+
+	RET=0
+
+	# <r1 state> <r2 state> <expected gw>
+	local cases=(
+		"failed    permanent $GW2"
+		"none      permanent $GW2"
+		"permanent failed    $GW1"
+		"permanent none      $GW1"
+		"permanent permanent $GW1"
+	)
+	local c
+
+	for fwd in 1 0; do
+		for c in "${cases[@]}"; do
+			read -r st1 st2 exp <<< "$c"
+
+			reset_state || { RET=$ksft_fail; retmsg="route setup failed"; }
+			dut sysctl -qw "$SYSCTL=1"
+			# Forwarding is already on after reset_state
+			[ "$fwd" = 1 ] ||
+				dut sysctl -qw net.ipv6.conf.all.forwarding=0
+			neigh_set 1 "$st1"
+			neigh_set 2 "$st2"
+			for path in $PATHS; do
+				check_selected "$path" "$exp" \
+					"forwarding $fwd, r1 $st1, r2 $st2"
+			done
+		done
+	done
+
+	log_test "strict_router_selection: enabled, reachable router preferred"
+}
+
+test_enabled_round_robin()
+{
+	local path seq
+
+	RET=0
+
+	reset_state || { RET=$ksft_fail; retmsg="route setup failed"; }
+	dut sysctl -qw "$SYSCTL=1"
+
+	# RFC 4861 6.3.6 rule 2: no router known reachable, rotate between them
+	for path in $PATHS; do
+		seq=$(selected_gws "$path" 4)
+		if [[ "$seq" != *"$GW1"* || "$seq" != *"$GW2"* ]]; then
+			RET=$ksft_fail
+			retmsg="$path path did not round-robin: $seq"
+		fi
+	done
+
+	# Same with FAILED entries
+	neigh_set 1 failed
+	neigh_set 2 failed
+	for path in $PATHS; do
+		seq=$(selected_gws "$path" 4)
+		if [[ "$seq" != *"$GW1"* || "$seq" != *"$GW2"* ]]; then
+			RET=$ksft_fail
+			retmsg="$path path did not round-robin with failed entries: $seq"
+		fi
+	done
+
+	# A known reachable router stops the rotation
+	neigh_set 2 permanent
+	for path in $PATHS; do
+		seq=$(selected_gws "$path" 4)
+		if [ "$seq" != "$GW2 $GW2 $GW2 $GW2 " ]; then
+			RET=$ksft_fail
+			retmsg="$path path kept rotating with a reachable router: $seq"
+		fi
+	done
+
+	log_test "strict_router_selection: enabled, round-robin of unreachable routers"
+}
+
+test_enabled_incomplete_sticky()
+{
+	local path seq
+
+	RET=0
+
+	reset_state || { RET=$ksft_fail; retmsg="route setup failed"; }
+	dut sysctl -qw "$SYSCTL=1"
+
+	# Stretch address resolution so that the entry stays INCOMPLETE for the
+	# whole test
+	dut sysctl -qw net.ipv6.neigh.r2.retrans_time_ms=20000
+
+	# Start resolving r2's address: NS goes out, nobody answers
+	ip netns exec "$DUT" ping -6 -c 1 -W 1 -I r2 "$GW2" &>/dev/null &
+	ping_pid=$!
+
+	if ! busywait "$BUSYWAIT_TIMEOUT" dut_neigh_incomplete r2 "$GW2"; then
+		kill "$ping_pid" 2>/dev/null
+		ping_pid=""
+		dut sysctl -qw net.ipv6.neigh.r2.retrans_time_ms=1000
+		log_test_skip "strict_router_selection: enabled, router being resolved stays selected" \
+			"could not get an INCOMPLETE neighbour entry"
+		return
+	fi
+
+	# r1 (first in leaf order) has no neighbour entry, r2 is being resolved:
+	# r2 must be selected every time, not rotated away.
+	for path in $PATHS; do
+		seq=$(selected_gws "$path" 4)
+		if [ "$seq" != "$GW2 $GW2 $GW2 $GW2 " ]; then
+			RET=$ksft_fail
+			retmsg="$path path rotated away from INCOMPLETE router: $seq"
+		fi
+	done
+
+	# A router being resolved ranks below a valid one: with r1 valid and r2
+	# still being resolved, r1 must be selected.
+	neigh_set 1 permanent
+	for path in $PATHS; do
+		seq=$(selected_gws "$path" 4)
+		if [ "$seq" != "$GW1 $GW1 $GW1 $GW1 " ]; then
+			RET=$ksft_fail
+			retmsg="$path path preferred INCOMPLETE over valid router: $seq"
+		fi
+	done
+
+	kill "$ping_pid" 2>/dev/null
+	ping_pid=""
+	dut sysctl -qw net.ipv6.neigh.r2.retrans_time_ms=1000
+
+	log_test "strict_router_selection: enabled, router being resolved stays selected"
+}
+
+dut_neigh_incomplete()
+{
+	dut ip -6 neigh show dev "$1" "$2" | grep -q INCOMPLETE
+}
+
+test_enabled_preference_tiebreak()
+{
+	local path
+
+	RET=0
+
+	if ! router_pref_supported; then
+		log_test_skip "strict_router_selection: enabled, preference breaks ties only" \
+			"CONFIG_IPV6_ROUTER_PREF not enabled"
+		return
+	fi
+
+	# Equally reachable: preference decides
+	reset_state "pref low" "pref high" || { RET=$ksft_fail; retmsg="route setup failed"; }
+	dut sysctl -qw "$SYSCTL=1"
+	neigh_set 1 permanent
+	neigh_set 2 permanent
+	for path in $PATHS; do
+		check_selected "$path" "$GW2" "both valid, r2 pref high"
+	done
+
+	# Less preferred but reachable beats preferred but unreachable
+	reset_state "pref low" "pref high" || { RET=$ksft_fail; retmsg="route setup failed"; }
+	dut sysctl -qw "$SYSCTL=1"
+	neigh_set 1 permanent
+	neigh_set 2 failed
+	for path in $PATHS; do
+		check_selected "$path" "$GW1" "r1 pref low valid, r2 pref high failed"
+	done
+
+	reset_state "pref high" "pref low" || { RET=$ksft_fail; retmsg="route setup failed"; }
+	dut sysctl -qw "$SYSCTL=1"
+	neigh_set 1 none
+	neigh_set 2 permanent
+	for path in $PATHS; do
+		check_selected "$path" "$GW2" "r1 pref high missing, r2 pref low valid"
+	done
+
+	log_test "strict_router_selection: enabled, preference breaks ties only"
+}
+
+nsol_out()
+{
+	# shellcheck disable=SC2016
+	dut awk '/Icmp6OutNeighborSolicits/ { print $2 }' \
+		"/proc/net/dev_snmp6/$1"
+}
+
+test_enabled_no_probing()
+{
+	local before after
+
+	RET=0
+
+	if ! router_pref_supported; then
+		log_test_skip "strict_router_selection: enabled, router probing suppressed" \
+			"CONFIG_IPV6_ROUTER_PREF not enabled"
+		return
+	fi
+
+	# Positive control: without strict mode (and with reachability-based
+	# selection, i.e. forwarding off) a lookup probes the routers it has no
+	# neighbour entry for with an NS (RFC 4191 3.5)
+	reset_state || { RET=$ksft_fail; retmsg="route setup failed"; }
+	dut sysctl -qw net.ipv6.conf.all.forwarding=0
+	sleep 1.2	# let the (shortened) probe interval elapse
+	before=$(nsol_out r1)
+	selected_gw out > /dev/null
+	if ! slowwait 3 ns_nsol_increased r1 "$before"; then
+		RET=$ksft_fail
+		retmsg="positive control: no NS sent with strict mode off"
+		log_test "strict_router_selection: enabled, router probing suppressed"
+		return
+	fi
+
+	# Same with strict mode: fresh routes (probe rate limit state is per
+	# route), no NS may leave
+	reset_state || { RET=$ksft_fail; retmsg="route setup failed"; }
+	dut sysctl -qw "$SYSCTL=1" net.ipv6.conf.all.forwarding=0
+	sleep 1.2
+	before=$(nsol_out r1)
+	selected_gw out > /dev/null
+	selected_gw in > /dev/null
+	sleep 1
+	after=$(nsol_out r1)
+	if [ "$after" != "$before" ]; then
+		RET=$ksft_fail
+		retmsg="r1 sent $((after - before)) NS in strict mode"
+	fi
+
+	log_test "strict_router_selection: enabled, router probing suppressed"
+}
+
+ns_nsol_increased()
+{
+	[ "$(nsol_out "$1")" -gt "$2" ]
+}
+
+trap cleanup EXIT
+ping_pid=""
+
+require_command ip
+require_command ping
+require_command awk
+
+setup
+if ! strict_supported; then
+	echo "SKIP: $SYSCTL not available"
+	exit $ksft_skip
+fi
+
+for t in $ALL_TESTS; do
+	$t
+done
+
+exit "$EXIT_STATUS"
-- 
2.56.1

