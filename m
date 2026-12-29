Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563800;
	b=DKTZl05B/h3suvWKIJgR4T5H0M5WokQ9t7JWAnuHY9Y9qrjmFzp+ObVkRJhY9D+RE/Rr
	 eqkwjnIAl8fwzRWEIURZ06pCHvRG3lnuPhnOhErSJXKXb69GZbW5A9Q/Lx47iCN965Dli
	 6dl5/kpPoBbSs58CbR1aVK/kPa2qY5A3QoqxVs4kddJE/xEdFZmc/4oCbutkR/igq2nN0
	 De5t2B/1OXfNOx40smK5h4RiIjVcBv1COufEoLjJzGPfgdUu+n7lPn05y0mZEXRzWtYS4
	 JR33F20AQtJYIyNHWTQDgr3lGM8vmoidZBZX13Q3cvHlXGQqvQ5q015OiQhbsvFTvRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=92+be1p5Dv9FgwVMwsiB1zUPLVVYdbZIYtrZ6DQaNr0=;
	b=bubNnFYbq7bfGbAq8EFbCYnagDmT4VFkm6afTipA74emAzs5GUG07oj+RYc/5qvumf/Z
	 5W9WnmnB6oHBSb59KRQRpNi+0KnMH+DRtLk67Ct0XxCCllGMKvMMVuHy698obGpTWRjwc
	 aGfg+mGXTmUzWTNS4EovWd+LyZVBmM9Bd14sD/bVl2sDK4QpEu+d4xIsQS4SI8yPDF1vR
	 ObBHHuibJYolDCgI8dQ+Nw165Q6+afGEvxMFTZWWQdaufcO7ptDDuRkbwssJ5B7Rkv9P7
	 yhMIvUrgMLEJ0XXsKCn8tlO2nd1xb0MCHftr7QJ95SwEGKZ1RcilBSHcLyLelo/0UKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XN0X6XP/";
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD9AA606A31F
	for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 17:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD9AA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XN0X6XP/
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so9506847c88.1
        for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 09:03:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563799; x=1799168599; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=92+be1p5Dv9FgwVMwsiB1zUPLVVYdbZIYtrZ6DQaNr0=;
        b=XN0X6XP/azwGSs1zXknZkZoJXOhJkaaT3yqfDrUzBt8uEjBt0Gt+ZDFYcme8nSHEha
         qZT5Ehi00yDBSBIeRJ0ymCwu2CONxQa0TsqWqbEvqfc4m7hjX5E8QlSbN9qSKQmMlQ7A
         cxeDAm7hMIbLVZXf9ggn1yJuZUMC1TEM7TcbdeeeIcovPGUKQJkYZtuZYPXUBdHlg9JT
         NGqZZxI9C8jT23rg4YMobVFFF38bMXcBIw2tyGRD9TYacsT20sbCjffMzDU1RxWwOKII
         Q0oxksNwCeSJb7Jvy1b4ba4Ipwc+Tyds4AXA3K/V2D+mY1S/eM56vkoV1XyJPG8g0nvy
         3iOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563799; x=1799168599;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=92+be1p5Dv9FgwVMwsiB1zUPLVVYdbZIYtrZ6DQaNr0=;
        b=dYEaBQG4jYmFPM+Bz6AsQZf7Ecz02eIdzFKVC5Dx8c0rAuNsFmAETor19Dzyi+11OC
         MjX7cONqQIgM0MfAibQQzlFKPZmV8a2iLCwhN8TO1qxeDnFiFLRjT+5hOj50ivrTv6jR
         Ho7P03DrGR48t/vc/UxbH92fLstt3NUPuH3olqrdGL725SF/XImusDqCvRbqjLzbLldF
         sFjbxVVZOJCCpRy3/1C+/cis95i/1/cdRReWkt7VvLKT0rHoOpvcy8JD//QaNZXQMMvo
         9S8gDV+vMes7ZsjLQgplQl9TTpcwW/TjYvLtBT9ampUWvAVZWPcGsiGAVrjnZ2XQoZBd
         K+2g==
X-Forwarded-Encrypted: i=1; AL+hErFX1iozJUxbRUXlb+nkUGHVrZRQEO35yGkxsDdHOag4J02Xw5l9gNxYtMnbb+b+ZJVhMZD+NEbD91ZjXyATcqc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxv1exkymhVqPWjJ9tiz1zSUZtzhiC2fDzCxljMAlnnnEBvTVc
	s6qahsuymMHDiYI7yHwMbt6Lu5VlArJKn6R7dUqdAredr9TZydNu8rwr
X-Gm-Gg: AZFdTZdmAKiZxTIjrj+olRsqBYUjn57jCIYz2l1Iozq5aoRp61OAbp1hnE+H9OuB/MO
	4Od9+uITNdPoRrsptUmeLg51OSDWfCIqIm2ArOeAc70DI5BOSBZJQ9DHQi+kpWVElY5mj5f/9jT
	XvT9BklhIucTBP5UxrqKg3QOescEPjP3zJ+8zHct1zcUuJvid1SUAbX3UkDbhrSfssM0ptERfUI
	0RGa3AGuc3+izmm4nqqQW2FFGdomaRdvq0iaqndkB8B/EjHh4q6vAoihKr1nJMqffwjIKiJKx1v
	LNuGJnCn1VntACnGjdyTtWup+XlSDKB31AxPII2PUAZpYuWfRNKQV8GX0wpHI3gGW7DJaUqu91Z
	EGeVrSPGQLtsgiwDSbXAeEACMnFzZmJqAcs8SiQzASNdMrq89N3ERGb0fPjHxzlf59nxX0PTzZU
	ynDz0m2Nl0bG8fuoPHGGhV9WJ1tNUZbQCCAfC+z7X0HBYUqXqFMbrHYauEhih3dR2gLHu5IO8yD
	tgS+fo9kpOZ8Nz9igZ1uqPGWF9+a254Bvc1godB09Y/Uj981wrttPr1sGIdyZpRdBZ/kDmyz6Cf
	yKbp4pkyTYffH80lnnT9h1nWO9i0a0MCZzj07PMCITNzcGcdGo183q9iJCjhhCXgWnWsprlr6t2
	+aRQa4Q/3m6OL
X-Received: by 2002:a05:7300:3241:b0:386:c960:278 with SMTP id 5a478bee46e88-38b182ab6e1mr36384970eec.17.1798563798954;
        Tue, 29 Dec 2026 09:03:18 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21c1::11d5? ([2620:10d:c090:400::4:aafc])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm73062561eec.16.2026.12.29.09.03.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:03:18 -0800 (PST)
Message-ID: <16c3add0-e39a-4ec3-8128-aa089ff02da6@gmail.com>
Date: Tue, 29 Dec 2026 09:03:16 -0800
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
Subject: Re: [PATCH net 1/4] veth: reset a verified checksum when XDP changes
 the header length
To: Valentin D'Emmanuele <valentin@devling.xyz>, netdev@vger.kernel.org
Cc: bpf@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Toshiaki Makita <makita.toshiaki@lab.ntt.co.jp>,
 Toshiaki Makita <toshiaki.makita1@gmail.com>,
 Lorenzo Bianconi <lorenzo@kernel.org>, Tianyi Gao <tianyi@cloudflare.com>,
 Vladimir Oltean <vladimir.oltean@nxp.com>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org
References: <20261228224107.3297441-1-valentin@devling.xyz>
 <20261228224107.3297441-2-valentin@devling.xyz>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <20261228224107.3297441-2-valentin@devling.xyz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/28/26 2:41 PM, Valentin D'Emmanuele wrote:
> GRO or a NIC can mark a packet as CHECKSUM_UNNECESSARY. If an XDP program
> on veth then removes the outer header, the mark stays, and the stack
> accepts a wrong inner checksum.
> 
> Reset it when the header length changes, as bpf_skb_adjust_room() does. A
> header replaced by one of the same length goes unnoticed. Other drivers
> still have this bug [1], and so does generic XDP.
> 
> This patch was written and tested with the help of an AI coding
> assistant; I reviewed it.
> 
> Link: https://lore.kernel.org/20260721183256.6f49d6e1@kernel.org [1]
> Fixes: 948d4f214fde ("veth: Add driver XDP")
> Signed-off-by: Valentin D'Emmanuele <valentin@devling.xyz>
> ---
>   drivers/net/veth.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/net/veth.c b/drivers/net/veth.c
> index 482100bce2..9dcc723b07 100644
> --- a/drivers/net/veth.c
> +++ b/drivers/net/veth.c
> @@ -904,6 +904,8 @@ static struct sk_buff *veth_xdp_rcv_skb(struct veth_rq *rq,
>   		__skb_push(skb, off);
>   	else if (off < 0)
>   		__skb_pull(skb, -off);
> +	if (off)
> +		__skb_reset_checksum_unnecessary(skb);
>

Thinking out loud, should we handle the checksum complete case in 
similar manner?
