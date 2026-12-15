Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376877;
	b=I7Fd3ESL0ur1FvHNeq0Py/59elJ7ZqU33J0JjeKTz+jAV2wcz5BzTwuMtK08bMX1UFOW
	 kdjSJMhYREMJACbhZKeacHr1t62DCZ6btLEYrxc03K9VSFwyKb8wqgd2pccoYGnpp6PDN
	 q0BZXjaMVBkGaMwExfcLdIvIFNlDnyDVcfuZtpV8pXh0+1vtu9geDLfL+Jbd+fBrfiS9V
	 ToAU3K30rj7ABHeE+zHjvBb5WzOk6hDtK4xrrd8eA/xucXMKQ3b8iD9axBIuT4o/5J2lU
	 TmmVDuCTy/lxwjO44ZbbS0MmFTU1yREnHKgXyCh0P05UkSiVpH+UKSSIHYQvCBrIRdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376877;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=fBQ4NlHXy4b0/a9Xd4soXCbykygUWX2FjUSiMBjNv3Q=;
	b=wgul3uYF4xZMrwxga3oILGsnVR6/Ue6bnSQYEC8recKrQbnDARIx/2NvDc8q2XpVl31p
	 Q27OA8neMBd1NDaqo5yuhmuxooxgEOvdgQ+s5Co9vtm3ggPMllOPB2j6kIG2da/aLq7jp
	 Ut47cBmzxT4c8F6/WevmB+7JguPen5M8ut0nZ8jK/tcYcjpd/eIUSKiJcVQDb9KMpNxXg
	 w3JZH8eiP8is/0XF+X0eQGi6uGsEUts4a70sDlNFaB1Gek9I2C83N1nhLJUgY1oiHDMwH
	 40cwae6J77yF9I3Zlna4YVHOq1p2gyAOU34Zj/KhC2YPtEyFdx4CAEHk23XAAbLViDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=queasysnail.net;
	spf=pass smtp.mailfrom=queasysnail.net;
	dkim=pass header.d=queasysnail.net header.i=@queasysnail.net header.a=rsa-sha256 header.s=fm2 header.b=yNM90Yf9;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Iqm4dT4e;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECFEF606A31D
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 23:21:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECFEF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=queasysnail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=queasysnail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=queasysnail.net header.i=@queasysnail.net header.a=rsa-sha256 header.s=fm2 header.b=yNM90Yf9;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Iqm4dT4e
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 26E3714001EF
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 18:21:16 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 18:21:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=queasysnail.net;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1797376875; x=
	1797463275; bh=fBQ4NlHXy4b0/a9Xd4soXCbykygUWX2FjUSiMBjNv3Q=; b=y
	NM90Yf9y8NJa0GJwc9M6l34OHCaE7ReSS2VdAh7caSkvElXcm19y2AKH0YIa8ymH
	eGXiHygxR3STr68nVmDIuoBmZuBTwSi/59BBqtrHU53Nj4cW46D9SIzwrGC6F3Xz
	RbghRy6iicuihAxCn7a4UUBDipMm74rGHbOkfOGXkkGI2KOawtGyv3OW+RV2pGTa
	u/4FHV6ZEGCSKWaKQbv5LEBUeC4EluuZEYRSLmTWrbKXIcHydPu6HgDtQi1QJnnq
	ecNulRPmrxVNnLIHMf2H5TKvI44wvK2SyOJ+uXPUuD/WLliFy3aMAozcdnSH/Jyv
	UmavSawhkIi1NEN7D1tCQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797376875; x=1797463275; bh=fBQ4NlHXy4b0/a9Xd4soXCbykygUWX2FjUS
	iMBjNv3Q=; b=Iqm4dT4eduECD5yoIyH0Kp9bWfgVL35CWSkjLryyBfARJDuL12R
	vor7wFJ746sVtrelKRyok1m4u1YDTpxxx0ebalMMHABggKqWiGEVxW1AbT8q31mw
	P4tTyqRNROBSwF+MVSbo4x+243+X7JV5ANy585hQvGQTEmg+PQTkFYlYImiAvP32
	KxvNWvIAzhe06GVhm/a3e4oPnJ9441iZ5spd8Xnea7tIB1M83atvYjuLntByjjcg
	fSh9m3uoQjJ8O3qkjhKrLIEEJliB7f8im6s6SvRFVhXOwZMjv6J4yw0OUzUOUVOv
	TkE9WW5uRVsZP7vFpQo/7mPWYTF9BLzQDtQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=queasysnail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797376875; d=queasysnail.net;
	mf=PHNkQHF1ZWFzeXNuYWlsLm5ldD4=;
	rt=PGxpbnV4LWtzZWxmdGVzdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:U4xb+ez2ir6UgLhcg/1ykWb4O2B8v9s7Uv17nisfAq97mgT
	nl2vFxBQeqR+N0uZf93Auyy8sGY36F64XbzYKdicyUl7Zm4Ew2m+z39uYlA4OPG+
	lZnE2hVLH0HRQhT5KvYtbyBqk5oNA7r9oQS8qu0LxLD3iHti0CWfFH8l6j7/WyBX
	V7MUIAoJYRmtj6oz3YZsCEWel3aGJmCEhy4eLqQcnHPFaaHcef4baqunbP4mJac+
	zyVAiXQA3mcbPUeehf1sHqEr1CEyFaMQH/2tvRpvJppx0l0RwhD/+B23gdennnJw
	jrTQYtK9Qw6rzG+LpOJZrfq80+8dsb1vSNFiMtA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:z7yK0XbV8ByAHyKcQZab9lWkxUxhkf6PVMbso7Wd+ok=:+TY8ahejE/tU13nMfKSz1JebZXm151DFA0XQJt2sDak=;
X-ME-Sender: <xms:asshawjOMy66ItUEpOIWfJQkKRqmrxMUBb0d28-AYiiFF3iCuUzA8A>
    <xme:assha59nwlJBYIPviOc4XB7oFp7DNQKUsY8zoEG1ushRB8yfndqC7poPzNwRkznMl
    ixYpO94YdK5vNPRtT5jlLG-Jm2P3lXNuSQpWe1Yd9DI52xrAgtEgfbv>
X-ME-Received: <xmr:assha4b-Hy2PR2TC-ItHVeTZ9eRygMimr4_o45UuV7ohNlRR1wdgyrdf44o>
X-ME-Proxy-Cause: dmFkZTGAj/wGb5+K8JXoCrUJJtrKojdzlLsgVSmmLq5viG36B7LWoIc2MRGvDtEZnbqWEV
    NvgG2Lzw4CSgRjg2pJjrOsBJzaxvrpucSHARZfNg/zRgfaxmQzsX+hAAYVdlio20sJpyxN
    y/pvIKGqWMkFsctjBru11mgV/4xtQdVhz2cdZMRYc6rwMTfIePaeOb2kfKtrqHZt4ljrUW
    HndAHsWW/jcI/1tqsQnkbwxkWsNFaUgc6pFttIYy+uYFL1eHe64bqOcG0Njyg8n79zdNLD
    qLakDzQbo2mQywmAlMc3VEmwJMSx3m4rH8NxcLzRZK0PNGF8GN9C+QIyrJDQQ01sAdH0Hy
    cg9RjVpmQ82tjo5TzyMdyl8bcCSOlpAm8aU9QjrWpRo6673xy8BStXCv97pirwEMLFLQIw
    +P7duCQJEhyeXCxTluXN9DciQW4JvxuQyCecQw6ViaqDKOKR9GxqUJHQT5Rx4D1iZQizvq
    I5OhtYRyp+R0EX+h2RdGMcCYDYGaEiJMNeJ3b8BCoSsvvCDlNTCKIZ2sQ+HLNtkzD2qCeO
    T1r39NKg0FM2Buzseagazkaug4z2rJJBjLILatEFwixmUGA9RhQpZuBxZAA4gyevonWkGd
    slbPCccKyOCTaAkMrbXCeG/ER2dekuHubuf+lj3nLani7rKHp4oIjd9j4itA
X-ME-Proxy: <xmx:assha_uMVXrNmYoQL8vQHzzCRZ6folNZiQ7pgVTBYzBg3v_0apJOkg>
    <xmx:assha0krcE4Osh80XEEtKn-QhodE6-liy2EzGNEfqcWqjSRT4qAapg>
    <xmx:assha_zCNqufjG6TV9pwwQEc6rW6kdRA84hB48D-CdZmbIXB3uGWxg>
    <xmx:assha4wJsSSSE-PiHXvT26rzmpdda2vm_sxsjxCHJVufeCcTwnoZYw>
    <xmx:a8sha-UEXhPcrZoEWN3SGcokK7tYRx6C94ViJdh1nEtZCWmOpbcDZ-7Z>
Feedback-ID: i934648bf:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 18:21:14 -0500 (EST)
Date: Wed, 16 Dec 2026 00:21:12 +0100
From: Sabrina Dubroca <sd@queasysnail.net>
To: Ralf Lici <ralf@mandelbit.com>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Nicolas Dichtel <nicolas.dichtel@6wind.com>, netdev@vger.kernel.org,
	ipsec@lists.linux.dev, linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>
Subject: Re: [PATCH ipsec v4 1/2] xfrm: advance the route generation when
 policies are removed
Message-ID: <ayHLaDK1OWAzQZt1@krikkit>
References: <cover.1796810617.git.ralf@mandelbit.com>
 <6e2fa09f775662abfd36f301c1946fd8dba1ad61.1796810617.git.ralf@mandelbit.com>
 <ayFWqb2CbFa7azzv@krikkit>
 <20261215163012.1029849-1-ralf@mandelbit.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215163012.1029849-1-ralf@mandelbit.com>

2026-12-15, 17:30:10 +0100, Ralf Lici wrote:
> So for v5 my plan is: __xfrm_policy_unlink itself advances the
> generation when it unlinks an output policy, as only output policies
> decide which routes get cached. The IPv4 bump is a plain atomic
> increment, so it stays inline, and the IPv6 one always goes through the
> work item, which can be queued under the policy lock and from the timer.
> Insert does the same for the policy it links. The callers in process
> context then flush the work after dropping the lock, so that IPv6 routes
> are still invalidated by the time they return.
> 
> Nicolas, with that, there is nothing left for a caller to choose, so I'd
> rather not add the bool. A caller that forgets to flush the work only
> delays the invalidation until the work runs, as for the timer, instead
> of losing it. I'll state this in the __xfrm_policy_unlink's kdoc.
> 
> This also keeps the FIB walk out of xfrm_policy_lock, as Sashiko
> suggested on this version.

Ok, I think this could make sense. But please write the commit message
in a much clearer way, it took me a while to parse this (also the
commit message for v4).

-- 
Sabrina
