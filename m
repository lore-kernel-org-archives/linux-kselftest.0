Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397904;
	b=r0Cf/RHrhvPvyDxwdslAYcRwJ61OoJFfxtD/w2rSJbIX9DQ8hum+KFz3i2XhJTgPmmHA
	 6IhZ56XaZmiXNNo03lx+vZUmoWljHeM4WzCI2Q/Gh25r8av+z0Y//EB+6VDyVU9czwFIw
	 OQf9UTlWJOmS1a66bz31sRlifxD/cl05d/ZF6kq46cmi7E7PXm5kmJpkDSZDbKg1/bEAn
	 /VdQ5GzgGKraFJcxkIiCLi9NZpNfyNK9yC+qIDBL2TYGzSuYqv7JJla+Fyrrsc1fRffPA
	 tH8xEWaI6Sk3G+2V4wH/3F+hfQHoY0/nN5KKiQZ+Y8U+nwG+7iGnKYP+c6rjAwpUOuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397904;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0uFddk1/m0Y+62LT0/FiOwxxHg3x/Ws/b7YzrUGKlf8=;
	b=bh7F7osipGroTcCwbyptFa2wGrNifLFLD5Lclp8YNE9d89OjZqG7+Psoo83yelE/yY3P
	 N3Vct525mxQgKNmYRDvQXyaChN/y4ZfctEIg2xFWAtLY4PDwOVrp9Dxtl2+wkLO6mGzaf
	 DFs347wXW/4TUmBe0IMeC153PSXMA07LHZ3GGlzCj0tDLSbQxM12yjNmEuFEBRF0UyewJ
	 3vwwER5NXc9SbYmiidP4wZ7BLqqz5C+ju1ZAwsZBRSmyPf7ZQydYgU4k1fbzqmx7GkSpt
	 aPjllru3r4cDOM6q7NkjtyEfJfGG61nJQ3+E8grnF+5uiHsQ4J9m0DDFgu2U4OTOmmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b="HG/t9/ud";
	arc=none smtp.remote-ip=203.205.221.190
Received: from out203-205-221-190.mail.qq.com (out203-205-221-190.mail.qq.com [203.205.221.190])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2CBB606A329;
	Wed, 16 Dec 2026 05:11:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2CBB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=HG/t9/ud
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797397901;
	bh=0uFddk1/m0Y+62LT0/FiOwxxHg3x/Ws/b7YzrUGKlf8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HG/t9/udZoMqJceOjhyyy91woZI5N+8gh/RA6Z+ivhTamJLQ+Audaim171nCQnROE
	 GPW1dcizsr6UmRS/YCuXqcqnFcbs00TCAuco2lXOKuFLVIwesfmakSTmNzJ/g3JBKb
	 qKabRDY7jnwWJ4NklHcwWPefmS/Yp8cTz48k5U5Y=
Received: from plucky.tail0b73e1.ts.net ([64.186.242.134])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 2C8010A2; Wed, 16 Dec 2026 13:11:08 +0800
X-QQ-mid: xmsmtpt1797397893t0yxuh5k0
Message-ID: <tencent_F373C8BA5367CEA3B8D6838B725AA82F9808@qq.com>
X-QQ-XMAILINFO: MzFuFcyvqEEC14n5GOAVC+qBNSQXIrQiCsm4mue0c05n6/BCUEFNgt6RhuJXm3
	 0JooL4eqFzTBzfJskDp9WXMJLPt6t3FwEONUYOapLdA5awm12W544jXbJ2i9GNOzkof1CYhNy7/r
	 2ZsafTHfoPa9YROtTvLYbEjAEfGifiBjKRhSqwoAJbcvpFf1IDuFG/kHrzRwkZsJ17uWKEr4XB4A
	 N4lju2cfWc9w2MAtVBhBC6iH7dOwjNdAg/sk5npNCN6R5yfEZ+EUKRrK36Ob1jlbuAvqWwk+134R
	 /oycaHWDGUjPUsjHmC6uXaCDkFCBXnZsSI9Ws9XW6Rqxkdt1548XCV/tqxv1DOLOm54d+/WWxNB3
	 s9BSvqfhRnGCjw43W5uxwa2QH4ZiVbd4XFhFrYBhGFJ5wIc86+ruwtpxPjJq68KvEX7fVbQH+7GN
	 9tWqEZVGeo07DiRBCc3sQ3usJHP9ptuvbCGlKeKFKmJFT3q6dEUEoGySkwloIom3qrLp+58MRUjO
	 Dlc5/za08cl3tWauj8SNgUKvEJrVhddYpdnkre8CGztA84ZhRnEd29mpVRTZPQGv+NjhEM9Hxak6
	 JPZL4d2SJ5pKSpJ5im787M9P5BBlTpPUNae0KKxr2GvL+95xkARLmO0UpQ0B0HJCK/xMynVDS8L8
	 xVdfCbc8b95B9spBcLaf67ChrI3kxh6jkqk1NUaBalvr6hT/LYpk6S877TWumLL7vmRH29VkPaVj
	 QXJu7j0JGk8OZ7NAv+jIJWLP1yzKcKzh0Pj7TgSXbY2pYV4d3UeplVrLJmF0RaWwYx5N5ukdDzu4
	 B6UcXnCxLgd618VRCfM9wQIYTyTq+2h2iEgGP/jPkVismiZ8RPgDWTW9nNP2ozPUKbYxCXu32FxL
	 wsJQ5LVN0XYA03E23xgjgQ7LhnnLFu1RU2PLA4pdAwuXIQUKC2upF2+ZVMlAdxZxZjz4UuRFDdFf
	 QXBjXDMIHuMkqX4qPYIB2VKwrzfG0DfkHMlz55KS2QMkbEvqyKpzU1b1RV12BiQBVGHqPKR/WHYI
	 tU57iACS0CvMbOTrRl2Vl6k6kuchROVRNbRkzqEbDspwWhZFVltxQmM1K1C1Kw7B1QyuuhRAYc/t
	 CcIrleYHNujyqj6+d3xBHb153iniDuFgseco9TEJ8O9mfiW5sfLISyp0OXY5k+fsNxD367Cqdb7a
	 yJL4scXoIyCluFtQ==
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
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
Subject: [PATCH net-next 3/5] macvlan: scrub skbs delivered across network namespaces
Date: Tue, 15 Dec 2026 21:11:05 -0800
X-OQ-MSGID: <20261216051107.1248419-4-zhenchenwang@foxmail.com>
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

macvlan hands received frames to an upper device that can be in a
different network namespace from the lower device. This happens on
the unicast path, on the non-local broadcast and multicast paths,
and for clones delivered to source-mode devices. In each case the
skb still carries metadata from the lower namespace, such as a mark
set by tc.

Scrub the skb before changing skb->dev on these paths. Local
broadcast and multicast delivery already goes through
__dev_forward_skb(), which scrubs the skb.

Signed-off-by: Zhenchen Wang <zhenchenwang@foxmail.com>

---
 drivers/net/macvlan.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/macvlan.c b/drivers/net/macvlan.c
index 06079c697772..117f74b9bdcc 100644
--- a/drivers/net/macvlan.c
+++ b/drivers/net/macvlan.c
@@ -237,6 +237,7 @@ static int macvlan_broadcast_one(struct sk_buff *skb,
 	if (local)
 		return __dev_forward_skb(dev, skb);
 
+	dev_scrub_upper_xnet(dev, skb);
 	skb->dev = dev;
 	if (ether_addr_equal_64bits(eth->h_dest, dev->broadcast))
 		skb->pkt_type = PACKET_BROADCAST;
@@ -423,6 +424,7 @@ static void macvlan_forward_source_one(struct sk_buff *skb,
 		return;
 
 	len = nskb->len + ETH_HLEN;
+	dev_scrub_upper_xnet(dev, nskb);
 	nskb->dev = dev;
 
 	if (ether_addr_equal_64bits(eth_hdr(skb)->h_dest, dev->dev_addr))
@@ -537,6 +539,7 @@ static rx_handler_result_t macvlan_handle_frame(struct sk_buff **pskb)
 	}
 
 	*pskb = skb;
+	dev_scrub_upper_xnet(dev, skb);
 	skb->dev = dev;
 	skb->pkt_type = PACKET_HOST;
 
-- 
2.56.0

