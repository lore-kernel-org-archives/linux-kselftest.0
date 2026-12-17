Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526458;
	b=J0K9qzLYCjuhw7xAlTj2+oZl60ffRfwraBWapbBjgwx88B2LyrrHE63w085IgmgpgH5R
	 DxkDqluAwi4/+/8VoDJ0D2Zklm10RyaNp6+RmLaj3BrL72EQ1FlrDi2XPCVtaJBHTmtBB
	 o5KA8/3vvKiZavJRwtfOya3skly914yqO0aStV3DgXdEf+Gvx60xrOJrnfPU9yoZ4qkZ7
	 vpb2tqtQTJCZJ2haGvYPePAv/YCsJw1YFB+5Z30ZN3LXB02qWD7UCM/+ZAIZD7++/qxQr
	 61jZyugfjwb9AzWg1D3lLIGswEqtSRVc/UfeVUjcQwT/m6KntTZadAI0Em021Cscx1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526458;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FHdf2LilOPL/S7t9CW0d2W3yQf5Z5NIEb+l98doK8wA=;
	b=fMfYlJIm7Ng9Rr/O4uRf1MaJ4g598aPp1igJfJQQeKdWpB8n/MfIRCLD0wQAgeoxBWct
	 xgfhjuXtHry8z009T/DsNzr/QMhX7GvOgRnO5dpFw8PQZi9AosY0REhlfAtw7bKcD2HI1
	 VFNjeiFDm+uMep0Cpn8FUwFxgZ1bh9JfoPxiGOdW7hLM6WJLYkaXcsdPSXbm5HRB4/aCB
	 1ZDQGLexetiz0XY+ozCk0Gn9/Ijs5o6q9bCAH8sxLj3lyGG2aPJRNF+fdKHUOT1Zbwy7Q
	 4wMyc2zEXnXzjP0Ga7V2YsUytEOyZLEqnIKdoyI2/Y4poy/ffSokhvgs8UqtYxxstIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 976A8606A323;
	Thu, 17 Dec 2026 16:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 976A8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 41483C9332; Fri, 18 Dec 2026 01:54:15 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	netdev@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S . Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chris Arges <carges@cloudflare.com>,
	Paulos Yibelo <habte.yibelo@gmail.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Jiri Pirko <jiri@resnulli.us>,
	Jay Vosburgh <jv@jvosburgh.net>,
	virtualization@lists.linux.dev,
	linux-um@lists.infradead.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH RFC net v14 01/15] um: vector: free the skb once when the header check fails
Date: Fri, 18 Dec 2026 01:54:01 +0900
Message-ID: <20261217165415.20980-2-zakinko@snowrabbit.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217165415.20980-1-zakinko@snowrabbit.org>
References: <20261217165415.20980-1-zakinko@snowrabbit.org>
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

vector_legacy_rx() calls dev_kfree_skb_irq() twice on an skb whose
transport header fails verify_header().  The second call finds the
reference count at zero: refcount_warn_saturate() reports an underflow,
and net_tx_action() warns again when it finds the count saturated.  A
GRE frame with an unexpected protocol is enough to get there with
vec=0.

Commit 7ea2308ccebc ("um: vector: Possible underflow and races fixes")
replaced the rx_encaps_errors increment that stood behind the first
call by the second.  Drop the first.

Fixes: 7ea2308ccebc ("um: vector: Possible underflow and races fixes")
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 arch/um/drivers/vector_kern.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/um/drivers/vector_kern.c b/arch/um/drivers/vector_kern.c
index 021f14780b45..232e0006a1f7 100644
--- a/arch/um/drivers/vector_kern.c
+++ b/arch/um/drivers/vector_kern.c
@@ -879,7 +879,6 @@ static int vector_legacy_rx(struct vector_private *vp)
 				header_check = vp->verify_header(
 					vp->header_rxbuffer, skb, vp);
 				if (header_check < 0) {
-					dev_kfree_skb_irq(skb);
 					vp->dev->stats.rx_dropped++;
 					dev_kfree_skb_irq(skb);
 					return 0;
-- 
2.54.0 (Apple Git-157)

