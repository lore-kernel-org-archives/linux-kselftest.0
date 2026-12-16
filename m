Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417692;
	b=Plj6SEWmfIPQ/16wTQpNeLK8OZuKns2JaAvubLcVtSlYYu0+Ct/kw7s5TmEC9hDX+BNf
	 z3iL6XqFmo1XzEMx600WqhepKTqL3nBNtIDc//5dZIlLcvoeDeC5sDrm2fyXAD984kHYG
	 u9qXiRoH/GztVd/AUljewAifmTwviMw9yshgV/1DvL8AYU3ycoa2Tm2fWFxhQX4+ZM06X
	 uaa2cFrt6MT7ZDe5soYQL4tGaaRm6n1jIrKRBkncrnhXHM4M2uw4Vg+TzmLOFTqpzW2ZN
	 KryGwVieT9Vf4h2hAJZU2o6k8nnSOi2gYZCM2LO/8o7zVtH6hoWpjqPXdW4sXFQsFIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fey4hbiFG80Db+qZddliCQCL415HFTDptrK4sqNYpVE=;
	b=DoYQN4x4fIYXMreKKb5zTGpWJv73A4wDl0lXBEkRL14JqOfBXuQRHfnqFEbuCeUemP+D
	 ZiZHNnnSRvM8EOtgxpZhpB1ICAyJlwMd+DkpR4/bd/m+FDLeGa/VTec1AhKw5xCfjCocE
	 VLeBJec4P7EavfxyYNWBUyVyPMOpIsI+snRV2kTClh/CGr7u/oQvXraCiQNRx8LCP/tQs
	 trXXmPHiSCkd5vzuBMGWMxVcAr5hDLDmFJy0/hkRfCxWEyTtst6P5TvFr1S9YLmMrjyPe
	 tzAQLWo6VQwVPxTPCyw1bj12HCdf8FmcKOpSzZQYdRK0rzpqoLHhE2mQLL7RtejT4dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYVTcWzu;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 350E7606A320
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 10:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 350E7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYVTcWzu
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-56036ab118dso16918511cf.0
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 02:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417691; x=1798022491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fey4hbiFG80Db+qZddliCQCL415HFTDptrK4sqNYpVE=;
        b=ZYVTcWzundM79tAjG4jQ8SHhZAllG0nhEPyt2W+F9qcX/fy63I2mgFYuLvIiZOsM67
         aeHN/bCKHQADYRGQ+qCHqH/Bb3RGAf2gcbDq5Dkya44Q+XIb178IAvRXqfIlsBdM8QFc
         PpdRjZfhWQSEYhDeDapIEG1V/R/RRg6/llDSS0lfbKl0W5RPCjn2mgOeieNjXvD3Fa92
         iXvYvLbQ9tU5rgJgab8CRvcJSxPez8Kk2DB/ymfi0lRoyc4wKpHZ0LlnpQVC52xjQLyt
         bCAd8pjYr9zNlPmPT2qLdG7VmaOi/OLIC1fThqb537vm+uNY8gQ8PqupoCi1Z2iQSAfE
         PN3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417691; x=1798022491;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fey4hbiFG80Db+qZddliCQCL415HFTDptrK4sqNYpVE=;
        b=2kVRyJKaC+cMpMxlgRkD9UVcZyaW6Ex8j3T+MIIFZMM/7WWUQrpD+lhH8Be+SYeK8M
         W32y73FNs38n/z8yrt9jVZR295KG3w7DTk3bdXZqBSg57/4oDit+nJSRhLqJAskWoi2b
         jCUtbtnPg1QBX5dNuUzE0ya0c/HfEVuZ7A5K9IEFZ4Pw5quBTxDT0Lyda+L2LGQxYrKS
         AX1kvpiIcgEr/zXZRSBkB1umyY7QZjV3KEuxy2IZPL9qn01JzJi5yu6CUXkEjeNsEUSA
         71Y1oWLMu7xoX0VfFk2MIDxQkg8foLSwhWZI178c7Xe3nmKndZedaI1DHPJ2WCoeeVJA
         jvBQ==
X-Forwarded-Encrypted: i=1; AL+hErGZ619pEZApPyjOhCz1Ja2wRKphN1zqoSo7ErDehFdA3oQooddD3YYM2SpRF32TJD0NPBvqjFUbcMHqqR7Gw2U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvsA0V20gliokqrF/DrPcOvJ3bnK5LculOHUxZGJ3SkMoDQw23
	39kVgYqExO+UqY9v4KCFqHlIuBTXhE7/3udeF9+YW3HStmTeq+U/B2ly
X-Gm-Gg: AZFdTZcl/quaDao2YjlneNdMG24lTh3o1Rb+gXzzm0/TO4acVgxMNUmo3U4ME/wSaiz
	bcAshMxdjz2CQgXWsa0EMLO6lD60z52+xJrcai9VHhCX0oLhZ1+HIgCJuYV446uL6j85zcl8HJZ
	Xjhljrmh9kPqn8cBg0ATqFmTQD8OiSxktCgPsm3fMA8kMOLGVfs7KjJvLwsKNv3ipviy9wzFyac
	Mk2I4SWAeiWSyZIxuJQVxQ/ZgMxnu3Dnj4dXeAPDQIiAq9nGW0pR8zlwGj6f2Qddwa+2L+nqcRI
	7lYmlmLIv0zHh4/nrq640V0JxodP5cu5UUB9/aRis8RNw+jNmB9zcdTvkS8mqHxd5Or9Xd65V4e
	qtx1UUOy22tnIHJVIHvsVJthbsG4Ywv6wNRPAbrcdacsHg7inv7wi/qtiJYtLv+8UaZu3pV+32T
	AbW5llr/UI8IDd3Ygu1gaJjUqj8DI+PimLzlKvBxhVqGTkQKZ8DsP8RMpz9/i+/UpK/ZLBnZsNW
	Dn1EU7aZyjKGz5OeHXzU4y36Cw5jBIC8TnNWaPOJovDVJ3Hq5rFeadQl67X0TicQaXP3lMXkQ7H
	PkpnXbJft/dLvslPQUcg/wXa31R9+9NaKJ4/bBEK5SRrUA+pGKPtUvFfxaz0VZo/1B6bz1yrRqu
	ttIzSLdhrCYeJZ98TtNvbcEcQi3k=
X-Received: by 2002:a05:622a:1ba3:b0:55b:ccf5:c04e with SMTP id d75a77b69052e-5603fcff512mr24214231cf.6.1797417691097;
        Wed, 16 Dec 2026 02:41:31 -0800 (PST)
Received: from houminxi ([61.170.224.199])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm15988926d6.15.2026.12.16.02.41.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:41:30 -0800 (PST)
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
Subject: [PATCH net v8 1/3] net: openvswitch: read the datapath features once when sending an upcall
Date: Wed, 16 Dec 2026 05:40:11 -0500
Message-ID: <20261216104013.2701388-2-houminxi@gmail.com>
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

queue_userspace_packet() decides from OVS_DP_F_UNALIGNED whether to copy
the packet with skb_zerocopy(), and pad_packet() reads the same field
again after the copy. A concurrent OVS_DP_CMD_SET can clear the bit
between the two reads, so padding a nonlinear skb can trip
SKB_LINEAR_ASSERT. skb_put() asserts that the skb is linear, which can
oops on certain system configurations such as panic_on_oops being set.

OVS_DP_CMD_SET needs CAP_NET_ADMIN, which a user namespace that owns a
network namespace provides, so the window is reachable without
privileges on the host.

Read the field once and pass that value to pad_packet().

Fixes: aea0bb4f8ee5 ("openvswitch: Pad OVS_PACKET_ATTR_PACKET if linear copy was performed")
Cc: stable@vger.kernel.org
Signed-off-by: Minxi Hou <houminxi@gmail.com>
---
v8: Clarify why zerocopy and padding use the same features (Aaron Conole).

 net/openvswitch/datapath.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
index b2a0b09fd4a5..960d97c71fc3 100644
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
 
@@ -494,11 +495,16 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
 	    (err = skb_csum_hwoffload_help(skb, 0)))
 		goto out;
 
+	/* The zerocopy decision below and pad_packet() must see the same
+	 * features to avoid pad_packet() tripping the SKB_LINEAR_ASSERT.
+	 */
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
@@ -598,7 +604,7 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
 		goto out;
 
 	/* Pad OVS_PACKET_ATTR_PACKET if linear copy was performed */
-	pad_packet(dp, user_skb);
+	pad_packet(user_skb, features);
 
 	((struct nlmsghdr *) user_skb->data)->nlmsg_len = user_skb->len;
 
-- 
2.56.1

