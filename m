Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597455;
	b=qoSUPWhHGD1sRt/lmHvVIO2OaXADrjI6b2Vd//vFtLR84L1IGi9lH0WHyqPU4ywgzDme
	 PsDmuT5GKWM4DShaKEgAHXepR601Cv+uCcQomW/8zBA3+VDGT5JmUn3BKhd+MOGCVABhX
	 9j/wPU5pZJ9eWJ9SrakgtkaZdyQZiqcg8CKe4apdU3yb/jVtMr6oVPRLPlJcvoY4cm9wG
	 2fszE5dolic/coB8QvrOvG+/BU1HJS1Zy1injD2DvW8FFn2mc6RTfOBCmO5j93EiOzMCW
	 5gZbJQHy08czm43kVY/+i4i2lFto6KGmjD+Pvo9JfMxdTVPeWv4NTwZtjlp+CD189PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597455;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=kePrHxSu3rHs2lnr6d/UW3tnw4U4/emBI36RtqNeMi4=;
	b=0Q6vyd3Otz0GAWlJ7A7/+ciFLWKwzxFQA8BxBYwFbQO0F0/UyOFqwTy18ZUvvhcQIIVn
	 v87+OlZO5ge+o672r1GiIVBN8P7mJ5a5ndyhZGh9X/mO7OZXvaHH8/uWLvBdDzDoI8aUG
	 vI5DWtw4iTy4STOa+X5tT7C4aVOCoMh+HZfM4rwHSIzyST6DiJ83JPF1M0DWm6w3qvcrY
	 P7CKLoQ53dx3usVrEVSvdCNqh4rRMwmYdOfhY+ZrsdAPlKz6m5vMdwd+y9EMUNJVZZGVo
	 0lYsm9FQpHJ/f7+Z+YNJqHwfQO/94T/qihccwzRqRnWo4xF2KBYJMjM0KEEgczvFmKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hXpoUsez;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857FC606A68E;
	Fri, 18 Dec 2026 12:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 857FC606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hXpoUsez
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ke
	PrHxSu3rHs2lnr6d/UW3tnw4U4/emBI36RtqNeMi4=; b=hXpoUsezpQNe7y5Mw8
	86xIYLqt9289KF9xewZZst1705z/HddZAIHhahUyV6gPMK5ksyCy/trNG4Q9sikK
	sVNzqQJEka+giv63djMsCYbrxQJeuJ45IMWU19VaIZ9FVpayO5oNKgUzCLPVsskX
	JKv8EesyrW98cjS/t4ck67DJE=
Received: from DESKTOP-0ABENPP.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDHD7S_KCVrHZ8SMg--.6186S3;
	Fri, 18 Dec 2026 20:36:26 +0800 (CST)
From: cheng-zhongliang <codelogic@163.com>
To: netdev@vger.kernel.org
Cc: bridge@lists.linux.dev,
	cheng-zhongliang <codelogic@163.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net 2/2] selftests: forwarding: test FDB sharing for an existing VLAN
Date: Fri, 18 Dec 2026 20:36:12 +0800
Message-ID: <20261218123613.12752-2-codelogic@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218123613.12752-1-codelogic@163.com>
References: <20261218123613.12752-1-codelogic@163.com>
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
X-CM-TRANSID:QCgvCgDHD7S_KCVrHZ8SMg--.6186S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7uw1DWw45GFWUCFykAFy7Wrg_yoW8ArWkpF
	WIg3Z8JrW8X3W7Xan3Jrsavr4rZw4kJa1FvrnrX34vyr45XFn2vw4DKF12yrnruFZaqFWS
	vr9293WkGF15Aa7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zNiifUUUUUU=
X-CM-SenderInfo: pfrgvzprjluqqrwthudrp/xtbDAQpgQGslKMp-WQAA3h

Enable fdb_local_vlan_0 on a VLAN-aware bridge with an explicit MAC
address. Add a VLAN to a port before adding it to the bridge itself.
Check that the local FDB entry for the bridge MAC is present on VLAN 0
and absent on the configured VLAN.

The test failed on the original kernel due to an extra VLAN 2 entry
and passed with the fix.

Signed-off-by: cheng-zhongliang <codelogic@163.com>
---
 .../net/forwarding/bridge_fdb_local_vlan_0.sh | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/tools/testing/selftests/net/forwarding/bridge_fdb_local_vlan_0.sh b/tools/testing/selftests/net/forwarding/bridge_fdb_local_vlan_0.sh
index 694de8ba9..151cdcbbc 100755
--- a/tools/testing/selftests/net/forwarding/bridge_fdb_local_vlan_0.sh
+++ b/tools/testing/selftests/net/forwarding/bridge_fdb_local_vlan_0.sh
@@ -27,6 +27,7 @@ ALL_TESTS="
 	test_d_sharing
 	test_q_no_sharing
 	test_q_sharing
+	test_q_sharing_existing_vlan
 	test_addr_set
 "
 
@@ -366,6 +367,27 @@ test_q_sharing()
 	do_test_sharing 1
 }
 
+test_q_sharing_existing_vlan()
+{
+	in_defer_scope check_fdb_local_vlan_0_support || return
+
+	RET=0
+
+	adf_ip_link_add br address "$bMAC" type bridge vlan_filtering 1 \
+		vlan_default_pvid 0 fdb_local_vlan_0 1 &&
+		adf_ip_link_set_master "$swp1" br &&
+		adf_bridge_vlan_add dev "$swp1" vid 2 &&
+		adf_bridge_vlan_add dev br vid 2 self
+	check_err $? "Failed to configure bridge and VLAN 2"
+
+	if ((RET == 0)); then
+		check_mac_presence 0 br 0
+		check_mac_presence 1 br 2
+	fi
+
+	log_test "802.1q, FDB sharing when adding an existing VLAN"
+}
+
 adf_addr_set_bridge_create()
 {
 	adf_ip_link_add br up type bridge vlan_filtering 0
-- 
2.43.0

