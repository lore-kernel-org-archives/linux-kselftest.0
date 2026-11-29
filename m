Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963405;
	b=sCUIp/rbxZlSPPENUdheKaZGhH939Caui75I6JdX3rcGC1NKstHrPxzFDcj0ctXVLhA6
	 bl1DAXPzAqhMApHrjh8IFM1v2r+RMImmHZdkhgp89aMXPLGcj84ueSsmezXAXpD0xSF6e
	 FvJ5dW9B/RK06GysOJisuw6oGyF4DKq2QtJCw7osNJ6FJqoi8bYp0oi5SbOb44OFfn6D1
	 J4n89sVhGcoySh5qloxEIwA3CT6JxDcRqAd5u+557jwAUQln7lTHPm9YHwZXtK76FMWEw
	 WJl4KkairvXZUByIUs+CHsaqhkCGlnknTDJ/YP51hUDZhCwEpXGmMQlPnNgsVnxZA2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F/lXETsMHWwhL/Se3RBj7YCJPhpcu1kDGvtDS5Jmq2Y=;
	b=CjfzL6AaHWNR2UqNZ0nC2mdpyfV6gF5qGCPcqkV3g4Rn5bAf6J/NKi5lkwdqVECnfpL7
	 dmkRkTBcg+emI9hjiDrgCF9B1itW3frc4AuSu3M0pLjf0NBMLCXLxF9EFBVV8JDrSNvwo
	 omcB8o0scukwBvDiye2NqiXY0NZkM1Um11feVYog5Xte2r1b0wlcCO1dBkvc+bXPAvPYc
	 wEoGaSNj+8lMQ97EkSY/P45bSI4oYQzyZ32stSxFOOt+wuO03TsP4WwGnGe4c12gzkXkz
	 PuLkbHH2qE5qmDoHyyjepwfMZ6kBfskKQUU+To3FFLxkN07iJiSX2cpy7anqv3Xnu8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fFL8ZtKm;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC696606A68B
	for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 14:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC696606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fFL8ZtKm
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c51bf011392so491940166b.3
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 06:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795963403; x=1796568203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F/lXETsMHWwhL/Se3RBj7YCJPhpcu1kDGvtDS5Jmq2Y=;
        b=fFL8ZtKm5i6f4AZ+/dh/ncbF7LIK/MDx9kNsK1W0xbKr/jvctpq/jT8fbek3bzg492
         NRndwsOqLoNr7P/WV2klQMXjMVVP5YPf3p8c7xWdV/aISWDphbfzeCTOR6CUIkPys+Hy
         6Irr1UmBHtmDNoq1HMwWJU9bFJ9VqKjuMAxSDG1t0iqKAdw0wtZl+z/zE1Z9/xCMTimp
         4tV5K8JrrIL6iygO8DWB/lMlCKMZZadeq76qGokqoLbyss+z6bN1oSFCs46KzzpWum2J
         cNiaMddRAwvzXbCshBM+kXop1GeU3zw4pFNzsPF5dLB8Ht96SLWRw3Q8iP1vC4+SglBs
         YnSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963403; x=1796568203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F/lXETsMHWwhL/Se3RBj7YCJPhpcu1kDGvtDS5Jmq2Y=;
        b=iCneTy1dsncIc7xwzLImVEYTsy8N+plM3dajB5RhaNIACKgpSYEdx1+XFbn9Dhz51C
         pt7G5T0yFv7v+33hQ7UsfheuRkIRgRS9fL+/j9giZ07gtleGLSDOIDLXxvPJxfVGZTQJ
         qCnfo2CQGrVyNlnGafY/GP0Td1mpBrq57+VelkgkgPTdQO7XHixeMnpA52PCmP90MS0p
         8YKPy9mf5lRerDx6XUTC+Bcgk2AiIkTwaTYK/y6I7gg6LyPOW8s4YQQy3xl4cE/5bBVi
         kjt1KFzo/uC+WCPhHD8u7Qyu/FJ2+tr6dKmGi0zqgkyncovSsJ4TEn0cZH3NJHeV2gNk
         oGuw==
X-Forwarded-Encrypted: i=1; AL+hErGHGb7X/FVFzHftRPm9YO8w96m4J/2VWMzzkNQmcWOkKPoAeJi2u+RSLxbbRHBYryE8OsaQ8Ky4Sc1hAskTBZ0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xemMuRF4d01JvgwUi6yWNXPlxZSeF7bQi9SR9gEdnVej/c6mR
	COVHXKZwW0CU5tCIk7XFsW07oE8/ihie7V6ZfFPsuNkqAlnIMmUHy6F1tkwnhaSA4A==
X-Gm-Gg: AZFdTZeCBCns4Fam87EO2w90Jn9TVyO/jrCsO52ShQlbSBxjydeCGgo9jRuCABplZ4r
	zg/doB1NE6aX1IIBtEiBYp/kGfZsk+9PcHNxiqbEBPuighiiD1Cuv4VdXQ9T9Duu6Y7+ZteX6WF
	+LeraCiIKCoJgGIlwsdF2M9qWABpPI566+AbV4bUHu3xDgBd73T5zaJZN7qcJDpOijIFPJ3M3xQ
	FcTcSHtQyCV0V2G/lsPvnMgu9Jv+u/tyLmp8lvuqT6iAfH8aAejsJddOErc0C7iKZQeergVp5mi
	Qfg0JLJvDr4w5cCnMmR0VsD2O0ZCzqVNqN6VjTLFOJ8GKLUzL36rUhUlIYGj1VzZVAtOrdednz2
	E0oTPNm/p+O25+kcJYoq9sTNWsWlJELruzmpFI7LQj+tpPlyuedBmLrGGk+8x5uCKNj7ArqGgGe
	hPNZxj8qKN2TH/noF5Yq7Tt020XId233Wkag/GmEiWZ0OUmB0+c7AW3EL0TOfV/a9EgL9g73jFW
	Or7r5hjZGqGOr3i/20V96a+PDZzih1c0bm1faD76tvOILrdimxeDY8VBN0cdz9NlLShzMwREOu2
	zIdHHWgdJhWY8qauy3XQhXvzJKgy3HUlRseoyHceMl4OzTdT4cVJxlnv4B0fpokzvMlwsqUA1ay
	9wpKSPX7DlMs6YjUetU2/XmCUoAX3/gAx9x0UI1Kywq9v3jNfUf7ETa7hZQ43HD3jcmKcbBQ6Y+
	eJ/Im8YEXTMaIQya+Ng04Z2n4woanMyxRZJAfchDqHVUm+zgf987nUQ5DNGiyhn5ZkhiHmN7ZMn
	JRb2aZvDVDr+V2wO81eJulG/cLZnTtTbdRLJSVHHBJhNPBKCNqcLbaWF6mSVE7bHE3fRvsZd3wK
	sB8gqBrVTs1Q
X-Received: by 2002:a17:907:b053:20b0:c46:7645:86c with SMTP id a640c23a62f3a-c513acaf9dbmr1773838866b.47.1795963403232;
        Sun, 29 Nov 2026 06:43:23 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1057883266b.35.2026.11.29.06.43.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:43:22 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Qingfang Deng <qingfang.deng@linux.dev>,
	Guillaume Nault <gnault@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Haoli Zhang <26031212468@stu.xidian.edu.cn>,
	linux-ppp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next 2/3] pppoe: transmit without the PPP channel lock
Date: Sun, 29 Nov 2026 15:43:18 +0100
Message-ID: <20261129144319.1489366-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129144319.1489366-1-julius@bairaktaris.de>
References: <20261129144319.1489366-1-julius@bairaktaris.de>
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

pppoe_xmit() reads the session's device, session ID and peer address,
which are set before the channel is registered and stay valid until
pppox_unbind_sock() has unregistered it, and hands the frame to
dev_queue_xmit(). It never refuses a frame. Set lockless_xmit, so that
ppp_generic calls it from several CPUs at once without the channel lock.

pppoe_release() and pppoe_unbind_sock_work() clear pppoe_dev before
they unbind the socket, while frames may still be sent, so annotate
those stores and load the pointer once with READ_ONCE().

With one iperf3 TCP stream per CPU over PPPoE on a veth in a 4-CPU KVM
guest with lock_stat, ppp->wlock was contended in 805475 of 3245131 and
in 530957 of 2517080 acquisitions before this series (two boots, three
10 s runs each). With it, a kprobe on ppp_push() counted no call while
pppoe_xmit() sent 2684816 and 2316508 frames, and lock_stat lists no
acquisition of ppp->wlock or of the channel's downl.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/ppp/pppoe.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ppp/pppoe.c b/drivers/net/ppp/pppoe.c
index de6edc31790f..f14ed72eb9d5 100644
--- a/drivers/net/ppp/pppoe.c
+++ b/drivers/net/ppp/pppoe.c
@@ -400,7 +400,7 @@ static void pppoe_unbind_sock_work(struct work_struct *work)
 	lock_sock(sk);
 	if (po->pppoe_dev) {
 		dev_put(po->pppoe_dev);
-		po->pppoe_dev = NULL;
+		WRITE_ONCE(po->pppoe_dev, NULL);
 	}
 	pppox_unbind_sock(sk);
 	release_sock(sk);
@@ -523,7 +523,7 @@ static int pppoe_release(struct socket *sock)
 
 	if (po->pppoe_dev) {
 		dev_put(po->pppoe_dev);
-		po->pppoe_dev = NULL;
+		WRITE_ONCE(po->pppoe_dev, NULL);
 	}
 
 	pppox_unbind_sock(sk);
@@ -639,6 +639,7 @@ static int pppoe_connect(struct socket *sock, struct sockaddr_unsized *uservaddr
 		po->chan.ops = &pppoe_chan_ops;
 		po->chan.direct_xmit = true;
 		po->chan.xmit_offload = true;
+		po->chan.lockless_xmit = true;
 
 		error = ppp_register_net_channel(dev_net(dev), &po->chan);
 		if (error) {
@@ -814,7 +815,7 @@ static int pppoe_xmit(struct ppp_channel *chan, struct sk_buff *skb)
 {
 	struct sock *sk = chan->private;
 	struct pppox_sock *po = pppox_sk(sk);
-	struct net_device *dev = po->pppoe_dev;
+	struct net_device *dev = READ_ONCE(po->pppoe_dev);
 	struct pppoe_hdr *ph;
 	int data_len = skb->len;
 
-- 
2.53.0

