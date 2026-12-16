Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409450;
	b=vg6wJdYk+gah7BDTv7LaagOVju4zpvAk+v6pTP91WEPXuC03l9gMukfgNb9S87gnYmAx
	 WZlSc+lbNAeFmPLMVKUIKxUpJPwG9119zWcsgbi7tftMPVZ+XSLxf+GDXGcQopa0VORH7
	 8lz4EGvYgaoCUMm4GB+O7YIQY+QFDQUa7IJ17kgay2TttJV4377QhNNQSFLNTzzELJeIb
	 Dmrkqxr/Imcv0ZWDuqVV5u9NmZslM3UKnQnShNdm9IJVwDLL4twhpU2LD1WiTJUlWo1Ee
	 nEoaehV21iNbn1J+eroIqlUt3NNCsl9K2zKBVtI708+dorO5wj6voFSUqked8ADwe7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Rn659o2jhMYDEv5sOGCL6uQnKIl6Uf9bEXykvhPCr5A=;
	b=gd5qf+pd+nYoE3ErABQp+sBkv5XBqMLVS6TYUEDqgXiFOe3LrEogIVH2uZBO1WXnmiT0
	 GfI3b+0m43Aegv51odEawUn85awNPG9k28lz5/t5cnc8ycirOMTPjD0G/Pb6sH2V68B72
	 MUUnz92t1mPdJ0oKzeSPVYN0jDvHsaw2Blo91YraXvcr1ZwQEen+v/xBSS/y+SJ7ufPzm
	 o/Pn9aMBqmV4dqghaU3yJ8CVCuWZgjLJjXxMTu4UFlmprT7fSWi1QI+vJl1r+EOheDVDN
	 /KYZ5L/LhgL0bt+f0izgxbCUvYLSewUifYoQQRWGwZht4b4R5bNyGUtsif6ivlUFQiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=EPLJLMl6;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE20B606A326
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 08:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE20B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=EPLJLMl6
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd81927addso14358025e9.2
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 00:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797409448; x=1798014248; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rn659o2jhMYDEv5sOGCL6uQnKIl6Uf9bEXykvhPCr5A=;
        b=EPLJLMl6IeNs1KugUKv4A5uszgQhydAyUYxK7t84U0ciC+ttpj5ewlw8kEksO/3vAi
         wkb8+fL0pBHoCBe0+/I+jgUk0SAwp32MBLXoB3rCelzCDmU4BHiw+TXy7y1EcIBVwsp3
         SDFgHy7ZK3QONtUKwaJV7TqXrdYfIIX8nsYwk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409448; x=1798014248;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rn659o2jhMYDEv5sOGCL6uQnKIl6Uf9bEXykvhPCr5A=;
        b=wRc3L2YkSVq0qr3RuLKXmrZB2GLCJqab2WdwEwRrYniL2771VIlrfqau1KxjICohMc
         tp63hOJfMr9CfwmNOjvlReksJ559OKFogvkssH1YeZLFliihRx71RnMkFt0KYzgdQKqs
         ushrW2SNa7+FkOyxATSqRvGHDBw0Y4Hz6IAIiX68XqHaLLxSZizGnm27U/aEO1JrRQRD
         ewkTQYs6OycqiFIWY4r7LGGTw2wDW3ptXqAMPrDEJqjKrD+cKv+/SmXu8FR6dO0IVRIE
         MFBQIgQAv6z4r/YAVOT0vhA0O3mnmWAhWmMXq2PNlWdbN9y7ugcomVhWV9OEjQ1JbUDd
         3yFg==
X-Forwarded-Encrypted: i=1; AL+hErFfxvd8ztOwH8Dfjrw2WC8Qfe463FAKKSYNlRB4NEOPKu/QrxsPb80HLlTwgnkEAEMr0GSXGtlZEOjCnJdG87g=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+m9vVp2ELMkih4r/6WaxHD8H5OhMZQp79Dh5f0lxVbgwBXXDu
	jL0ecm6lYWHgMR75leQZxcUOITsOa9B+PY4UrZHqu19yT1SGObe4SDlQGX8RQT35SNI=
X-Gm-Gg: AZFdTZf6g3Q387PBmCVhTvqlCym0g/BvZkJ6q25x5GtrdVX3rSiz4iAuFRSuoimlMcW
	16dn/XsOaxoulscqnkEX2W87jUjbYYLWFMK3eEoc+yPKSzUsW1ZlwJqL6oReVo5B++P89Kz3Wer
	6IW8vM+2w6bbqf4xppk+YXIDUiCRSpQenE6Wrih27VZJfrzTccLIN9L8C/4pAG0b7YLbN5ukZeY
	EDHc5ERnKyjQObvY/8n33MO3sRszS33lZpAm5ZmrrPch5E5W4k+4KDXpw/pcmhB6r1dcMif6YIB
	geEx09JGj2lb2tQ8XrKw3g82g0XtCu3dlcDzFyzi0jxz07nW6kSd0ZTokNfwLLY/wA2hs365p6S
	CHPPYTYXpVw9r5DnfLkhpFc+IbN8o8QIfS+9CFeJz+apmnvMQcKlcvNP0wzY18M3R4LDzf57c8S
	vB7DUghLLWy8mhE9JfQEWCfVZ55Vk6H7/Cp0cn0wvzkVpxXIseILYwmaaO3pPhrRPRcgFkkY5ol
	PmOLUriKCES3ngkUoM6ozVFX7UN2VZKPTcj/p4A5bpXDWt68qBdH1bwzn6+t/KMD9hIjjAZvlq9
	ghgbRltS1W5BODdkcg23aRuNUlnALRy9grdK0qHR9m8nC1a28+99lUVTKjfygxpn2rzZjxkhoHl
	V8/wwh6s4Ie4UYkUim5b/hO32USeR01GFzRp7y8qEygDIiNHRP5xs9M8fqs2sEVTWtMoPQBv2Yd
	q3MLB6jjmnw07qQ3ZWP79LhkUQoDCw8DpKQwAxuPeZpEMDYghtT+ARlhodOaNYjsI7fRVwfxucS
	7AdzL17zCL5qYHDrrRg/U4zfopLfwfbM011DmKRL2bpobHSVFcjhcx833gLLQmufQ==
X-Received: by 2002:a05:600d:6510:10b0:4bd:971e:bdff with SMTP id 5b1f17b1804b1-4bd971ebe94mr952085e9.20.1797409447976;
        Wed, 16 Dec 2026 00:24:07 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm120624535e9.13.2026.12.16.00.24.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:24:07 -0800 (PST)
Date: Wed, 16 Dec 2026 08:24:04 +0000
From: Chris Down <chris@chrisdown.name>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 Gustavo Luiz Duarte <gustavold@gmail.com>, Simon Horman <horms@kernel.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-kselftest@vger.kernel.org,
 netdev@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de,
 printk@lists.linux.dev, kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 1/4] netconsole: give the console of each
 target a unique name
In-Reply-To: <ayHftEEAiiK_Qp8q@ashevche-desk.local>
References: <cover.1797363782.git.chris@chrisdown.name>
 <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
 <ayHftEEAiiK_Qp8q@ashevche-desk.local>
Message-ID: <ayJKpBwWfTEwUjnf@chrisdown.name>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Andy,

Andy Shevchenko writes:
>> -	/* The index stays 0, printk shows the console as netcons_<name>0 */
>> -	snprintf(nt->console.name, sizeof(nt->console.name), "netcons_%s",
>> -		 name);
>
>Is this a potential ABI breakage?

Not really, since netcons_<name> only came in with 0d97bae9abbe
("netconsole: register one console per target"), which is in net-next and
hasn't been in a release yet. In every release so far the console has been
netcon0 (or netcon_ext0 for extended targets), and 0d97bae9abbe already
changed that. So as long as this lands in the same release as 0d97bae9abbe,
users go straight from netcon0 to netcons_<index>.

There's also not much that could depend on the name. netconsole's consoles
are enabled without any console= matching logic and they have no tty behind
them, so this only really shows up in:

1. /proc/consoles
2. the "console [...] enabled" message
3. the name of the printer thread

The first thing to use it as a key would be /sys/class/console from my
per-console loglevel series (which (unfortunately!) isn't merged), so now
is the time rather than later.

Thanks!

Chris
