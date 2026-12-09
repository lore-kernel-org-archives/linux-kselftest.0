Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808998;
	b=VfwO9WQvlODsT9M5YJJJJirKo7GNY5xyHg48j7D6vYjJPL2exVxqxaRqlWAJjOw5/Xim
	 HAzMry4GznREZTUj45VzSaftDhEX3THEASXOAZsnEabLw1RcA5kzJFRJcEIqz0ZaUYugh
	 SI8YKVYgZDqkkuAIMl3p9t1YmupIybVwi62DevD0+z9TYbk16zKEEdFx5HO7ndQumX0W2
	 nm7xtGzn1XwfevbrJ2LHiSJAG3cfQE3LwQgnlOihr7unMjN6wl0LeY4tmCY/vSSQ7FfHw
	 iZ5VYT6Z9dQnPe9s7LDwhrGg2oyiGm/zwKbWU1d9Jzc03XwQ8NRXhk98UWf7tQiDo9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808998;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Beds2/pC3rNSr7evwZHSl6Fhziv/Fd6V0xERRkOYCqI=;
	b=ZRX4lzKqdsPqQw1mWZ/jhfAzjKYJHK6l+IO0KtMiexYaVGQ0TVypcl9D5hTrZVxi4VyB
	 Ma4gvgOtPF923ajYHGh9WVF/qEla1IVTuUU+o1rsNbluAkCoqA6OHTQHD1DUnVHf6583D
	 PLKeZkHBaR9nJJiUBaWfEN01cEnZCtyBr2Uz4wHnDAnaipfPgTr7lM4k6/Pcfm4r+UCmm
	 GuGWMnYoPvCaoe9giOXO6POZ6iSGTYnWcMl4VpbCmhdoT2oTdXToaf34VyN1Zz2VkDqJ2
	 e8x1d5uNaEuNPa15ACDfcbcqWs7K3zcebcp3sBH+MXmcWm4pBMOBh7Zw0PPx+K1QmAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=icJZgCUr;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GRhV7pap;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EDD6606A334
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 09:36:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EDD6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=icJZgCUr;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GRhV7pap
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796808997;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Beds2/pC3rNSr7evwZHSl6Fhziv/Fd6V0xERRkOYCqI=;
	b=icJZgCUr9/48wdadT9zNYNPJAcMALUEBwkZrDxFmr+67+SCpYeXJYqChbcqpk942jHoppf
	RVoOwpin+/N5FgNNP8awBeTmS6IROh99JLGPGy4htmtjHY1ijKSQ/zGGPmF7Nh3UWa8KgW
	QH0dWzou/24NxJvIGOXSWtU5g4yE0NU=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-438-CaBewNhTPa-oMzpgUeo3HQ-1; Wed, 9 Dec 2026 09:36:35 +0000
X-MC-Unique: CaBewNhTPa-oMzpgUeo3HQ-1
X-Mimecast-MFC-AGG-ID: CaBewNhTPa-oMzpgUeo3HQ_1796808994
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4b9fde3044dso3437835e9.0
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 01:36:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796808994; x=1797413794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Beds2/pC3rNSr7evwZHSl6Fhziv/Fd6V0xERRkOYCqI=;
        b=GRhV7papdbw8aPxIGaZ6zwy3H2YQxMzYHeeKpe8HihTsK/j0fv0cCSE1UUWkkuknj9
         vRSlytgerbhYACHGTiRPwHgBkH2eesK0nAZYWmv6SyvX+hMwkQpAkpmrI0qSFNDTTrB0
         tL4wezS0ZvVBo9tnmmWC6/jkg1TV2oxq3Isy7Qf2vR8fos9xdAZl5uZ4xq1mI0GIyQSm
         qoee6YtUhtBhmlUQoNnpFgxv1Fq3Pgnmdw7uOu/xg1QoQBBhWCxYW8dYegv4pXCJecxb
         IPX18qvmmY031pW9PjT40ACwHtjavW71EDo4L6P0Xtvll+aFkQlsY/Sgs5kJjHXD/fgQ
         dJOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808994; x=1797413794;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Beds2/pC3rNSr7evwZHSl6Fhziv/Fd6V0xERRkOYCqI=;
        b=YgHHf8X0KVbPzYPNKgh/HzB3RbAGbaCyP3/ps7lEyuJ6GDJLDd/xntt9621hFSsZrg
         W28b/kp+Sh5K0w1rWqzqU6Z3i/8YewvK+RcLDz8qrtHT4HP2viXtxS8KcZt1anAjd4tc
         Ij7f7YQSWt9VOpio7UvwVSF+kgJc/Q63FqbNREL0t3ebDKatrZx2KfVkcpXUOmh+Qrm+
         D3mUEQ8Ow78jscjc/c+4vpLKhxX6Yf8hnBD3/u+3QfJdYK82if3EGVIaodhr9e6Jttgp
         gbnwVqbZyF7zioDdo6gkLYlnRyiPbw8+79Lw1kcBYl1h46txuE8rwuKxL6m2fgyWtAhG
         RD7A==
X-Forwarded-Encrypted: i=1; AL+hErEU8pLYg9/0N6O4niiTSVHZ1rfjs+LAwFaE7p7NAtpsnZ7m58CMj7BgWArBWwMpFRPzk/RWV/yOjTNVotimHes=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jiVCa39bG+VvNbeEydoi9wj9UnYEYMOUN2Zt2X5SeZeWWMz8a
	g2CywY51r5N8ev9m0RncusrApJgss3VwJxlWdwskWQWiYezng8+9cxkWsTIEw3w+wtLRrQ3cw5s
	tKkpQ3mIaMVyDtof2lOthX5r82eYrtWe7NawShRB5C6aXeT6uHhq01GixzmtJIh3rDKscIA==
X-Gm-Gg: AZFdTZdAy4Ebx9p1IBDicd7zOk1TjjVCeso2r3MW5dPVYu/F9V/LBg6fnWCYD2LeSv5
	6S9AXW2VTgJNk9fkLWLNVaqnpjyWprnZZM4lmcVY1MZ5O1gcls+5kiz4MSzflSY3+CLMBNJ96Sj
	1P6GSvIuVp3Q+ZmadUju4eyID+MQhKDTwbxhwPezh0hm7XZv8VqGCXeXavoI1MA915prLCUb36U
	lWYI6JbjaaHEdM6fPRbWhylCAgHJZ4wsxnGV0iF0RvOLmq0XJovLd0h20L/P4PNWR38E6aS1GNx
	vbRgv8N4FhEEqufBuU226z05FLSyke+vGeCHe2K3eNGqlQzRvRlBABv5xC7RYyNeUPlLDeDM0MS
	tVg9uBtPTm6dy0wzw1Z6AlcCT8LfGF4sVdhkLr8ceaJJwdLFbSNvwoVveMabNm9um0Iw1z3f8R0
	pG+WGL3VECHYoVgdqr/ogNe5oFM7SsB5hqXx6f8hG/mCk=
X-Received: by 2002:a05:600c:8b6b:b0:4bc:aa2:3088 with SMTP id 5b1f17b1804b1-4bc0ecc4d49mr43628935e9.3.1796808994310;
        Wed, 09 Dec 2026 01:36:34 -0800 (PST)
X-Received: by 2002:a05:600c:8b6b:b0:4bc:aa2:3088 with SMTP id 5b1f17b1804b1-4bc0ecc4d49mr43628405e9.3.1796808993808;
        Wed, 09 Dec 2026 01:36:33 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f1e9e8bsm28812815e9.4.2026.12.09.01.36.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:36:33 -0800 (PST)
Message-ID: <65633436-fadc-460b-aaac-eeda7b8e653e@redhat.com>
Date: Wed, 9 Dec 2026 10:36:32 +0100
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
Subject: Re: [PATCH net-next v3 1/5] lisp: add LISP (Locator/ID Separation
 Protocol)
To: Vincent Jardin <vjardin@free.fr>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Donald Hunter <donald.hunter@gmail.com>,
 Nicolas Dichtel <nicolas.dichtel@6wind.com>, Simon Horman
 <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
 Danielle Ratson <danieller@nvidia.com>, Willem de Bruijn <willemb@google.com>
References: <20261202-for-upstream-lisp-v1-v3-0-5106ead913fd@free.fr>
 <20261202-for-upstream-lisp-v1-v3-1-5106ead913fd@free.fr>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261202-for-upstream-lisp-v1-v3-1-5106ead913fd@free.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 15:16, Vincent Jardin wrote:
> +struct lisp_dev;
> +
> +/* The UDP sockets of an l3mdev, shared by the devices that use it. */
> +struct lisp_sock {
> +	struct sock		*sk4;
> +	struct sock		*sk6;
> +	struct lisp_dev __rcu	*md_dev;
> +	struct list_head	list;
> +	struct rcu_head		rcu;
> +	int			refcnt;
> +	struct hlist_head	iid_list[LISP_IID_HASH_SIZE];

I forgot to mention: 1024 buckets will yield to a quite significant
default size and could still be quite little for large deployments
Have you considered using rhash tables?

/P
