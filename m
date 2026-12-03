Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312033;
	b=Pqot9TQiO+AsCW3bOPCYO1MxRgJ8fqB1pLZwVEDvLTNR7KhKnDHxWFiSBOsl0QOeQ/af
	 rTr2x30BiG/8vVUEQeRPGl3z4D3pNlt+d7jG+b1LJ5iyXzZ8ekvSgJ12hXT68aZnOOugC
	 81ko7gixS9Z5RVn3wCWqm+jeOHlXENXjgaPho2ES+dDHeoZAMYOLcWKwlRqY2OkiLpW44
	 1PWbTwb3kx+13DC81ClL4pWXf9vX7zRALD0ZoCYX2yDkcgXigp6P9KHi7+Zv5vcOEv0Rf
	 koCKH8sdc9vA3kzpiwhH9kemvh1NlYvb9M+QnX4JKVVoxtJ43q+I7Ea3/z856wDGFSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312033;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ei3PmKLAGiJ6MfQg8RVc1XzK3qbnXofQ3vkkDwa8lc8=;
	b=5rLHrsjCIyEeaYVlIWOqQyvgBvSE93w+6gng/B4XDnP/gff+HlUwR7V6cHiGGfofV9O0
	 suqOqGuPrWU1pihg3BQ18OTD1Q17yk6foT9vfZGykrt9PF3IonUKJwYVCwdegGqMlJWX3
	 Pj9Ox0LmOWqPFFBxzmuZxKJzwlas+SDFO/00Nvq0OIjUBa6C9nR0pMDpkOdxnqmP4OdHH
	 YjV0po7N+xB2JfKrPumOUhqKoB7erMSxLvVyCa4u/9n85VZYyQ/YOVBcEs7P4DAOCv/xW
	 myr5BSAlt/5kZ8/W0425ASBNBaXmRjIP5cvkqHVx0FIi7KiFPO7Q1mXVxoC19rwe0yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bsbernd.com;
	spf=pass smtp.mailfrom=bsbernd.com;
	dkim=pass header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm2 header.b=E12AJKt0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=heiwUvYi;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F57606A322
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 15:33:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4F57606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm2 header.b=E12AJKt0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=heiwUvYi
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 263671D00153
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 10:33:52 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Thu, 03 Dec 2026 10:33:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bsbernd.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796312031;
	 x=1796398431; bh=Ei3PmKLAGiJ6MfQg8RVc1XzK3qbnXofQ3vkkDwa8lc8=; b=
	E12AJKt08311tGtHHe1Wtav471FBi8hJ1Njq9KfmYM1JNL+F4bZ7o35T4AsSDbzB
	nmVzonI9wXkQ5emnxEejI/ClR23MxQtrcUibGEqERbu1uapFNHSqvmQleeykvbsw
	8xdKkhnMPteR/lGa3nihvXncYukE2w8YOM3AX1wBUJU5vuRTgsgEMPXRV7kWFvvO
	cnQIvp+mEQVOPBnb+mARpey93wNV9WnArbScPWTo0OBdyP3UXuEr96CZ6ynMEsaR
	msV0kBpHi0Gt+c6fHNOuFwUwsLWtgy4T8j7lQx3kgyY489+DFXab1kLcEwmU90jg
	d9lDMe3j+wghVQJ/wz+FXg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796312031; x=
	1796398431; bh=Ei3PmKLAGiJ6MfQg8RVc1XzK3qbnXofQ3vkkDwa8lc8=; b=h
	eiwUvYifn0Tk0hLwsVw0mng3CYoAa5Gg9NiNGJSESzYc4f6g9xTHK/XmiiyOYhTE
	7+bx/702C63rttwTfjwAfCwtPMsegUfy6y06CZ5h7J5qW31uOxfEwmt1lWddElBq
	AAJ09W8POaWOIkPW9BW38a1BX59kmB2iO+QEQc4EGfLRFFn48sUD76MBhuQzZB+A
	MzIw5NxHVqOJSxpuk8k4oUCh9Y+R6aW1zmgzPGpOqzFnOfmMR8qRATQPs9NSYZ3e
	k0pgcOJJwmbNA+QcVlolm1KGXTFPxotwkrbdRqyHnP4r5s9Cyrnn5JtmmZVCC+nS
	gykc9v4opl0a3vhzditSQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bsbernd.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796312031; d=bsbernd.com;
	mf=PGJlcm5kQGJzYmVybmQuY29tPg==;
	rt=PGxpbnV4LWtzZWxmdGVzdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:ULpy1/ndiPRFJRubRn+DBqF3TNWAiwHCzwI5ffp17ncjgO+
	Vd4hy3gN8NCJNYTTCqMVP2/uIW+ConeIJFEm3Nxfo0xqmoUj3SYbpGkWBFtDxuBo
	caix8EQWUBXrVsrTT1yfv3A5W+O50+TQ/7yuqWwpfj8xk5voUWl+f1rIYt/D1sUU
	F5geCLYngbl2MaXCv/sbU+FPX2AchqIvIRJCqM1qExQB1tLL0AblAmWxJZVa32Rd
	HtJ/zfKwXNPqhwRM6uBfy05w1WjuDyO4nLqwJz9W9ar09YV6r+4r59Pg68rFqe1K
	R3RrAZXqEB+zcptgbf+oNo1vLDA26Swy1LTtaHA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:JN+GFoflmpGmkRGdItETzhpoNnovTamJ1/6mK9yQjLI=:nFEEBtlvfrYXM3SkBaveLNL33XLyXhHHNOs5oPZznTA=;
X-ME-Sender: <xms:3osRa4Y_7TV49NPZoIl2-bzEBZ89RNuMet0MtN9rF6u4uNeI-p2E_g>
    <xme:3osRa2dxExFcQzEjLTieV4E917NpJ00Z1gtMWt1odVz3RwghXBtrXSLcZLDfkPHTl
    zWFAAkbT0sK4w6eiSqhhuA82iWbaeY0sOFz6F9kN75J9VTF4nVF7Q>
X-ME-Received: <xmr:3osRa9mqO_ag68sDHH_BJNN0zpps0pi5aFuo5rvDqifRr8p8bYSiCw23XM4Ds65i-gUPKv1rjeqpyBMZex8wBRqvOIYC8zolyu3e4bEYw2QOtpPP0A>
X-ME-Proxy-Cause: dmFkZTGmdBQ6WnSVSpyLa/BWXS7gZB44Kb1Ljd8JZeI3SHqbQp6yLHMnRSAZCt/3HjvMGm
    x4Rq8+g91gwJCxztTqmdOnJndsCizuu6R00uYZxSN9o+1LYYOqddRnUUoMxz7v2kKbQgKb
    nQKe+5+a4hUYgUh3utmqUFyzok044WPoS8R0VblMbtg6MIVEBuBiIK4vDds7j6c50S9tKH
    nF2GW2vCe4RYAtVu0d57FV3PiqUng8T8XgWt2f6U/28r4M6FfQgQRiLc+rSbZSUEblCzyB
    zCo1DqXAfiPHs0B2oHsel+Nie8WOCaTXmucsC0PE+jCG6x81MNWjgVYWKEzit6nQs4Y3i3
    +6zYdjQZl8byHLle8yu4UzKLiwtaTMc5d6AUPy+ltaiMKeex6+E4BPYvFs8YRvPsKnNI6O
    XJubPwJ25Q5QIFzRV2QSaZAjXm2hehpXPigwQ9uKNaQ9jmhGPRJTGx1shGi/hW8GjAQV4c
    S0r8Jw/rqrP56iBXY+lRXJZqJRS5iW/RZoKMz/dNAbrF0jUxJzm6xPBVPkBzOZCspnJyLv
    zN4aGzMi2qyghKgpzHFJq5DGImBVALAOtqDz5bH3NJTxEbEhWy67owoIyVT06ij7dNWw5V
    xWKM0HsVFO6u5N2iaIWX2QuB1QPPQ7TrUDGsi3EIMz1Q8hvlriXwjx9ypfwQ
X-ME-Proxy: <xmx:3osRa-0r9fkISHb4ItM4iDQPtzQC7h5nSNYwb-8tO350mUFNt3Gccg>
    <xmx:3osRa-cKF0vJZcBejnIlNYiJTcHU6L114U12PjMe0gsGG0AJcpkbGQ>
    <xmx:3osRawY_Ac7oDJBXLVTdLW-XTeTZn4RDTCwz-VhEKRyi7WL9wRLpaA>
    <xmx:3osRa7H7Kaz84V-shi0t2N5BF_dYayVx_ndVq8VKZgyYiO-chEDJcw>
    <xmx:34sRa7R7Ye42q458YQs6k4gTte9xlXlYmtedsLbARcV88MOxiGZhUzcl>
Feedback-ID: i5c2e48a5:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 10:33:49 -0500 (EST)
Message-ID: <ac4c08e9-f348-47d5-966a-af84a381391c@bsbernd.com>
Date: Thu, 3 Dec 2026 16:33:47 +0100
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
To: Jimmy Zuber <jamz@amazon.com>, Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev, linux-kselftest@vger.kernel.org,
 Shuah Khan <shuah@kernel.org>, Jim Harris <jiharris@nvidia.com>,
 Horst Birthelmer <horst@birthelmer.de>, Luis Henriques <luis@igalia.com>,
 NeilBrown <neil@brown.name>, Joanne Koong <joannelkoong@gmail.com>
References: <20261121001608.996811-1-jamz@amazon.com>
 <20261203152711.4058852-1-jamz@amazon.com>
From: Bernd Schubert <bernd@bsbernd.com>
Content-Language: fr, en-US, de-DE, ru-RU
In-Reply-To: <20261203152711.4058852-1-jamz@amazon.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/3/26 16:27, Jimmy Zuber wrote:
> Hi Miklos,
> 
> Friendly ping on this series. I've iterated based on Bernd's feedback to
> add dedicated types and a more extensible reply format. I'm hoping this
> shape can enable a richer create/open capability without depending on
> full compounds. We ought to be able to extend this operation rather than
> adding many new operations or flags in the future. Also happy to rebase
> if desired.

Review comes today, sorry for the delay. Do you happen to have a libfuse
patch?


Thanks,
Bernd
