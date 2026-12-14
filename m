Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242691;
	b=bTIlG4Kvnroxub89gu5Hw7eTaoj0hItoeT/1bR/Q3M7k5RN05l+1K1WrjDmd8D9L1/O6
	 t7shdYsSD5ggY6HKthrciAfhC4Sg/XKGAMYjUbF2H1j4wbXtLcoP+uNxEyooclSg32QeA
	 n8rC46bs/WLZ36ZZvc1DiwY9C9iHagtbzqbUnGnCbBBB/HqLD5ACP+yfNtXd1gkvsRrry
	 phC6XT6+7FhNcVVIYvTfAciGjLB9Utdr11dF6VanNTltYXEJcUoExGAEhgbaJAvIWqHqS
	 lAr3iTgxMKOHgnbvQShR1lxdiQ3YM+en6lUEdjeI87RChdG0bSDLoCk67BHsDMWCKRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242691;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=fZ55UlRFioImBbrEo/KmioobmSgTbyyfJUJKVC9Y+EU=;
	b=4mXCm9gP3XdTkLtwD0bVGY/HDsg4FvhsPfMuN0DnnuUwjnNjCI1Mi2Y5shxFbKJUSpt1
	 r+1oWOKSKkhdfECcDaDnEEM7Pfc1IaTtuuUM5ZOltNmmuraGI0rxfVOdRj/z4JD6jNxnZ
	 YApNTQ3tGffXVZHokCtXUQuPVBJrMWGXa/6DA039clVZba10gTuQGN42g0MVzgCSLb6cy
	 edEBn53yTDSNiMy6Tp0nfCj7gBa31dXmt15oORMg/lDXwOpw0N4lEU8kF/IZsFBNtmg34
	 f+U/wRepeF3qOLNbSI3DbGi8k02IVmPFuwynegpStK6xxeqYdgelnnNr7BumoWByVgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=NeA+kXnq;
	arc=none smtp.remote-ip=220.197.31.6
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 604CF606A32E;
	Mon, 14 Dec 2026 10:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 604CF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=NeA+kXnq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=fZ
	55UlRFioImBbrEo/KmioobmSgTbyyfJUJKVC9Y+EU=; b=NeA+kXnq5Ff5AUkZzE
	OYgxLE0643rZvNhmd6bp0keJMxzyugjcCj+9SS/XTOccS1KDSWshh4CSjtGH3g6O
	5oKxLr8qFpVdWdDnhLegqZ18Bq5nhywwrLwGKHpBPsgyuJUcmi7yrHJOxvFMkZTC
	S55SKyLDhevkWZJzq/QNOBh3g=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDXn8wYvx9r6MS0Ew--.17660S5;
	Mon, 14 Dec 2026 18:04:12 +0800 (CST)
From: Linkui Xiao <xiaolinkui@126.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: willemb@google.com,
	shuah@kernel.org,
	sd@queasysnail.net,
	netdev@vger.kernel.org,
	horms@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	xiaolinkui@kylinos.cn
Subject: [PATCH net v2 3/3] selftests: net: add VLAN over macsec MTU test
Date: Mon, 14 Dec 2026 18:04:06 +0800
Message-Id: <20261214100406.2291385-4-xiaolinkui@126.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261214100406.2291385-1-xiaolinkui@126.com>
References: <20261214100406.2291385-1-xiaolinkui@126.com>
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
X-CM-TRANSID:_____wDXn8wYvx9r6MS0Ew--.17660S5
X-Coremail-Antispam: 1Uf129KBjvJXoW3WF1xCF45Cr1UCF18Aw48Xrb_yoWfWFyrpa
	4vqa43KFs7GFySgrn2yF18uF1xXr4kXF1UtrnagryDAa4Yqr9rGrZxCryxCr10ywn5uayr
	WF929FyDGw48uaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jjD73UUUUU=
X-CM-SenderInfo: p0ld0z5lqn3xa6rslhhfrp/xtbBqB2ZcGsfvx0vRAAA3h

From: Linkui Xiao <xiaolinkui@kylinos.cn>

Add a test for the VLAN MTU limit and its propagation over macsec, with
four cases:

 - mtu_shrink: shrinking the underlying device MTU must clamp the VLAN
   MTU to macsec_mtu - 4. Without the fix the clamp target is rejected
   by vlan_dev_change_mtu() with -ERANGE and the VLAN keeps its old
   MTU. Fails without the propagation fix.

 - mtu_shrink_below_vlan_hlen: when the macsec MTU drops below
   VLAN_HLEN there is no meaningful clamp target and the VLAN MTU must
   be left alone. Fails without the propagation fix.

 - mtu_limit_no_wrap: with the macsec MTU below VLAN_HLEN, an oversized
   manual VLAN MTU change must be rejected and a newly created VLAN
   must get MTU 0 instead of a wrapped-around value. Fails without the
   saturation fix.

 - mtu_shrink_to_zero: a non-macsec lower device reaching MTU 0 must
   still clamp its VLANs to 0. This guards the existing behavior that
   the zero-skip must not change; it passes before the series.

The clamp runs in deferred work, so the test synchronizes with it
rather than using a fixed sleep. mtu_shrink_below_vlan_hlen clamps an
independent dummy+VLAN pair enqueued after vlan10 and busywaits for it
to complete; the global work list is processed in enqueue order, so
once that later clamp is observed vlan10's work has already run and the
unchanged-MTU check cannot race it. The other cases busywait on their
positive target value. Setup commands and intermediate state are
checked with check_err so a failed setup cannot alias the expected
result.

The test reports SKIP when dummy, macsec or 8021q support is missing.

This test was written with the help of an AI coding agent (Codex CLI).
The three bug-detecting cases were confirmed to fail on an unpatched
kernel, and the zero-clamp case passes there.

Signed-off-by: Linkui Xiao <xiaolinkui@kylinos.cn>
---
 tools/testing/selftests/net/Makefile           |   1 +
 tools/testing/selftests/net/vlan_macsec_mtu.sh | 199 +++++++++++++++++++++++++
 2 files changed, 200 insertions(+)

diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 875ce0443814..ec8414a68b92 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -135,6 +135,7 @@ TEST_PROGS := \
 	veth.sh \
 	vlan_bridge_binding.sh \
 	vlan_hw_filter.sh \
+	vlan_macsec_mtu.sh \
 	vrf-xfrm-tests.sh \
 	vrf_route_leaking.sh \
 	vrf_strict_mode_test.sh \
diff --git a/tools/testing/selftests/net/vlan_macsec_mtu.sh b/tools/testing/selftests/net/vlan_macsec_mtu.sh
new file mode 100755
index 000000000000..37cd685a69b8
--- /dev/null
+++ b/tools/testing/selftests/net/vlan_macsec_mtu.sh
@@ -0,0 +1,199 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Test VLAN MTU propagation over macsec. macsec cannot offload the VLAN
+# header, so a VLAN over macsec may use at most macsec_mtu - 4 bytes.
+# When the underlying device MTU shrinks, the VLAN MTU must be clamped
+# to that limit as well.
+
+# shellcheck disable=SC1091,SC2034,SC2154,SC2317
+source lib.sh
+
+ALL_TESTS="
+	mtu_shrink
+	mtu_shrink_below_vlan_hlen
+	mtu_limit_no_wrap
+	mtu_shrink_to_zero
+"
+
+setup_prepare()
+{
+	setup_ns NS
+	defer cleanup_all_ns
+
+	if ! ip -n "$NS" link add name probe0 type dummy 2>/dev/null ||
+	   ! ip -n "$NS" link add link probe0 name probe1 type macsec \
+		encrypt off 2>/dev/null ||
+	   ! ip -n "$NS" link add link probe1 name probe2 type vlan id 1 \
+		2>/dev/null; then
+		log_test_skip "dummy, macsec or 8021q support is missing"
+		exit "$EXIT_STATUS"
+	fi
+	ip -n "$NS" link del dev probe0
+}
+
+create_stack()
+{
+	ip -n "$NS" link add name lower0 type dummy
+	check_err $? "failed to create lower0"
+	defer ip -n "$NS" link del dev lower0
+	ip -n "$NS" link set dev lower0 up mtu 1500
+	check_err $? "failed to bring lower0 up"
+
+	ip -n "$NS" link add link lower0 name macsec0 type macsec encrypt off
+	check_err $? "failed to create macsec0"
+	defer ip -n "$NS" link del dev macsec0
+	ip -n "$NS" link set dev macsec0 up
+	check_err $? "failed to bring macsec0 up"
+
+	ip -n "$NS" link add link macsec0 name vlan10 type vlan id 10
+	check_err $? "failed to create vlan10"
+	defer ip -n "$NS" link del dev vlan10
+	ip -n "$NS" link set dev vlan10 up
+	check_err $? "failed to bring vlan10 up"
+}
+
+mtu_get()
+{
+	ip -n "$NS" link show dev "$1" | sed -n 's/.* mtu \([0-9]*\).*/\1/p'
+}
+
+mtu_is()
+{
+	local dev=$1; shift
+	local mtu=$1; shift
+
+	[[ $(mtu_get "$dev") == "$mtu" ]]
+}
+
+mtu_shrink()
+{
+	local overhead macsec_mtu expected
+
+	RET=0
+	create_stack
+
+	overhead=$((1500 - $(mtu_get macsec0)))
+	ip -n "$NS" link set dev lower0 mtu 1400
+	check_err $? "failed to shrink lower0"
+
+	# Derive the target from the intended macsec MTU and wait for it, so
+	# a failed shrink cannot alias vlan10's initial MTU and pass trivially.
+	macsec_mtu=$((1400 - overhead))
+	busywait "$BUSYWAIT_TIMEOUT" mtu_is macsec0 "$macsec_mtu"
+	check_err $? "macsec0 mtu $(mtu_get macsec0), expected $macsec_mtu"
+
+	expected=$((macsec_mtu - 4))
+	busywait "$BUSYWAIT_TIMEOUT" mtu_is vlan10 "$expected"
+	check_err $? "vlan10 mtu $(mtu_get vlan10), expected $expected"
+
+	log_test "VLAN MTU clamped on lower device MTU shrink"
+}
+
+mtu_shrink_below_vlan_hlen()
+{
+	local overhead before vlan_mtu
+
+	RET=0
+	create_stack
+
+	# Shrink the lower device until the macsec MTU is below VLAN_HLEN:
+	# no room is left for the VLAN header and there is no meaningful
+	# clamp target, so the VLAN MTU must be left alone. Without the fix
+	# the limit subtraction underflows and the VLAN MTU is clamped to
+	# the macsec MTU instead.
+	before=$(mtu_get vlan10)
+	overhead=$((1500 - $(mtu_get macsec0)))
+	ip -n "$NS" link set dev lower0 mtu $((overhead + 2))
+	check_err $? "failed to shrink lower0"
+	busywait "$BUSYWAIT_TIMEOUT" mtu_is macsec0 2
+	check_err $? "macsec0 mtu $(mtu_get macsec0), expected 2"
+
+	# vlan10's clamp runs in deferred work, enqueued when macsec0 dropped
+	# to 2. The global work list is processed in enqueue order, so clamp
+	# an independent dummy+VLAN pair enqueued after vlan10 and wait for
+	# it: once vlan30 reaches its target, vlan10's work has already run
+	# and the unchanged-MTU check below cannot race it.
+	ip -n "$NS" link add name lower1 type dummy
+	check_err $? "failed to create lower1"
+	defer ip -n "$NS" link del dev lower1
+	ip -n "$NS" link set dev lower1 up mtu 1500
+	check_err $? "failed to bring lower1 up"
+	ip -n "$NS" link add link lower1 name vlan30 type vlan id 30
+	check_err $? "failed to create vlan30"
+	defer ip -n "$NS" link del dev vlan30
+	ip -n "$NS" link set dev vlan30 up
+	check_err $? "failed to bring vlan30 up"
+	ip -n "$NS" link set dev lower1 mtu 1400
+	check_err $? "failed to shrink lower1"
+	busywait "$BUSYWAIT_TIMEOUT" mtu_is vlan30 1400
+	check_err $? "vlan30 mtu $(mtu_get vlan30), expected 1400"
+
+	vlan_mtu=$(mtu_get vlan10)
+	((vlan_mtu == before))
+	check_err $? "vlan10 mtu $vlan_mtu, expected unchanged $before"
+
+	log_test "VLAN MTU unchanged when macsec MTU below VLAN header size"
+}
+
+mtu_limit_no_wrap()
+{
+	local vlan_mtu
+
+	RET=0
+	create_stack
+
+	# macsec accepts MTUs below VLAN_HLEN (min_mtu is 0). The VLAN limit
+	# must saturate at 0 instead of wrapping around, both for manual MTU
+	# changes and at creation time.
+	ip -n "$NS" link set dev macsec0 mtu 2
+	check_err $? "failed to set macsec0 mtu 2"
+	busywait "$BUSYWAIT_TIMEOUT" mtu_is macsec0 2
+	check_err $? "macsec0 mtu $(mtu_get macsec0), expected 2"
+
+	! ip -n "$NS" link set dev vlan10 mtu 9000 2>/dev/null
+	check_err $? "vlan10 mtu 9000 accepted, expected rejection"
+
+	ip -n "$NS" link add link macsec0 name vlan20 type vlan id 20
+	check_err $? "failed to create vlan20"
+	defer ip -n "$NS" link del dev vlan20
+	vlan_mtu=$(mtu_get vlan20)
+
+	((vlan_mtu == 0))
+	check_err $? "vlan20 mtu $vlan_mtu, expected 0"
+
+	log_test "VLAN MTU limit saturates when macsec MTU below VLAN header size"
+}
+
+mtu_shrink_to_zero()
+{
+	RET=0
+
+	ip -n "$NS" link add name lower1 type dummy
+	check_err $? "failed to create lower1"
+	defer ip -n "$NS" link del dev lower1
+	ip -n "$NS" link set dev lower1 up mtu 1500
+	check_err $? "failed to bring lower1 up"
+
+	ip -n "$NS" link add link lower1 name vlan30 type vlan id 30
+	check_err $? "failed to create vlan30"
+	defer ip -n "$NS" link del dev vlan30
+	ip -n "$NS" link set dev vlan30 up
+	check_err $? "failed to bring vlan30 up"
+
+	# A lower device that does not reduce the VLAN MTU can legitimately
+	# reach MTU 0; the VLAN must still follow it down to 0.
+	ip -n "$NS" link set dev lower1 mtu 0
+	check_err $? "failed to set lower1 mtu 0"
+
+	busywait "$BUSYWAIT_TIMEOUT" mtu_is vlan30 0
+	check_err $? "vlan30 mtu $(mtu_get vlan30), expected 0"
+
+	log_test "VLAN MTU clamped to zero over non-macsec lower device"
+}
+
+trap defer_scopes_cleanup EXIT
+setup_prepare
+tests_run
+
+exit "$EXIT_STATUS"
-- 
2.25.1

