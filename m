Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797292;
	b=ETmtppJWMoRjOLLsDnXmZxgTk2sPRA4qwQ23yAc/lwbGPlJHJdaal5rY71mg0t4A/w+m
	 XJgb28gzIBlWFLqYP8QW/L9/RPVU3Wz4rtN77ufF/UN/BR4eNRQaykGklhljJrjfHAW6w
	 YZW+0ZhySLQPCuBc/aBoJYA7fR+JbBnyY+4qQcXJhtACivbA2gB2pZI+k9X+Z3XqzNB5D
	 D+ZbB0yhmamPqVg9fsEJ9s1i8dJ3Kxt7PjZeVJq9o5KCfUExRAws6GJ7XvVjHaJjx+oW8
	 /aNXo4vVwcNHL5ACq/mFT6fuHe3s74djcRkeYc8DbrP9HOfK0UFXX9cBsWLQ934TRsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EWH5JyxtsRslXOTfipYLhWJ9RDxPOQnrBmI64sKhYZA=;
	b=gAqCHP7yF39CuaTSvdBJ68lHGFPZCM+MNSYrx27nSKXY4ul/nqMqV5mDx/IRju/6gwF7
	 HXvx9B7B/nYhjFxFsNEj3VsZY2l9kdlQuKFES2i5P0xHJOFVUawTNG2rOAUR24UHjrWK4
	 dnaR4JPvqYpQPUFVmhCB2VTMo8V236z9rOofPGZBswAGZhwWOM9fnrdPlf2uTSkGl9vl2
	 rGTRKPeIh3u0I3igaJgChShF3wKLFpE9cLoh7FtB8S8Ps1wxVhAtlhyiy3SEgjLcwbdEJ
	 hRBHVMlpQ4hlc9pV2sJGpqKKKqB00VuNOakZiNfP+M4YiuH30yakn3hCgV4A2DZZYdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APVObicp;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 708F1606A684
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 09:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 708F1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APVObicp
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f1da282e4cso6200465e0c.0
        for <linux-kselftest@vger.kernel.org>; Fri, 01 Jan 2027 01:54:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798797290; x=1799402090; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EWH5JyxtsRslXOTfipYLhWJ9RDxPOQnrBmI64sKhYZA=;
        b=APVObicpj4L8BrqdSnmmP+3wjELjk76NxasIhO0DrGZ3Jhfpiq1PpfMVwmMQN7+eji
         ftMeR4sly1Qi/thJcblIxskw6cFJ2sby4+g5yj3FInUdwNPXosXGzvaFXZGnpGLQk1uA
         a4XwqcXzSbIeFrrfX/iZ9EV6t4LRS02IhZP4KRJchj++bQZQVzSCqlRCTd81Ef/5mGUF
         9vOLYyfOVRDJ1IMXjfOnZmoeiIK6Z02p0ATZOQdDWC+7WVD/lrpbAiFy6ch8UayJJPlk
         o1rhrzcgR0oB0DDjavnFW/cM9Ka+twypITIVJwX9HJY3DFf673c+s9Jnzka7znNOW8kO
         riNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798797290; x=1799402090;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EWH5JyxtsRslXOTfipYLhWJ9RDxPOQnrBmI64sKhYZA=;
        b=u592/etdAcKNcUS8m0Da5DgKPqgzek/htO9RUsIrXZCqgDCj0QLdmh2R6DZpTuAnap
         ghsD1QIvsJQmmgIXVrbdlpR9+ylqCsT3qLhTx0XBU1RM2h9bwykD5a87/QEPLIjOXOhY
         HrG7ma7cH6XLmpAZP1efnkFkgddOkbacfnpkVd8k7p4uGjlKPUCvh3U0CbUtMO0odjL9
         CqsvtzIjF0LLkJweMiZDcEZPe66qlmwUITG1qqTNbc5ZE4+/TD8qcOtsdGv6Ov7a+Qhb
         pLHPl17oBDlDu+FNQfY+IyoPzwt1Umg0w//ZoikMgEb+eo1TXBfhxQMYNMdDbvHcNzYN
         s2rg==
X-Forwarded-Encrypted: i=1; AL+hErG/MQUJDxeyGqK9F2/N/MeWJwis5wWf04bHFBkn04rorv6NkNbjaT8e+ms+3kWQ73MCFdzS3v1JJpBOU3BXBTE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0NsnjlNpkXg0mrio0Fu4fOusksZCwbj2HlydEWWY+ZHRSnzh8
	wErtthNbF2yx4uzb4smE+1v6vYcWBjxCmY6PvuGYn+Pc316uGKw3HzFG
X-Gm-Gg: AZFdTZeihICeYFo96KImglv/UeGhlzXfiKnNHxwPETOG0klwEW43v07LKWi2Xk+D/d6
	qwyb5fBzQG2TuyHCW/WfBfzY3CNBbN0X+tfLU8H2jIfWoTXu3NfXwqtf9+9kQ+p2LVg3Be/q5Z2
	MFsC8uQJ5lSNaRP67jX6IrujNRXgO3Doic4ofpW5bIIMgxfhswBMeyEgWbztAE/815aPenKgeaR
	i/uIQWSzhLXnloJMDVhBuCXeaawwaKzWbtuyI2kUGbtsMhslHxpUXkMgLlmay3+Te75AMnQO05E
	6JSvfTe1dGjPc7PhBTRRsSTY4sMFhx90+GZX6lqpBNOikF/r8HXfbFb6fEm4R7uJ+vrBcrKGluh
	Q9mOMke1Fca+05biVElBACt50HBflhIYDig1LdLX9FoNU02T+MBxr20Cj/f5w4XbnlnkFO5Tb2E
	SGOHx61//pQKnypEvfj6YQqiitfQvGnhLkbuV8rC3PoqCRr1pdh9gTSNEqKp4dTLdRs0rO5yc3C
	h3AYLEzESbiSjJUg+cHvWhO2XSTwSzE4Wn/rvYKFHQcQbQw5dZj8hjF7h2bQfswb4bxDlU75zyG
	PZHnmyhl3NXYjjYH4WTT3l8YZJrCuAx/32zJyG4DEJuvz3x4oa5xUFnKmVLdxkPsxETDx6hvade
	DHe3pGg==
X-Received: by 2002:a05:6122:78a:b0:5f0:34b0:a7b7 with SMTP id 71dfb90a1353d-5f1f2395836mr7316463e0c.1.1798797290344;
        Fri, 01 Jan 2027 01:54:50 -0800 (PST)
Received: from houminxi ([61.170.226.198])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50fe5sm10268882e0c.2.2027.01.01.01.54.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:54:49 -0800 (PST)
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
Subject: [PATCH net v10 3/3] net: openvswitch: annotate lockless user feature readers
Date: Fri,  1 Jan 2027 04:53:45 -0500
Message-ID: <c56e550f7dff68dd9c08433f32dba1e9c87d14db.1798727565.git.houminxi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1798727565.git.houminxi@gmail.com>
References: <cover.1798727565.git.houminxi@gmail.com>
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

Three packet and RCU paths still read dp->user_features without holding
ovs_mutex. Use READ_ONCE() for those lockless reads and keep ordinary
loads where ovs_mutex is already held.

Document the locking rule on user_features and note that the recirc
sharing bit tracks this datapath's reference to the global tc skb
extension key.

Signed-off-by: Minxi Hou <houminxi@gmail.com>
---
 net/openvswitch/actions.c  | 2 +-
 net/openvswitch/datapath.c | 3 ++-
 net/openvswitch/datapath.h | 6 +++++-
 net/openvswitch/vport.c    | 2 +-
 4 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/net/openvswitch/actions.c b/net/openvswitch/actions.c
index c8503901c953..bf8e61488933 100644
--- a/net/openvswitch/actions.c
+++ b/net/openvswitch/actions.c
@@ -915,7 +915,7 @@ static int output_userspace(struct datapath *dp, struct sk_buff *skb,
 		case OVS_USERSPACE_ATTR_PID:
 			if (OVS_CB(skb)->upcall_pid)
 				upcall.portid = OVS_CB(skb)->upcall_pid;
-			else if (dp->user_features &
+			else if (READ_ONCE(dp->user_features) &
 				 OVS_DP_F_DISPATCH_UPCALL_PER_CPU)
 				upcall.portid =
 				  ovs_dp_get_upcall_portid(dp,
diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
index 41b69d88feb4..d1fc2e6b8fdb 100644
--- a/net/openvswitch/datapath.c
+++ b/net/openvswitch/datapath.c
@@ -269,7 +269,8 @@ void ovs_dp_process_packet(struct sk_buff *skb, struct sw_flow_key *key)
 
 		if (OVS_CB(skb)->upcall_pid)
 			upcall.portid = OVS_CB(skb)->upcall_pid;
-		else if (dp->user_features & OVS_DP_F_DISPATCH_UPCALL_PER_CPU)
+		else if (READ_ONCE(dp->user_features) &
+			 OVS_DP_F_DISPATCH_UPCALL_PER_CPU)
 			upcall.portid =
 			    ovs_dp_get_upcall_portid(dp, smp_processor_id());
 		else
diff --git a/net/openvswitch/datapath.h b/net/openvswitch/datapath.h
index 7a7afaeceee5..beae706212ab 100644
--- a/net/openvswitch/datapath.h
+++ b/net/openvswitch/datapath.h
@@ -76,7 +76,11 @@ struct dp_nlsk_pids {
  * ovs_mutex and RCU.
  * @stats_percpu: Per-CPU datapath statistics.
  * @net: Reference to net namespace.
- * @user_features: Bitmap of enabled %OVS_DP_F_* features.
+ * @user_features: Bitmap of enabled %OVS_DP_F_* features. Written by
+ * ovs_dp_set_user_features() under ovs_mutex. Readers holding ovs_mutex use
+ * ordinary loads; lockless readers use READ_ONCE(). The
+ * %OVS_DP_F_TC_RECIRC_SHARING bit tracks this datapath's tc skb extension
+ * reference.
  * @max_headroom: The maximum headroom of all vports in this datapath; it will
  * be used by all the internal vports in this dp.
  * @meter_tbl: Meter table.
diff --git a/net/openvswitch/vport.c b/net/openvswitch/vport.c
index 04e4df103b26..8e454f191425 100644
--- a/net/openvswitch/vport.c
+++ b/net/openvswitch/vport.c
@@ -375,7 +375,7 @@ int ovs_vport_get_upcall_portids(const struct vport *vport,
 
 	ids = rcu_dereference_ovsl(vport->upcall_portids);
 
-	if (vport->dp->user_features & OVS_DP_F_VPORT_PIDS)
+	if (READ_ONCE(vport->dp->user_features) & OVS_DP_F_VPORT_PIDS)
 		return nla_put(skb, OVS_VPORT_ATTR_UPCALL_PID,
 			       ids->n_ids * sizeof(u32), (void *)ids->ids);
 	else
