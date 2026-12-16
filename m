Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397915;
	b=Sb8pVVZFJIBXNgx/0gY46/5ZhIXH2uk9hlfej6yv+ZyrGTIcVYw0Jk7ZZsKfdvOMvqEw
	 UN5S3RjA6ZRQIqCM0AFvCvaRrOuC+ic3tmcrLZtoGTGs4D8YxfAPZss98wJLzSwiXzKpz
	 mer9VsCtuNtSTFXcsJ5v2S30DbJQS4BnI4L9hddOKmBNQ2SyRacMGNgiL56LCFV6/tsAI
	 oTinS5d0yfO5YmEajzsnHfmqkRJyVu+rO56NOajzfzGNRa9VUmowHqS6WV/cTipSUDl42
	 C2qU8p1N/2i7mkwRK/ws16v4jvoVy973VvZGJw4NrQztQt51UmHiVi1Mxnf40EtvkiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397915;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8fQclv4oAk8JEWK1QdOjs5JwTZPWCMK5zM0JCYcrUqU=;
	b=sZMgXAjOoToxvIupLYVln1wB3vufjN+38dfbUi1sMsh1pr5GV6LL8+JgTqqUZ8Xx2zZU
	 ZU/zBvRNkjltH7pp8tu/YFyH6jJZEiHvSUXJGQIOFDIaaKsNG9gFYGQKW5V0Tk2pBuTcl
	 8q7avd5sRKrBn/FHxZtmJ26GfvRe8T3+kNVDMbgCMtzCZoI9U98/Y4cUYznEwZ2w2bkdb
	 UXj8Fzg5plVFuY3zLQZeBhiE/99OZPfwElAIDTDh0somKVhZdJUHXv0sF4gijzlNLhlVY
	 vv0rGxlT2JO6YfjKpU2W49g0W5N8d4UnEN9akmliRhjWprWdcokqGMiGMd7IY/OIbjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b="U/QzQhwA";
	arc=none smtp.remote-ip=43.163.128.48
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B731606A327;
	Wed, 16 Dec 2026 05:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B731606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=U/QzQhwA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797397907;
	bh=8fQclv4oAk8JEWK1QdOjs5JwTZPWCMK5zM0JCYcrUqU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U/QzQhwAjkvMOuXbeguHFjj4VG9RdbUwdCL87oeolxRdeiHIgc1p++FciNcmBSILj
	 eA8ovnKpJ689KXXoeacAlTBDGykjpn1yX4w6jAKf0X6mI/8G6GMrnGIC/kVbG5taMH
	 vyL6u4OWM/1bCUhbMtbfMOp6uxj4Pi9/Jd1l/RIs=
Received: from plucky.tail0b73e1.ts.net ([64.186.242.134])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 2C8010A2; Wed, 16 Dec 2026 13:11:08 +0800
X-QQ-mid: xmsmtpt1797397899tmz2bw4by
Message-ID: <tencent_86C1536ACEE8B80D83C7727AA8B69838C808@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5QBmE9LhH9KQWNFLS7yEqCs5dJea8zHkzIfupn8x5jX2RmRFfn2
	 1ugbE0HbLf+qk5xt+TeNTxKwe0qwcpV2r9EQAuVqW4o/s99GKWqsyjuwOyAEDr2ISZLKLZV5VSV/
	 NWBISGeRvwCyv37NhbeT1iBElaMK2MHIHktVCzKNOwOKkgy5HRoeo44kuLc3/bP+cdJIXZo3koE4
	 JZygGE02QAhAKfNNmAdExT6c1/BUwe6y/C30FCsmZqkzLnJJK8AEPSRNyD4TUGEO0wnC1zcI+Br9
	 1fh9PUKvw/LbbdpFl2I4Eas7cVjCl5FmwxhFIl+wXVFLnAx2NO+x3dUvaFzxSVL2vBxAJgAtUin9
	 7BygdUE4WfpbJho1F2FwnbGIoZX1BGtx5zQxRX0Bk7/IhkxebwWGJ0fguQ6O+MXpImMAiLCW+J6o
	 OZ4P8YU3Qmv224FcIB68icLnhPNJYPB3j1S5gDlWQF0mInVQmtk6th9WrBWd5FAKcKdJXj2eGge4
	 o7smLZY/ScnmZZ67UoE+ElKLk59HOKI6D/7o/PNLXd24aUP5OfUIHFWiYiHiuwyOKhz+MMYV5/GW
	 Mdgjxla38WNHNPjy20DFsHlddUmi8HeqyY7N180S4ESzLKaQ03FCo8ehavMbjwlrw+jAWtfYZHUw
	 hArPHTl8GvqT4hZFIjzUn2myJXrbA8Wb8W32pNxoGBWMcsdsrXHOaZoVX/1S3YTnO15030wEkodd
	 sljdpGKlPSHBCtGLPWSCZmJDBGRytAM4rcTiW5rmmm/6Pi33clrd5hp/xXJJfCNnjm4hwtCWKYbT
	 Apftp3UqS8sPNiu8pqD8LlsxpqW8TwYoyfqgQseR5mBR+TwVgRSEwWqZ0Yk9G4YG0btOIcBxASj2
	 gzNGooAulc43xRj7owrrbJ9krP6rnkMdnBi61ukbhGXBc9Srqq0cFvFJXsbY8NnY6hF+/FQTD0Su
	 My8X5Xkjmy0z9x1e70zZuqMMwx6yvv9WGu5s/LbkGQZSqN1lf+6oZDpJ30X2U+BmwTbDZSBvxxAx
	 NBkjT4EtxwpTYTQ9xS0h/KCWzxs+0Jt1ATf9qD5relgNlon7uxSe6uHs7xCxCP5+IFUkuOMgevCx
	 l+YuAn3wjFioVzqfQoDC4ckZkCgv1M9CswJy9Xkcqb3JnH7oQ=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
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
Subject: [PATCH net-next 4/5] ipvlan: scrub unicast skbs delivered across network namespaces
Date: Tue, 15 Dec 2026 21:11:06 -0800
X-OQ-MSGID: <20261216051107.1248419-5-zhenchenwang@foxmail.com>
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

In L2 and L3 modes, ipvlan_rcv_frame() delivers incoming unicast
packets to the ipvlan device with skb->mark intact. A mark set on
the lower device can then affect routing in another network
namespace.

Commit b93dd49c1a35 ("ipvlan: Scrub skb before crossing the namespace
boundry") added scrubbing to this path, and commit c0d451c86ca2
("ipvlan: remove excessive packet scrubbing") removed it because
setting pkt_type to PACKET_HOST could cause incorrect delivery.

Call dev_scrub_upper_xnet() when the namespaces differ. It preserves
pkt_type and the software receive timestamp. Also call
skb_share_check() on this path so the skb header is private before
scrubbing.

Local delivery, L2 multicast, L3S and transmit paths are unchanged.

Signed-off-by: Zhenchen Wang <zhenchenwang@foxmail.com>

---
 drivers/net/ipvlan/ipvlan_core.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ipvlan/ipvlan_core.c b/drivers/net/ipvlan/ipvlan_core.c
index 9bdfe403bb8b..e713ec4fdb94 100644
--- a/drivers/net/ipvlan/ipvlan_core.c
+++ b/drivers/net/ipvlan/ipvlan_core.c
@@ -330,17 +330,18 @@ static int ipvlan_rcv_frame(struct ipvl_addr *addr, struct sk_buff **pskb,
 	rx_handler_result_t ret = RX_HANDLER_CONSUMED;
 	bool success = false;
 	struct sk_buff *skb = *pskb;
+	bool xnet;
 
 	len = skb->len + (local ? 0 : ETH_HLEN);
-	/* Only packets exchanged between two local slaves need to have
-	 * device-up check as well as skb-share check.
-	 */
-	if (local) {
-		if (unlikely(!(dev->flags & IFF_UP))) {
-			kfree_skb_reason(skb, SKB_DROP_REASON_DEV_READY);
-			goto out;
-		}
+	/* Only local delivery requires checking that the device is up. */
+	if (local && unlikely(!(dev->flags & IFF_UP))) {
+		kfree_skb_reason(skb, SKB_DROP_REASON_DEV_READY);
+		goto out;
+	}
 
+	/* Ensure exclusive access to the skb before forwarding or scrubbing it. */
+	xnet = !net_eq(dev_net(skb->dev), dev_net(dev));
+	if (local || xnet) {
 		skb = skb_share_check(skb, GFP_ATOMIC);
 		if (!skb)
 			goto out;
@@ -353,6 +354,7 @@ static int ipvlan_rcv_frame(struct ipvl_addr *addr, struct sk_buff **pskb,
 		if (dev_forward_skb(ipvlan->dev, skb) == NET_RX_SUCCESS)
 			success = true;
 	} else {
+		dev_scrub_upper_xnet(dev, skb);
 		skb->dev = dev;
 		ret = RX_HANDLER_ANOTHER;
 		success = true;
-- 
2.56.0

