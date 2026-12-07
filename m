Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606744;
	b=YzCph2VzAvh+u9uQK+/u70bVVyHVLksFwW+9hSYLBuSbdG8RKSZvaZoRS9Hgnefv0GxV
	 xjfo9kyOUaT5uepRcCQWOQ1NMnRYcRIogXr6yvrdPQPsop7Zxyt08uwazzvy9X/wAfSDW
	 OquCF4UUGskUiOW+k0ERTknwkmYVpL6/pXkiREsDEBl8MXsTdSme4GghTl3joj5vCwluY
	 gppFas/mRw5hDc0wD6MiNFgpN6fvuEEmaL/c7cfg3Zq3JA4pRZaHZhKBlC6py9V+yCU4Q
	 iq5jArKEeBpTMOQOWAD4pFjW2G4KesUxB06LGy9SauDlZiBtmgkL6OOPTCaa2/OYIXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606744;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=XykY06JKK1FKLOcekh/zZjCbAVrZfUU28p9dYL7gGcs=;
	b=n8BPaFlIL3noFb7fqMxl3Ybci8HcZI8wevwJPaNvoQJ08lICnRCdiJcj324NxD9qI/Xu
	 R6EL5+rMJNA+EajbflKymyHSH1i/EzIWD90C9KSEl3QGpanyI1VDMcRgSEMuO/Zy0Uv4B
	 E3dVdhPLA4jqL5RA6IR7bbvHoajaSS5ttcp43ElWvodRiaTC7SBq/5FDnmFxruh22+Lo2
	 cWr7ZefbsQixIJQgEbkbMeffUR6O1Pbi4o1ufw69594IqYTaY6ZQ43mkz1S5BeD5S60Ee
	 Iq4EyvcwwqE3c1Gn+aNhNdTKQTtN8A+L3Jigg7JxH195KvVKPL0wgexcjz+8W1jS27Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J0TX+Dyw;
	arc=none smtp.remote-ip=91.218.175.128
Received: from mta0.migadu.com (out-128.mta0.migadu.com [91.218.175.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD25E606A31F
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 01:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD25E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J0TX+Dyw
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6ELxiAYEUamKrapBQ1KTU0vHrww9jCIOeSkpefy/KCA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796606743; v=1; x=1797211543;
 b=J0TX+DywDHqBAF+54zpKpbs7PggWcS0Szb2fxNg8lqkiHOKtojOYvzip9N/9qjvOykrZtbcm
 m4315Ftj35NRsV7nNaDeFv2bwGj+UTIYP+um9zlJ9oVzp3O6lfwQu1s/gGPMr74kuxKLrxsMg6O
 1kDP3brV0VdylLmtuOCCE3CM=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 25db4625394709cc;
	Mon, 07 Dec 2026 01:25:43 +0000
X-Mizu-Trace-ID: 25db4625394709cc
X-Migadu-Flow: FLOW_OUT
From: Hangbin Liu <hangbin.liu@linux.dev>
Date: Mon, 07 Dec 2026 09:25:11 +0800
Subject: [PATCH net-next v7 1/6] seg6: split final End process out of
 flavor processing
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
Message-Id: <20261207-srv6_flavors_endx-v7-1-915f36aaaa35@kylinos.cn>
References: <20261207-srv6_flavors_endx-v7-0-915f36aaaa35@kylinos.cn>
In-Reply-To: <20261207-srv6_flavors_endx-v7-0-915f36aaaa35@kylinos.cn>
To: Andrea Mayer <andrea.mayer@uniroma2.it>, 
 Andrea Mayer <andrea@common-net.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: Hangbin Liu <hangbin.liu@linux.dev>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Hangbin Liu <hangbin.liu@linux.dev>
X-Mailer: b4 0.16.0

From: Hangbin Liu <liuhangbin@kylinos.cn>

Move the final End forwarding step out of end_flv8986_core() and return
success to the caller instead.

Currently end_flv8986_core() performs both RFC8986 flavor processing and
final End forwarding by calling input_action_end_finish(). That couples
flavor handling with the End-specific forwarding path, which makes it
unable to reuse the same flavor logic for other End variants.

Split the two steps so input_action_end() does:
  1) end_flv8986_core() for flavor processing
  2) input_action_end_finish() for final forwarding

This keeps end_flv8986_core() focused on RFC8986/PSP flavor semantics
and makes it easier to plug the same flavor core into End.X/T later.

Reviewed-by: Andrea Mayer <andrea.mayer@uniroma2.it>
Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
---
 net/ipv6/seg6_local.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/seg6_local.c b/net/ipv6/seg6_local.c
index cd93b72a0b22..fc651a83e4b7 100644
--- a/net/ipv6/seg6_local.c
+++ b/net/ipv6/seg6_local.c
@@ -940,6 +940,9 @@ static struct ipv6_sr_hdr *seg6_flv8986_get_srh(struct sk_buff *skb)
 
 /* process the packet on the basis of the RFC8986 flavors set for the given
  * SRv6 End behavior instance.
+ *
+ * Returns with skb freed on failure. On success, the caller must complete
+ * final processing and forward the packet.
  */
 static int end_flv8986_core(struct sk_buff *skb, struct seg6_local_lwt *slwt)
 {
@@ -1000,7 +1003,7 @@ static int end_flv8986_core(struct sk_buff *skb, struct seg6_local_lwt *slwt)
 		goto drop;
 	}
 
-	return input_action_end_finish(skb, slwt);
+	return 0;
 
 drop:
 	kfree_skb_reason(skb, reason);
@@ -1012,6 +1015,7 @@ static int input_action_end(struct sk_buff *skb, struct seg6_local_lwt *slwt)
 {
 	const struct seg6_flavors_info *finfo = &slwt->flv_info;
 	__u32 fops = finfo->flv_ops;
+	int ret;
 
 	if (!fops)
 		return input_action_end_core(skb, slwt);
@@ -1025,7 +1029,11 @@ static int input_action_end(struct sk_buff *skb, struct seg6_local_lwt *slwt)
 	 * information extracted from the packet, e.g. presence/absence of SRH,
 	 * Segment Left = 0, etc.
 	 */
-	return end_flv8986_core(skb, slwt);
+	ret = end_flv8986_core(skb, slwt);
+	if (ret)
+		return ret;
+
+	return input_action_end_finish(skb, slwt);
 }
 
 /* regular endpoint, and forward to specified nexthop */

-- 
2.56.0

