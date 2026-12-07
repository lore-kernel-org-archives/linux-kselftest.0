Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631715;
	b=sC/UwAdi2pGf3JX0cy7lJeJ4oEZw8aTTm2u78A9evehECD55ZCUXxb/dK6hyjnYj1Sqo
	 jpRKlGbdXl7fuLJqzI2w84vSPbHcMU44ZwYmqdPK1EVcwNkdYK3FShYaJN6retoeuJ8IW
	 rbydU6k7XSViVyymds/h7jSfoVMwjl1Gmh3NYOvEc0TAYOOFSZdUWZs2BTH5VZN01S+UP
	 EAV+X/WJB+yRqka+oKdM7X2cPb6oCX3WNTn1PkyZx2EJiWlE4nRosYDt0z4eA41GOr9BM
	 +BfxAHvwHGmXSaYtkAFpuTri19sTV8mreJuirtVCRsYzXfYDA1eI/+GoKewjHx7HOVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631715;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ieKqK2NgCHClzV2IOiwIi5Y0Dl/ahPthc7P0+0B2YK0=;
	b=hMjlemnpR0SMeSkuUE/lZr8gsh0INd4raTH9ZwYmflmC42esWPpEuUyaibU9J7JXZFHz
	 /SDmQWImJIf5Savnb1O5vzjEV3+1ntZkukQl8UjxLEnslrUXbOYf/1Q5wv8h95aMvozbL
	 yQkAfjP4IyIOQW8/h0ZEwO6GMYpjzi5vEM+xBaJDVwOAhfb0L5U02iWM9M9lNmTzcGRsQ
	 cwJ0/fRd/qU5FE3YpmKhouYy3lEApdznofmPR0KllgeLVyJJE9gucVoj5HWLdWabwkl3e
	 aoTuYbl/49yCWdeUZvFFrBL7qbSnbCKBLg9dBXIYH9cse0P10TsRLAM+tciyxg7gYQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=fTfniPKU;
	arc=none smtp.remote-ip=117.135.210.9
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D92606A31F;
	Mon,  7 Dec 2026 08:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60D92606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=fTfniPKU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=ie
	KqK2NgCHClzV2IOiwIi5Y0Dl/ahPthc7P0+0B2YK0=; b=fTfniPKUzGPmA4QXrV
	4AiShCb3nNnCKR5oHCFL2Rh0CyS4mLVkOJVBUsMOaHqcrvtFOe+/tFTDTwWLonT/
	Wt3JDT197w9PcrUzjAh/jEcYrBBrFpaG3ekGRNdsURxOnk9Do1fE1wWWh8BuL0CW
	NfcSmhfpBEBxFKlLVWr/9zXEQ=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3f6xjbBZr8Q2FEA--.51195S4;
	Mon, 07 Dec 2026 16:20:56 +0800 (CST)
From: Linkui Xiao <xiaolinkui@126.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Linkui Xiao <xiaolinkui@kylinos.cn>
Subject: [PATCH net 2/2] selftests: net: add VLAN over macsec MTU test
Date: Mon,  7 Dec 2026 16:20:50 +0800
Message-Id: <20261207082050.1768398-3-xiaolinkui@126.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261207082050.1768398-1-xiaolinkui@126.com>
References: <20261207082050.1768398-1-xiaolinkui@126.com>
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
X-CM-TRANSID:_____wD3f6xjbBZr8Q2FEA--.51195S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxur4rAry7JFykCrWkXr15CFg_yoW7JrWDp3
	Wkta43KFs7KFySgr1Ikr4UGF4rXr4DXF18trnaqryqya90qr9rGrWSkFyxGry7GrsYgayr
	ZF97uF9rGa1xGaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UEQ6LUUUUU=
X-CM-SenderInfo: p0ld0z5lqn3xa6rslhhfrp/xtbBlQiVbGsWbGizCAAA3m

From: Linkui Xiao <xiaolinkui@kylinos.cn>

Add a test for the VLAN MTU clamp over macsec. Shrinking the underlying
device MTU must clamp the VLAN MTU to macsec_mtu - 4; the clamp runs in
a deferred work, so the test busywaits for the new value instead of
reading it immediately. The second case shrinks the macsec MTU below
VLAN_HLEN, where no meaningful clamp target exists and the VLAN MTU
must be left alone; it waits for the macsec MTU to settle and the
deferred work to run before checking the VLAN MTU is unchanged. Without
the fix the VLAN MTU is clamped to the macsec MTU, so both cases fail on
an unpatched kernel.

This test was written with the help of an AI coding agent (Codex CLI).
It reports SKIP when dummy, macsec or 8021q support is missing.

Tested on v7.4-rc1 with the fix applied in a VM:

  # ./vlan_macsec_mtu.sh
  TEST: VLAN MTU clamped on lower device MTU shrink [ OK ]
  TEST: VLAN MTU unchanged when macsec MTU below VLAN header size [ OK ]

Signed-off-by: Linkui Xiao <xiaolinkui@kylinos.cn>
---
 tools/testing/selftests/net/Makefile          |   1 +
 .../testing/selftests/net/vlan_macsec_mtu.sh  | 113 ++++++++++++++++++
 2 files changed, 114 insertions(+)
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
index 000000000000..8c27e7929732
--- /dev/null
+++ b/tools/testing/selftests/net/vlan_macsec_mtu.sh
@@ -0,0 +1,113 @@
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
+	defer ip -n "$NS" link del dev lower0
+	ip -n "$NS" link set dev lower0 up mtu 1500
+
+	ip -n "$NS" link add link lower0 name macsec0 type macsec encrypt off
+	defer ip -n "$NS" link del dev macsec0
+	ip -n "$NS" link set dev macsec0 up
+
+	ip -n "$NS" link add link macsec0 name vlan10 type vlan id 10
+	defer ip -n "$NS" link del dev vlan10
+	ip -n "$NS" link set dev vlan10 up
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
+	local macsec_mtu expected
+
+	RET=0
+	create_stack
+
+	ip -n "$NS" link set dev lower0 mtu 1400
+
+	macsec_mtu=$(mtu_get macsec0)
+	expected=$((macsec_mtu - 4))
+
+	busywait "$BUSYWAIT_TIMEOUT" mtu_is vlan10 "$expected"
+	check_err $? "vlan10 mtu $(mtu_get vlan10), expected $expected"
+
+	log_test "VLAN MTU clamped on lower device MTU shrink"
+}
+
+mtu_shrink_below_vlan_hlen()
+{
+	local overhead vlan_mtu before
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
+
+	# The clamp runs in deferred work. Wait for the macsec MTU to reach
+	# the sub-VLAN_HLEN target so the VLAN work has been scheduled, then
+	# give it a moment to run before checking the VLAN MTU was left alone.
+	busywait "$BUSYWAIT_TIMEOUT" mtu_is macsec0 2
+	sleep 0.5
+
+	vlan_mtu=$(mtu_get vlan10)
+
+	((vlan_mtu == before))
+	check_err $? "vlan10 mtu $vlan_mtu, expected unchanged $before"
+
+	log_test "VLAN MTU unchanged when macsec MTU below VLAN header size"
+}
+
+trap defer_scopes_cleanup EXIT
+setup_prepare
+tests_run
+
+exit "$EXIT_STATUS"
-- 
2.25.1

