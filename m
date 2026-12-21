Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891617;
	b=fBYm2d/ICgZeDiFKdTl2gNjQYJ4RQa3Oi+ZknVITGCS0vMGGIigF/xxzY7FOYNLFWRNc
	 2zXI7grEdNLH6+9v0k8Tm6R4l+jMdPKFiUGVJjvQCCh9bGQVZ2MnHmesqTLoUB0zC7x/0
	 9obVwW+/SM6X9OyThLnipYCKXBj8IMK5zSbl179m/zUJq2addbxEtnLUQs/8b05ZsYwrm
	 BaiJEVurBvMs5kFft4bL7RB340tZ8sLvvZStBGI4cax7NpkS7K18ut+cdEm0hXgor5h7k
	 VLVSQfPZOBcT+ORz6z8voXQYB99X2WcLpSbb9z3FNSTlX6M5CvamhrFz7UqbSBf8MQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jvohf+lL54V8YzomH/rvVf0aTAQ9bZyj/od1OqQ7k9c=;
	b=n8qQydjDmbeYz3e+TjvZ7scdEgyZVuOG1QnfF/BkgV2EwVRNIuKUOXT9LxO/0eDAQxfc
	 CqpSaUgfdbW8w3V0vaWb8WwEnPgRIv3juasogNcRMh+8Ri0dnL4o0GTlRJHB22wtWQT17
	 kxnxTAAmXXjq6smjomWodTTx9PvZqMcOHEJqo1ySfyyDBKgmPt8Od6sOHLyHaqpSnDFl5
	 p0ZXUNDIceMeYsFWpw+PftVJKfEqc2rET6dhH6IuzpT+mnZcA/EUSvnUXcOdJBhll45EX
	 aTgOuRHoYLVpNq8Dp+4Lp/wXdBT59ggF67dE7g6AUk4FgPTmgNpCjqEOruemCWEwFrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qOMfGhXA;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F7A606A333
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 22:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F7A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qOMfGhXA
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso58425f8f.0
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 14:20:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797891616; x=1798496416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jvohf+lL54V8YzomH/rvVf0aTAQ9bZyj/od1OqQ7k9c=;
        b=qOMfGhXAyaJFYz72Xf0z9efVd7EPOgxj0F/zCMZgI8iWGeQe6ydWboOW8VoebTYnfC
         onGMk1LOFKxKVRypTyF7Z7os6iTgQIPr0+jY67hIA76NJWvPbyh/O2sDG2gFhquXx3iu
         3CWWXKDjA6lV8LGz8hFbQH64wEO6uSPboTMdMmDxWRMsEHLnUlfZKdDu/A1E3boovVNd
         suI6VA9RnWVni1wuQVIJ5lyaisHrUgMa1HO3KQzUaStaE/CojdM2Qmw0vs2n+BOmULuY
         bdiT6zdAve5+lmDqaQHoq1wU9+QAzqv9pA9469sRu7UHXBZLw0YOx1BtlnaPbHNUry9k
         DQXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891616; x=1798496416;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jvohf+lL54V8YzomH/rvVf0aTAQ9bZyj/od1OqQ7k9c=;
        b=ywCvt5AX4r/MF6edMJ84n49e8vv8CbeGJoZ0fMDt0n7yO8CUzH3IPlS0r+dGBQQS0Z
         JWc9AIbnqD0Un+ClPkBQYldOa8kYhoDGJa+M/EbLVRWm+xGvte5pQtS8f6rn9HpMAdha
         6df1Ttde/1Bkfdn/aClIKD/j4MT2UqAqu9RDpSSyKGQ0hVj6+LCaErawTD+PvrFrek6A
         8J8hdMB+tvFZMe3Vl6tcJMU2sypZpmwVPrb3FPbjnn65ZMouzLsvIwCsKd5l9npgC7tv
         mF12vFhluSgvVGEShBdehd17tBK74z6K9XAenAmHvIivwb0vfsCgTkqy8459irXoxmig
         dhmA==
X-Forwarded-Encrypted: i=1; AL+hErEyD+TQ8pfaBxAco03swpCy9aEB5zTiWTkSNFmUChgHEit0QZqeG2vtK5gEOYWlwTjhV6G3rcjYbpWV7Ab5DoU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMpB+uCLvMNINqTk6cm+ZSW1xPMy5ADmosye+ttsSuCmV1Mwzh
	Qkq0yjKm2Lql1VmPpHkrh0BeCGjZ8kE9yBSqbr6muNHzVQsDHjpUg1+V
X-Gm-Gg: AZFdTZe49+5PdqLusEKpQLASfKB04fSzHsdzHbfD+duWgaNLEPpOzOaukLUaSstox0B
	sJdIZObXt0Grh4aHxnU9MSnlHDVHmQdhS9ahZJ+93InDruhbFfn5o42461I7OPzP3YbqRWTIe3g
	fSoAzT5ObqXMqtHcyOA8Fc4jOMvHapgUcJzt3y1ugPxVb/AkXIl2w1fXUmxy6EVZqPoqqNddVba
	mLymK230nZIaxRvFpIb3ww9IovAQZ6vD+DDbuSrCL+qombHG8jLZqTbnnn8Y6WiAJMuxjs8vdkH
	XUAbszMIQWvOV+6zIsZ0AyjMIPTn67oyuAql3cmLswdrlh1y66L3h930Ipd4dpg2pgi36LmVs++
	IwabciOCLd9FG1FildasYVvhITq+epNydl+FRV3ABsunvd782qcjoSlXL2G78feHnqGs7aeqX5V
	3oNHl6FIj2WVe7Vo6U70F/wpct+4tr43LOI5aX9cax1oyOIXv83hFN3y9yUwHhxaB8c/atJ7zLP
	c2oshkT+/1m63Mdbfk/dcGCRCNPPI2Jl1V/cXShjVeD/ExLkRbpn0Bv0CG5G3JtXERbYwShBC2o
	sbynsK+nbGvJ2lvSfKgyGd7+bxXBUMSMWMtgKbxhJTWl4uJKVt29d+hE4g2NMtzfDHpPeWmPpHJ
	LMNyr+B25H9suXdI3DoaVybXphkwwNpGWTu1KqsKyrvRprHxqDCGgtf0iJZwNs7bwiF0rW9mPgv
	nOEf8dgAZ7ihew5oVixIqq+B2L
X-Received: by 2002:adf:e942:0:b0:4b7:80c1:11bd with SMTP id ffacd0b85a97d-4effbcc9472mr102415f8f.35.1797891615689;
        Mon, 21 Dec 2026 14:20:15 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd0255sm19968343f8f.51.2026.12.21.14.20.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:20:15 -0800 (PST)
Message-ID: <1cdee8a3-d124-4cef-8461-9100120af838@gmail.com>
Date: Mon, 21 Dec 2026 22:20:12 +0000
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
Subject: Re: [PATCH net-next v5 5/6] net: propagate busy status on memory
 provider uninstall
To: Mina Almasry <almasrymina@google.com>, netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 shuah@kernel.org, linux-kselftest@vger.kernel.org, sdf.kernel@gmail.com,
 bobbyeshleman@meta.com, razor@blackwall.org, daniel@iogearbox.net,
 dw@davidwei.uk, axboe@kernel.dk, bestswngs@gmail.com,
 io-uring@vger.kernel.org, hawk@kernel.org, ilias.apalodimas@linaro.org
References: <20261204231030.3815575-6-almasrymina@google.com>
 <179651566429.3148.3695287259978976134@kernel.org>
 <CAHS8izNbRCtE4-maJPamEM7oKYxHy6QzOddaBtaU6+AMEJCNhg@mail.gmail.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <CAHS8izNbRCtE4-maJPamEM7oKYxHy6QzOddaBtaU6+AMEJCNhg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Mina,

On 12/8/26 18:24, Mina Almasry wrote:
> On Sat, Dec 5, 2026 at 4:07 PM <netdev-bot+sashiko@kernel.org> wrote:
...
>>
>> [Severity: High]
>> The new comment above says that when busy is true, hardware may still be
>> using the page pool. io_pp_uninstall() never reads busy, though, and
>> still unmaps every time:
>>
> 
> This is pre-existing in io_uring/zcrx, not introduced or changed by this
> series.
> 
> Before this series, netif_rxq_cleanup_unlease() already ignored the
> return value of __netif_mp_close_rxq() and unconditionally called
> __netif_mp_uninstall_rxq() -> io_pp_uninstall(), which always calls
> io_zcrx_unmap_areas() and io_zcrx_drop_netdev().
> 
> Fixing this properly for both io_pp_uninstall() and io_close_queue()
> needs deferred-unmap / unregister tracking on the io_uring/zcrx side, so

I haven't taken a good look at leasing, but do you have some particular
mechanism for deferral or do you mean any worker pool? I'm trying to
understand until which point you want it to be deferred. In my mind model,
we have to unmap everything in the uninstall callback because the queue /
device are going away and we can't delay it. Same as why
struct page_pool::dma_mapped was added.

> it should be handled in a separate net patch rather than bundled into
> this net-next devmem lease series.

-- 
Pavel Begunkov

