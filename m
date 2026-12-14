Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291323;
	b=VNRNicrDPFMGXdbbC0TMJMkXAqlFtzfU5NxxeUfGZzWBdaHgkVxnHmQhYKdw8K/0W8oM
	 UrIiaPMaYP8CIVQ8k9NOijao3bwtSr3A15az6tPnbVmFYM35yzr//h0PQFelPjE13twpO
	 HtklaBrCYKNWu2bv8Gztmo36//4arNxcLdor1Jv7DDGa7fArXxlDSm79YFYD4IIQn8kbP
	 euvsRVuM9+LvRrU5S80RXFlcT3FexwI1UwUwaZdNjBstHqZut1QeZ8FTLDLw8ruYkg+ht
	 aT+qCv26V8Q3PfXTfSHsbeixp4HVCFDX/wp/56GV/NmnJGFrvsDTmZI/saxz66PE1SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y98XW6Dh3m2rl/ySSMbqI2NgXSVBCs+Yw7OSiusFlC4=;
	b=W+XBjFVlhMioZQOvsH9FGfjvrkewoMd6MItx2rliP6GSPZ9g8vDp4yaCg+4W4Eta3Lr6
	 1H0Nk/ecnkIKR9mWP7Clp/3kRQI0MRKEOxkTzQeTgXgSmwt8nT5fYAu5JFv/3CYVMEtm3
	 C757565QFPR3dbiRkfMxaqs3pjqQ20JeVD7Pjvn2aLspnEqJVkA7B3B6umLQH+0ws8pM7
	 6xG5BzM90riaNNWn9GsGraNEYjptw4S5brRsiqmwXePFdtnZ1MzWDde3j7g+flzyN8uqb
	 n8YDqAKkDsGu4AsqQsltMPgzkUOgWy/qYDCRwq+79zIwGnAgMae9RWBIesdb7V9IToA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=O0xWvf5e;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9006160A5BCE
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 23:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9006160A5BCE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=O0xWvf5e
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a3a7cb097so184914eec.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 15:35:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797291322; x=1797896122; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y98XW6Dh3m2rl/ySSMbqI2NgXSVBCs+Yw7OSiusFlC4=;
        b=O0xWvf5e1taYNMcYgklTDdMUx8OkUwWgFOr3X14R3VUO0Skp8aoqubJxBOYbvIyhRK
         /TKnBJX/7hxG3BYwHZf1+vYRIP+g3dc2dwD+qG9ZuKlAABR73xVKTF2FVbKHfjNePVIg
         vwua10Od3oa8F6v5hdj+IPogu5Ee7AvWGQ7I2i0qaxMwM9SNv9bXgQaEEXf8xDN7weMu
         9ZWVrAfHsP/eJ1RCcuA1ohDtY0yhX4me5x5RoODvCwfy6sTcjW1wjjgYs3c06qRSpFTu
         dMMMRVzDiW2JMbwfv7Hcw9bSiwh+m4fckeAdYCG0ioq5K/geQIVjLwG+LGiNYnb6UTmN
         mxUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291322; x=1797896122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y98XW6Dh3m2rl/ySSMbqI2NgXSVBCs+Yw7OSiusFlC4=;
        b=YJbI7n8wAVJoDXGIbEwsrmkkYBKdcbn/5mDMuSS7gErdbW6f9IVXJPW8KmjWUCpF/Z
         fcuTOpYKScaqY0257/xf36mspjiMwKhL2VJXfkR9Oo2sdvzAgEJRdKItHDNigQkb26Jk
         Hm/4+cdL4fQ0iS2zAVIc5hyXDiWvP14hVbbGl5CcJ2lvclh2Vz5viq3SQsZZOCSH2qco
         ghk+DfZrlsTd1SVq+LzIcClkz8sc4rOHqpXNgIhFszeMJMzBFOzzly2qVuZVmNFM6q1B
         nY3sAdzMAnypKTzg/VEMoUbznkhGeqKa2WD2QN3u3XyNjzmM/0JuEruOMQFUoTp5gJZW
         4BxQ==
X-Forwarded-Encrypted: i=1; AL+hErEIHX3JEzMG08YlR+0O3S4GvFsCSNu25rqj/JiKY5eIqDyByU2EmVFvbN0kqpxoMTSHIOJDRw+NIz5RL5T/XGk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kEoY/8/e/GRUQ9ctj9VaDOLi7BLxFhn74rWYphzgTeDGICLCE
	Q816AusHYVn9Cmbmzaii4i7yNoIMbsf0Jq3h40Dtvmh95VFFSh5Xif14Krszu3Jz0os=
X-Gm-Gg: AZFdTZdjq+Vl7OTSrvW0HIEp8jW3b9jwkv6gd2AFpC3Qupntb7KPN/qukP7hhhydDiT
	vfa6hiQzr7PF/IriZvYtjie9WHpukkz3nJ23ULaKAthTJoFQIOprcwbyQdkB5OK9ya6GON/eyXN
	/wcHuL4z/Me9sd9ytD0LTUfKEdVuwuvI/MORHQli+V7fouerkd7/raF0ansvTZyT3VMS/hk1N3I
	Lzgb9SQTHUOJBdraNx3qdLYv4CUm/ix7LRWUhx2VrPNG8VAjSZh+k0MKfH9uflpqo1jktx/suYc
	8VX+G8bvvMW1p8k/OlUvo23AMzMJxr89q+eWJ/XwPm7GixDkrESpAJvLlc66qtNe8IbNBNaxsOk
	Bxzk2a7O/JzURyUcy8Va1zTo4pw1yc7yKFqHIXnvy6cysGoDS9FsLCjxr6EvgusXCZII+PtPkLV
	eQW3/W8SMhoSb9q4T4TXlshZUr2lPm2Y8mPuKBEndghWiQxx0r+5kUJbqKynWHO9mwSsKwOlPkd
	YGaUcPFcwGq+bazcjGSCfsshxpKf9aiJKEFxviKqOF7wFNjsBDVqcmMdSNSDbdn1tMXbGGRzXKu
	IFd/jtb4FKyAbuC9H4qFFgm0DAkgTBPwl5qJSmDjZdDt0Zu+CjTccaYBZ+tLzu2gzZLay9gKia3
	jqyZxTaNEmFpn0nZxPyrIa9j+Ex0=
X-Received: by 2002:a05:7300:4313:b0:389:c43e:5e0a with SMTP id 5a478bee46e88-38a40b896cbmr289089eec.37.1797291321286;
        Mon, 14 Dec 2026 15:35:21 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm250035eec.19.2026.12.14.15.35.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:35:20 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Subject: [PATCH net-next v7 12/12] selftests: net: add amt_gw_v6.sh for the IPv6 netlink attributes
Date: Mon, 14 Dec 2026 23:34:54 +0000
Message-ID: <20261214233455.666983-13-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214233455.666983-1-omar@blockcast.net>
References: <20261214233455.666983-1-omar@blockcast.net>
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

amt_v6.sh checks the data plane with valid attributes only. The
link-creation rules for IFLA_AMT_LOCAL_IP6 and IFLA_AMT_DISCOVERY_IP6
are not exercised.

This adds a companion without a data plane: one netns and one dummy
device. It checks that the IPv6 local and discovery addresses of a
gateway, and the local address of a relay, read back through
amt_fill_info(), that a relay reports no discovery address, that an IPv4
gateway still creates and reports its IPv4 discovery address, and that
an IPv4 relay still accepts the IPv4 discovery address it has always
ignored. It then checks each rejection: a gateway without a discovery
address, a gateway whose local and discovery addresses differ in family,
an IPv6 relay given a discovery address of either family, an IPv4 relay
given an IPv6 one, and an unspecified, loopback, multicast or
IPv4-mapped IPv6 local or discovery address. Each is matched on its
extack message, so a rule that fails for the wrong reason is not a pass.
The unspecified and multicast cases need iproute2 to pass those
addresses on as given, which it does: ip/iplink_amt.c tests
is_addrtype_inet(), true for "::" and multicast, and the IPv6 branch of
the iproute2 patch adds its attribute without a test.

Not covered, as iproute2 cannot express them: both `discovery <v4>` and
`discovery <v6>`, or both `local` forms, in one command, and a 16-byte
IFLA_AMT_LOCAL_IP or IFLA_AMT_DISCOVERY_IP.

The probe skips on an iproute2 without IPv6 AMT support: one that
rejects the literal or does not know amt, or that packs the 16-byte
literal into the IPv4 attribute. This kernel refuses that with "binary
attribute size out of range", logged as a passing test before the skip;
a kernel without that rule truncates it to an IPv4 address (`discovery
2001:db8:a::2` reads back as 32.1.13.184), and the probe skips on that
readback only. It also skips on a kernel that ignores the attributes
("Local attribute is required"), has no amt ("Unknown device type") or
no IPv6. Any other failure to create the probe link, and any other
readback without a colon, is a FAIL.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 tools/testing/selftests/net/Makefile     |   1 +
 tools/testing/selftests/net/amt_gw_v6.sh | 219 +++++++++++++++++++++++
 2 files changed, 220 insertions(+)
 create mode 100755 tools/testing/selftests/net/amt_gw_v6.sh

diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index f4c3bcd52..bb09428bb 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -9,6 +9,7 @@ CFLAGS += -I../
 TEST_PROGS := \
 	altnames.sh \
 	amt.sh \
+	amt_gw_v6.sh \
 	amt_v6.sh \
 	arp_ndisc_evict_nocarrier.sh \
 	arp_ndisc_untracked_subnets.sh \
diff --git a/tools/testing/selftests/net/amt_gw_v6.sh b/tools/testing/selftests/net/amt_gw_v6.sh
new file mode 100755
index 000000000..e69285585
--- /dev/null
+++ b/tools/testing/selftests/net/amt_gw_v6.sh
@@ -0,0 +1,219 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Netlink coverage for IFLA_AMT_LOCAL_IP6 and IFLA_AMT_DISCOVERY_IP6 and the
+# rules that validate them; amt_v6.sh covers the data plane. Not covered, as
+# iproute2 cannot express them: `discovery` or `local` in both families in one
+# command, and a 16-byte IFLA_AMT_LOCAL_IP or IFLA_AMT_DISCOVERY_IP.
+
+# shellcheck disable=SC1091 # lib.sh is not followed
+# shellcheck source=lib.sh
+source lib.sh
+# shellcheck disable=SC2154 # set by lib.sh
+KSFT_SKIP=$ksft_skip KSFT_FAIL=$ksft_fail
+
+readonly V6_LOCAL="2001:db8:a::1"
+readonly V6_DISC="2001:db8:a::2"
+# What an iproute2 that packs the literal into a 4-byte attribute reads back.
+readonly TRUNC_DISC="32.1.13.184"
+readonly V4_LOCAL="192.168.0.1"
+readonly V4_DISC="192.168.0.2"
+
+# add_amt <name> <args...>: create an amt link on gw_dev, stderr in $ADD_ERR.
+add_amt()
+{
+	local name=$1; shift
+
+	ADD_ERR=$(ip -n "$GW" link add "$name" type amt dev gw_dev "$@" 2>&1)
+}
+
+# amt_field <name> <key>: one attribute as amt_fill_info reports it.
+amt_field()
+{
+	ip -n "$GW" -d -j link show "$1" 2>/dev/null |
+		jq -r ".[0].linkinfo.info_data.$2 // empty"
+}
+
+# check_test <message> <test args>: check_err on the status of [ <test args> ].
+check_test()
+{
+	local msg=$1; shift
+
+	[ "$@" ]
+	check_err $? "$msg"
+}
+
+# Probe on the readback, not only the exit code: an iproute2 without the IPv6
+# attributes may pack the literal into the 4-byte attribute, which this kernel
+# refuses and an older one truncates. Skip only for missing IPv6 AMT support.
+probe_v6_gateway()
+{
+	local got
+
+	if ! ip link help 2>&1 | grep -q amt; then
+		echo "SKIP: missing amt support in iproute2"
+		exit "$KSFT_SKIP"
+	fi
+
+	if ! add_amt amtprobe mode gateway local "$V6_LOCAL" \
+	     discovery "$V6_DISC"; then
+		case "$ADD_ERR" in
+		*"binary attribute size out of range"*)
+			# An older iproute2: the exact attribute length refused
+			# the 16 bytes.
+			RET=0
+			log_test "16-byte IPv4 address attribute is refused"
+			echo "SKIP: iproute2 lacks IPv6 AMT support"
+			exit "$KSFT_SKIP"
+			;;
+		*"Local attribute is required"*|*"expected rather than"*|\
+		*"IPv6 support is disabled"*|*"Unknown device type"*)
+			echo "SKIP: no IPv6 AMT support: $ADD_ERR"
+			exit "$KSFT_SKIP"
+			;;
+		esac
+		echo "FAIL: cannot create an IPv6 gateway: $ADD_ERR"
+		exit "$KSFT_FAIL"
+	fi
+	got=$(amt_field amtprobe discovery)
+	ip -n "$GW" link del amtprobe
+	if [[ "$got" != *:* ]]; then
+		# Only a truncated literal is a skip; any other readback is a
+		# FAIL.
+		if [ "$got" != "$TRUNC_DISC" ]; then
+			echo "FAIL: discovery read back as '$got'"
+			exit "$KSFT_FAIL"
+		fi
+		echo "SKIP: iproute2 lacks IPv6 AMT support (read back '$got')"
+		exit "$KSFT_SKIP"
+	fi
+}
+
+test_v6_gateway_roundtrip()
+{
+	RET=0
+	add_amt amtg6 mode gateway local "$V6_LOCAL" discovery "$V6_DISC"
+	check_err $? "create failed: $ADD_ERR"
+	check_test "discovery did not read back as $V6_DISC" \
+		"$(amt_field amtg6 discovery)" = "$V6_DISC"
+	check_test "local did not read back as $V6_LOCAL" \
+		"$(amt_field amtg6 local)" = "$V6_LOCAL"
+	ip -n "$GW" link del amtg6 2>/dev/null
+	log_test "v6 gateway: discovery round-trips through fill_info"
+}
+
+test_v6_relay_roundtrip()
+{
+	RET=0
+	add_amt amtr6 mode relay local "$V6_LOCAL"
+	check_err $? "create failed: $ADD_ERR"
+	check_test "local did not read back as $V6_LOCAL" \
+		"$(amt_field amtr6 local)" = "$V6_LOCAL"
+	check_test "a relay reported a discovery address" \
+		-z "$(amt_field amtr6 discovery)"
+	ip -n "$GW" link del amtr6 2>/dev/null
+	log_test "v6 relay: local round-trips, no discovery reported"
+}
+
+test_v4_gateway_unchanged()
+{
+	RET=0
+	add_amt amtg4 mode gateway local "$V4_LOCAL" discovery "$V4_DISC"
+	check_err $? "create failed: $ADD_ERR"
+	[ "$(amt_field amtg4 discovery)" = "$V4_DISC" ]
+	check_err $? "discovery did not read back as $V4_DISC"
+	ip -n "$GW" link del amtg4 2>/dev/null
+	log_test "v4 gateway still creates (no ABI change)"
+}
+
+# An IPv4 relay has always ignored IFLA_AMT_DISCOVERY_IP, and still must.
+test_v4_relay_unchanged()
+{
+	RET=0
+	add_amt amtr4 mode relay local "$V4_LOCAL" discovery "$V4_DISC"
+	check_err $? "create failed: $ADD_ERR"
+	ip -n "$GW" link del amtr4 2>/dev/null
+	log_test "v4 relay still accepts a v4 discovery (no ABI change)"
+}
+
+# expect_reject <description> <extack substring> <args...>: the create must
+# fail, and for the stated reason.
+expect_reject()
+{
+	local desc=$1 want=$2; shift 2
+
+	# shellcheck disable=SC2034 # read by check_err in lib.sh
+	RET=0
+	add_amt amtbad "$@"
+	check_fail $? "link was created but should have been rejected"
+	ip -n "$GW" link del amtbad 2>/dev/null
+	grep -qi -- "$want" <<< "$ADD_ERR"
+	check_err $? "rejected for the wrong reason: $ADD_ERR"
+	log_test "$desc"
+}
+
+require_command jq
+if [ ! -e /proc/net/if_inet6 ]; then
+	echo "SKIP: the kernel has no IPv6"
+	exit "$KSFT_SKIP"
+fi
+trap cleanup_all_ns EXIT
+setup_ns GW || exit "$KSFT_SKIP"
+ip -n "$GW" link add gw_dev type dummy
+ip -n "$GW" link set gw_dev up
+ip -n "$GW" addr add "$V4_LOCAL/24" dev gw_dev
+# nodad: only read back, never used to send.
+ip -n "$GW" addr add "$V6_LOCAL/64" dev gw_dev nodad
+
+probe_v6_gateway
+
+test_v6_gateway_roundtrip
+test_v6_relay_roundtrip
+test_v4_gateway_unchanged
+test_v4_relay_unchanged
+expect_reject "gateway without discovery is rejected" \
+	"Discovery attribute" \
+	mode gateway local "$V6_LOCAL"
+expect_reject "gateway v6 local + v4 discovery is rejected" \
+	"of the local family is required" \
+	mode gateway local "$V6_LOCAL" discovery "$V4_DISC"
+expect_reject "gateway v4 local + v6 discovery is rejected" \
+	"of the local family is required" \
+	mode gateway local "$V4_LOCAL" discovery "$V6_DISC"
+expect_reject "v6 discovery in relay mode is rejected" \
+	"only valid in gateway mode" \
+	mode relay local "$V6_LOCAL" discovery "$V6_DISC"
+expect_reject "v4 discovery on a v6 relay is rejected" \
+	"only valid in gateway mode" \
+	mode relay local "$V6_LOCAL" discovery "$V4_DISC"
+expect_reject "v6 discovery on a v4 relay is rejected" \
+	"only valid in gateway mode" \
+	mode relay local "$V4_LOCAL" discovery "$V6_DISC"
+# iproute2 sends :: and multicast as given, so these reach amt_newlink(); the
+# extack match in expect_reject() is what pins the kernel rule as the cause.
+expect_reject "unspecified v6 local is rejected" \
+	"Invalid Local IPv6" \
+	mode relay local ::
+expect_reject "v4-mapped v6 local is rejected" \
+	"Invalid Local IPv6" \
+	mode relay local ::ffff:192.168.0.1
+expect_reject "loopback v6 local is rejected" \
+	"Invalid Local IPv6" \
+	mode relay local ::1
+expect_reject "multicast v6 local is rejected" \
+	"Invalid Local IPv6" \
+	mode relay local ff02::1
+expect_reject "multicast v6 discovery is rejected" \
+	"must be unicast" \
+	mode gateway local "$V6_LOCAL" discovery ff02::1
+expect_reject "loopback v6 discovery is rejected" \
+	"must be unicast" \
+	mode gateway local "$V6_LOCAL" discovery ::1
+expect_reject "unspecified v6 discovery is rejected" \
+	"must be unicast" \
+	mode gateway local "$V6_LOCAL" discovery ::
+expect_reject "v4-mapped v6 discovery is rejected" \
+	"must be unicast" \
+	mode gateway local "$V6_LOCAL" discovery ::ffff:192.168.0.2
+
+exit "$EXIT_STATUS"
