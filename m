Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020993;
	b=QdrXk4xghEvu6ErRLsP5yoY+wgyfh2O/hskESkrX17Ctdt7MRZtt9/r5HMXZG7iwuSbJ
	 90/mcad0b4C4D97R9uJcESmx9e+Dh97OL0F6kn/6/0mdyQEYR8j53E4fO+gHaFTLSXG4o
	 2YBQU36JtvlLcWoqJNyIUNezC24+QbsRACGYskSSDl8VsOFHIOTniNwtQvPrY+XbW6ej6
	 Ned/U4V0v7NxEwFpfN/bhFBxNSODf2dAHs6k6KbiwiNwbbaP+Akk88tUo2cUpXBwLxXTf
	 DQhW1IiWZ5ElOAkfctQgzIGEoP3TAfcbvV+i4ir+7KKKCZKbN/sZhMkKjmzH87Igvaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=25xWzXfgi4EbHm/6pBqGJopqv3zMRi6W5Ca8fEPsSCE=;
	b=rsJ12Ke3hhcrKAFWQB8uiyeXJySn/Za1T5ffVD3dC2NuyI31rjPAWpLvjapa480h2nxQ
	 0N3SxW1GuVyjI4iUDjsqvvbOjX1iRDoQJsXxoQOjmDOZJaxsxnX8EgkUtW8X5WQswLaQA
	 OLlBKLqmOIA5sfJfmy5lfJ15UgXVCZdIpnMH6QpWAwgG64S75ndiuVYZ3F2oAo9PDQ9H4
	 Dbh4EpXAb+xPd23HqldMAODwXchDmfeYKefGXuzqGvBnlQEW25s9aKsicQHU7cEz7mFur
	 Ajj0yEuqvGJkQROwP0h6Ae5TVpza/c8gYom/Ww9on5pXEI/amxnv+OY0tAssMjIKebw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b="Ej/Dc0QK";
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B42160A260E
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 06:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B42160A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=Ej/Dc0QK
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a2af4c8d00so1301377c88.0
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 22:43:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796020992; x=1796625792; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=25xWzXfgi4EbHm/6pBqGJopqv3zMRi6W5Ca8fEPsSCE=;
        b=Ej/Dc0QK39DDijFoS24IZWLXHZWRKT4f5MaGJUFR2lRWLBixxOut9TCQ+FGx3W7BOp
         kkeZLGAOQb75M4qW9ievuadArrEt38YR2oaUW7MGz3+f80bDrbAPGC7vhH0GmiZlkMyM
         tssNMne040U38kUm1E7saits9v/4LxpwWONUVyb95bZndfI2Qzqh+2Y59ANNXuCW2dNi
         oslqYfuGSDBF/Yr47A2fheoH48JLEsib3eZmcTVmmP6yvzquGO96yQkW+s4PxwbasVKJ
         KTfJzEKyrSGBtdH+q8jhYN46uSzla1uhRWu9aaEOmOFGixwNEPp4ScOSnbQhTLqgKRge
         k+Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020992; x=1796625792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=25xWzXfgi4EbHm/6pBqGJopqv3zMRi6W5Ca8fEPsSCE=;
        b=pRTn9OWPgf+BFYdXzh1kh3mYQ6xWlrG1UNgFcuF7lRNKcAz0iN0x0WYLyd1OVjpKjL
         W/8xLzC9ZcX4JyNlLrzPPjRk3PD3B0QZTk70dwqKDd10rpo0e2/Hcgz5R5ODK/8TmSJe
         IQk2qIqkk8Nng22Bfikm4qO/0rywEBJHzYcnpNVfo1HBLe0GNI+U8QNFWfFCQEJu8+r1
         bgVM1+WDKS/ky5sqbkXdTk3qKW4sVJnXbTf3OdTJaokvOJjcjUIKXGL4moElpVar3EEA
         WyzrY4o/PexWc8MPVidWtF61+gI4/gpYkXh+lj7NQ2c9xQzmfbbDBlTQoOh0IIXVpHig
         m01g==
X-Forwarded-Encrypted: i=1; AL+hErE5niR6iK8jOZ4dyoWeQP1gnVpVQ7etRGihqWR4P9KIORMMivYA1162iAOWwRmW/8ip9l5yiEgHxj5r+dJnWe0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tYeBSKtB8mMeV99DfPKwjM5T+tLfu8wdLr35404p+1MAqGIKc
	J856g0zxbuf2q1ETndXQ8HbcF3h2zbiMcAG4u43ep+TI/7GaVwE29VtH+06T6C5TaHY=
X-Gm-Gg: AZFdTZfzVxpqqc5d78o+c4VsLdphkzsHUktinAUlUelPi6dXKBQeRb1JeUywvHFAN38
	6kWkiO7zeBbpRlpXh+Mw6Xt1KN9LaQo/mZzB8mDdaRvQFFr9qQYr5HZRXh1rTyukJhZK6e4+4vv
	9tjWxBU/qDpm55av7BKEJxWi1UmtOly6a4uH1mp10d/YShsOYz9aGBttEsFLfcPQVsamdMyNhS9
	RExBqBxZHXlq+uaHydzkWxUu8ToQUZ3sW2KoaD4Drnfnkb8mN2qVSsjxb3pFZ7ZF4oPgWa6qnaM
	Agzw9ho2wRr+qY0MikLQAHvWcysZoOS9cygo1HF2TUMhnHPAraz8Ufun9V2S5pMuFq3rUHdzwvt
	XAYvwuJZVGK0GCiKcfKWLSoOO2TaGI1iVq1KUinGa+/AJSOTUv5vwHssxWT+5AkLDIWV3LM1/yr
	lYzMnc97Z9gKbecmGoSP2xFlOP3hFMV2ZHZXVOtvxZQb/Ea1w6WbtudiLhzcz9HE8ydMsa7xQwe
	UJr7WYMetTHo91fCIMeLJA8jsjNXgC+7CyDsMOuxQIAQg0yEafHgfa4LynmWlp3RdAubgc7J4Op
	064qEYiX5hCaFgzY4f3fA40QfuyyVIBk1rc1b31QmliU8k3IAStJNMAk21IkynoZzV9vbx8ftuy
	A6c8636lIp9qaMSfwK/ac8tmONSb9f2K0M0qsBv3Z73T8JCRa
X-Received: by 2002:a05:701b:204b:10b0:1af:2ba7:e44b with SMTP id a92af1059eb24-1b5567a6142mr36145363c88.3.1796020991443;
        Sun, 29 Nov 2026 22:43:11 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672c6f31sm94744995eec.15.2026.11.29.22.43.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:43:10 -0800 (PST)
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
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH net-next v5 12/12] selftests: net: add amt_gw_v6.sh for the IPv6 netlink attributes
Date: Mon, 30 Nov 2026 06:42:49 +0000
Message-ID: <20261130064249.1874523-13-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130064249.1874523-1-omar@blockcast.net>
References: <20261130064249.1874523-1-omar@blockcast.net>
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

amt_v6.sh builds a gateway and a relay over an IPv6 outer transport and
checks the data plane, but only with valid attributes. The link-creation
rules this series adds for IFLA_AMT_LOCAL_IP6 and IFLA_AMT_DISCOVERY_IP6
are not exercised.

This adds a small companion without a data plane: one netns and one
dummy device, no relay, socat or smcroute. It checks that the IPv6
local and discovery addresses of a gateway, and the local address of a
relay, read back through amt_fill_info(), that a relay reports no
discovery address, that an IPv4 gateway still creates and reports its
IPv4 discovery address, and that an IPv4 relay still accepts the IPv4
discovery address it has always ignored. It then checks each rejection:
a gateway without a discovery address, a gateway whose local and
discovery addresses differ in family (both ways), an IPv6 relay given a
discovery address of either family, an IPv4 relay given an IPv6 one,
and an unspecified, loopback, multicast or IPv4-mapped IPv6 local or
discovery address. Each rejection is matched on its extack message as
well as on the failure, so a rule that fails for the wrong reason is not
a pass.

Three cases are left out because iproute2 cannot express them: both
`discovery <v4>` and `discovery <v6>`, or both `local <v4>` and
`local <v6>`, in one command, and a 16-byte IFLA_AMT_LOCAL_IP or
IFLA_AMT_DISCOVERY_IP. iproute2 rejects the repeated argument before it
builds a message, and with IPv6 support it never sends 16 bytes in an
IPv4 attribute, so those checks are reachable only from a raw netlink
client or an older iproute2.

The probe checks the readback as well as the result. An iproute2 without
the IPv6 attributes may pack the 16-byte IPv6 literal into the IPv4
attribute. This kernel refuses that with the exact length of the
attribute ("binary attribute size out of range"), which is logged as a
passing test before the probe skips, since it is the rule an older
iproute2 exercises. A kernel without that rule builds an IPv4 gateway
from the first four bytes instead, so `discovery 2001:db8:a::2` becomes
32.1.13.184; the probe skips on that readback only, as four truncated
bytes cannot be told from an IPv4 address. Any other readback without a
colon is amt_fill_info() failing, and a FAIL. The probe
also skips on an iproute2 that rejects the literal or does not know amt,
on a kernel that ignores the attributes ("Local attribute is required"),
on one without amt ("Unknown device type") and on one without IPv6
("IPv6 support is disabled", or no /proc/net/if_inet6). Any other
failure to create the probe link is a FAIL.

The script uses lib.sh: setup_ns for the namespace, check_err and
log_test for reporting, and $ksft_skip when a prerequisite is missing.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 tools/testing/selftests/net/Makefile     |   1 +
 tools/testing/selftests/net/amt_gw_v6.sh | 221 +++++++++++++++++++++++
 2 files changed, 222 insertions(+)
 create mode 100755 tools/testing/selftests/net/amt_gw_v6.sh

diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index a31f19e9f..bd6c08d11 100644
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
index 000000000..f44e95051
--- /dev/null
+++ b/tools/testing/selftests/net/amt_gw_v6.sh
@@ -0,0 +1,221 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Netlink coverage for the AMT IPv6 attributes, IFLA_AMT_LOCAL_IP6 and
+# IFLA_AMT_DISCOVERY_IP6, and the rules that validate them. amt_v6.sh covers
+# the data plane; this needs only one netns and one dummy device.
+#
+# Not covered: `discovery <v4>` together with `discovery <v6>`, or `local <v4>`
+# together with `local <v6>`, in one command. iproute2 rejects the duplicate
+# argument itself, so those checks are reachable only from a raw netlink
+# client. A 16-byte IFLA_AMT_LOCAL_IP or IFLA_AMT_DISCOVERY_IP, which the
+# exact-length policy refuses before any rule here runs, is sent by an older
+# iproute2 that packs an IPv6 literal into the IPv4 attribute; the probe in
+# probe_v6_gateway() sees that refusal and skips.
+
+source lib.sh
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
+# An iproute2 without IFLA_AMT_DISCOVERY_IP6 may not reject `discovery
+# <v6>`: it can pack the literal into IFLA_AMT_DISCOVERY_IP, which this
+# kernel refuses ("binary attribute size out of range", from the exact
+# length of the attribute) and an older one turns into a v4 gateway from the
+# first four bytes. So probe on the readback, not only on the exit code. A
+# kernel without the IPv6 attributes ignores them and asks for a local
+# address, and one without amt does not know the link type. Skip in those
+# cases only; any other failure is a failure of the code under test.
+probe_v6_gateway()
+{
+	local got
+
+	if ! ip link help 2>&1 | grep -q amt; then
+		echo "SKIP: missing amt support in iproute2"
+		exit "$ksft_skip"
+	fi
+
+	if ! add_amt amtprobe mode gateway local "$V6_LOCAL" \
+	     discovery "$V6_DISC"; then
+		case "$ADD_ERR" in
+		*"binary attribute size out of range"*)
+			# An older iproute2 on this kernel: the exact length of
+			# the IPv4 attribute is what refused the 16 bytes.
+			RET=0
+			log_test "16-byte IPv4 address attribute is refused"
+			echo "SKIP: iproute2 lacks IPv6 AMT support"
+			exit "$ksft_skip"
+			;;
+		*"Local attribute is required"*|*"expected rather than"*|\
+		*"IPv6 support is disabled"*|*"Unknown device type"*|\
+		*"Operation not supported"*)
+			echo "SKIP: no IPv6 AMT support: $ADD_ERR"
+			exit "$ksft_skip"
+			;;
+		esac
+		echo "FAIL: cannot create an IPv6 gateway: $ADD_ERR"
+		exit "$ksft_fail"
+	fi
+	got=$(amt_field amtprobe discovery)
+	ip -n "$GW" link del amtprobe
+	if [[ "$got" != *:* ]]; then
+		# Only an iproute2 that truncated the literal is a skip; any
+		# other readback is amt_fill_info() failing.
+		if [ "$got" != "$TRUNC_DISC" ]; then
+			echo "FAIL: discovery read back as '$got'"
+			exit "$ksft_fail"
+		fi
+		# The attributes are exactly four bytes, so this is an iproute2
+		# that truncated the literal to an IPv4 address. Four truncated
+		# bytes cannot be told from a real IPv4 address, and the kernel
+		# did what it should.
+		echo "SKIP: iproute2 lacks IPv6 AMT support (read back '$got')"
+		exit "$ksft_skip"
+	fi
+}
+
+test_v6_gateway_roundtrip()
+{
+	RET=0
+	add_amt amtg6 mode gateway local "$V6_LOCAL" discovery "$V6_DISC"
+	check_err $? "create failed: $ADD_ERR"
+	[ "$(amt_field amtg6 discovery)" = "$V6_DISC" ]
+	check_err $? "discovery did not read back as $V6_DISC"
+	[ "$(amt_field amtg6 local)" = "$V6_LOCAL" ]
+	check_err $? "local did not read back as $V6_LOCAL"
+	ip -n "$GW" link del amtg6 2>/dev/null
+	log_test "v6 gateway: discovery round-trips through fill_info"
+}
+
+test_v6_relay_roundtrip()
+{
+	RET=0
+	add_amt amtr6 mode relay local "$V6_LOCAL"
+	check_err $? "create failed: $ADD_ERR"
+	[ "$(amt_field amtr6 local)" = "$V6_LOCAL" ]
+	check_err $? "local did not read back as $V6_LOCAL"
+	[ -z "$(amt_field amtr6 discovery)" ]
+	check_err $? "a relay reported a discovery address"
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
+	exit "$ksft_skip"
+fi
+trap cleanup_all_ns EXIT
+setup_ns GW || exit "$ksft_skip"
+ip -n "$GW" link add gw_dev type dummy
+ip -n "$GW" link set gw_dev up
+ip -n "$GW" addr add "$V4_LOCAL/24" dev gw_dev
+# nodad: the address is only read back and never used to send, so DAD has
+# nothing to wait for.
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
