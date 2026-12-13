Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.142.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179590;
	b=iBI1SbO3JPhbrI1Hd4PWCa0KOvcPLXDi+0frgUwWX+5e0ucJVlCFIczjjVqCe4Cm01Uu
	 yb/FC2qdpr3zLYpM/KBaKMfono3CjBwXBXi8Um8ts/av6sr89fMFJnsVfLUuVX6cl+Myq
	 5gBySxPBNHj0wkCIwWRxvodT+qGFag3TKmTo5OIiO/kZ/1YzoBUN2OYlxO330qL4vpiN4
	 AZz1oW0r1fl8puAnMl+odpEMSbdBvx4rTr//JXTgEgUAKNY99eMAUlX4gJzeYl5OvKcqI
	 /1bcuaB0OWi/nDpEQWEcYJk60S7p4l8hfoV+iVg+egncHKzrwaFh9S5rWaT7aWQX19g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179590;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Outbound-Client-TLS:
	 X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=hFp2+8N81RuI5linN9rjhrqUThsFMLD49QyO6Wy4WZk=;
	b=O7NMj6MFB27P6wADzeAsQ/0k5n/gYvH0JH4nvqvJakhVGnTGk8H3INReXXGSLEsjcRq+
	 FOt9rvMUhGNXouEGmsBvfOR9TY553DZxIvk2TSA7wgWSs6uzlSG4iDOJjI/ytA7PPAGmB
	 2bND/N6ZWcjTViPnmfb6NjVKt7/AbKk2dPh2aEdQjYCfkjX2OMJkmMalvhx+rV8kKeypO
	 N7bGNYUQ+m8GkynmEV6T0J/8G97r28+RAkOP5MJKKx6P95PQiQ5BayeEjHmfq83jlumji
	 o6fusV/HLlF7vBjnr2Rnkq/zuyHqT8EjlD1nkAy0RuxGfXRd93p9PCnLGRXde+fhVhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=KxjQ20z8;
	arc=none smtp.remote-ip=173.37.142.91
Received: from alln-iport-4.cisco.com (alln-iport-4.cisco.com [173.37.142.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 722CD606A684;
	Sun, 13 Dec 2026 16:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 722CD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=KxjQ20z8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=2602; q=dns/txt;
  s=iport01; t=1797179589; x=1798389189;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=hFp2+8N81RuI5linN9rjhrqUThsFMLD49QyO6Wy4WZk=;
  b=KxjQ20z8eKzoCdZB/aD9Sq+svAzXc/WtGes8hJkc3awNxsABNfmET47R
   zkQ0ISCAdYI/czMeCQEhRsP+T52QD+1lIxwgx9koziDWbpc4rqlxpZU+4
   ocP0ArrdZP0a5rqkjpXZA1iT2i2teSretdcQpuaMUkiBpkRNXImkMt2bL
   5H3rcW9S6tqoxYeLMLyP0DVAyIg+8tbYlC4Q+2vR2TqE/FD90BTNJcrhr
   bdKh1DoOC91i/3mrrtGzuP8t6QE4B3gTYY6sqbtY5UrS1i4OKZQdeouBZ
   dgqo+gc24FCd8k326xZS62ADyluwZGQ+IwIjJF9xTWRa6H0lGVOs6ZG7w
   g==;
X-CSE-ConnectionGUID: 4Ir+Zh7iSGGF6z48yguh/g==
X-CSE-MsgGUID: JDNh5X/WTUy57E9SC44KVg==
X-IPAS-Result: =?us-ascii?q?A0BGAgBHyB5r/5UQJK1SCB4BAQsSDIIFC4JXgVVDSYRZj?=
 =?us-ascii?q?1OCIZhKhWKBfg8BAQEPUQQBAYUFAo4kAiY0CQ4BAgQDAgMBAQEBAQEBAQEBA?=
 =?us-ascii?q?QEKAQEFAQEBAgEHBYEOE4ZckBMCAQMjBFIQJQImAgJGEAYBEoMCgnUDuHN6f?=
 =?us-ascii?q?zOBAYR+2UuBaAELFAGBCi6FdIJuAYFyhAo7hEQnG4FJRIEVg2qEHIQDgmoEg?=
 =?us-ascii?q?xwSglaXcgk/gQIcA1ksAVUTDQoLBwVjUjMDIAoLEhIYFQIUHRIPBBYyHXAMJ?=
 =?us-ascii?q?xIpFy9YGwYFgRxzFAQTgRKBA1uBKyZdASGBBk6BKAIGgkqCAAIBRkEOB0VTC?=
 =?us-ascii?q?SVDEkckIggSCQETGiwKgRo1PAkmPxUMZwgDGgVAAh8IAg0McjkQMBwkLwUXJ?=
 =?us-ascii?q?jwbB4EMJx0bFw4CKAYVIQuBCxoFB20HFycCGA1IESw3Bg8ZBD0BbgeVSIIuY?=
 =?us-ascii?q?BJ1GiVagS8uSZYWSY1da6ERhC2BaaASM4QEk2aTCS6HZpB0I4I2oS5ZhGuBa?=
 =?us-ascii?q?DyBWTMaCBsVO4JnUxkPjisDFhyTAQG/HScyPQIHAgcOAwuTaAEB?=
IronPort-Data: A9a23:kMwbp6Dv5fZKJRVW/4Liw5YqxClBgxIJ4kV8jS/XYbTApGx0gWBSx
 2oWXj2Bb/vZazOgetlyYNyy9BxQ6J6Dy4NhOVdlrnsFo1CmBibm6XV1Cm+qYkt+++WaFBoPA
 /02M4eGcYZsCC+G+39BC5C5xVFkz6aEW7HgP+DNPyF1VGdMRTwo4f5Zs7ZRbrVA357jUmthh
 fuo+5eBYQX8gGYuWo4pw/vrRC1H7ayaVAww5jTSVdgT1HfCmn8cCo4oJK3ZBxPQXolOE+emc
 P3Ixbe/83mx109F5gSNy+uTnuUiG9Y+DCDW4pZkc/HKbitq+kTe5p0G2M80Mi+7vdkmc+dZk
 72hvbToIesg0zaldO41C3G0GAkmVUFKFSOuzXWX6aSuI0P6n3TEn9R0T3M2Yowj1clZX3MSp
 e0XNTBKYUXW7w626OrTpuhEj8AnKozveYgYoHwllGufBvc9SpeFSKLPjTNa9G5v3YYVQ7CHO
 YxANWsHgBfoO3WjPn8MAY4/h+erhlH0ciZTrxSeoq9fD237nVYuiue1aoOFEjCMbed5uEbFl
 iX5w1noX043Zee0lWamzH3504cjmgu+Aur+DoaQ+vd0jVi7ymUNBRgSUlWn5/+0liaWQN5RA
 0IT/yslraUsskmmJvHiXhm8rXuOlhEbXNVUHqsx7wTl4qfY/gOQFGUYZj1MctorsIkxXzNC/
 l+OhdbyLT9iqruYTTSa7Lj8hTCvMyE9LmIYYyIACwwf7LHLu4EuhxLnTdt5FqOxyNrvFlnYy
 jaGtiUhxLMekcIGyY2/4FbBxTmszrDRRwQ44AT/RG+p7gplIoWiYuSA7Vnd8OYFL4uDSFSFl
 GYLltLY7+0UC5yJ0iuXT40lGLCv+ubAMybRhVBzEoI93yqi9mTlfo1K5jx6YkBzPa4sfzL1b
 ELNkR1e6YUVP3awa6JzJYWrBKwXIbPIHNDhULXQK9FJeJU0LVXB9yB1bknW1Gfo+KQxrZwC1
 V6gWZ7EJR4n5W5Pk1Jam891PWcX+x0D
IronPort-HdrOrdr: A9a23:iRAdWK83ENjmJxJsmFNuk+AuI+orL9Y04lQ7vn2ZhyYlFvBw8P
 rOoB1773HJYVkqNU3I9errBEDEewK/yXcX2+Ys1MmZPDUO0VHAROpfBMnZsl7d8kbFmtK1u5
 0QFpRWOZncAUd3iMDi7BL9MdoxqeP3iZyAtKPyw2hgSAdyZ7ol1Qd2DQ6HDlZ7LTM2Y6bRbK
 DsgfZvln6HZWkdaNi9Cz0uWujOoMCOqbfdCCR2fyLOLGK1/EmVAHmQKWni4isj
X-Talos-CUID: 9a23:2GSubG8fh1flCGij0JKVvxI1AIMXciLc91j/DRGqVTZ4R6CVDlDFrQ==
X-Talos-MUID: 9a23:NZChfgbCzmLw7uBTlRPKhGxSc/hU3rXzV21cqr5a5+q6Onkl
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,98,1794873600"; 
   d="scan'208";a="927270218"
Received: from alln-l-core-12.cisco.com ([173.36.16.149])
  by alln-iport-4.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 13 Dec 2026 16:32:54 +0000
Received: from [127.0.0.1] (unknown [10.188.114.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by alln-l-core-12.cisco.com (Postfix) with ESMTPS id 8F88F18000156;
	Sun, 13 Dec 2026 16:32:52 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Sun, 13 Dec 2026 08:32:29 -0800
Subject: [PATCH net-next v7 07/10] net: add dev_addr_set_sync() for driver
 address updates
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
Message-Id: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-7-242d103cf9dc@cisco.com>
References: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-0-242d103cf9dc@cisco.com>
In-Reply-To: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-0-242d103cf9dc@cisco.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Sesidhar Baddela <sebaddel@cisco.com>, 
 Aravind Dhanasekaran <aradhana@cisco.com>, 
 Reese Faucette <rfaucett@cisco.com>, Stanislav Fomichev <sdf@fomichev.me>, 
 Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797179559; l=2634;
 i=satishkh@cisco.com; h=from:subject:message-id;
 bh=e1p2U2Gk49atGdv6ODNXhNKMoohLy67nzbOtsGuOBi8=;
 b=EdKG+0vZN0dr0BygoHf1UEl146zVr4uQi7VtxyETHuMxmB2B9xTYOTYSoAx3Fzj2nAxGypD5e
 /ybneg19REaBSU/kPTz9OJ4HitSf/PfsIcr3hEA34GsWR+zpwXMhrok
X-Developer-Key: i=satishkh@cisco.com; a=ed25519;
 pk=4BxbLoCGvHeIMH/PbpiNVx8/2IcTjFvqcr0AD8K6WLY=
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.188.114.96];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.188.114.96, [10.188.114.96]
X-Outbound-Node: alln-l-core-12.cisco.com

Sysfs and SIOCGIFHWADDR hold dev_addr_sem for reading while copying
the primary device address. Drivers that publish a new address in
response to firmware can bypass the write-side lock taken by the
userspace MAC setter.

Add a helper for callers that already hold RTNL. Take the semaphore
around dev_addr_set() so the primary address and its list bookkeeping
are updated through the normal path. Require callers to enter before
taking the device instance lock, and leave notification and hardware
programming to the caller.

The following ENIC patch uses this helper when applying PF administrative
MAC policy to a registered V2 VF, both in its notification worker and
during policy refresh.

Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
 include/linux/netdevice.h |  2 ++
 net/core/dev_api.c        | 23 +++++++++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index e82175e456f6..be9a908ad5df 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -5172,6 +5172,8 @@ static inline void dev_addr_set(struct net_device *dev, const u8 *addr)
 	__dev_addr_set(dev, addr, dev->addr_len);
 }
 
+void dev_addr_set_sync(struct net_device *dev, const u8 *addr);
+
 int dev_addr_add(struct net_device *dev, const unsigned char *addr,
 		 unsigned char addr_type);
 int dev_addr_del(struct net_device *dev, const unsigned char *addr,
diff --git a/net/core/dev_api.c b/net/core/dev_api.c
index 437947dd08ed..d632614f6eaf 100644
--- a/net/core/dev_api.c
+++ b/net/core/dev_api.c
@@ -85,6 +85,29 @@ void dev_set_group(struct net_device *dev, int new_group)
 	netdev_unlock_ops(dev);
 }
 
+/**
+ * dev_addr_set_sync() - publish a driver-selected device address
+ * @dev: device whose address is being updated
+ * @addr: new address, with dev->addr_len bytes
+ *
+ * Serialize the update with sysfs and SIOCGIFHWADDR readers.
+ * The caller holds RTNL and must hold neither dev_addr_sem nor the
+ * device instance lock.
+ * An ops-locked driver's ndo_work() callback holds the instance lock
+ * and cannot call this helper directly.
+ */
+void dev_addr_set_sync(struct net_device *dev, const u8 *addr)
+{
+	ASSERT_RTNL();
+	lockdep_assert_not_held(&dev_addr_sem);
+	lockdep_assert_not_held(&dev->lock);
+
+	down_write(&dev_addr_sem);
+	dev_addr_set(dev, addr);
+	up_write(&dev_addr_sem);
+}
+EXPORT_SYMBOL_GPL(dev_addr_set_sync);
+
 int dev_set_mac_address_user(struct net_device *dev,
 			     struct sockaddr_storage *ss,
 			     struct netlink_ext_ack *extack)

-- 
2.43.0

