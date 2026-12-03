Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796339388;
	b=Z2oPm7S8GVSFpFQUMBpE5DCzkK68a+SAFG0DEoWER/RVR2FHAq6mnI5sWwO5OP1WhM0p
	 aKhAZNQhX214enm2rld4hIEx98wN3rR7ce9urv4fDz22j44NaUQ5H807LNYWX+yaOiH5f
	 O1RPEA2FupBbxCMYScCUJIlt5k6uUtBD2YQMyGUCTMztTaycRpa+1MPkhO94ocxYhdTdW
	 fo87G+HOA/1SWtAnFwxOkM0/taqfsmT9ZzTIEVeLSx2gDf0GktXnCfCmxxOZ1goJdKE88
	 d+LMMGnC/8feizNnW6JCOdUOn10kZc6JG0c6x887pOocflj4Xr2M+tJoK+6u2W0iA0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339388;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=poilFvjpvTYnvreiiotcAAMEDlocETCN4+5/FpmF/TA=;
	b=uGjmO+pUUomF+BLPJV1y7BP6UI5SNqTVxw0VfQFWn2Mk3jZRZOyojBAa8JAusjWWeg17
	 rqGLfk4FkCKTdEdz6191XnCJx+QrsvDN17SnXOSQqeoNWXl28Dj3ppfp9UW9VJroRa+70
	 GqAaTgp4tB0U0KSGAv40XhCsG1HuJU5NbnIPLw/08Q4BXH+PARiE4aJeHtOxJ3LRAJ9/8
	 etOtdxd9k95BMOC/SkNUA29PuiI9BLFCr4L6O7LyHPpE71nJwP8KSq4rMMOpHIfG95/cF
	 G7irNmVkiHqlYbwmq5jVouFWrPx3/4nzgHXOxOQZsUGRqMGjjxpDxY7fVo4Bg41KL4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bsbernd.com;
	spf=pass smtp.mailfrom=bsbernd.com;
	dkim=pass header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm2 header.b=TNhWUna5;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=R6FMnE3K;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385DE606A32D
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 23:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 385DE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm2 header.b=TNhWUna5;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=R6FMnE3K
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 5285214000F1
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 18:09:47 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Thu, 03 Dec 2026 18:09:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bsbernd.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796339387;
	 x=1796425787; bh=poilFvjpvTYnvreiiotcAAMEDlocETCN4+5/FpmF/TA=; b=
	TNhWUna5b4XUbR6QzZtQhslgknaYpyojBvc1WcGwjCvGeehIgcTjwT06u+5SG+gh
	vrVOty97zfk5JlzYxmuu3/uhAFc3/2kCjTaFHsjwXCe7IoPMbV29oBEP5sTKCNB8
	WV0Y4nxDfozbX+0KPpbJqMbgfmEEqwnw1pQesA0rVNvTmlQ4V+vNjQDp/DGiu4sE
	EbtrWN+e/NIeo3i2WYDqTi7EzEaVFj5uV4B3h5K6Vsxl/5yyzjUrq7kaY/gIkQZI
	ZA1o0WPCQDhs3evijikk9Tecw7kY5ckP4Bh4SyzLNFz5RxVqkjaYs05DPC71xHIm
	VNaxsK9dQZuVP7lUMJnJ8g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796339387; x=
	1796425787; bh=poilFvjpvTYnvreiiotcAAMEDlocETCN4+5/FpmF/TA=; b=R
	6FMnE3KKiv0oEmVjrhxEpnyTIH1SqgVjw8lkB67wwtY8o57AOzfK1uRV0DMRu6FB
	Fed2CyVDOn/zdOzsEZeua2pigQDHu7Ba0aCf8Xgnl3gOYHAMVOcn9ZyapdUNdXja
	3rMhJr6dEEz14CoDOfdwpfoq2enPZIJ0NQcSQ0DKfhkwhu4nHzjLhG1XlJxIdZwn
	VO/vn1DCOfuZbRrxJIXrUKbD1ra1np1Bofc2T+zyv6VeExeg0lyCPujvwdK6gKam
	Y4G3noNv9cDkp1ZDGxTIO7aPNyWmXiDH9Ul7h4RCQ7IlFSSZcrgKKPSbwt62MlBs
	VM0uJ0ks2ST+FqsKfMnug==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bsbernd.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796339387; d=bsbernd.com;
	mf=PGJlcm5kQGJzYmVybmQuY29tPg==;
	rt=PGxpbnV4LWtzZWxmdGVzdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:TMm07cDkISph+pAVKPR8vJhW9vj5H3Td7vy5zf3qfT9pFAG
	IqhvAUD5jfWtSUVQ7g0JpvNusWVd5Dak03gGVNQdGBp4bDsouVlyDag4tvS/TYoD
	W/1vM8YWpnLw9OfCyvHlF37LGyv7KMC/w7eimnXZwXHcbGplR+363sCGVUHH5a+j
	YC4Ga/tdvGX+l/9XMUN2vKpE4rM008QTMpGk/y3N+7L4uzS01EBJYZ1BCg7q1t39
	VEPaV6ryJ0Rd0ci34aCLnFtRbblgGJ5gjNx2AmVxyohe8Zktie55TidhqMp/0pJt
	bxh6YIofTza8FaUE3uQ9D1TJyvHGIh8Lp0NZc/w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:IWCQtLmk78/LcboM+CO/Ona/8kvtsKb9+nzAERuLqGc=:EsGfVznitwMgZikUChx4fC+OQlFRatChd7eHTHkmXW8=;
X-ME-Sender: <xms:uvYRa3SHua1G-2h7POGKRdLCw9zppeSRefv9yb-yFv3FOnY-LTaKEA>
    <xme:uvYRa2K8vnpvsoO1R4GH8koknTQijS-_toj-uU70MkaoV_JHntydo9M5lBx6XOwh1
    EiDIXnOejws2K51ZNk92EKynFfx9I_YV0DI4-UKll5hKpav9QTL>
X-ME-Received: <xmr:uvYRa0K50B_5kSzg-d9wXAZFxEWOlTGYPWd2gJuwn_lVWiEId6MUcX-a4iCVOQHREOfMOYxNBra3yOKxxotP-Rut4bLQ4sbw3kbrzZcTDd0nNU9X7A>
X-ME-Proxy-Cause: dmFkZTFyFSG6es1L2wi5C/zMhfs052F+ZpDTf4hjhjL8+YC7cbPp51F9dRBphuuPobMCHA
    7Iv/WHBrz3ljrjtUtMoxT1j+dSTA0AYs7aaUpgVoufyHNMy7LwRVKWDci1tW7EXq57ATrX
    a6WkUw4jg+5nocc+sU6wmAEyyf2wxbDFmWjsIdG7obg+v4q0Omh+zGdIxyYmVEz/8qr1Oc
    bGaTsbLGCkSreRiWuCTqNCzqRWOSMKWvNJ4TgE8zigOU6V7uo0aCY2IukszRMuYcjCNZDa
    4H75w8N6T6A7pNIsImmapvUyuLBfJVYLH1wEeBUYDwb2hR5DLgUGhQ8SnAD8lLwa0Pv0K9
    kO68q3/N70CsEnmtThQG5/NR6km75f8Kh+NeCWe4bSME03LAbB1qc0LUuQWiYax62KDOqm
    HJLLpY0Y0mFhT22GVXHHln6GuLmZMYmBr8pqCVBMiyygfGhULMKrUt5ueMLhNNklSqwNSJ
    v99Z/zF5k84x1UhPI+ijF3efaNA5In+r+klwvBMK62BTzE1aEtxkyVzk1Md81j9uwGEPZp
    wxY07WxhbIFnPT3apKIx8+nMUQy/oTDlGPBCuYI17zbPS5e/HbtTLghTUBBbiMcWMQzyqO
    zLEX2GTrY8NmWm+oqKiTpt0RmX1roEVm/FFr61mxtvqXsy/w7Pv4HM6MTeCQ
X-ME-Proxy: <xmx:uvYRaxiW6KpqOYP4Ya63Ea9nWnEPCETD5XWNBQzhsACjihoAPp3yAA>
    <xmx:uvYRa-OIc6wZTVEkgX6MUPreJ8CgshBYkyk-aYma8n-5eC-PpgLsJA>
    <xmx:uvYRa8r8685tcJrNC8aa2ApfCT3RSHE68UnU7pYhb5nvlOoB9nx0oQ>
    <xmx:uvYRaw6kSLhh5TX7tdguKr0A6QsFYuH2uSgEldffczQATs6AjJRevw>
    <xmx:u_YRa-rhBxVsnzxVdAPE5t9aY9FuPmJxoaZe47dqnJaiSmD_L12u1vwT>
Feedback-ID: i5c2e48a5:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 18:09:45 -0500 (EST)
Message-ID: <d7dbacbf-47f1-4e87-b922-d502c16c8e5d@bsbernd.com>
Date: Fri, 4 Dec 2026 00:09:44 +0100
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 0/3] fuse: atomic open
To: Jimmy Zuber <jamz@amazon.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, fuse-devel@lists.linux.dev,
 linux-kselftest@vger.kernel.org, Shuah Khan <shuah@kernel.org>,
 Jim Harris <jiharris@nvidia.com>, Horst Birthelmer <horst@birthelmer.de>,
 Luis Henriques <luis@igalia.com>, NeilBrown <neil@brown.name>,
 Joanne Koong <joannelkoong@gmail.com>
References: <ac4c08e9-f348-47d5-966a-af84a381391c@bsbernd.com>
 <20261203200353.2399142-1-jamz@amazon.com>
From: Bernd Schubert <bernd@bsbernd.com>
Content-Language: fr, en-US, de-DE, ru-RU
In-Reply-To: <20261203200353.2399142-1-jamz@amazon.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/3/26 21:03, Jimmy Zuber wrote:
> On Thu, 3 Dec 2026, Bernd Schubert wrote:
>> Review comes today, sorry for the delay. Do you happen to have a libfuse
>> patch?
> 
> Thanks Bernd!
> 
> I've authored a PR for libfuse here:
> https://github.com/libfuse/libfuse/pull/1689

Great, thank you! I will try to find some time before Monday to use
FUSE_OPEN_ATOMIC and to create a new version for OPEN+GETATTR with that.


Thanks,
Bernd

