Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576268;
	b=lpRXy6zXuTSnLA16er07PxyyckYyvxKBx76LslGP6IqLp7VhToVjr+LP4YNWJF9+u/6m
	 Zcz66gg/urjxo1Qnc7fv/EgFG6tGN2EAzBmQCclYRvQdFef5xwm27M35CgLU5zP8nM8OH
	 c+uTHe7F1un3+500lMIRkAqGLlIuuwoj1DclN3yQIrnU2+yitkomSdjguOK5wKhuZmq6M
	 fS5cCfS9pi0GLDKhHGdryfy/NiYHcvecEuWua8bYZPhKSyRKkmKo8HE7n/UPx5eGfwL8l
	 7qOOre9Dv+UdlCFgSg6m1rDlyE8sa3I1NoBi/kWJzaW221u+FKhMmXq3kq8sB/u+L8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vydGtmm4uRy0sHrSYQFv9N2q5w3wD/WWTojCgbf7CoI=;
	b=LD9pw09tB5OFO3bJyUBlVmOLnoBq5yowmsH6wcC0i/2ZhkUL/fp2ijN79xE6CnlH66Tr
	 OFgRsLlpKyWSk4O/+rZiehikAox5/1oeBrTeLo2M4BmqPH606FrkSeW81XBHW6MewKLWM
	 FG2rjcsPzja8HFdxni1SdtDJXrLw8k7q6NMRgENB9vbdcTNy6C/WL5GeTA1DUPdo8NNPf
	 b2lSi7eiTGasT3vlravz0kotWBc3WGxW5MJmNQRv/cP3XM+GwqGx31kYUvR452IJZ4gek
	 2aXQFH6bs1yYcqZaf/cn+GTsAdTx5Sbf6prdT1MuyanarEYr5Ab/39REwLJZ1H89YdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nprgaNCv;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0075E606A332
	for <linux-kselftest@vger.kernel.org>; Sun,  6 Dec 2026 16:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0075E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nprgaNCv
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so2500112a12.0
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 08:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796576266; x=1797181066; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vydGtmm4uRy0sHrSYQFv9N2q5w3wD/WWTojCgbf7CoI=;
        b=nprgaNCvait1/NaxKiurzskYiXvXqON2qF2I9UNHUyP524mgtHZKWNeDt04wO9FbDV
         tkDR3dTa87d8zQD2YTiQRezJgTIyq1Er434dkEO9ZvM9LgvwA/2eZMH7urqBpNunBIEj
         gS91aQnjDcSYNyHr8yPEz31ONCebxqfzuTrivjblYW9dojB3zTlHcSRMCSwZvk75w5IX
         sdEmtHB5n2gTMXb5fPtM97n4QU+XkPxlAebowlcpSOeMYu7DEpkLilhhRc/Y5SJLhUef
         rxdu9+psW92AWkNII+kXgHELJqScrdIRz1nVzOz7Ov0o6/yD4xYeiSTvuC2jOYh0Be+9
         D1oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576266; x=1797181066;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vydGtmm4uRy0sHrSYQFv9N2q5w3wD/WWTojCgbf7CoI=;
        b=YXdMYUoPJViDRUNEMAdHBXt334uS12j0UYM0woBlDDFyvJdBEGnIjj3iZOoRvciA6E
         PTAVkkVtHvT0ZCIL/Wupyuq1o0ZiJrkWPiIcRugt1VUuqR53QeAwhAhOh+YY/rsD67GP
         a1qhI56IZNGMhNUkkvpq2SekYBdfeQYhaD8RFe46FuqF5pODq7WYZ06Nwa4V7lRvjk4v
         V6JB1Sfky3CnHMTneSOFL7OJ9jWMQ01peqTxowO659K0tNctgbFMLTBPqydIWlO15NXN
         S3uQR4eYA5pY1pY7FwEKH/WYZ/tuqYN2BB8/k470AepHFSREP5PorsZUSnJKRFewWK/1
         C1dg==
X-Forwarded-Encrypted: i=1; AL+hErENhSdVNo9Cfnx/4g3SZ5oAnWJgCHr/URrEi2v7REcW7QVrEjuoLrBcE18TyLGL93YNa1qyWDL8ogmuVt1SwpQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWJLxuTvlTWaCmXoArnePHh5o4VE+fWBNjPmt/uzYrLwhSPas3
	OBc1h99OdmQTVS7y0nWYh/W+J/P0QeWsMyZNYJbaZRrfnIHmgU405ThyaCKsZv7x/g==
X-Gm-Gg: AZFdTZe7zeVqRPSFMi6CtkPCq+WihGv42XC9WB93cYxHOejZ0sNxsbYdsoGEtdZvfNg
	NMmpCIFjYPhuzSObE1mJ51ntfwFRP/ROec27sta7kKHzbxKETAGJobPYLUBuZH/tRf0BSruswrv
	shRh9yUR8Hq+LzFp/rnUuZVJ6g+LbqWW6xV0PIhr/NUPzazZomdADaWqNwG4VfZmBsmjL9E3Si7
	FMU8d+5+8emhx7N6x3GEHsj2AO62vbJauV2ug+QzeClv5RfULGusRpNlZBKIkHgeY9XzUSByoGY
	TlE6TxLhBS7W9bOFsZeWvzA3FnXJhiP3hUToKpxR9ncS5nv4VSVTizlQzRVdiz3PXsRREKJfzuN
	+B1JTXWilezEzaWZhz/ga8mwIHXGsHyjJH6LMVVgCqbpzrA6XmsW/WPrAyryrl1ljFh0HfxkcCj
	7nVXOm8hHkH6v+mYeQyrQkA1NL/9QpYLJ8d16RlxgvKikg9DBAmx6kcBWhtVwAvb0JUUIcJpwKR
	+aCK5wuv1cew1eUnijb5slWYKaMQEgAY5HH3TEVkuMJDEneODGyInBa4ifnzUtZh4xuG7vPN3Qh
	3hYbdMrh48G/A+oCPZnWO1b5h0ue7k3TbINlIwb9duF/Mr8mejeMah+rzFBqISvLPoaNs8bhwh0
	fH0ZQ8v+WWYsdhWcN/lBppbEaINwIFI1QusASNe/+wfq6tiuuKxurUF5qxTF3fHMR9IZdj/imlz
	0zo8Og+sI1BOEgj7mT66IsMCTIWoSRtFxcqpYTFLqNQ0vFgPUbXicXG7WT2SvYb7s1AhRQ6Yxya
	mrT1Itb40ZMOIOalh1/XGyEoEJea3SpdDx9axD6EnvDEcD8nvuKcLiGVCbEvrocpCXrdkI6Jap6
	cFj0QgSRLO8ckvZ2nGABih5BS8ooNtFemW/lDiZhWsA=
X-Received: by 2002:a05:6402:4501:b0:6b3:baae:fd29 with SMTP id 4fb4d7f45d1cf-6bcc1837ac9mr5136795a12.23.1796576266447;
        Sun, 06 Dec 2026 08:57:46 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb3572sm2475166a12.2.2026.12.06.08.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:45 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	dsahern@kernel.org,
	idosch@nvidia.com,
	ncardwell@google.com,
	kuniyu@google.com,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	ecree.xilinx@gmail.com,
	andy.moreton@amd.com,
	alex.austin@amd.com,
	linux-net-drivers@amd.com,
	saeedm@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	leon@kernel.org,
	linux-rdma@vger.kernel.org,
	alexei.starovoitov@gmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	izaiahsun@gmail.com,
	zirajs7@gmail.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v6 1/3] xfrm: unclone the header before the offload path sets SKB_GSO_ESP
Date: Sun,  6 Dec 2026 17:57:40 +0100
Message-ID: <20261206165742.2696132-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206165742.2696132-1-julius@bairaktaris.de>
References: <20261206165742.2696132-1-julius@bairaktaris.de>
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

xfrm_output() ORs SKB_GSO_ESP into skb_shinfo(skb)->gso_type of a GSO
packet it hands to an ESP offload device, without making the shared
info its own first. A packet that reaches it header-cloned shares that
info with the clone: an xfrm interface advertises NETIF_F_GSO_SOFTWARE,
so a GSO packet routed into it is cloned by dev_queue_xmit_nit() for a
packet socket on the interface before xfrmi_xmit() passes it on to
xfrm_output(), and the clone queued on the socket then carries the ESP
flag of a header it does not have.

Unclone the header of a GSO packet first, as iptunnel_handle_offloads()
does before it changes gso_type. The write goes back to commit
d77e38e612a0 ("xfrm: Add an IPsec hardware offloading API").

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v6: new (Sashiko on v5 1/2).
 net/xfrm/xfrm_output.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 60ffe9549c094..f4419ff8dda03 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -796,6 +796,13 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 	if (xfrm_dev_offload_ok(skb, x)) {
 		struct sec_path *sp;
 
+		/* SKB_GSO_ESP goes into the shared info */
+		if (skb_is_gso(skb)) {
+			err = skb_header_unclone(skb, GFP_ATOMIC);
+			if (err)
+				goto error;
+		}
+
 		sp = secpath_set(skb);
 		if (!sp) {
 			XFRM_INC_STATS(net, LINUX_MIB_XFRMOUTERROR);
-- 
2.53.0

