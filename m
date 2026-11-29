Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795954026;
	b=KQwXW49gEt1I6yLiHeuKAt7VGCo2dtsmN7/cSudeH3bNz23P3XbbIk1ShGhAI50Dg7U0
	 KBUFHhaPzxHFYdtbdfgEZOuulhebz1eye3GtSBKJEwmmFWsBv3vgAFgX4PXZMf8cUAQZj
	 CnU7weFx8D3Ib5KIMeuv1ai6TLa9PkXKjwD3QSLJQNl/E41fhsdtGB2xIxRX7UAIVUsLN
	 q/kYxqiBH55BaqmvOVj2MOpMsZH5M7B++3JsvOlBaVbmlS1Vmxkrke6JDAMbbW8LmA6yi
	 LoEBzfJIgbGWaLpABppc9CwLY7j99O0KSpM6KUb48Go3sS/GX0pTzcaAsjyl5UGZ2xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795954026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xrUg51yy148q4Fhvymn3XMLh04DiO8SZEBfaw6L3r9A=;
	b=o96vapnb1g+YHtA84OmvcNkOBcOr8uJs88tfxz9D/vib+Lf9weadizzHZO+JKq/MiRaB
	 gQfJotc5uB7p415OXLDsQV19JZk/8Npyw5Tnk2RRawn97cMJMvPPjHHiqxc8uRULGgoeW
	 4NPbihte/2nxaXUpup9TNY1PQL7gJUb5iokYFI4F5Ake44Kqmk3rH6lA0omHMom0VpYy9
	 azXSC7Abh134DwJwhQVv+DOrlgYU259J/4DU5JLslct4eBtpC2iJ/bLj06CWUGpJ8Sxrd
	 i3Qu7N9d/qPhBzf0kLQFor0JPUevrCee5nOj2cKyIYB9sz+r/vVMgNdKi3s6Hu4VD/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WgoDBwYx;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA44606A6A7
	for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 12:07:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DA44606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WgoDBwYx
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c51a02ad3acso746290866b.1
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 04:07:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795954021; x=1796558821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xrUg51yy148q4Fhvymn3XMLh04DiO8SZEBfaw6L3r9A=;
        b=WgoDBwYxd7dSFIdyCW93gt7NfFRSiTnmMxtHUTgLSoMnIwFT3N/y9vA4zQjAxNIb7H
         nlRGvcYxPBEe04r6+eaaRXMIV1b9/H8262Tr+kEqKrek84SZXkf0rkJlWTPGIQ0Ryh2R
         /oVx+2GgVlTbjJogZFzSOVZktR35sgeH4QhmCq5pZfedKN+oBYovOff9Ghb6wYH7uqJE
         Pvb6ZPZQHeN3QMVAdHi36JfUKwoMypW0R394BSaVRHGAlA8gJd5EqMVms8nPBqWg5rS1
         D72P4uEqryY3qPro28Z9M9Yu32cCZipU9skYU7K2mgtFVn97QsHWVeXFZ8WZTegd0P8x
         A3ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795954021; x=1796558821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xrUg51yy148q4Fhvymn3XMLh04DiO8SZEBfaw6L3r9A=;
        b=behKycStPWQ2vH/tWdVlp/DJYu8ar5EKkQsH4+iJ5ifSMWEkx0WUU//so9gD2vmSto
         h8LYeRnUVSEOUadYwgphA6DWNgdqBp26xJOF9E6jBj4/QtPV+LKhPg8TlcgwcLavj1qU
         7TD3GXKqcPnS3faoGy3FQeIjiPDoDj7vZdyFSVzXSBbeer6z7WBA4s3mLRLFeZX2lr8E
         DYisw3Fp6FV8EijvYji/MwEUbp+BGEXDzzkLwlzYw9Z63gQoUf1cQHf0U3gDhq9LpW8S
         TjlpYk8SgWNF8f67PlTcCZiG0ADkrpLzrUouYR9bEvRhwJoL958W+BJ4vi0ulS+uiPeb
         H1Mw==
X-Forwarded-Encrypted: i=1; AL+hErEXhmra1P2QYSqlm8/g/txHx78SCH+jQralqS7YVcFwO3+g2rcXKSaeyo4ezMHtaumGqbm8G/i7By0OSIz8VBk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZX1IaNA8Lxkmd2m3FlPe4BR8b99Eq6rBI91ODzax9eiT9Jeaj
	/NbK2pHhCns3nWXNdcDLrxIqDiW9FwUaTUD7sxLciVGSbPcQe94sZLA6lCyZj7IiDA==
X-Gm-Gg: AZFdTZe+HgCctBfgfNem1gLgFPrJVi1riAisJVwPNZHwmiHe/QAmGaTlhnVoyMGZGWR
	zbWQbxRswKZGIkSYg03S85pbdt1f6GhJtPrBcF5Fd5p0J2/lssI7B7Nw0bCUlGrSEOVpvL0sBHv
	xibAkCfiBUNuwXwC8Llb0ldW5OWhkvT57eDAYI7iBjK8/3fr3o1l5ySnG5gpw3+JUbSSIvmO+go
	3UQGGN1BUZT7lgTULBmnUzqJ9atOBAEnqUHvmCKTZkUnREKb1Z2xOGekx5U//KkmFS86/fqboHK
	lL+MDF/gU/TRnhCOa8uDBaMXOOWB8wAPFbnYnlGEBL8SkJKRt1om7NNXL1AGqgCKRPjovBUlvWO
	3fyub66a08V+dZi0e0N4Ppcms2qk8NE1/YKqubdZDCjoGo8KuR5Y//L8F1mx0PK6zohyb4ySVTX
	m9p9hit6FwSYSG3vlR4jCFgmGa6u5S8UP2VCZoAREbdrSh8kGGwf1l2R1E0s3GP3LpuYdzW0JCM
	zGOBnGyGgOMV1c+rY2Zok5dU/tFvX9jW1+ik0dp+OAHW2990jUh+p9f0pOOAxkC1VBOtza/JmtV
	biUdrFSddlvgF7uURm4qJ57x3t2r2BoUiXQ/rOJLPkcU6Nuzy4ozIjHAcC3QRmQm94TLOABiMrO
	Tv00viRoryVr5IRFqoU8S3bRqbRUcWE1Mhlw9jHmWWtu3UIhPgmw5IFWO8rndkEhzgF3mi8I5rx
	K0vOA4yuIy/C9tKVee7ME4hDYGXa8x4p/qF0rkC3401NfgTvebJMF0K9e6v6rCaG31dOatGCiSD
	IBQgtbnIxfqyJ+aKXbNqJq/TErIrjkCQK/VFB4d5TH9wY5jc7JhQSy5+yGe5AhCvaTSpC4Fg8Hl
	igqSCcjOaXujmzQaUS6+ynRljLd6MSiXvwuoIwbx9Dc=
X-Received: by 2002:a17:907:7295:b0:c51:c6e1:3cf4 with SMTP id a640c23a62f3a-c51c6e14021mr895533066b.6.1795954021494;
        Sun, 29 Nov 2026 04:07:01 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff7aa.dip0.t-ipconnect.de. [84.175.247.170])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad026a4sm1071426566b.2.2026.11.29.04.07.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:07:01 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netfilter-devel@vger.kernel.org
Cc: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>,
	Phil Sutter <phil@nwl.cc>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Shuah Khan <shuah@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	netdev@vger.kernel.org,
	coreteam@netfilter.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH nf-next 1/2] net: pass the packets ifb hands back to the ingress flowtables
Date: Sun, 29 Nov 2026 13:07:02 +0100
Message-ID: <20261129120703.708338-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129120703.708338-1-julius@bairaktaris.de>
References: <20261129120703.708338-1-julius@bairaktaris.de>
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

With an ingress shaper on ifb, as sqm-scripts sets up to shape the
download of a router, the flowtable no longer offloads that direction:
every received packet of an offloaded flow takes the classic forwarding
path, while the other direction stays offloaded. Users see this as
offloading that stops working once SQM is on.

A tc ingress filter on the device redirects the packet to ifb before the
netfilter ingress hook runs. ifb hands the packet back to
netif_receive_skb() with tc_skip_classify set, and
__netif_receive_skb_core() then jumps past both sch_handle_ingress() and
nf_ingress(). The flowtable's hook on that device is a netfilter ingress
hook, so it never sees the packet.

On that hand-back, run only the entries of the device's ingress hook
that belong to a flowtable (NF_HOOK_OP_NFT_FT), and skip the base chains
as before. A packet without a flow entry is accepted and continues on the
classic path as today. A flowtable transmits on the flow's output device
and never redirects to ifb, so nothing it does brings the packet back to
this point.

Running the whole ingress hook again on the hand-back is not done: a
netdev base chain that does "fwd to ifb0" marks the packet as coming from
ingress, ifb hands it back, and the chain would forward it to ifb0 again,
a loop. It would also show the base chains packets that tc redirected,
which they do not see today. With only the flowtables run, the base
chains still sit above tc and see nothing tc took, so how tc and netfilter
ingress compose does not change; the flowtable gets the same packet it
would have got had no shaper been there.

ifb's comment on the hand-back now says that it skips the base chains.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/ifb.c                |  4 +++-
 include/linux/netfilter_netdev.h | 39 ++++++++++++++++++++++++++++++++
 net/core/dev.c                   | 25 +++++++++++++++++++-
 3 files changed, 66 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ifb.c b/drivers/net/ifb.c
index 43aa1bfd41cf..7f13336dc32c 100644
--- a/drivers/net/ifb.c
+++ b/drivers/net/ifb.c
@@ -102,7 +102,9 @@ static void ifb_ri_tasklet(struct tasklet_struct *t)
 	}
 
 	while ((skb = __skb_dequeue(&txp->tq)) != NULL) {
-		/* Skip tc and netfilter to prevent redirection loop. */
+		/* Skip tc and the netfilter base chains to prevent
+		 * redirection loop.
+		 */
 		skb->redirected = 0;
 #ifdef CONFIG_NET_CLS_ACT
 		skb->tc_skip_classify = 1;
diff --git a/include/linux/netfilter_netdev.h b/include/linux/netfilter_netdev.h
index 2a854a0bbd4b..5df4f59e3686 100644
--- a/include/linux/netfilter_netdev.h
+++ b/include/linux/netfilter_netdev.h
@@ -38,6 +38,40 @@ static inline int nf_hook_ingress(struct sk_buff *skb)
 	return ret;
 }
 
+/* caller must hold rcu_read_lock */
+static inline int nf_hook_ingress_flowtable(struct sk_buff *skb)
+{
+	struct nf_hook_entries *e = rcu_dereference(skb->dev->nf_hooks_ingress);
+	struct nf_hook_state state;
+	struct nf_hook_ops **ops;
+	unsigned int i;
+
+	if (unlikely(!e))
+		return 0;
+
+	nf_hook_state_init(&state, NF_NETDEV_INGRESS,
+			   NFPROTO_NETDEV, skb->dev, NULL, NULL,
+			   dev_net(skb->dev), NULL);
+	ops = nf_hook_entries_get_hook_ops(e);
+	for (i = 0; i < e->num_hook_entries; i++) {
+		if (ops[i]->hook_ops_type != NF_HOOK_OP_NFT_FT)
+			continue;
+
+		switch (nf_hook_entry_hookfn(&e->hooks[i], skb, &state) &
+			NF_VERDICT_MASK) {
+		case NF_ACCEPT:
+			break;
+		case NF_DROP:
+			kfree_skb_reason(skb, SKB_DROP_REASON_NETFILTER_DROP);
+			return -1;
+		default:
+			return -1;
+		}
+	}
+
+	return 0;
+}
+
 #else /* CONFIG_NETFILTER_INGRESS */
 static inline int nf_hook_ingress_active(struct sk_buff *skb)
 {
@@ -48,6 +82,11 @@ static inline int nf_hook_ingress(struct sk_buff *skb)
 {
 	return 0;
 }
+
+static inline int nf_hook_ingress_flowtable(struct sk_buff *skb)
+{
+	return 0;
+}
 #endif /* CONFIG_NETFILTER_INGRESS */
 
 #ifdef CONFIG_NETFILTER_EGRESS
diff --git a/net/core/dev.c b/net/core/dev.c
index 3a520c798d4a..cac4a284acc0 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -6238,6 +6238,22 @@ static inline int nf_ingress(struct sk_buff *skb, struct packet_type **pt_prev,
 	return 0;
 }
 
+static inline int nf_ingress_flowtable(struct sk_buff *skb)
+{
+#ifdef CONFIG_NET_INGRESS
+	if (static_branch_unlikely(&ingress_needed_key) &&
+	    nf_hook_ingress_active(skb)) {
+		int ret;
+
+		rcu_read_lock();
+		ret = nf_hook_ingress_flowtable(skb);
+		rcu_read_unlock();
+		return ret;
+	}
+#endif
+	return 0;
+}
+
 static int __netif_receive_skb_core(struct sk_buff **pskb, bool pfmemalloc,
 				    struct packet_type **ppt_prev)
 {
@@ -6294,8 +6310,15 @@ static int __netif_receive_skb_core(struct sk_buff **pskb, bool pfmemalloc,
 			goto out;
 	}
 
-	if (skb_skip_tc_classify(skb))
+	if (skb_skip_tc_classify(skb)) {
+		/* ifb hands back what tc redirected there: the netfilter
+		 * base chains are above tc and do not see it, a flowtable
+		 * on the device takes it.
+		 */
+		if (nf_ingress_flowtable(skb) < 0)
+			goto out;
 		goto skip_classify;
+	}
 
 	if (pfmemalloc)
 		goto skip_taps;
-- 
2.53.0

