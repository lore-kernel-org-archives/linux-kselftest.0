Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106591;
	b=p0tRy6xyNYfct6ZFXSGq0/rpbtSABGlUFBaAPeu2Df4MwoVBZXk/DYyVkBf2zFlmRWnU
	 kUsmmAYQgbTbUzs+AqKUet73pooM7/DVhcj/1jNMCXX01uVfhQ55VrsVAmphd4VuBO2l8
	 rS46hsSfUQNnPUK7q8bfS+ejNyAT2MjZIMWE2gj5uFt1tYGaKSR7L6TfTM2ks/58GFNvY
	 qFZlrTf1u5TIF52bMHi7qWQk8qrLpfcUeTFFQVjN1EFVL3aPJQdmLE5QZJe5DtbDUG1Ta
	 zdM2snAlEq3Z+caOk6No9Y3EmetVuRZpbD5Vdu10KU2HmX+ylqOvX0z/56YNbiz796w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106591;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=UwPGexQ6wfGeqFW+ocS9nGn7dRgH9RJEuiGwB+SD6TI=;
	b=JA0/+iMWaZV4NY0sdUv4oqZrsYshSeSFRuF57PjCui69YXJX3vlvfWAfPRJXlnHWCj4A
	 JGpKMNXqwP6UfN53VzVhCjVfBneVKXlvFQGJGxjGITyQKM9WeZP/+tq2msnP+Vj7pAgL4
	 yKK3WyAkyGCQ05T9Q6zqz1X1axIWms3juTReXMB/aX+3P21f0rz8b0Y68z9FjxNe1Mv/E
	 wO2ixoU4IfcmR2eYgj0fIeYTjHX8/t3hBxJSN5j20FC8DzfZ3AuuycurWbWxo6Fp3+OcD
	 ABJIfolmalShLXEtrc+pTCakNJAYE+CFvv9eSzM/0BlHXcgvRVg2DfHqfZBRkpd0MJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="V2xbS8n/";
	arc=none smtp.remote-ip=95.215.58.145
Received: from mta1.migadu.com (out-145.mta1.migadu.com [95.215.58.145])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F40606A338
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 06:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0F40606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=V2xbS8n/
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4RtW805D4h/8c4ttC8MvTYJM1XZ8sn6TujANJN4Kh3s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796106588; v=1; x=1796711388;
 b=V2xbS8n/AIkWAFQKonGZYAeULk9OiYNwurGEwxes2uz1APwpxIwFowVWWJC/SBM9SODxkEl4
 Mo8i13Hxflw8IX5J7/FL2q7a5Xvu+4kEJ6Jk5DSZNpH+0VZyfNRDSFYj4uTHI07xnHVGECjbwp7
 Pi7FXj2/1FG/Pgph2YQHacy4=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 69820afaf9a9f04d;
	Tue, 01 Dec 2026 06:29:48 +0000
X-Mizu-Trace-ID: 69820afaf9a9f04d
X-Migadu-Flow: FLOW_OUT
From: Hangbin Liu <hangbin.liu@linux.dev>
Date: Tue, 01 Dec 2026 14:29:17 +0800
Subject: [PATCH net v2 2/3] bonding: update slave array on link change for
 broadcast mode
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-bond_broadcast_updelay-v2-2-969e1844f2c4@kylinos.cn>
References: <20261201-bond_broadcast_updelay-v2-0-969e1844f2c4@kylinos.cn>
In-Reply-To: <20261201-bond_broadcast_updelay-v2-0-969e1844f2c4@kylinos.cn>
To: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Tonghao Zhang <tonghao@bamaicloud.com>, 
 Nikolay Aleksandrov <razor@blackwall.org>, Shuah Khan <shuah@kernel.org>
Cc: "jiangjiehua (A)" <jiangjiehua1@huawei.com>, 
 Hangbin Liu <hangbin.liu@linux.dev>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Hangbin Liu <hangbin.liu@linux.dev>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

From: Hangbin Liu <liuhangbin@kylinos.cn>

The MII monitor uses the usable-slave array to decide whether to
bypass updelay. When no slave can transmit, the first recovering
slave should become usable without waiting for updelay (bonding.rst
section 13.1 paragraph 4). When another slave can still transmit,
the recovering slave should wait.

In broadcast mode, the array is rebuilt when a slave is added or
removed, but not when its link state changes. A stale empty array can
make a recovering slave bypass updelay while another slave is still
forwarding. A stale nonempty array can make the first recovering
slave wait even though no slave can transmit.

Rebuild the arrays upon MII link-state changes. The ARP monitor
`bond_loadbalance_arp_mon` also needs to be updated, since the bonding
monitor mode may be changed at runtime. Apply the same logic in
`bond_open()` and `bond_slave_netdev_event()`.

This relies on the preceding revert of commit 45fc134bcfad ("bonding: do
not set usable_slaves for broadcast mode") to publish the refreshed
usable-slave array.

Fixes: e0caeb24f538 ("net: bonding: update the slave array for broadcast mode")
Cc: stable@vger.kernel.org
Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
---

For Sashiko:

When the bond mode switch from balance-xor to balance-rr, or broadcast
to balance-rr, the published usable_slaves is not changed. This is
issue for balance-rr and will be addressed in another patch.
---
 drivers/net/bonding/bond_main.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index d6675e87d06b..a8c79fa9f5bf 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -2780,6 +2780,7 @@ static void bond_miimon_link_change(struct bonding *bond,
 		bond_alb_handle_link_change(bond, slave, link);
 		break;
 	case BOND_MODE_XOR:
+	case BOND_MODE_BROADCAST:
 		bond_update_slave_arr(bond, NULL);
 		break;
 	}
@@ -3588,7 +3589,8 @@ static void bond_loadbalance_arp_mon(struct bonding *bond)
 
 		if (slave_state_changed) {
 			bond_slave_state_change(bond);
-			if (BOND_MODE(bond) == BOND_MODE_XOR)
+			if (BOND_MODE(bond) == BOND_MODE_XOR ||
+			    BOND_MODE(bond) == BOND_MODE_BROADCAST)
 				bond_update_slave_arr(bond, NULL);
 		}
 		if (do_failover) {
@@ -4010,7 +4012,8 @@ static int bond_slave_netdev_event(unsigned long event,
 		 * events. If these (miimon/arpmon) parameters are configured
 		 * then array gets refreshed twice and that should be fine!
 		 */
-		if (bond_mode_can_use_xmit_hash(bond))
+		if (bond_mode_can_use_xmit_hash(bond) ||
+		    BOND_MODE(bond) == BOND_MODE_BROADCAST)
 			bond_update_slave_arr(bond, NULL);
 		break;
 	case NETDEV_CHANGEMTU:
@@ -4411,7 +4414,8 @@ static int bond_open(struct net_device *bond_dev)
 			static_branch_inc(&bond_bcast_neigh_enabled);
 	}
 
-	if (bond_mode_can_use_xmit_hash(bond))
+	if (bond_mode_can_use_xmit_hash(bond) ||
+	    BOND_MODE(bond) == BOND_MODE_BROADCAST)
 		bond_update_slave_arr(bond, NULL);
 
 	return 0;

-- 
2.56.0

