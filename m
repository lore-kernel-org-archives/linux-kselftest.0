Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095203;
	b=wV+00852D4vyHNFCYQe+1590+S7niHJJOz/brsHRSozBxBv+XKQx6ilw7bbtAomOmmlO
	 9CL2WffnB1C3zvZWiI/4BATXx43QmJS36rPPUxx2/jYC6UreFoS2x/ovXIYoRUXzfo2qw
	 z0xAmmTVVxevglxptjXbI7Ue3qq0QJud2U9LauK6mvehMW8kSbF97CLF/Xtj7Qrwo3Ye5
	 gFO/XM4/VQqqTDcWWc8VdcfN/SLA33HbcuD+keXRH2gjvaR8nodIDLhG5+hwSPBWYAVNp
	 7bH5qO3NgtD9cZps+ZYqRaWvBlJfagEKKVSJaLQjsX+piVh3G+3UUpptKPHOWlxxwRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tWFM7yJjJ67qp435vViGhhqT8jHc2qFF5bTdoRQ7aAo=;
	b=lohQMAMPuTCNhQrbWNz3JPZw/CLMgfhlo0Plrum8JHq+SeLlU/PZcXXgCx0ZmumMTGc6
	 0pkrDXw4RL6ABCu1OTbLv2tsTGCSSE4/5PNbpXmxeCZTHQt/n6QfoxPuRbXFhieJbvW+Q
	 9yqtgwxFrXzyBGpb9MN+78aeVukFwOBYFjw6LM8wuxDUKZGrxoVi1lhRypsWvfhQs+r3d
	 9IFpxOBZ3JXNgw+Covd5AQrVxiGHxkyaXXGUDFF9+0DG3Fbh2BRWg3BZHD6il1VOgr9bb
	 CPdhyV34vc7U5AJpDDRreruhQ+UDGu0LlWVXTwN49pIKUwJOQnVOzuPSDKyqavRLO3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0Cg5GIQ;
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4BE2606A333
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 06:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4BE2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0Cg5GIQ
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-9a36f27140dso679640241.2
        for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 22:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798095201; x=1798700001; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tWFM7yJjJ67qp435vViGhhqT8jHc2qFF5bTdoRQ7aAo=;
        b=c0Cg5GIQLpSt56ICdk+eUjjKs1Gwj0JQxttAXfmLzF6vtlUEdTn5vAtCMlliAah7nO
         KKyL80v+cl7IQpfRFSXJyrP6sCEaB7NeWaiedrb4herFRNckBdQx8DkycuZOb04fit+x
         EXtUkmcin2Z2iplOuxfH0Tzdezz6eWT15M/11q9lznD5R6SAnCSLfLT0218rIxE9OVAp
         9OIhe+SvKFS3GVKB7ioydLBlBXadaCFIMG+cAVvma2SI1ersbdqW8bWY43jXBy5ApQs5
         VrOAGqFzUkjY8sH/QpKVBCQCsWPFPLpEGNrmjVgSwa6YJB1JbR2RSOWPQs1HJgymMeDU
         YVfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095201; x=1798700001;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tWFM7yJjJ67qp435vViGhhqT8jHc2qFF5bTdoRQ7aAo=;
        b=ME+5CCkKfdJCO12eZ0C/LR76IiUf3+n98cq0QaWswMxpwPiHh8BwWiIvr9a3koKEFw
         gY781eBfWIDvjN25YwlYR0CQJtXCnsV/AeiX/2Y46yGrBrzMkhlcmaVkO5G00wRdJr79
         j0IkLCFCtpfLpBMG+MUCYDJNSCHvgn/bPNThz+a9jrJeNqSwIzBSuczBUEygqs8p2GBO
         YwmOWLQas+GAAeGz43iMKiPVgMLhItpSqm58UBCYMTHE7tbwLlOetG98/OFAiuXBQ73V
         QpzoxspUnGvZh14qvubSqHVcr2YJcvhToBapLuYHG6yKuhP15iPnay7wmV2FGpb2K40D
         PBtQ==
X-Forwarded-Encrypted: i=1; AL+hErGiLOXSXVr/REcOOtY98h/uL8GKaaQ063A6fA9qbSMzAyKmShwyeWuTUP7ssUV86mXHUe9gB4xv0w99OltMDyQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRtB8Opsw8hbmeC7EZK+Dwulwowee1F3I2eepRVq83Qjfl4bO/
	ndI+aiffDLpTdbK1ArO8TyeNfwL4m7Davt/HlUlmB81xe69yeP5znnNP
X-Gm-Gg: AZFdTZeFF35DOOlHFwB1k/3ptgIY1cJ5TpDTteJ2fq7bSzHNGBg3sIs6yqiEufAIJe5
	6lwxpGFFpkWDFpZGACqySHP8jnAn1A+4J/0e+uIHtkaQQZqqKfy6+x2yXtdC2ub2mz11BOBUVJJ
	OA1VXwYcm7oaYYIR6BdR6Ul12NTgfxAhYv5/E0rVxm8kKW7PCzPQ5xevNFMnmJkmkGMn9reyoVg
	fChjL9u0oMcnt6cwjShMiGaz8yl7+Lz1j3g3gPx+QRGi0xF24BDHGxgNUC9ZBLKp32FkUuWy+Hc
	p1W/dgARyZWLwAi1TrfD9lvfKX1ElqscfxVsMvplvnA5QvWB0rdUngvxna8EIY49tjgQItusc5u
	IDOhiJySSrGMoGGMEdTx9ymugJf+7L5Lwzl696B85QvkEWQHbC5oXy1rRkY18b5jRtIfwvWjnrw
	+hWgqnWydsVP1w1DKvBCDCSrvoVYnIGGrOeCsJNk8xkmhS2mBZl49o9YPTeY7MGZtJHnL10X3s5
	Hy4tzDTEfW7hzIHAJgRTWD7ZrvaCkX+VYGUPoIgt5x1J36i8XSsPzv7P8ln0YjKlwfUzMZ2JfPM
	xoYR5GuwGgpYSGeNrSu7lY1rY11tkowM8lPeDU7DXIuuySQjHGtjDkDaksdIuxKdSJMPVWIaep7
	ihHLpxw==
X-Received: by 2002:a05:6102:b0f:b0:7db:30a6:d8ab with SMTP id ada2fe7eead31-7ddc00aa77bmr2470364137.35.1798095201517;
        Wed, 23 Dec 2026 22:53:21 -0800 (PST)
Received: from houminxi ([61.170.225.237])
        by smtp.googlemail.com with ESMTPSA id ada2fe7eead31-7dd9087b5cesm4765236137.3.2026.12.23.22.53.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:53:20 -0800 (PST)
From: Minxi Hou <houminxi@gmail.com>
To: netdev@vger.kernel.org
Cc: aconole@ovn.org,
	davem@davemloft.net,
	dev@openvswitch.org,
	echaudron@ovn.org,
	edumazet@kernel.org,
	horms@kernel.org,
	i.maximets@ovn.org,
	i.maximets@redhat.com,
	jesse@nicira.com,
	jhs@mojatatu.com,
	kuba@kernel.org,
	linux-kselftest@vger.kernel.org,
	matttbe@kernel.org,
	pabeni@redhat.com,
	paulb@nvidia.com,
	shuah@kernel.org,
	stable@vger.kernel.org,
	tgraf@suug.ch,
	willemb@google.com,
	zoltan.kiss@citrix.com
Subject: [PATCH net v9 2/4] net: openvswitch: do not record user features when the change fails
Date: Thu, 24 Dec 2026 01:52:44 -0500
Message-ID: <20261224065246.3615325-3-houminxi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224065246.3615325-1-houminxi@gmail.com>
References: <20261224065246.3615325-1-houminxi@gmail.com>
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

ovs_dp_change() used to record user features before updating per-CPU
upcall port IDs. An empty per-cpu-pids attribute makes that update fail
with -EINVAL, leaving TC_RECIRC_SHARING set without taking its tc skb
extension reference.

The reference also needs to be released when new_vport() fails after
the feature update and when an old-version OVS_DP_CMD_NEW resets an
existing datapath. Both paths now use ovs_dp_set_user_features(), which
changes the shared static-key reference only when the recirc bit
changes.

The %OVS_DP_F_TC_RECIRC_SHARING bit holds a reference to the global tc
skb extension key. It is not a per-datapath packet-path switch. Packets
continue to use the extension while another datapath or tc classifier
holds a reference. Clearing the bit drops this datapath's reference.

Reported-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://lore.kernel.org/netdev/998d522f-e61d-420f-9834-6bdcbaab1361@kernel.org/
Fixes: 35d39fecbc24 ("net/sched: Enable tc skb ext allocation on chain miss only when needed")
Cc: stable@vger.kernel.org
Signed-off-by: Minxi Hou <houminxi@gmail.com>
---
 net/openvswitch/datapath.c | 47 +++++++++++++++++++++++++++-----------
 1 file changed, 34 insertions(+), 13 deletions(-)

diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
index 0454311377fb..67bc2b0be82f 100644
--- a/net/openvswitch/datapath.c
+++ b/net/openvswitch/datapath.c
@@ -1712,6 +1712,31 @@ static struct datapath *lookup_datapath(struct net *net,
 	return dp ? dp : ERR_PTR(-ENODEV);
 }
 
+/* Called with ovs_mutex. Keeps the recirc sharing reference in sync. */
+static void ovs_dp_set_user_features(struct datapath *dp, u32 features)
+{
+	bool now, was;
+	u32 previous;
+
+	previous = dp->user_features;
+	now = features & OVS_DP_F_TC_RECIRC_SHARING;
+	was = previous & OVS_DP_F_TC_RECIRC_SHARING;
+
+	WRITE_ONCE(dp->user_features, features);
+
+	if (now && !was)
+		tc_skb_ext_tc_enable();
+	else if (!now && was)
+		tc_skb_ext_tc_disable();
+}
+
+static void ovs_dp_clear_recirc_sharing(struct datapath *dp)
+{
+	u32 features = dp->user_features;
+
+	ovs_dp_set_user_features(dp, features & ~OVS_DP_F_TC_RECIRC_SHARING);
+}
+
 static void ovs_dp_reset_user_features(struct sk_buff *skb,
 				       struct genl_info *info)
 {
@@ -1724,7 +1749,7 @@ static void ovs_dp_reset_user_features(struct sk_buff *skb,
 
 	pr_warn("%s: Dropping previously announced user features\n",
 		ovs_dp_name(dp));
-	dp->user_features = 0;
+	ovs_dp_set_user_features(dp, 0);
 }
 
 static int ovs_dp_set_upcall_portids(struct datapath *dp,
@@ -1781,7 +1806,7 @@ u32 ovs_dp_get_upcall_portid(const struct datapath *dp, uint32_t cpu_id)
 
 static int ovs_dp_change(struct datapath *dp, struct nlattr *a[])
 {
-	u32 user_features = 0, old_features = dp->user_features;
+	u32 user_features = 0;
 	int err;
 
 	if (a[OVS_DP_ATTR_USER_FEATURES]) {
@@ -1809,9 +1834,7 @@ static int ovs_dp_change(struct datapath *dp, struct nlattr *a[])
 			return err;
 	}
 
-	dp->user_features = user_features;
-
-	if (dp->user_features & OVS_DP_F_DISPATCH_UPCALL_PER_CPU &&
+	if (user_features & OVS_DP_F_DISPATCH_UPCALL_PER_CPU &&
 	    a[OVS_DP_ATTR_PER_CPU_PIDS]) {
 		/* Upcall Netlink Port IDs have been updated */
 		err = ovs_dp_set_upcall_portids(dp,
@@ -1820,12 +1843,7 @@ static int ovs_dp_change(struct datapath *dp, struct nlattr *a[])
 			return err;
 	}
 
-	if ((dp->user_features & OVS_DP_F_TC_RECIRC_SHARING) &&
-	    !(old_features & OVS_DP_F_TC_RECIRC_SHARING))
-		tc_skb_ext_tc_enable();
-	else if (!(dp->user_features & OVS_DP_F_TC_RECIRC_SHARING) &&
-		 (old_features & OVS_DP_F_TC_RECIRC_SHARING))
-		tc_skb_ext_tc_disable();
+	ovs_dp_set_user_features(dp, user_features);
 
 	return 0;
 }
@@ -1947,6 +1965,7 @@ static int ovs_dp_cmd_new(struct sk_buff *skb, struct genl_info *info)
 err_destroy_portids:
 	kfree(rcu_dereference_raw(dp->upcall_portids));
 err_unlock_and_destroy_meters:
+	ovs_dp_clear_recirc_sharing(dp);
 	ovs_unlock();
 	ovs_meters_exit(dp);
 err_destroy_ports:
@@ -1969,8 +1988,10 @@ static void __dp_destroy(struct datapath *dp)
 	struct flow_table *table = &dp->table;
 	int i;
 
-	if (dp->user_features & OVS_DP_F_TC_RECIRC_SHARING)
-		tc_skb_ext_tc_disable();
+	/* Clear only the recirc bit: the datapath is still on the list with
+	 * its ports attached, and an upcall can still read other bits.
+	 */
+	ovs_dp_clear_recirc_sharing(dp);
 
 	for (i = 0; i < DP_VPORT_HASH_BUCKETS; i++) {
 		struct vport *vport;
-- 
2.56.1

