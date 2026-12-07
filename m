Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610866;
	b=V9j/kEsvWqta321um6+5zFN1n9KpgG5wJOH4wXroKM/27ZpEMbtWH8SjnYJMytfYl+mq
	 D0zKATbpIoxEh1SkZgD6e48j8bLrH3GecflPK3RzjrlgorLCa8dXGPaRPki/E2IVOoGE1
	 rf0fqP1G6gU27gUHoFy/APGDzAb+V4nq1qdIXRaIsNWGVOyQWcAsKOJvqiejYAZG4vJLC
	 +1Cn8aY+TYUeA+Pq0EM+CZ6DGPQNC2pr/SD3rKITSkiOGKKAcavXqNYprwnxSJ0PEVMXA
	 jlX+YPBMoso3Y1XeafnVvMNEznaFQZibSfWKsRIlttY4R+VMsrDhpzWZ08arSzDEJVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=17QwU2Sru5kQtotXZS4tjwtatkMdGNjCQa+Q7PXeXLA=;
	b=cNwsC0eF0JaT3wd+3lZChYRqMNiNwFxOC9yyI3Z2ep5JZundFgNV3lT0S3AqKmpm5GK6
	 BVYa4O2CPdVF0peqt88Q1zHqZ4bPlaXIwPyzV6ElsQOh8YwRX6Q9zWiNpCjX3o5UfLKuU
	 R/hilPirj3IYOEPA80kvtWMW8uJpcNYMnTiEAKJUd6PMLKUVopw1GVMpYE1o03k31bbNz
	 +jWXC+6vxYligbabiDgIflv4p57CkWn73L7JTzuo31v+eOBQeTQptHhmtLdEL2EN2GD/c
	 HEykVt3JaKOHxmt/i0sRfwRSOtl2vB38TV1D+bmc1keqXPk3gbtzI9osdE9gSdlnGZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfjWn2CT;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34910606A322
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 02:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34910606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfjWn2CT
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so1110598b3a.0
        for <linux-kselftest@vger.kernel.org>; Sun, 06 Dec 2026 18:34:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796610865; x=1797215665; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=17QwU2Sru5kQtotXZS4tjwtatkMdGNjCQa+Q7PXeXLA=;
        b=WfjWn2CTMxKV2Wz58J10wLxqbEo/wbVtLpmTBH3rfDjTCviY4LiWyxsOkVFxWzsq4O
         knDFlviXDfoLwwAA/FRn2roocwGVKuQzpIHCFsNFoUfouYEivVRSWlq5EBlS3rERHL/z
         r4Y4YTBaVhZsnn203/yDxP3Q+lRFdjAqGSSCYMBz7UtpwvY3obF9mR0+kQsVP0fvWiiF
         8DAVDifmwsST+X6EYqS/a84wLGr218z50Q2nSJlU1OJkb4TIO7Ew5LPNyfAtrEe++P79
         3BOBHZkr8wAUOP9U4XyW48SOsxLsINiEzKt+keImhBDBAcurEyNn8xDSpJ7GVHzZovTu
         ZbMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610865; x=1797215665;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=17QwU2Sru5kQtotXZS4tjwtatkMdGNjCQa+Q7PXeXLA=;
        b=2RKYuPVBytuBkb9gjIGjMBRHoOw04WljOggJsxlpmgIdqln5N0vjVl42GKm1wr1G5u
         xg6pnWbPrXtZxdqZvINi96thCfKDltTIqWBUYo466e43bJ/9TMmr5j7OfznX3xMmiRi5
         EOaU0N2wxrklDFG0c/oNGBXCCaMqb1lAL+CjegdhLdPL3VsFNxEfSxOT8l6q5mJgGPfM
         6bJ+CuXv25IpxHku5y9WpGFSLOOzn76rPY9r11Zc5ijpCqEdEPB9FQrbU1U/PF/YQjbM
         4zPfOOJvOWHjhcAafRWhFLnnKjOybt9gvGlpigI7cso5Nx9VOgoD0DDA4Sk3Jw0JMY3+
         JYZQ==
X-Forwarded-Encrypted: i=1; AL+hErHkm7xzIdY488aisfXLEnM2/v5bemaRYV7HKWQOqacp9qYsfDsMXY7K6nvRHtcYmGOYWBWgN7R+v+1va7TEu1w=@vger.kernel.org
X-Gm-Message-State: APuU4Z95/lnBeEY+eX7LM7XMg2soOkyd/FpiZ6h9NNsxpLIMtXnmDHft
	TPYv0M9tTidIiflnv1Eh7xuaQdxIxK1361Lq2Q0eMaA2vNlV2+kceJCd
X-Gm-Gg: AZFdTZfn/GKHt3O4JDhZeOvYSxxU2z0Pc+0UYI4t3CVwWOcl4aw/lX5yRuec7QsdjOr
	yOv5orRKsuoILldNHcEFus+NNxPhbOVGNLB52qTF5Tl2pM6DSj173QNRyYRKtayXgCi/xtrntbs
	NawX80I7CGtZjzv0vGcDQA5DImIN9+a585cl2rfFFRpSJus8PsWqXhflvP/ma7Wp9+j/waIXCad
	VnVY1Xowznopsf16hjxlBrwhjAp32Rl6oBhGNI4iTTviv8anyITzuTljfucehSk7+5ECA2gBzcL
	wNQmQRLeZHlShAx0pG4ELh4X0yT1bzEqfEo38tu9O17+PoAoW50Cwv6I0KtEo6C0E4gdjsCUN6G
	U1vdZFfX1IwACX5CiPYGyFivWNDYFcyKYk67q0sa8PVWkKprUOMuWykWeBLaEEZXVolRSDcM292
	pE3fHjYRqa5mdd9N4gUZJxcpOhUGIJZ7VoNI6f8jK00mLzfomSxNx90JxvXcYmjbJmkhSbELGLl
	tAy9sVB7v/4WilTtuqHQVJO/bG14HqOatz4x32rfJvf9ThWEq/spHAAE5nbyNmdGO38bsNm4JI7
	iZdXb9BwFYRn0oPiTJ80hvYqzCSrIQMBc6zcFjuDvZg42fpFqTDubfvJzun7osYeU94cwldTUvq
	26iMh5pJHWBOv+ax3BC68/aYM1491/bZbL6I=
X-Received: by 2002:a05:6a00:a20e:b0:8a0:7dc4:95c0 with SMTP id d2e1a72fcca58-8de2d032187mr8862565b3a.15.1796610865117;
        Sun, 06 Dec 2026 18:34:25 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8df62c4e1ddsm2935850b3a.25.2026.12.06.18.34.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 18:34:24 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 02:34:23 +0000
Message-Id: <DNE5ECMDD89D.3B01V3ZZQ20Q1@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, "Eric Dumazet"
 <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo Abeni"
 <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>, "Alexei
 Starovoitov" <ast@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Shuah Khan" <shuah@kernel.org>, "Fernando
 Fernandez Mancera" <fmancera@suse.de>, "Junseo Lim" <zirajs7@gmail.com>,
 "Xuanqiang Luo" <luoxuanqiang@kylinos.cn>, "Leon Hwang"
 <leon.hwang@linux.dev>, "Yuqiang Sun" <izaiahsun@gmail.com>, "Peter
 Oskolkov" <posk@google.com>, <netdev@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf 1/2] bpf: lwt: fix NULL deref in IPv6 reroute
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>, <bpf@vger.kernel.org>
In-Reply-To: <f9a53a3a-d829-4997-98ea-262eb4fa62b2@linux.dev>
References: <20261122041401.189733-1-jiayuan.chen@linux.dev>
 <DNCMBFMJW17C.36HNP6GCWA26K@gmail.com>
 <f9a53a3a-d829-4997-98ea-262eb4fa62b2@linux.dev>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun Dec 6, 2026 at 6:26 PM PST, Jiayuan Chen wrote:
>>> diff --git a/net/core/lwt_bpf.c b/net/core/lwt_bpf.c
>>> index 72c86ff2a847..33f710d92106 100644
>>> --- a/net/core/lwt_bpf.c
>>> +++ b/net/core/lwt_bpf.c
>>> @@ -278,7 +278,11 @@ static int bpf_lwt_xmit_reroute(struct sk_buff *skb)
>>>  		fl6.daddr = iph6->daddr;
>>>  		fl6.saddr = iph6->saddr;
>>>  
>>> -		dst = ip6_dst_lookup_flow(net, skb->sk, &fl6, NULL);
>>> +		if (ipv6_addr_any(&fl6.saddr) &&
>>> +		    sk && sk->sk_family != AF_INET6)
>>> +			sk = NULL;
>>> +
>>> +		dst = ip6_dst_lookup_flow(net, sk, &fl6, NULL);
>> 
>> Is this still needed? Resend if necessary.
>> 
>> pw-bot: cr
>
>
> The issue still exist.
>
> If we can only move forward aftger gettting an ack from netdev folks,
> it is pretty difficult nowadays. We'll just have to leave the issue here.

patches that touch net/*bpf*.c don't strictly need netdev acks unless
they're doing something odd like messing with refcnt.
Above hunk adds a simple check to bpf_lwt_xmit_reroute(),
so it's clear bpf/bpf-next material.
