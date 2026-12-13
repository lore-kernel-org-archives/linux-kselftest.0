Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.142.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179574;
	b=k4dYwNnZfyqeiksFCzOwSnzRb+IUjrWW4nxRfNIxwjs+oZlE+gSn8ja3TuaEhNcFb5I+
	 4aivJW6xtSjzptaBXGWINt7QretAi0qQ6+wWXiiEtUfY9I60ofCvHVGSrLqQ8vHAEoWoM
	 8OX5If3idhUWep6Wgab7ZPGxR76oQyCdQUHUtM8I9fEXdvVLBLXwoJr5NidtBiy30kGTW
	 v/RQz0oB4TG5W0B/4R+kxI6LJ6h2hPk1V6iaJbvwyE62viZBIUzwjtDxiW00+HF1rqYOZ
	 40KUo2ETmETFjAz253z8W1zAtPVQ3l+qVGAtmRCYLuNZ7zXmUeTbsiH8n2yABvlFXVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179574;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Outbound-Client-TLS:
	 X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=TeghmOREGnUd9ijBPlTB9rYivahsohhasDFi+B2mLQA=;
	b=s2ZuNEZjV4lBX1xihnHNVOPVJowafw3+F/kjStxrKJzgDlm5Cle3pciUS6sTZ+Gm2N+u
	 7uzR+opKr3JOXOBVM7NXZwupI3mlPmzDBw/sV7IVZSa8CyeihyVXyDu8z6bhJZN9gqv/Z
	 8kaen3/KiVgEBJJ2XdnFwYcoWheq/Cf5wh8A6B0gt3NAQz2ahlPX00SkEQbWgtr9vHba4
	 s1fanHL79oJuLDcfgH/UdjANCPrNlsUWYTJnyjWTqRWbEQDLuewRoisKDxKuz45SWxmE0
	 hKugARhjeV93BshtaMf6K2FFGbUj/Raqpun9Iud5ATsVjikd6OJNHfCGF6/LnFu+7wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=BRm9pwYt;
	arc=none smtp.remote-ip=173.37.142.95
Received: from alln-iport-8.cisco.com (alln-iport-8.cisco.com [173.37.142.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91474606A682;
	Sun, 13 Dec 2026 16:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91474606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=BRm9pwYt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=2729; q=dns/txt;
  s=iport01; t=1797179573; x=1798389173;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=TeghmOREGnUd9ijBPlTB9rYivahsohhasDFi+B2mLQA=;
  b=BRm9pwYts8VezbBjHzI+EvlY3F1BE8M2/b/IvyRicYl2XyJ/RzIkw9GE
   zxoWMK5g1vYCCqZe4LXkzawW7G/1sx6FHrgHM6U8cXF3/eVjQlDLwYZK/
   snm/R1pRT3Y4fZeh99kz58JTd4bTGW6sIGObuuN6wDwtcBF3kGoOiJmUJ
   PftnMP8gLStBtANpXfoGFffCYbHCWBQselqMlTz/uxfmKO8eGGaiWepYK
   kZdXBVOrHiTcIxBEh6Am1As/ewcmywCF1cByqfzLIi8il/CVY+81dBeF5
   qoY69PcrobBnyF2ot+h9PVbfZHLDddl/hHLnOrAf6VkkTbzax0NHZCmx6
   g==;
X-CSE-ConnectionGUID: aqIIWGbiRl2HBRW1ns70qg==
X-CSE-MsgGUID: 5g9IPWR8QpOoV3AKL8FuHg==
X-IPAS-Result: =?us-ascii?q?A0BGAgBHyB5r/5UQJK1aHgEBCxIMggULghg/gVVDSYRZj?=
 =?us-ascii?q?1OCIZhKhWIUgWoPAQEBD1EEAQGFBQKOJAImNAkOAQIEAwIDAQEBAQEBAQEBA?=
 =?us-ascii?q?QEBCgEBBQEBAQIBBwWBDhOGXJATAgEDI1YQJQImAgJGEAYBEoMCgnUDuHN6g?=
 =?us-ascii?q?TKBAYR+2UuBaAELFAGBCi6FdIJuAYFyhAo7hEQnG4FJRIEVg2qEKoN1gmoEg?=
 =?us-ascii?q?xwSglaXcgk/gQIcA1ksAVUTDQoLBwVjUjMDIAoLEhIYFQIUHRIPBBYyHXAMJ?=
 =?us-ascii?q?xIpFy9YGwYFgRxzFAQTgRKBA1uBKyZdASGBBk6BKAIGgkqCAAIBRkEOB0VTC?=
 =?us-ascii?q?SVDEkckIggSCQETGiwKgRo1PAkmPxUMZwgDGgVAAh8IAg0McjkQMBwkLwUXJ?=
 =?us-ascii?q?jwbB4EMJx0bFw4CKAYVIQuBCxoFB20HFycCGA1IESw3Bg8ZBD0BbgeVSIIuY?=
 =?us-ascii?q?AIQgQ8lWoEUVZNCgxFJjV1roRGELYFpoBIzhASTZpMJLodmkHQjgjahLlmEa?=
 =?us-ascii?q?4FoPIFZMxoIGxU7gmdTGQ+OLhaBFAEBkgcBvx0nMj8HAgcPApNzAQE?=
IronPort-Data: A9a23:tiZiWa9XrZyc2gWKbbgGDrUDK3+TJUtcMsCJ2f8bNWPcYEJGY0x3y
 TcfCG+COvuMZDT0eIpzbY7g9RlQ6JTUnNA2Slc/rChEQiMRo6IpJzg2wmQcns+2BpeeJK6yx
 5xGMrEsFOhtEDmB4E/rYuK8xZVF/fngbqLmD+LZMTxGSwZhSSMw4TpugOdRbrRA2bBVOCvT/
 4mjyyHjEAX9gWAtaDtPs/jrRC5H5ZwehhtJ5jTSWtgT1LPuvyF9JI4SI6i3M0z5TuF8dsamR
 /zOxa2O5WjQ+REgELuNyt4XpWVTH9Y+lSDX4pZnc/DKbipq/0Te4Y5nXBYoUnq7vh3S9zxHJ
 HqhgrTrIeshFvWkdO3wyHC0GQkmVUFN0OevzXRSLaV/wmWeG0YAzcmCA2k/JKw5xcl9AFtKr
 9wyEg9UaAvc3/u5lefTpulE3qzPLeHiOIcZ/3UlxjbDALN/G9bIQr7B4plT2zJYasJmRKmFI
 ZFHL2MxKk2cMnWjOX9PYH46tPyhmnjkcz5YgFmUvqEwpWPUyWSd1ZC8aoqMJozbHZg9ckCw+
 22X3lzGOEEjLPuY92Gs0Vb8qPLvknauMG4VPPjinhJwu3Wfz3IeDTUaXEW2pP2+hFL4Xd9DQ
 2QP9iQGo6839UerQ8e7WhDQiGGFuhoRXtB4HOo95wWAjKHT5m6xC2QZSzdTZcAOt8IsQzEuk
 FiTkLvBBTt1taa9Sn+H8LqQ6zSoNkA9LnIIbAcHQBED7t2lp5s85jrUTstqEIa2g8fzFDW2x
 CqFxAA3gbkJgNFI0ain8V3ZqzaxoJ6PRQ5dzh3eVG+j7ytjaYKlbpDu4l/ehd5ELYCEXhyCs
 WIClsy28u8DF9eOmTaLTeFLG6umj96BMTvBkRtsBJQl+Sig4GKLY49d+nd9KV1vP8JCfiXmC
 GfVtB9d6YF7InSnd+l0bpi3BsBsyrLvfekJTdjdat5IJ5w0fwid8WQ3Pwib3nvmlw4nlqRX1
 YqnTPtAxE0yUcxPpAdajc9EuVP37kjSHV/ueK0=
IronPort-HdrOrdr: A9a23:9F+BCqgllm1XcGJSHhh70CyNV3BQXiwji2hC6mlwRA09TyVXrb
 HLoB19737JYVcqNk3I9ursBEDtexnhHNtOkOss1NSZMzUOxlHJEGgK1+KLqAEIWReOldK1vp
 0NT0ERMqyUMXFKyev3/wW8Fc8t252k/LDAv5am815dCSxndK1k6R50EUKgEkNwTBRbHpZRLu
 v72iM+nUvGRV0nKuKmG3ICQ+/P4/fPlJ7gfFo6IiRP0nj3sdttg4SKaSRxGXwlIkhy/Ys=
X-Talos-CUID: =?us-ascii?q?9a23=3AG6bg72pWppTwYVUfelbkib3mUck8U1zi433RGUv?=
 =?us-ascii?q?iKUxTd+STUgDI4awxxg=3D=3D?=
X-Talos-MUID: 9a23:j37FSAkzs3mBs/MFL9zOdno/O5ZJ25uUWHkVtpI44OCnEXxeJheS2WE=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,98,1794873600"; 
   d="scan'208";a="928148905"
Received: from alln-l-core-12.cisco.com ([173.36.16.149])
  by alln-iport-8.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 13 Dec 2026 16:32:47 +0000
Received: from [127.0.0.1] (unknown [10.188.114.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by alln-l-core-12.cisco.com (Postfix) with ESMTPS id 7F4CA18000156;
	Sun, 13 Dec 2026 16:32:45 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Sun, 13 Dec 2026 08:32:25 -0800
Subject: [PATCH net-next v7 03/10] net: add netif_rx_mode_schedule_update()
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
Message-Id: <20261213-b4-enic-sriov-v2-vf-receive-control-v7-3-242d103cf9dc@cisco.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797179559; l=2735;
 i=satishkh@cisco.com; h=from:subject:message-id;
 bh=6tCGxd+1YKQ8IzGsp7nYXIACo3/tjaT1N9RZabOJIHU=;
 b=Ypfw8U7tVkBqcPqC3gTWSmDYgwYw38ppuo31cyaw52oUBEW1XqsAKbdcT8bWmyHSvl3bF0Jyx
 0UbjKDAE8TIC5Z8g+Af4ayo2lu5f6KnGBQGwFhDWbEyznBDDX26j3Tf
X-Developer-Key: i=satishkh@cisco.com; a=ed25519;
 pk=4BxbLoCGvHeIMH/PbpiNVx8/2IcTjFvqcr0AD8K6WLY=
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.188.114.96];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.188.114.96, [10.188.114.96]
X-Outbound-Node: alln-l-core-12.cisco.com

Add a receive-mode scheduling helper for callers which start a new update
after a state transition. Cancel a pending retry and reset its backoff
before queueing the immediate update so the preceding operation's retry
state cannot shorten the new operation's bounded retry sequence.

The helper preserves address-list synchronization state. Callers which
need to replay configuration lost by the device must unsynchronize the
affected address lists before scheduling the update.

The first callers are added by the enic V2 VF patches later in this
series: the administrative-MAC notification, the V2 VF set-MAC path, and
the _enic_change_mtu(), soft-reset and hang-reset reopen paths.

Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
 include/linux/netdevice.h |  1 +
 net/core/dev_addr_lists.c | 21 +++++++++++++++++++++
 2 files changed, 22 insertions(+)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index d2d1371abe31..e82175e456f6 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -5266,6 +5266,7 @@ static inline void __dev_mc_unsync(struct net_device *dev,
 
 /* Functions used for secondary unicast and multicast support */
 void dev_set_rx_mode(struct net_device *dev);
+void netif_rx_mode_schedule_update(struct net_device *dev);
 void netif_rx_mode_schedule_retry(struct net_device *dev);
 int netif_set_promiscuity(struct net_device *dev, int inc);
 int dev_set_promiscuity(struct net_device *dev, int inc);
diff --git a/net/core/dev_addr_lists.c b/net/core/dev_addr_lists.c
index 1a8e47244223..69978f4cab90 100644
--- a/net/core/dev_addr_lists.c
+++ b/net/core/dev_addr_lists.c
@@ -1569,6 +1569,27 @@ static void netif_rx_mode_queue(struct net_device *dev)
 	__netdev_work_core_sched(dev, NETDEV_WORK_RX_MODE);
 }
 
+/**
+ * netif_rx_mode_schedule_update() - schedule a new receive-mode update
+ * @dev: network device
+ *
+ * Cancel any pending retry and reset its backoff before scheduling an
+ * immediate receive-mode update. This does not reset address-list
+ * synchronization state. Callers which need to replay lost device state must
+ * unsynchronize the affected address lists before scheduling the update.
+ *
+ * Context: sleepable. The caller must hold the device operations lock, or
+ * RTNL for a device which still uses RTNL-compatible operations.
+ */
+void netif_rx_mode_schedule_update(struct net_device *dev)
+{
+	might_sleep();
+	netdev_assert_locked_ops_compat(dev);
+	netif_rx_mode_cancel_retry(dev);
+	netif_rx_mode_queue(dev);
+}
+EXPORT_SYMBOL_GPL(netif_rx_mode_schedule_update);
+
 static void netif_rx_mode_retry(struct timer_list *t)
 {
 	struct net_device *dev =

-- 
2.43.0

