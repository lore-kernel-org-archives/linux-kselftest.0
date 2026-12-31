Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708998;
	b=4haXQber8hJHi1XleD8Uz+0XIeEkohspsiQQ4XlvhnClpqg1LwglYIxXWIRw3yEawzWv
	 Mb/u6cGDctGIVY+9BiQRc4coVvzK3fI9x/cz2Sva5ByYQvvrjXFny+CfOV9MRsxujBroi
	 rcteWxA3ZSotl7mqvkaBZn0GiujHj1ypq3uMhbnASjN6s0GHl+KyUmOT1u5wPQYGh7HID
	 Clj5Z5UPaaRYGxagJ0RJN346jSWFlVRoaqHj0R4KIgyd8CD+4DyX7CyM9Dq9rP959zgmZ
	 JK6q+G+jgzJcxRX6zk6cdew0p9fCsN5bUys5uxQlSF04Ilf2/j6Rge7sh4ldiBPIf0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708998;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=PtNMWaQPafQkh38OI9GCYc+cdR27VbdsEKPf+YQjbEo=;
	b=dkhC/GgzhYCWBkRtwMk+COV2g20LngahJ5iaH1RIkinDW4dNekfxjKybsLgItoM9IeeV
	 pfMnbnJdtq3FRuBCj6gdJwSQfPzH8AsmszmGUNccqRvJ0WRgNn9E/0bak2U+h8kbds9YB
	 r5BsX+cp/XWuRzjxHumT0snw6o05c2OcXlUeC3dEiuprbGEisBTZwByBGLpAGVsb0mncK
	 OSOVJqN8S72N6aG6ALKi92zgCSp8itezmfK8ulCaNZHL9zA6RW6MLktW/sxa06lEs47ds
	 h/sufFu318IoMQCdA2BYZth62wY625uVEQdWiLP/Im0cBjaMX6nlXhuTp+Pq+KErgFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=Gl7PuraA;
	arc=none smtp.remote-ip=117.135.210.6
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38760606A683;
	Thu, 31 Dec 2026 09:23:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38760606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=Gl7PuraA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Pt
	NMWaQPafQkh38OI9GCYc+cdR27VbdsEKPf+YQjbEo=; b=Gl7PuraAENFQQnjRA8
	eBIUFvvGhF5xUjiyWGWnVQg3TgFy6Km4wSG16FkQUuxJfDyDKqrdr5xeGt3nuYIh
	t6fdGtuOLEs4W+oFHwvT7e0UOh7pOMgoorxraceJ0TD+Vh4sinTojifnaWV70srM
	JGyOsOlUwn2SP98nG2PKChVZY=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3LwDQHjZrjO_PFw--.55515S5;
	Thu, 31 Dec 2026 17:22:30 +0800 (CST)
From: Linkui Xiao <xiaolinkui@126.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	shuah@kernel.org,
	sd@queasysnail.net,
	horms@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	xiaolinkui@kylinos.cn
Subject: [PATCH net v4 3/3] selftests: net: add VLAN over macsec MTU test
Date: Thu, 31 Dec 2026 17:22:20 +0800
Message-Id: <20261231092220.3157792-4-xiaolinkui@126.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261231092220.3157792-1-xiaolinkui@126.com>
References: <20261231092220.3157792-1-xiaolinkui@126.com>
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
X-CM-TRANSID:_____wD3LwDQHjZrjO_PFw--.55515S5
X-Coremail-Antispam: 1Uf129KBjvJXoWfJw4xGrWUuF1fWry7JFW5KFg_yoWkGF1Upa
	4kta43KFsFkFyfKrnFkF18uF1rWr4DJF18trna9r98A3W5Wry2krZxCFyxGry7Kwn5Wa1r
	XFZ7uFyDGa1xGaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jjwZ7UUUUU=
X-CM-SenderInfo: p0ld0z5lqn3xa6rslhhfrp/xtbBlRYl+2s2Hta4vQAA3N

From: Linkui Xiao <xiaolinkui@kylinos.cn>

Add a test for the VLAN MTU limit and its propagation over macsec, with
five cases:

 - mtu_shrink: shrinking the underlying device MTU must clamp the VLAN
   MTU to macsec_mtu - 4. Without the fix the clamp target is rejected
   by vlan_dev_change_mtu() with -ERANGE and the VLAN keeps its old
   MTU. Fails without the propagation fix.

 - mtu_shrink_small: shrinking the underlying device MTU by exactly
   VLAN_HLEN leaves the VLAN MTU equal to the macsec MTU, so the
   propagation must be scheduled against the reduced limit rather
   than the raw lower device MTU. Fails without the propagation fix,
   including a kernel that only converts the clamp target in
   vlan_dev_work() but not the scheduling condition.

 - mtu_shrink_below_vlan_hlen: when the macsec MTU drops below
   VLAN_HLEN the saturated limit is 0 and the VLAN MTU must be clamped
   to 0, matching what a VLAN created over such a macsec device gets.
   Fails without the propagation fix.

 - mtu_limit_no_wrap: with the macsec MTU below VLAN_HLEN, oversized
   and boundary (MTU 1) manual VLAN MTU changes must be rejected and a
   newly created VLAN must get MTU 0 instead of a wrapped-around
   value. Fails without the saturation fix.

 - mtu_shrink_to_zero: a non-macsec lower device reaching MTU 0 must
   still clamp its VLANs to 0. This guards the existing behavior for
   lower devices that do not reduce the VLAN MTU; it passes before the
   series.

The clamp runs in deferred work, so each case busywaits for its target
value rather than using a fixed sleep. Setup commands and intermediate
state are checked with check_err; the cases that derive the macsec
overhead from a live MTU read bail out through log_test when
create_stack fails, so a failed setup is reported as a failure instead
of aborting the test list with an arithmetic error. MTU comparisons use
string equality so an empty lookup cannot pass as MTU 0.

setup_ns() failure exits with the skip status directly, and the
prerequisite probe creates its VLAN on the dummy device so a regression
in VLAN-over-macsec stacking is reported by the checked create_stack()
rather than masked as a missing-feature skip.

The test reports SKIP when dummy, macsec or 8021q support is missing.

This test was written with the help of an AI coding assistant.
The bug-detecting cases were confirmed to fail on an unpatched
kernel, and the zero-clamp case passes there.

Signed-off-by: Linkui Xiao <xiaolinkui@kylinos.cn>
---
 tools/testing/selftests/net/Makefile          |   1 +
 .../testing/selftests/net/vlan_macsec_mtu.sh  | 215 ++++++++++++++++++
 2 files changed, 216 insertions(+)
 create mode 100755 tools/testing/selftests/net/vlan_macsec_mtu.sh

Test output on v7.4-rc6 (x86_64 VMware VM).

With only this patch applied (i.e. without the fix), exit status 1:

TEST: VLAN MTU clamped on lower device MTU shrink                   [FAIL]
	vlan10 mtu 1464, expected 1364
TEST: VLAN MTU clamped on small lower device MTU shrink             [FAIL]
	vlan10 mtu 1464, expected 1460
TEST: VLAN MTU clamped to zero when macsec MTU below VLAN header size   [FAIL]
	vlan10 mtu 2, expected 0
TEST: VLAN MTU limit saturates when macsec MTU below VLAN header size   [FAIL]
	vlan10 mtu 9000 accepted, expected rejection
TEST: VLAN MTU clamped to zero over non-macsec lower device         [ OK ]

With the full series applied, exit status 0:

TEST: VLAN MTU clamped on lower device MTU shrink                   [ OK ]
TEST: VLAN MTU clamped on small lower device MTU shrink             [ OK ]
TEST: VLAN MTU clamped to zero when macsec MTU below VLAN header size   [ OK ]
TEST: VLAN MTU limit saturates when macsec MTU below VLAN header size   [ OK ]
TEST: VLAN MTU clamped to zero over non-macsec lower device         [ OK ]

Sabotaging macsec0 creation (an ip wrapper failing the macsec link
add) makes the four macsec cases report "failed to create macsec0"
and FAIL with exit status 1, while mtu_shrink_to_zero still passes:
a failed setup no longer aborts the run with an arithmetic error or
report a false PASS.

diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 875ce04438149..ec8414a68b923 100644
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
index 0000000000000..9900540ef4a28
--- /dev/null
+++ b/tools/testing/selftests/net/vlan_macsec_mtu.sh
@@ -0,0 +1,215 @@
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
+	mtu_shrink_small
+	mtu_shrink_below_vlan_hlen
+	mtu_limit_no_wrap
+	mtu_shrink_to_zero
+"
+
+setup_prepare()
+{
+	setup_ns NS || exit $?
+	defer cleanup_all_ns
+
+	if ! ip -n "$NS" link add name probe0 type dummy 2>/dev/null ||
+	   ! ip -n "$NS" link add link probe0 name probe1 type macsec \
+		encrypt off 2>/dev/null ||
+	   ! ip -n "$NS" link add link probe0 name probe2 type vlan id 1 \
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
+
+	return "$RET"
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
+	create_stack || {
+		log_test "VLAN MTU clamped on lower device MTU shrink"
+		return
+	}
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
+mtu_shrink_small()
+{
+	local overhead macsec_mtu expected
+
+	RET=0
+	create_stack || {
+		log_test "VLAN MTU clamped on small lower device MTU shrink"
+		return
+	}
+
+	# A shrink by exactly VLAN_HLEN leaves the VLAN MTU equal to the
+	# macsec MTU, so the propagation must be scheduled against the
+	# reduced limit, not the raw lower device MTU.
+	overhead=$((1500 - $(mtu_get macsec0)))
+	ip -n "$NS" link set dev lower0 mtu 1496
+	check_err $? "failed to shrink lower0"
+
+	macsec_mtu=$((1496 - overhead))
+	busywait "$BUSYWAIT_TIMEOUT" mtu_is macsec0 "$macsec_mtu"
+	check_err $? "macsec0 mtu $(mtu_get macsec0), expected $macsec_mtu"
+
+	expected=$((macsec_mtu - 4))
+	busywait "$BUSYWAIT_TIMEOUT" mtu_is vlan10 "$expected"
+	check_err $? "vlan10 mtu $(mtu_get vlan10), expected $expected"
+
+	log_test "VLAN MTU clamped on small lower device MTU shrink"
+}
+
+mtu_shrink_below_vlan_hlen()
+{
+	local overhead
+
+	RET=0
+	create_stack || {
+		log_test "VLAN MTU clamped to zero when macsec MTU below VLAN header size"
+		return
+	}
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
+	# MTU 1 pins the limit at 0: it would be accepted both by a wrapped
+	# limit and by a limit that forgot the VLAN_HLEN reduction.
+	! ip -n "$NS" link set dev vlan10 mtu 1 2>/dev/null
+	check_err $? "vlan10 mtu 1 accepted, expected rejection"
+
+	ip -n "$NS" link add link macsec0 name vlan20 type vlan id 20
+	check_err $? "failed to create vlan20"
+	defer ip -n "$NS" link del dev vlan20
+
+	mtu_is vlan20 0
+	check_err $? "vlan20 mtu $(mtu_get vlan20), expected 0"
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

