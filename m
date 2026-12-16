Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417702;
	b=osy4FMjrAXoI7Mh4fyOclzmNPE3hnAQFqSokr5T5HJGHYHpnAese9CuXiCCTG11Mw2MD
	 tPLBnIHIAA8VoQyGs/mpkk+ZqZJU+zhWJxZ44Wx4GlUlrrzxAsH/OMvVE319g9sjiFk4H
	 uOumMgswJ2YNvJD52b8cPDhsyX1/clL5Zc8uDFq9c8UYbmFcf/f6yk9OEsYzMBFhN4x4x
	 qjH9NtTrVu1YUnWqlPyTJEg4WK+d23nJkWi9jhdxKm/P9yzK3JTCBmFQeaNUYFIJEQPBW
	 ZWSOGHV+WofUh7E94z0508NrZ00hNW5DQWDFKzYKpRnHeuEDwhGqebd68hK7a3cOqlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lLz7zb2mYI6wqDNRgrDw4pCWaAOuUkOLWNla5qWiGcM=;
	b=2uTTrwBe30UkuVvGW5Wt/TlzjBWN14DsJqdJLQICwfvtb7tm4ELTaSSP4XFlbJUESVui
	 ZKXKVnW6p9SyR2rprVqhKb9R2DC/HsXCJ5b1WlP8ceXLEnKtsxcX2gtwIC0H8Hajr9VLE
	 ko5ZR7EvoDcb+vV2SKHfnHlR18TKiSk+T0n2P0FfM9Piee3F50ZvI2iy+1cbhTRYE4Dip
	 zemGQ5XDbO19fYlII2fTw+rDqQKXtFmwdljxhLkw3BUWzvF2VNYU/qnYjUpNn5bLL0JPj
	 Si6tQSnokS1CBshQid1MlJ7ZgBq1tttKa3IBgXzICwrDtbqe1gqAWjWJ1HlGBsja+DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCby5Wbf;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6365A606A320
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 10:41:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6365A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pCby5Wbf
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-56026665960so22582291cf.2
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 02:41:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417701; x=1798022501; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lLz7zb2mYI6wqDNRgrDw4pCWaAOuUkOLWNla5qWiGcM=;
        b=pCby5WbfrXUabZnHgXo2G4vBtMWsDOO+6OF6lp+hMq9ILzUeB+2tHx6U3yr4hxcZd2
         2b3FpErbUCZ9ikry1s8jKOGmw9g32dwocASdi5H4ujPYGB8me6D6y6wkBTcFfDiCpYVd
         axrCJSFhJlOnZd0KyKPKnvsGb3ckN+zgKBOmSLNFPkCEUiQ1QSy9dvZXrEQdtlBBFePu
         asJDaf8AtxEvcAZ/7qjv2dyoJpibvsBhmnPfydN6zdCQ8YAjNVIN2/lXPj1D1Yf/+uox
         pYphpuX9wYPXTwo639lWcTOElpE9CSznoNcIm0fGN351bpTw1h9Vj8MTOU6foiDK8Vn4
         qiEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417701; x=1798022501;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lLz7zb2mYI6wqDNRgrDw4pCWaAOuUkOLWNla5qWiGcM=;
        b=tvHswLnDZsDWbyjq1Hibr9YscIzd+Xhu6v1Vkl+l41rkxZjmRWmv9++LQAInBu2Fh7
         LVL3NAHgX6LV26ClCdYlDnLPU+Q6HUgbTQl9LH2MO1UiFzAOSIjstBPzTnavETky0xv/
         zT3q8u6SyeB8QeMF1FUfxK+dSNJtdTSrjK3fd4xHtQ5i9nl3IvKkdic33JmtzEfUp7o7
         BrvFtM5Cd9xxIUBM2T4+DmZqLE6UAlYmozTAtQtLeOzKv/6yFsApP6Gn8yBZliqTiUgp
         Ti0gm2KqNnKvS965CaWPQLTbaOhpQQJDPef13wxrBkq4wX1s64gY4pXv1hkzqRvICMq5
         QDrw==
X-Forwarded-Encrypted: i=1; AL+hErGcsktLRI5/dqygrIN2hE3EflYk34jXiH1VjwHUslg1xMm2MWHoMpoHKfEoBRj/TYQQdv5gt9W4ik7QCPQ1Hf4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/SnGrkiSiMQSVETkQJYNjM8qQ8uS/xM6ODd7h+7su4cq80qma
	wrqegBWih17DWMKhIh0F+Prs5nIEm7zJW1nQobGYOOQnAyngu79GT+6p
X-Gm-Gg: AZFdTZcU1hjw+4pHt49lP/OPF3t8q5hzCQzooA26egnzRdnU0O7sT+dREtA8Q07NwzG
	5BsVfe8uDhmY1p0TkyWEgNNnCd0hToV3rplWj61HIPX7ByXjag1LLYa75O3CRPf+F4ZKEb9WPMu
	/a5kaRqoxKrcJPsyrS7KNn/BhcTWkpcIxlTUgno8ASQ1vPg+0UOVxDB1yeGjzxmGRHaqrJwdbJb
	XEyi++kFsbXKOJhwvB3RDDH2exULi9TrE6LXQi6dhPBRbTk4Ekt6qMMIojHiOIEok67EYuDtmY7
	EB4KknDypeyEiVGHlPWKwtn510u6ZK/iig8RAx5Ym7bDPtOQ27LdWXZy3JJwlIhfOeNCLiP8Zzw
	QT3V7Vp0qxIIykircv/TH0KdOTQ50gV41WV6RmcTfePQ+dWqy7RcT+MJDxX6WjU2vVfBrpPecY2
	r67UP1NJXa0CGR99EvwqFP7AHGrhMXGbpEei57ueJh9NCvTEYK8XoL6hUNCqnhGEBUNl3CiVEUb
	QQMi1FUKfcIQTZw1z80xZrdUKaLufRvb78NmM3d5nwYmPSeRHGGuxGbEHowrDTLqG8SEzQ7jO34
	j2YLhqhgrFskcACS+lv1ZCBEZXEi7HM4JRWvg9AhkxfKEMaSQoIbAxUunSuewmS2GWuw2ROJwg4
	zlWKl9Q==
X-Received: by 2002:ac8:5f82:0:b0:55c:a7a8:c648 with SMTP id d75a77b69052e-5603fd22880mr26261051cf.11.1797417701155;
        Wed, 16 Dec 2026 02:41:41 -0800 (PST)
Received: from houminxi ([61.170.224.199])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm15988926d6.15.2026.12.16.02.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:41:40 -0800 (PST)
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
Subject: [PATCH net v8 2/3] net: openvswitch: do not record user features when the change fails
Date: Wed, 16 Dec 2026 05:40:12 -0500
Message-ID: <20261216104013.2701388-3-houminxi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216104013.2701388-1-houminxi@gmail.com>
References: <20261216104013.2701388-1-houminxi@gmail.com>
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

ovs_dp_change() records user features before updating per-cpu upcall
port IDs. An empty per-cpu-pids attribute makes that update fail with
-EINVAL, leaving the features recorded without taking the
TC_RECIRC_SHARING reference.

Record the features after the fallible update, and use one setter to
keep the recirc bit and its reference in sync.

Reported-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://lore.kernel.org/netdev/998d522f-e61d-420f-9834-6bdcbaab1361@kernel.org/
Fixes: 35d39fecbc24 ("net/sched: Enable tc skb ext allocation on chain miss only when needed")
Cc: stable@vger.kernel.org
Signed-off-by: Minxi Hou <houminxi@gmail.com>
---
v8: Shorten the commit message and the setter and teardown comments
(Aaron Conole).

 net/openvswitch/datapath.c | 49 ++++++++++++++++++++++++++++----------
 net/openvswitch/datapath.h |  4 +++-
 2 files changed, 39 insertions(+), 14 deletions(-)

diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
index 960d97c71fc3..944cd31ae273 100644
--- a/net/openvswitch/datapath.c
+++ b/net/openvswitch/datapath.c
@@ -1710,6 +1710,33 @@ static struct datapath *lookup_datapath(struct net *net,
 	return dp ? dp : ERR_PTR(-ENODEV);
 }
 
+/* Called with ovs_mutex.
+ *
+ * Keep the %OVS_DP_F_TC_RECIRC_SHARING bit and the tc skb extension
+ * reference in sync. WRITE_ONCE() because the packet path reads the field
+ * without the lock, and READ_ONCE() for the same reason.
+ */
+static void ovs_dp_set_user_features(struct datapath *dp, u32 features)
+{
+	u32 previous = READ_ONCE(dp->user_features);
+	bool was = previous & OVS_DP_F_TC_RECIRC_SHARING;
+	bool now = features & OVS_DP_F_TC_RECIRC_SHARING;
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
+	u32 features = READ_ONCE(dp->user_features);
+
+	ovs_dp_set_user_features(dp, features & ~OVS_DP_F_TC_RECIRC_SHARING);
+}
+
 static void ovs_dp_reset_user_features(struct sk_buff *skb,
 				       struct genl_info *info)
 {
@@ -1722,7 +1749,7 @@ static void ovs_dp_reset_user_features(struct sk_buff *skb,
 
 	pr_warn("%s: Dropping previously announced user features\n",
 		ovs_dp_name(dp));
-	dp->user_features = 0;
+	ovs_dp_set_user_features(dp, 0);
 }
 
 static int ovs_dp_set_upcall_portids(struct datapath *dp,
@@ -1779,7 +1806,7 @@ u32 ovs_dp_get_upcall_portid(const struct datapath *dp, uint32_t cpu_id)
 
 static int ovs_dp_change(struct datapath *dp, struct nlattr *a[])
 {
-	u32 user_features = 0, old_features = dp->user_features;
+	u32 user_features = 0;
 	int err;
 
 	if (a[OVS_DP_ATTR_USER_FEATURES]) {
@@ -1807,9 +1834,7 @@ static int ovs_dp_change(struct datapath *dp, struct nlattr *a[])
 			return err;
 	}
 
-	dp->user_features = user_features;
-
-	if (dp->user_features & OVS_DP_F_DISPATCH_UPCALL_PER_CPU &&
+	if (user_features & OVS_DP_F_DISPATCH_UPCALL_PER_CPU &&
 	    a[OVS_DP_ATTR_PER_CPU_PIDS]) {
 		/* Upcall Netlink Port IDs have been updated */
 		err = ovs_dp_set_upcall_portids(dp,
@@ -1818,12 +1843,7 @@ static int ovs_dp_change(struct datapath *dp, struct nlattr *a[])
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
@@ -1945,6 +1965,7 @@ static int ovs_dp_cmd_new(struct sk_buff *skb, struct genl_info *info)
 err_destroy_portids:
 	kfree(rcu_dereference_raw(dp->upcall_portids));
 err_unlock_and_destroy_meters:
+	ovs_dp_clear_recirc_sharing(dp);
 	ovs_unlock();
 	ovs_meters_exit(dp);
 err_destroy_ports:
@@ -1967,8 +1988,10 @@ static void __dp_destroy(struct datapath *dp)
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
diff --git a/net/openvswitch/datapath.h b/net/openvswitch/datapath.h
index 7a7afaeceee5..bd48aa5a4529 100644
--- a/net/openvswitch/datapath.h
+++ b/net/openvswitch/datapath.h
@@ -76,7 +76,9 @@ struct dp_nlsk_pids {
  * ovs_mutex and RCU.
  * @stats_percpu: Per-CPU datapath statistics.
  * @net: Reference to net namespace.
- * @user_features: Bitmap of enabled %OVS_DP_F_* features.
+ * @user_features: Bitmap of enabled %OVS_DP_F_* features. Written only by
+ * ovs_dp_set_user_features() under ovs_mutex, which keeps relevant feature
+ * bits in sync. READ_ONCE() locklessly from the packet path.
  * @max_headroom: The maximum headroom of all vports in this datapath; it will
  * be used by all the internal vports in this dp.
  * @meter_tbl: Meter table.
-- 
2.56.1

