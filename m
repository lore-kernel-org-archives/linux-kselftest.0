Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192697;
	b=rdDxOovtV1PmjG9xko8uyjwLDnHAsbVGmGbUzZ57rpmgoie7+rbMCVPCisbwIgD14kTl
	 SPssePweORyYCn1Ba/KZwZ+XaWGDB7VaZhkI5k3SRdLaOGhIY2XBbF8tOu9/8xFvjaOx2
	 69s4TuS2Aps8nfM7/3lT/I2O8J61UCv+b+tKTHIulhQdgW/T8Bj7IR6kS1YEXR1nFSK+n
	 +7oLOnkpQjkjjnlHnyUmXOZ6QwLHoZxRH8AC3/QlhR5jwoDUUsJx6ldevi6KmOP5X1fKZ
	 u7X/g3mGJw7tKIAAGRTZs/5msAKzvmRSySeTOhkgGmGtxPRqodAWIejFau4WZXPhQAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192697;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=dQ+8+GcNDkIMhsg+Z4dk/ZNDfvbmqVQl223MBnFLVh0=;
	b=mtp+Y/mXFNfAIPaUv5fCO33ZiibORtMy7q1kNJDENjwRyqfcMQwPlZaAQ7P72ZoHHQXw
	 gGO0J/DerlIJ7vjw51bY267HKsxlcMCpjnNeRzvEuS5fX1GqPBLdob7bIHO8iwO6vITUA
	 RdAyULZqkH5fpUGQ/PCWsB9dACTorNqYfM7DxQoRkWiLuQYZ87WF6yYvYosY4os2po1Ir
	 fZF6VWi4ayBvont57Qou4MRTc2ueIdSQ/9nbZUaPsM4Y7NnPbK4pMTwNw1Q40Nph2IhF1
	 0j+zRO6v30A6w6hcKCO8SKuyyWQZ69uPnYTpBQPeHrk0l+QMgrAuw+bweWiLfb8FtLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=heyKsAE7;
	arc=none smtp.remote-ip=117.135.210.7
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3185D606A31A;
	Fri, 25 Dec 2026 09:58:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3185D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=heyKsAE7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=dQ
	+8+GcNDkIMhsg+Z4dk/ZNDfvbmqVQl223MBnFLVh0=; b=heyKsAE7oD6b7uZ0qk
	9s0r9f8w1kg6t+2/9/LEhuESO5zYtwbUVZatS/BmH6UBZHq72Wu9/n4Sr653llqU
	IMEhKBwhF4bfSJYQj3ZyM90//r9UqDhSYWecB5a7Zz0FEnF+bhKJg8x6bV3gAxs5
	6YdBmfdgwv9c9YolyyuLmTTTM=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3X63ePS5rMwWxCg--.17277S5;
	Fri, 25 Dec 2026 17:56:52 +0800 (CST)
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
Subject: [PATCH net v3 3/3] selftests: net: add VLAN over macsec MTU test
Date: Fri, 25 Dec 2026 17:56:44 +0800
Message-Id: <20261225095644.186852-4-xiaolinkui@126.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225095644.186852-1-xiaolinkui@126.com>
References: <20261225095644.186852-1-xiaolinkui@126.com>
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
X-CM-TRANSID:_____wD3X63ePS5rMwWxCg--.17277S5
X-Coremail-Antispam: 1Uf129KBjvJXoW3XFy8Gr13Wr4rWF4rGr1rWFg_yoW3Wr1fpa
	4vqa43KFs7GF1Sgrn2yF18uF1rWr4kXF1UtrnagF98A3W5Xr9rGrZxCFy8Gry7KwnYga1r
	XF97uFyDGw48WaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jjksgUUUUU=
X-CM-SenderInfo: p0ld0z5lqn3xa6rslhhfrp/xtbBqATuxWsuPeSdgAAA3G

From: Linkui Xiao <xiaolinkui@kylinos.cn>

Add a test for the VLAN MTU limit and its propagation over macsec, with
four cases:

 - mtu_shrink: shrinking the underlying device MTU must clamp the VLAN
   MTU to macsec_mtu - 4. Without the fix the clamp target is rejected
   by vlan_dev_change_mtu() with -ERANGE and the VLAN keeps its old
   MTU. Fails without the propagation fix.

 - mtu_shrink_below_vlan_hlen: when the macsec MTU drops below
   VLAN_HLEN the saturated limit is 0 and the VLAN MTU must be clamped
   to 0, matching what a VLAN created over such a macsec device gets.
   Fails without the propagation fix.

 - mtu_limit_no_wrap: with the macsec MTU below VLAN_HLEN, an oversized
   manual VLAN MTU change must be rejected and a newly created VLAN
   must get MTU 0 instead of a wrapped-around value. Fails without the
   saturation fix.

 - mtu_shrink_to_zero: a non-macsec lower device reaching MTU 0 must
   still clamp its VLANs to 0. This guards the existing behavior for
   lower devices that do not reduce the VLAN MTU; it passes before the
   series.

The clamp runs in deferred work, so each case busywaits for its target
value rather than using a fixed sleep. Setup commands and intermediate
state are checked with check_err so a failed setup cannot alias the
expected result.

The test reports SKIP when dummy, macsec or 8021q support is missing.

This test was written with the help of an AI coding assistant.
The three bug-detecting cases were confirmed to fail on an unpatched
kernel, and the zero-clamp case passes there.

Signed-off-by: Linkui Xiao <xiaolinkui@kylinos.cn>
---
 tools/testing/selftests/net/Makefile          |   1 +
 .../testing/selftests/net/vlan_macsec_mtu.sh  | 176 ++++++++++++++++++
 2 files changed, 177 insertions(+)
 create mode 100755 tools/testing/selftests/net/vlan_macsec_mtu.sh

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
index 000000000000..42f83b9a84f6
--- /dev/null
+++ b/tools/testing/selftests/net/vlan_macsec_mtu.sh
@@ -0,0 +1,176 @@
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
+	local overhead
+
+	RET=0
+	create_stack
+
+	# Shrink the lower device until the macsec MTU is below VLAN_HLEN:
+	# the saturated limit is 0 and the VLAN MTU must follow it, matching
+	# the MTU a newly created VLAN gets over such a macsec device.
+	# Without the fix the VLAN keeps its old MTU.
+	overhead=$((1500 - $(mtu_get macsec0)))
+	ip -n "$NS" link set dev lower0 mtu $((overhead + 2))
+	check_err $? "failed to shrink lower0"
+	busywait "$BUSYWAIT_TIMEOUT" mtu_is macsec0 2
+	check_err $? "macsec0 mtu $(mtu_get macsec0), expected 2"
+
+	busywait "$BUSYWAIT_TIMEOUT" mtu_is vlan10 0
+	check_err $? "vlan10 mtu $(mtu_get vlan10), expected 0"
+
+	log_test "VLAN MTU clamped to zero when macsec MTU below VLAN header size"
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

