Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095192;
	b=xZ0Eq0fc/WxyyjqeqI3M2rHQWrGqR7C8CnCarelSp51gR//23mTSCWx1VtxZftpovZxE
	 oxfSXDPpJ++LU+Qv5MPTh4Ht0JJXNbOQEPLNrV3cVxgqgajO8mQq1PBL2LP+AA7zew2II
	 OFj3tstJL7Uk/MF0CP93OPY95dlPImY76PjarNZt4sTmY8oHoGC0S6RLOl6KOJryQi9Nk
	 xNqgpvkzi2ODGfFRxL0JNUnVOGRr0ARQqCa8c7MDcTDsXivmK+rPF4Z7OoDVrCLVC0o9O
	 1rdcLjWqsrYlUW8RN1ees6tUJ5tURNs9Ili15JyqB8wnpdrm4z/4REnJJdVXA2DzBFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XosdPSfB44yQfab2DiOgnEnbayPP1CLrZ7stCm/qP0c=;
	b=BA7bRHk8BsDohBvYYGjJYdziTJJiT5DXOmtm0DMwhZhPkhIzBrEHVMwOMsNSS9r+RCDk
	 IbrpfKmXgTQihec+25hJ6fV+wDGpEDqMtoGjOGv7lNRgKu/ggARAH9mlqPIpPZv2TF+Ja
	 vXyhemKbA0H97yXJS+EiSPaDqAeDNqMjFpqB2fXffywSUl+r/esAXWP11hcuu9sNP2bTC
	 y1mCdFqsnUQoJ2bI33NRjx9Zq6Q779dn9lqdro5hqYWjvqlqwVYWm3OijSh0kjSl6tPeh
	 R2xaEAnX+nLkGVUZ/YkY0yw9oNCJ1PyHuiTc+lsPfkP9HmP0s7T0blQOBkLea6Si1Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PX449In9;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323A7606A31A
	for <linux-kselftest@vger.kernel.org>; Thu, 24 Dec 2026 06:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 323A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PX449In9
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f03ccb1e11so861597e0c.0
        for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 22:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798095191; x=1798699991; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XosdPSfB44yQfab2DiOgnEnbayPP1CLrZ7stCm/qP0c=;
        b=PX449In9UQtkZ/qe43jvmovtSbIL/73/I4h4MtMQ9yTq6aO+45f3w959CpN4KtNnhn
         itUc8/kPKqU6izNq+uMc97vGJZs72QF5WxN7l/JcVkaz0YwqfsJ54BKjFzaTLNyl3BW6
         wbPlDObAqvmqTCMnbY1RLbbMsV1UCiy3c8ufBwPehOlm1lAApnGe+6nteLul0/JyqjUE
         jwdv7U/xcruHBWLG7vCWu3kBBsv7309eKyFh98MuQXNrD7H0QZrVAv4jz6cBCf27/2Nu
         IP2b9OQDjQc2wr1WGWCQgZyb/2CClnYe7L7NKngGtO7F+3FbZqt5/2y+yoQR0YFPWxIG
         Mh/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095191; x=1798699991;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XosdPSfB44yQfab2DiOgnEnbayPP1CLrZ7stCm/qP0c=;
        b=pT6yPwKR9Wjj42Z37zX0Cc/tduAEETme6oWQqkWgYvjaajUm3NNEjwFCBFouakBids
         HaGqPdpZhw8WQOmqtzMmngWulUXxHwJdntB1HXszH755lLXlPLaSauSBLRH20fH5d2aD
         A7Zurje0YdUZ1s2PLuTnuqa6ArylNuPp/BtA7bUwtyijFm2Bo0URoX8S0TC5vIG6LTEu
         3B3IHMhx9XMBI4zQGEtEAbYCGNTnRsVeiJ2s1Ox3eX4WauuIZcQifqYuOak/j7NuAy/j
         1Jq9M0hSXLjnaSr3tdgpmG/LQ8/ynFw/BMU0RnBMxJuxK4FKy1zs83JYh9IO7QE0ognR
         AAiQ==
X-Forwarded-Encrypted: i=1; AL+hErHhnbMFk3tuETpxaQY+z1A+q7m+WJ0sgQXgnoKBobGAopD7PHmhgstDlIh6ywjr/CicKME/OSpGsdcA9+DYypo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYSBkBfT/nl4v69qJK3ecUbYOW1bKgoTU8p5a3yEHoc2LBBQP1
	0Wf1GTVr+dELTaskqr3MGCgW+/T7dQA3S1Pq8VgWn2KobIXrwcx19SYI
X-Gm-Gg: AZFdTZeCZYuTNlrC/L7j1N5Rj/gF13OAxWm51UFazFKbc4hl23C42C5lqch0LHsM+d9
	NYA8YckLrhM+JxGgWRP/pxLDF164RTE8UoG0qEm8GGCxNCDnWDibZK+GWWQ9bTopLWOdaypiWqk
	Nx5hIjIPf1japXlJQGnv07mTkI0tNhe2UVj3aDlIFcC8NdaWh/upl8xbLvusgkDT4gbmCH0FtWa
	dKMHRU7RIkBCpHj9J4dCUM89m+BQNQbpXyAGQ3eVCJd57Nw4A4NsMzgeNnNmtwrCr02OmL9cI9M
	00ifas1NouaOml9OJMUVi+rKZeWUn/S4yK2ajDWLXG4frCv/mNKYYPjgwDgJlorUQ7Y8zRYKYta
	IUOwB9CnWx57o9Vfk/mNrVyEqgq6RtEg/jgJ9+Vbww7H84hfLfRP/8AfKKerp7cmzkx8CTDpoID
	EN1ReHX+sHVxbaw9/8iLvtQwoMAvPo/f08+kh1CoNAPMcJff2tbFKdSOZm32prg/bbT6jKeQoFi
	0dyG6O6l53O9IzbfoXToSE5xyd9SV+SQperEc/qx3qTxD4eFz2mBWohpybULcKc9Xe8j1TpMLzP
	K0Y+xuuZTQtpejOjNvhRUQ6UgGTuloipN1ijfeuHRNS61IvHQDc81qrLWQIpR/SshJHodZ1EW9B
	ue9vP+g==
X-Received: by 2002:a05:6102:2b87:b0:7db:2cf2:cf09 with SMTP id ada2fe7eead31-7ddbffe69a4mr2852618137.6.1798095190990;
        Wed, 23 Dec 2026 22:53:10 -0800 (PST)
Received: from houminxi ([61.170.225.237])
        by smtp.googlemail.com with ESMTPSA id ada2fe7eead31-7dd9087b5cesm4765236137.3.2026.12.23.22.53.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:53:10 -0800 (PST)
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
Subject: [PATCH net v9 1/4] net: openvswitch: read the datapath features once when sending an upcall
Date: Thu, 24 Dec 2026 01:52:43 -0500
Message-ID: <20261224065246.3615325-2-houminxi@gmail.com>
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

queue_userspace_packet() uses OVS_DP_F_UNALIGNED to choose hlen, the
number of bytes skb_zerocopy() copies into user_skb's linear area.
pad_packet() uses the same feature value to decide whether padding is
required. A concurrent OVS_DP_CMD_SET or old-version OVS_DP_CMD_NEW
reset can clear OVS_DP_F_UNALIGNED between separate reads, so
pad_packet() may extend a nonlinear skb. SKB_LINEAR_ASSERT() then
triggers BUG_ON(skb_is_nonlinear(skb)).

OVS_DP_CMD_SET needs CAP_NET_ADMIN, which a user namespace that owns a
network namespace provides, so the window is reachable without
privileges on the host.

Read the field once and pass that value to pad_packet().

Fixes: aea0bb4f8ee5 ("openvswitch: Pad OVS_PACKET_ATTR_PACKET if linear copy was performed")
Cc: stable@vger.kernel.org
Signed-off-by: Minxi Hou <houminxi@gmail.com>
---
 net/openvswitch/datapath.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/net/openvswitch/datapath.c b/net/openvswitch/datapath.c
index b2a0b09fd4a5..0454311377fb 100644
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
 
@@ -494,11 +495,18 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
 	    (err = skb_csum_hwoffload_help(skb, 0)))
 		goto out;
 
+	/* Keep the hlen decision and padding test on the same feature value.
+	 * hlen is the number of bytes skb_zerocopy() copies into user_skb's
+	 * linear area. If the value changes before padding, pad_packet() can
+	 * extend a nonlinear skb.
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
@@ -598,7 +606,7 @@ static int queue_userspace_packet(struct datapath *dp, struct sk_buff *skb,
 		goto out;
 
 	/* Pad OVS_PACKET_ATTR_PACKET if linear copy was performed */
-	pad_packet(dp, user_skb);
+	pad_packet(user_skb, features);
 
 	((struct nlmsghdr *) user_skb->data)->nlmsg_len = user_skb->len;
 
-- 
2.56.1

