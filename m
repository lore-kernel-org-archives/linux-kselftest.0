Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797274;
	b=AHzNqgUlybY2ferMjTmQB+pcpR6tOGUjfw97MwkmcANuaInW7HPYsAWziP/hYRStrKik
	 NjsXeh/Hh0R08aZBeVAzHtqe06nw+A1wa6dP2wZsVXcBvpdZsJ4ltJHFQP+eip3TMRJYJ
	 0yw1dRr0VOznRXuFH9UMCR3a6CYv3MG27jN/N2XHdDqj/kJN1/YkNhW5OmpDRaqywbWmC
	 Y+q2gsoR7688ALAB+5sYdV8iGLqX1qE1208tDbsFHYfI8ZiJRUYZrJMKAX/JYvO1lUo7V
	 99clJnhSzXmk5X0NMopDbC3EPTi32Tr88ClpL2Mm5+uv8XnvxcNiQy27vWTpnTBcxxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N5y4aepeN2wul72EDCqPu7iu59GsgNmBwtH2KjWUegQ=;
	b=v+MyXDNLiDmFDRxmcEhV5RcoQLMQONvvF0mjG94jQXtQts1OMM/Y1TKjoOY1gU5ZvkUc
	 uh2i9/GhMBs1yLcE1yGrGJzT09soDCap3pnOoMRwzAOWujdx/XVORSR9+GXFscgF+enir
	 h+mV/1XFUm5rwQNua+mlNVJbYzTATJ9nTPBbCJhtU9leWbp4lHnf2ssb5ZCH9e00nzYgP
	 lbO99hLiSFrDW02Y3cET87rOba0hHiAMaSfOJDpX485cT6ssrwLnduABznygJ00oPt+5D
	 I++zjBTsLdCQfL927uo6RMeFK7/9N9lMDqMLOcjTymdV7RC8Avsrc/HBp1aiidVJfeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=StgaQz8l;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2EF6606A684
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 09:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2EF6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=StgaQz8l
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f04b691931so2892563e0c.1
        for <linux-kselftest@vger.kernel.org>; Fri, 01 Jan 2027 01:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798797273; x=1799402073; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N5y4aepeN2wul72EDCqPu7iu59GsgNmBwtH2KjWUegQ=;
        b=StgaQz8lGJmqxkN0Vht/L3iL5Gk4lzdXW4LUri9tQuVdLpjivtlKgvEawMS8tKpVmm
         hN3UuvURyn7grx7VEzjg/nMf6akCmc085HOZWTtMnYSQyCvo8M2uj96nxIv6ZjyFFUyd
         w3QLdeRNr1rtYu61FcayKRIG2hTO4pikTDc0JC7QvLopX7uYiwVunBzPCBIhRqpfRadO
         wXWn4QIfffAv/O4hfOiykYFOC3WBA7NEcuglKedwzVxK6VRn6FXFCUpIP113IYuPr1qE
         qIUXkWYkLKqax+gknj0mlFEStzwXSRXS/5ucAsuFb44/Nxs42/Hi0OavOmLeeB+IcNTk
         qxzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798797273; x=1799402073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N5y4aepeN2wul72EDCqPu7iu59GsgNmBwtH2KjWUegQ=;
        b=JSPTD5OKA/TPJEtuKn1BZeppAWIa29UB7giCygOFKdHEHLlXkybRv0KYRl0pGXRB39
         LH3VYsqcQPOw8qvfdJSxsKx1213dQD8HD9Jei9jWkH5Z/3Q0wfRYiRg8IdGiP/6cRcsJ
         VPHQseQV5T1cTIFR0isDScx6vh74Uvv1GKhgCYxnmrO/87+TuysSJ3atS63k4wW/BHDM
         yrkPa0GTXXYwwpL/ko8qb50DktP9zNh67QhMKIIuX6ZTR4d4uCeTeSdOvBLUEP+1Op3r
         kucgF+6gnrqXWgOmjGrAcdx0DJfA4PDQT3STHMPI8hb6RPDnMLfkM9JhjuN+KzHVHlnm
         oi6Q==
X-Forwarded-Encrypted: i=1; AL+hErFlb1EETOmK+omgzfCPU1xtBD5xUpcXeHpg48jpriCS8zJLi/H4P1vryBAGJIlYGwRbAcqfqZOnF/cCg9eM0UU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO6qsiInHGGlqxKm6JvXWZLI7FgosmWf+2ahF+mmw8TQu1S014
	G+Of/IvOasUcNvipdWPEQhlCRmZS3di5KM2D7n8bq5kOlRe6pMSot4NO
X-Gm-Gg: AZFdTZduoA+IgClD05XhuwS2mQVFXsGZ4bZwrRF5qYtBb0BrNOBV5feA4duAu6hSW6s
	s4IQjl8+GBqwP+IRZGmz0K1wUMlzLNUTRyxD1J8m2LxZKuOenZ/vmHcTzRsGDIul2OQgr2s8KjM
	Pqx3GpPUF/+ylzT74SOjf6c7kobh6097iWhI18lm4F7C+qsNgIyLsxYeV8DACuZrQzy9hCBvunW
	dS7yl+hj31+n1t5Y9r29xGyrVJMIOzcrp0W2JbKORZ6NxWAFFG0zW8a9OXSp8R4JDy9xtQ0Yb7c
	TMPbP0l5wQrkLzMxoDsOpkwbW/ku7pNrKVqqXRg6deH/rmlqK8UPrFei2B7L0VE912X/pl6LqyQ
	2CKlFyUs+qqRSNrNd4Z0rZ35VsnW5Txh/iQLGCq+8AbAU+HGe9AWGC0liUmiaH7D75xFfO6FqIU
	mOfuUyyZL75FlvHkg9NV92HrJdQL+yGlg8yTJv1t5f/YQZWt/p8K3G3KyL9mqQ3TuOTscEWN7Qx
	107YVrNF4qal5TlNBKgQnAPvudKMbpEF/kS+2mhkqEcJ7kp3zWJnaeu83EjMEagnSGfQosTg9Hm
	f74YuPjvYRB/vsvYgSZutSXdYaicrtEpopEIb6rAHozpgzaHsghqE9MvJ3ngweA0tGYmoFdbpQd
	Zi8nKuQ==
X-Received: by 2002:a05:6122:7cb:b0:5f3:5d56:8c4 with SMTP id 71dfb90a1353d-5f35d560955mr382547e0c.10.1798797272779;
        Fri, 01 Jan 2027 01:54:32 -0800 (PST)
Received: from houminxi ([61.170.226.198])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50fe5sm10268882e0c.2.2027.01.01.01.54.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:54:32 -0800 (PST)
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
Subject: [PATCH net v10 1/3] net: openvswitch: read the datapath features once when sending an upcall
Date: Fri,  1 Jan 2027 04:53:43 -0500
Message-ID: <6781c97a7c28e17e2bda63ad670cd6de4816c1b2.1798727565.git.houminxi@gmail.com>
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

queue_userspace_packet() uses OVS_DP_F_UNALIGNED to choose hlen, the
number of bytes skb_zerocopy() copies into user_skb's linear area.
pad_packet() uses the same feature value to decide whether padding is
required. A concurrent OVS_DP_CMD_SET or old-version OVS_DP_CMD_NEW
reset can clear OVS_DP_F_UNALIGNED between separate reads, so
pad_packet() can extend a nonlinear skb. SKB_LINEAR_ASSERT() then
triggers BUG_ON(skb_is_nonlinear(skb)).

OVS_DP_CMD_SET needs CAP_NET_ADMIN, which a user namespace that owns a
network namespace provides, so the window is reachable without
privileges on the host.

Read the field once and pass that value to pad_packet().

Fixes: aea0bb4f8ee5 ("openvswitch: Pad OVS_PACKET_ATTR_PACKET if linear copy was performed")
Cc: stable@vger.kernel.org
Signed-off-by: Minxi Hou <houminxi@gmail.com>
---
 net/openvswitch/datapath.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
index b2a0b09fd4a5..bed2ec57c20b 100644
--- a/net/openvswitch/datapath.c
+++ b/net/openvswitch/datapath.c
@@ -439,9 +439,9 @@ static size_t upcall_msg_size(const struct dp_upcall_info *upcall_info,
 	return size;
 }
 
-static void pad_packet(struct datapath *dp, struct sk_buff *skb)
+static void pad_packet(struct sk_buff *skb, u32 features)
 {
-	if (!(dp->user_features & OVS_DP_F_UNALIGNED)) {
+	if (!(features & OVS_DP_F_UNALIGNED)) {
 		size_t plen = NLA_ALIGN(skb->len) - skb->len;
 
 		if (plen > 0)
@@ -461,6 +461,7 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
 	size_t msg_size;
 	size_t skb_len;
 	unsigned int hlen;
+	u32 features;
 	int err, dp_ifindex;
 	u64 hash;
 
@@ -494,11 +495,13 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
 	    (err = skb_csum_hwoffload_help(skb, 0)))
 		goto out;
 
+	features = READ_ONCE(dp->user_features);
+
 	/* Older versions of OVS user space enforce alignment of the last
 	 * Netlink attribute to NLA_ALIGNTO which would require extensive
 	 * padding logic. Only perform zerocopy if padding is not required.
 	 */
-	if (dp->user_features & OVS_DP_F_UNALIGNED)
+	if (features & OVS_DP_F_UNALIGNED)
 		hlen = min(skb_zerocopy_headlen(skb), cutlen);
 	else
 		hlen = skb_len;
@@ -598,7 +601,7 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
 		goto out;
 
 	/* Pad OVS_PACKET_ATTR_PACKET if linear copy was performed */
-	pad_packet(dp, user_skb);
+	pad_packet(user_skb, features);
 
 	((struct nlmsghdr *) user_skb->data)->nlmsg_len = user_skb->len;
 
