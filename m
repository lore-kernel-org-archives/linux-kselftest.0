Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397897;
	b=nrnFtOj8Bf73byVyHCEgypxo6LUee8PEF+c9GVtVWAV+d3Wb96ZuCtw4gIgzciq9/OkK
	 pmbaHA48raXQ2Baoim7WllLYbkCUPgY+1ltMqcUL+rPe0ASZtIM3HYIXphjjDwhXw2rfY
	 kFHtbI67uFExi4UzxTariORKp3R+d0+Iy4MQrTuu2r2zGU+siVpUEbpsmelLhTNu5yJAz
	 CPBq+DDI1R6zTyK4ua7R+7slqvP44oMLcomWUkimVfPuOYsu/poTz9sr4eVyz2w0engXg
	 fIIRRpANmwjZr9KLNFM/NFRwvEz19o+RVuRbcODbzstYYOnxnHyP6SGQGaGvKg0QOgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397897;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rl8e2jMInVrWz2oANGDq4INTVcifIOT0fXBIgDnDySs=;
	b=n3oJGwNFS/OFTWJuHshLSj2JM+4jdTDZbISlwpL6/nGTv/GjTPzNrVm7gxuBpLDLr1jv
	 H76vsaXDWc+N6OUHShUW0SJQbC3c8kh70Ug4bgbYYnQ3mRbA7lxSaBEt0SCNErmf/mgyP
	 jPEmajMw8QQ4c3mAdanmIzm4UN158ysUxvca69P4WBeEajKUGQOKl3xl3ZGlrHPb9nC5I
	 oc0l+vp9yCPkOYq3Fe+yFJQmh/C7bMIqi0S1eo5JTu91GLoSvT5t32dPbL6ckZtNBTXrX
	 nHmCSv5tvxgJy4Ja+d6lYoYH9vSJ7cN8LzhGlmXJDtW0l0BHSSFaBRlhyApiRGaFX5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=hYtBV2iB;
	arc=none smtp.remote-ip=43.163.128.49
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01CF8606A324;
	Wed, 16 Dec 2026 05:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01CF8606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=hYtBV2iB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797397888;
	bh=Rl8e2jMInVrWz2oANGDq4INTVcifIOT0fXBIgDnDySs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hYtBV2iBQPVbN2qyUdxBS2FMXMlF0EI3qrUJ/hVOqXHVEbiHDrFVubjF4HkiwscW9
	 nleByWQXRxlZHSRonkeYyTlz7dUf6rFP5BQNDyBivyXdCuDxY2oq0egg3ymMRJyXkC
	 hhH+ffg/mGdJsLEqImmaIGAOgrLCvi+VMP3h9bUY=
Received: from plucky.tail0b73e1.ts.net ([64.186.242.134])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 2C8010A2; Wed, 16 Dec 2026 13:11:08 +0800
X-QQ-mid: xmsmtpt1797397880t5vqq9yf5
Message-ID: <tencent_C40532DD94BF73342ED820879C326A26A606@qq.com>
X-QQ-XMAILINFO: MbQ6VWviL2sl4OwtSx3Si+Q8/b+8IODt45mtgnUarlIdO5Tu3gM56pM9+Wp6Yg
	 pQkGkScWYAHnlutPo9A6BYFeMi9xZG0rIRMV9opmQIQbiYKH8xoKU7RgcUHrBL5c49o5pP0ai2DN
	 Iv/maTPuANrG5My/9XNlVtaDn8GN33h1A05gkfvlsc9MYJnxI/cvmgyXvyQb3aNO+dvovxF+xcB+
	 Hk5lcJTWA6d1BCo5nWQHEvVbpx0QvBT/6uLZyuJKhSZeiTAobQaopcI+qJFkj1Dj7y/ehueuWTET
	 pn3koSELaP326NPeeELktGl/CoWUQSy4IYjamVi4p4DL8QtaAr/Nj0l2bH512I6wp3X1BrUJkkW1
	 o3ryfWOB2x9iEP5VJK+foNOldZvvUD9Ds0Ar1L/eai0sz8RNDupK275JF2LbOOhpMliILMymaQ9/
	 HPNutMVBbtpY/+WV0CKS1VGivuVBmakztLAjT005PSTEgbrka74LWfLz8PYJjlvYIzc2oU+Zan/s
	 WWM4rhGT/k7gZyZLs9EhBIgLfrN4vNOIO2j6EpkrNAs5V8947OXvH6byU83aWRp19J2x65JgzrRn
	 sm5Ngslyh1SA350S+Ezf+hHSYGrFKQlcXG706MQ5LUIy+oybpza3i7BYZ5SMgH6Oi4iSgqAJz2we
	 23Mw7RfNc/kCKxS8zDLUPZKbpDMx8OjGR3rd/4GVK0ItFiVJdh6BjJLVU0mip/CrKT18UHI0LQzZ
	 8MQDvHB+jPq3/yLktmivjro2mV5FKMhVWgamYS8seL/coDlfr3t9FQLx7hqGaFNuucWFuchAF2zZ
	 K9ZD+zQiHvE6vf5C0Q7IwEIx8PnyooXxg0EpdODVMPxmhWIgOgbLVhNbtKzKAFTsNfGWFdhxR2uE
	 UZsexltkX6kg1aN684369yqJXD+GXmZElXoUQt5SUbABozc5Dg2GGB90WJ0GUqCV5g8ZVvuoKi3T
	 3aAO4XhMcfYYMD2Zpl4+toEObzOsc7WXgKpgNKuZ8Y3OjB7Pe0jEoNr2NK34DP2eHo4Ypi7pt7hb
	 KUUdoy9LSN2CXvvEAhV/6lfL04mY6VZElSyXO5V8+F5bSNjjKon7xXTqUjFrVCyXtFZHQZ88pKYf
	 ja54fPTzLmt94FkskbEdjmSxpqqlLZHhPXvOxBi1Yl7O0mbKEJcQ071/xVfQ==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Zhenchen Wang <zhenchenwang@foxmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhenchen Wang <zhenchenwang@foxmail.com>
Subject: [PATCH net-next 1/5] net: add dev_scrub_upper_xnet() helper
Date: Tue, 15 Dec 2026 21:11:03 -0800
X-OQ-MSGID: <20261216051107.1248419-2-zhenchenwang@foxmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216051107.1248419-1-zhenchenwang@foxmail.com>
References: <20261216051107.1248419-1-zhenchenwang@foxmail.com>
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

A tool-assisted review found that VLAN, macvlan and ipvlan pass an
skb to an upper device in another network namespace without scrubbing
it; in UML, an nftables rule in the receiving namespace matched a
mark set by tc on the lower device.

Add dev_scrub_upper_xnet() to scrub the skb before skb->dev changes
to the upper device. When the namespaces differ, it calls
skb_scrub_packet(skb, true) and clears skb->priority, matching
____dev_forward_skb().

The receive path can resume at another_round in
__netif_receive_skb_core() after the software timestamp check, so
the helper keeps skb->tstamp. It also keeps skb->pkt_type for the
VLAN PACKET_OTHERHOST check.

Signed-off-by: Zhenchen Wang <zhenchenwang@foxmail.com>

---
 include/linux/netdevice.h | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index d2d1371abe31..40b4b0427bd5 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -4545,6 +4545,32 @@ static __always_inline int ____dev_forward_skb(struct net_device *dev,
 	return 0;
 }
 
+/**
+ * dev_scrub_upper_xnet - scrub an skb before delivery to an upper device
+ * @upper: destination device
+ * @skb: packet received on the lower device
+ *
+ * Call before changing skb->dev to @upper. If the devices are in
+ * different network namespaces, scrub the skb and clear its priority.
+ * Preserve the packet type and software receive timestamp.
+ */
+static inline void dev_scrub_upper_xnet(const struct net_device *upper,
+					struct sk_buff *skb)
+{
+	ktime_t tstamp;
+	u8 pkt_type;
+
+	if (net_eq(dev_net(upper), dev_net(skb->dev)))
+		return;
+
+	pkt_type = skb->pkt_type;
+	tstamp = skb->tstamp;
+	skb_scrub_packet(skb, true);
+	skb->pkt_type = pkt_type;
+	skb->tstamp = tstamp;
+	skb->priority = 0;
+}
+
 bool dev_nit_active_rcu(const struct net_device *dev);
 static inline bool dev_nit_active(const struct net_device *dev)
 {
-- 
2.56.0

